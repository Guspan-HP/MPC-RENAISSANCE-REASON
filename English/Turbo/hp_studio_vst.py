# -*- coding: utf-8 -*-
"""
HP Studio VST - crea pantallas de la MPC para los VST de Reason
Lee los archivos de File > Export Device Remote Info y completa el mapa y el codec.
Si junto a un VST hay un archivo "<name>.pages.txt", usa ese reparto:
    TITLE: Name on screen
    PESTANA: ROTULO=Parametro, ROTULO=Parametro, -, ...      (una linea por pagina, hasta 16)
    PRESET: MIDI CC  102     (la rueda manda el numero de preset por ese control)
    BANKS: folder          (de ahi saca Turbo los nombres: banco/#022 Nombre #tipo.ext)
    PESTANA [F1,2 E5,6,7,8]: ...   dibuja filtro y envolvente con esas posiciones (hasta 8 mandos)
"""
import glob
import json
import os
import re
import unicodedata

INI_M, FIN_M = "//\tVST INICIO", "//\tVST FIN"
INI_L, FIN_L = "--@VST INICIO", "--@VST FIN"
CATEGORIAS = [("FILTER", r"filt|cut ?-?off|reso|vcf|hpf|lpf|iso(low|mid|hi)"),
              ("FX", r"delay|reverb|chorus|phas|flang|dist|drive|\beq\b|comp|echo|\bfx|effect|room|hall"),
              ("ENV", r"\benv|attack|decay|sustain|release|adsr|\beg\b|\bvca\b"),
              ("MOD", r"lfo|\bmod|vibrato|tremolo|\brate|depth|arp"),
              ("OSC", r"osc|wave|vco|pitch|tun(e|ing)|semi|octave|pulse|\bpw|sync|unison|noise|\bsub")]
MUESTRA = ["OSC", "FILTER", "ENV", "MOD", "FX", "GLOBAL"]
CORTO = {"CUTOFF": "FREQ", "FREQUENCY": "FREQ", "RESONANCE": "RES", "RESO": "RES", "ATTACK": "ATT", "DECAY": "DEC",
         "SUSTAIN": "SUS", "RELEASE": "REL", "AMOUNT": "AMT", "VOLUME": "VOL", "LEVEL": "LEV", "BUTTON": "", "OSCILLATOR": "OSC",
         "FILTER": "FLT", "ENVELOPE": "ENV", "VELOCITY": "VEL", "FEEDBACK": "FB", "BALANCE": "BAL", "DETUNE": "DET", "MODULATION": "MOD"}


def lee(ruta):
    b = open(ruta, "rb").read()
    for c in (("utf-16",) if b[:2] in (b"\xff\xfe", b"\xfe\xff") else ("utf-8-sig", "cp1252")):
        try:
            return b.decode(c)
        except UnicodeDecodeError:
            pass
    return b.decode("latin-1")


def llano(s):
    s = unicodedata.normalize("NFD", s)
    return "".join(c for c in s if 32 <= ord(c) < 127)


def exportacion(ruta):
    """(fabricante, modelo, [parametros], {todo lo exportado}) o None si no es una exportacion de Reason."""
    l = [x.rstrip("\r\n") for x in lee(ruta).split("\n")]
    l = [x.rstrip("\r") for x in l]
    try:
        i = l.index("Scope")
        fab, mod = l[i + 2].split("\t")[:2]
        j = next(k for k, x in enumerate(l) if x.startswith("Remotable\t"))
    except (ValueError, StopIteration, IndexError):
        return None
    ps, todo, rangos = [], set(), {}
    for x in l[j + 1:]:
        c = x.split("\t")
        todo.add(c[0])
        if len(c) > 2 and re.match(r"-?\d+$", c[1]) and re.match(r"-?\d+$", c[2]):
            rangos[c[0]] = (int(c[1]), int(c[2]))
        if len(c) < 4 or c[3].strip() in ("-", "") or c[0].startswith("Proxy "):
            continue
        if c[0].startswith("Select ") and c[3] in ("Trig", "Delta") or re.match(r"[\d\"]", c[0]) or "=" in c[0]:
            continue
        if re.match(r"(midi )?(ch(annel)? ?\d+ )?cc ?#?\d+|midi cc", c[0], re.I) or c[0] in ps:
            continue
        ps.append(c[0])
    return fab, mod, ps, todo, rangos


def titulo(mod, usados):
    n = mod.split(".", 2)[2] if mod.startswith(("vst.", "vst3.")) and mod.count(".") >= 2 else mod.split(".")[-1]
    n = re.sub(r"(_x64|_64|\.vst3?|\(x64\))$", "", n, flags=re.I)
    n = re.sub(r"[;\"_]", " ", llano(n)).upper().strip()[:16].strip() or "VST"
    b, k = n, 2
    while n in usados:
        n = "%s %d" % (b[:14], k)
        k += 1
    return n


def rotulo(p, categoria, usados):
    s = re.sub(r"([a-z])([A-Z])", r"\1 \2", llano(p))
    w = [x for x in re.split(r"[^A-Za-z0-9+\-#%]+", s.upper()) if x]
    if len(w) > 1 and categoria:
        r = [x for x in w if x not in (categoria, {"FILTER": "FILTER"}.get(categoria, categoria))]
        w = r or w
    if len(" ".join(w)) > 8:
        w = [CORTO.get(x, x) for x in w]
        w = [x for x in w if x]
    if len(" ".join(w)) > 8:
        w = [x if len(x) < 4 else x[0] + re.sub("[AEIOU]", "", x[1:]) for x in w]
    t = " ".join(w)
    if len(t) > 8 and len(w) > 1:
        q = max(1, (8 - len(w) + 1) // len(w))
        def corta(x):                                      # conserva el numero final: OSC1, OSC2
            return x if len(x) <= q else x[:q - 1] + x[-1] if x[-1].isdigit() and q > 1 else x[:q]
        t = " ".join(corta(x) if k < len(w) - 1 else x for k, x in enumerate(w))
        t = t if len(t) <= 8 else " ".join(corta(x) for x in w)
    t = (t[:8].strip() or "PARAM")
    b, k = t, 2
    while t in usados:
        t = b[:8 - len(str(k))] + str(k)
        k += 1
    usados.add(t)
    return t


def reparte(ps):
    """Paginas automaticas: [(pestana, [(rotulo, parametro)])], hasta 12 de 16."""
    grupos = {c: [] for c in MUESTRA}
    for p in ps:
        s = re.sub(r"([a-z])([A-Z])", r"\1 \2", p).lower()
        grupos[next((c for c, r in CATEGORIAS if re.search(r, s) or re.search(r, p.lower())), "GLOBAL")].append(p)
    if len(grupos["GLOBAL"]) > 0.6 * len(ps):
        trozos = [("PAGE %d" % (i // 16 + 1), None, ps[i:i + 16]) for i in range(0, len(ps), 16)]
    else:
        trozos = []
        for c in MUESTRA:
            g = grupos[c]
            for i in range(0, len(g), 16):
                trozos.append((c + (" %d" % (i // 16 + 1) if len(g) > 16 else ""), c, g[i:i + 16]))
    r = []
    for tab, c, g in trozos[:12]:
        u = set()
        r.append((tab, [(rotulo(p, c, u), p) for p in g], ""))
    return r


def a_mano(ruta, ps, todo):
    r, mal, tit, pre = [], [], None, None
    for l in lee(ruta).splitlines():
        if l.startswith("PRESET:"):
            pre = l[7:].strip() if l[7:].strip() in todo else None
            continue
        l = l.strip()
        if not l or l.startswith(("#", "BANKS:")):
            continue
        tab, resto = l.split(":", 1)
        if tab.strip().upper() == "TITLE":
            tit = resto.strip()
            continue
        g = re.search(r"\[(.*)\]", tab)
        tab = tab.split("[")[0]
        pag = []
        for x in resto.split(","):
            x = x.strip()
            if x in ("-", ""):
                pag.append(None)
                continue
            a, b = x.split("=", 1)
            if b.strip() in ps:
                pag.append((a.strip().upper()[:8], b.strip()))
            else:
                mal.append(b.strip())
                pag.append(None)
        r.append((tab.strip().upper()[:9], pag[:8 if g else 16], g.group(1) if g else ""))
    return r[:12], mal, tit, pre


def sustituye(ruta, ini, fin, texto, salto):
    with open(ruta, encoding="utf-8", newline="") as f:
        t = f.read()
    a, b = t.index(ini), t.index(fin)
    t = t[:a] + ini + salto + texto + t[b:]
    with open(ruta + ".nuevo", "w", encoding="utf-8", newline="") as f:
        f.write(t)
    os.replace(ruta + ".nuevo", ruta)


def invertidos(carpeta):
    try:
        with open(os.path.join(carpeta, "invertidos.json"), encoding="utf-8") as f:
            return json.load(f)
    except (OSError, ValueError):
        return {}


SELECCION = re.compile(r"\b(on|off|enabled?|bypass|type|mode|wave|waveform|oct|octaves?|semi|semis|semitones?|sync|solo|mute|slope|poly|mono|legato|preset|program|dest|destination|src|source|retrig|trig|algorithm|pattern|link|switch|voices)\b", re.I)


def anillo(rotulo, nombre, rangos):
    """Anillo de luces del Q-Link: 1 marca la posicion, 2 se llena, 3 se llena desde el centro."""
    if re.search(r"\bpan\b|\bbalance\b", rotulo + " " + nombre, re.I) and not re.search(r"\b(mod|lfo|env|rate|src|dest)", nombre, re.I):
        return "3"
    a, b = rangos.get(nombre, (0, 127))
    return "1" if b - a <= 24 or SELECCION.search(nombre.replace("_", " ")) else "2"


def invierte(carpeta, remote, aviso):
    """Guarda lo pedido desde la MPC: "NOMBRE<tab>pagina<tab>2,5" son los Q-Links al reves de esa pagina."""
    nom, pag, qs = aviso.split("\t")
    qs = [int(x) for x in qs.split(",") if x]
    sitio = {}
    importa(carpeta, remote, sitio)
    q = sitio.get((nom, int(pag)))
    if not q:
        return
    t = invertidos(carpeta)
    viejo = set(t.get(nom, []))
    nuevo = viejo - {p[1] for p in q if p} | {p[1] for k, p in enumerate(q) if p and k + 1 in qs}
    if nuevo != viejo:
        t[nom] = sorted(nuevo)
        with open(os.path.join(carpeta, "invertidos.json"), "w", encoding="utf-8") as f:
            json.dump(t, f, ensure_ascii=False, indent=1)
        importa(carpeta, remote)


def importa(carpeta, remote, sitio=None):
    """Devuelve una lista de lineas con lo hecho."""
    base_m = os.path.join(remote, "Maps", "HP Studio")
    codec = os.path.join(remote, "Codecs", "Lua Codecs", "HP Studio", "MPC Renaissance.lua")
    sitio = {} if sitio is None else sitio
    al_reves = invertidos(carpeta)
    mapa, lua, info, nombres, ambitos = [], [], [], set(), set()
    for f in sorted(glob.glob(os.path.join(glob.escape(carpeta), "*.txt"))):
        if f.endswith((".pages.txt", ".paginas.txt")) or os.path.basename(f).upper().startswith(("README", "LEEME")):
            continue
        e = exportacion(f)
        if not e:
            info.append("%s: not a Reason export, skipped" % os.path.basename(f))
            continue
        fab, mod, ps, todo, rangos = e
        if fab in ("Propellerheads", "Propellerhead Software"):
            info.append("%s: made by Reason, it already has a screen" % mod)
            continue
        if (fab, mod) in ambitos or not ps and "Select Next Program" not in todo:
            info.append("%s: %s" % (mod, "duplicate" if ps else "offers no parameters to Reason"))
            continue
        ambitos.add((fab, mod))
        man = f[:-4] + ".pages.txt"
        mal, tit, pre = [], None, None
        if os.path.exists(man):
            pags, mal, tit, pre = a_mano(man, ps, todo)
        else:
            pags = reparte(ps) or [("PRESETS", [], "")]
        nom = titulo(tit or mod, nombres)
        nombres.add(nom)
        mapa += ["Scope\t%s\t%s" % (fab, mod), "Define Group\tPagina\t" + "\t".join("P%d" % (i + 1) for i in range(len(pags)))]
        mapa += ["Map\tF%d\t\tPagina=P%d" % (i + 1, i + 1) for i in range(len(pags))]
        if "Patch Name" in todo:
            mapa.append("Map\tPatch\t\tPatch Name")
        if pre:
            mapa.append("Map\tPRESET\t\t%s" % pre)
        elif "Select Next Program" in todo:                  # DATA y rueda recorren los presets del propio plugin
            mapa += ["Map\tPATCH+\t\tSelect Next Program", "Map\tPATCH-\t\tSelect Previous Program", "Map\tR PATCH\t\tSelect Program Delta"]
        lua.append('PANTALLAS["%s"] = {' % nom)
        for i, (tab, pag, graf) in enumerate(pags):
            mapa.append('Map\tDispositivo\t\t"%s;%d"\t\t\tP%d' % (nom, i + 1, i + 1))
            orden = [4, 5, 6, 7, 0, 1, 2, 3] if len(pag) <= 8 else [4, 5, 6, 7, 12, 13, 14, 15, 0, 1, 2, 3, 8, 9, 10, 11]
            q, vistos = [None] * 16, set()
            for k, p in enumerate(pag):
                if p and p[1] not in vistos:               # Reason no admite repetidos en una pagina
                    vistos.add(p[1])
                    q[orden[k]] = p
            sitio[(nom, i + 1)] = q
            for k, p in enumerate(q):
                if p:
                    mapa.append("Map\tQ-Link %d\t\t%s\t\t\tP%d" % (k + 1, p[1], i + 1))
            gs = ",".join('{"%s",%s}' % (z[0], ",".join(str(orden[int(n) - 1] + 1) if n != "0" else "0" for n in z[1:].split(","))) for z in graf.split())
            rev = ",".join("[%d]=true" % (k + 1) for k, p in enumerate(q) if p and p[1] in al_reves.get(nom, []))
            an = "".join(anillo(p[0], p[1], rangos) if p else "0" for p in q)
            lua.append('  { "%s", {%s}, {%s}, {%s}, a="%s" },' % (tab, ",".join('"%s"' % (llano(p[0]).replace('"', "").replace("\\", "") if p else "") for p in q), gs, rev, an))
        lua.append("}")
        mapa.append("")
        usados = len({p[1] for _, g, _ in pags for p in g if p})
        info.append("%s: %d pages, %d of %d parameters%s" % (nom, len(pags), usados, len(ps), "; not found: " + ", ".join(mal) if mal else ""))
    for m in ("MPC Renaissance Turbo.remotemap", "MPC Renaissance.remotemap"):
        sustituye(os.path.join(base_m, m), INI_M, FIN_M, "".join(x + "\r\n" for x in mapa), "\r\n")
    sustituye(codec, INI_L, FIN_L, "".join(x + "\n" for x in lua), "\n")
    return info or ["There are no VST exports in the folder."]


if __name__ == "__main__":
    import sys
    print("\n".join(importa(sys.argv[1], sys.argv[2])))
