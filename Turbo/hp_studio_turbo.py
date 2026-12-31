# -*- coding: utf-8 -*-
"""
HP Studio Turbo - pantalla rapida para MPC Renaissance y Reason
Recibe los datos de Reason por un cable MIDI virtual, dibuja la pantalla y la envia a la MPC.
Los pads y mandos van directos de la MPC a Reason: no pasan por aqui.
"""
import base64
import json
import math
import os
import re
import struct
import subprocess
import sys
import threading
import time
import unicodedata

ANCHO, ALTO = 360, 96
MODELO = 0x7F
CARPETA = os.path.dirname(os.path.abspath(__file__))
PARAR = os.path.join(CARPETA, "parar.txt")
REMOTE = os.path.join(os.environ.get("APPDATA", ""), "Propellerhead Software", "Remote")
ESTADO = os.path.join(CARPETA, "estado.json")
MODO = os.path.join(CARPETA, "modo.txt")
VER = os.path.join(CARPETA, "ver.txt")
CONOCE = os.path.join(CARPETA, "reason_visto.txt")
LUCES = [2, 3, 5, 6, 8, 11] + list(range(16, 32)) + [35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 50, 51, 52, 53, 67, 73, 80, 82, 112, 113]
REGISTRO = os.path.join(CARPETA, "registro.txt")

# ---------------------------------------------------------------- fuentes
_F3 = """A 25755|B 65656|C 34443|D 65556|E 74647|F 74644|G 34553|H 55755|I 72227|J 11152|K 55655|L 44447|M 57755|N 65555
O 25552|P 65644|Q 25563|R 65655|S 34216|T 72222|U 55557|V 55552|W 55775|X 55255|Y 55222|Z 71247|0 75557|1 26227|2 71747
3 71717|4 55711|5 74717|6 74757|7 71122|8 75757|9 75717|- 00700|+ 02720|. 00002|/ 11244|: 02020|% 51245|# 57575"""
F3 = {}
for _t in _F3.replace("\n", "|").split("|"):
    _c, _r = _t.split(" ")
    F3[_c] = [int(d) for d in _r]
F3[' '] = [0] * 5

_F5 = """A 0E11111F111111|B 1E11111E11111E|C 0E11101010110E|D 1E11111111111E|E 1F10101E10101F|F 1F10101E101010
G 0E11101711110F|H 1111111F111111|I 0E04040404040E|J 0702020202120C|K 11121418141211|L 1010101010101F|M 111B1515111111
N 11111915131111|O 0E11111111110E|P 1E11111E101010|Q 0E11111115120D|R 1E11111E141211|S 0F10100E01011E|T 1F040404040404
U 1111111111110E|V 11111111110A04|W 11111115151B11|X 11110A040A1111|Y 11110A04040404|Z 1F01020408101F|0 0E11131519110E
1 040C040404040E|2 0E11010204081F|3 1F02040201110E|4 02060A121F0202|5 1F101E0101110E|6 0608101E11110E|7 1F010204080808|& 0C12140815120D|' 04040800000000|( 02040808080402|) 08040202020408|, 00000000040408|! 04040404040004
8 0E11110E11110E|9 0E11110F01020C|- 0000001F000000|. 00000000000C0C|/ 00010204081000|: 000C0C000C0C00|+ 0004041F040400|# 0A0A1F0A1F0A0A"""
F5 = {}
for _t in _F5.replace("\n", "|").split("|"):
    _c, _r = _t.split(" ")
    F5[_c] = [int(_r[i:i + 2], 16) for i in range(0, 14, 2)]
F5[' '] = [0] * 7


# ---------------------------------------------------------------- lienzo
class Lienzo:
    def __init__(self):
        self.f = [bytearray(ANCHO) for _ in range(ALTO)]

    def p(self, x, y, v=1):
        x, y = int(x), int(y)
        if 0 <= x < ANCHO and 0 <= y < ALTO:
            self.f[y][x] = v

    def linea(self, x0, y0, x1, y1, v=1):
        x0, y0, x1, y1 = round(x0), round(y0), round(x1), round(y1)
        n = max(abs(x1 - x0), abs(y1 - y0), 1)
        for i in range(n + 1):
            self.p(round(x0 + (x1 - x0) * i / n), round(y0 + (y1 - y0) * i / n), v)

    def caja(self, x, y, w, h, v=1):
        self.linea(x, y, x + w - 1, y, v); self.linea(x, y + h - 1, x + w - 1, y + h - 1, v)
        self.linea(x, y, x, y + h - 1, v); self.linea(x + w - 1, y, x + w - 1, y + h - 1, v)

    def lleno(self, x, y, w, h, v=1):
        for j in range(int(y), int(y + h)):
            for i in range(int(x), int(x + w)):
                self.p(i, j, v)

    def _texto(self, fuente, ancho, x, y, s, v):
        for c in s.upper():
            for j, fila in enumerate(fuente.get(c, fuente[' '])):
                for i in range(ancho):
                    if fila >> (ancho - 1 - i) & 1:
                        self.p(x + i, y + j, v)
            x += ancho + 1

    def t3(self, x, y, s, v=1): self._texto(F3, 3, int(x), int(y), s, v)
    def t5(self, x, y, s, v=1): self._texto(F5, 5, int(x), int(y), s, v)
    def c3(self, cx, y, s, v=1): self.t3(cx - (len(s) * 4 - 1) // 2, y, s, v)
    def c5(self, cx, y, s, v=1): self.t5(cx - (len(s) * 6 - 1) // 2, y, s, v)

    def mando(self, cx, cy, valor, nombre, texto, r=9):
        self.c3(cx, cy - r - 7, nombre)
        for g in range(-135, 136, 5):                     # arco exterior
            a = math.radians(g - 90)
            self.p(round(cx + r * math.cos(a)), round(cy + r * math.sin(a)))
            if g <= -135 + 270 * valor / 127:             # recorrido
                self.p(round(cx + (r - 1) * math.cos(a)), round(cy + (r - 1) * math.sin(a)))
        a = math.radians(-135 + 270 * valor / 127 - 90)
        self.linea(cx, cy, cx + (r - 3) * math.cos(a), cy + (r - 3) * math.sin(a))
        self.c3(cx, cy + r, texto)


# ---------------------------------------------------------------- protocolo
def msg_fila(modelo, y, fila):
    """SysEx 04 completo (con F0/F7) para una fila de 360 pixeles."""
    datos = [(3 if fila[i] else 0) << 4 | (3 if fila[i + 1] else 0) << 2 | (3 if fila[i + 2] else 0)
             for i in range(0, ANCHO, 3)]
    carga = [ANCHO >> 7, ANCHO & 0x7F, 0, 0, 0, y] + datos
    return [0xF0, 0x47, 0x7F, modelo, 0x04, len(carga) >> 7, len(carga) & 0x7F] + carga + [0xF7]


class Pantalla:
    def __init__(self, enviar, modelo):
        self.enviar, self.modelo, self.anterior = enviar, modelo, [None] * ALTO
        self.entre = None                                  # se llama entre filas: las luces no esperan a la pantalla

    def dibuja(self, l):
        n = 0
        espejo(l)
        for y in range(ALTO):                              # solo las filas que cambian
            if self.anterior[y] != l.f[y]:
                self.enviar(msg_fila(self.modelo, y, l.f[y]))
                self.anterior[y] = bytearray(l.f[y])
                n += 1
                if self.entre and n % 6 == 0:
                    self.entre()
        return n



# ---------------------------------------------------------------- pantallas
def entero(s):
    try:
        return int(float(s))
    except ValueError:
        return 0


def trozos(s, n):
    return (s.split("\t") + [""] * n)[:n]


def dibuja(m):
    """m: fichas recibidas (numero -> texto)."""
    l = Lienzo()
    titulo, medio, pista = trozos(m.get(1, ""), 3)
    w = len(titulo) * 6 + 5
    l.lleno(0, 0, w, 11)
    l.t5(3, 2, titulo, 0)
    l.t5(w + 5, 2, medio[:max(0, (ANCHO - 90 - w) // 6)])
    l.t3(ANCHO - 1 - len(pista) * 4, 3, pista)
    l.linea(0, 11, ANCHO - 1, 11)
    p = m.get(2, "1\tN").split("\t")
    pagina, graf, pest = entero(p[0]), (p[1] if len(p) > 1 else ""), p[2:]
    q = {}
    for i in range(16):
        if m.get(3 + i):
            v, n, t = trozos(m[3 + i], 3)
            q[i] = (max(0, min(127, entero(v))), n, t)
    extra = m.get(19, "")
    tipo = graf[:1]

    def mandos(x0, col, n):
        for i in range(n):
            if i in q:
                # como los Q-Links reales: Q1-Q4 abajo; Q9-Q16 a la derecha
                l.mando(x0 + 22 + (i % 4 + i // 8 * 4) * 45, 65 - i // 4 % 2 * 36, *q[i])

    if tipo == "N":
        if q:
            mandos(0, 8, 16)
        else:
            c, b, t, e = trozos(extra, 4)
            l.c5(180, 28, pista)
            l.c5(180, 44, "COMPAS %s.%s   TEMPO %s" % (c, b, t))
            l.c5(180, 60, e)
    elif tipo == "M":
        e = trozos(extra, 16)
        for i in range(8):
            x = i * 45
            if i in q:
                v, n, t = q[i]
                l.c3(x + 22, 14, e[i * 2 + 1] or "CH %d" % (i + 1))
                l.linea(x + 15, 22, x + 15, 76)
                y = int(74 - v / 127 * 50 + 0.5)
                l.lleno(x + 9, y - 2, 13, 5)
                l.linea(x + 11, y, x + 19, y, 0)
                l.linea(x + 28, 76, x + 35, 76)
                for k in range(entero(e[i * 2])):
                    l.lleno(x + 28, 72 - k * 6, 8, 3)
                l.c3(x + 22, 79, t)
            if i:
                l.linea(x, 14, x, 83)
    elif tipo == "K":
        for i in range(16):
            x, y, s = 1 + i % 4 * 43, 68 - i // 4 * 18, entero(extra) == i + 1
            (l.lleno if s else l.caja)(x, y, 41, 16)
            l.c3(x + 20, y + 6, "DRUM %d" % (i + 1), 0 if s else 1)
        mandos(178, 4, 8)
    elif tipo == "P":                                      # aparatos MIDI: lo que toca cada pad
        e = trozos(extra, 19)
        for i in range(16):
            x, y, s = 1 + i % 4 * 43, 68 - i // 4 * 18, entero(e[2]) == i + 1
            if e[3 + i]:
                (l.lleno if s else l.caja)(x, y, 41, 16)
                if e[0] == "RD":
                    l.c3(x + 20, y + 6, e[3 + i], 0 if s else 1)
                else:
                    l.c5(x + 20, y + 5, e[3 + i], 0 if s else 1)
        if e[0] in ("RD", "TD"):
            l.c5(268, 30, "TOQUE FUERTE: ACENTO")
        if e[0] in ("MC", "OC"):
            l.c5(268, 30, "PULSA F6 PARA BATERIA")
        if e[0] in ("MB", "OB"):
            l.c5(268, 30, "BATERIA MC-909" if e[0] == "MB" else "BATERIA OP-1")
            l.c5(268, 46, "PULSA F6 PARA NOTAS")
        if e[0] == "TD":
            l.c5(268, 46, "NOTAS LIGADAS: SLIDE")
        l.c5(268, 66, "BANCO " + e[1])
    elif tipo:
        mandos(0, 4, 8)
        for g, z in enumerate(graf.split()):
            z = z.split(",")
            v = [q[entero(k) - 1][0] / 127 if entero(k) - 1 in q else 0 for k in z[1:]] + [0] * 4
            x0 = 184 + 90 * g
            l.caja(x0, 15, 84, 68)
            l.t3(x0 + 4, 18, "FILTER" if z[0] == "F" else "ENV")
            if z[0] == "F":
                corte, ant = x0 + 6 + v[0] * 66, None
                for x in range(x0 + 3, x0 + 81):
                    d = (x - corte) / 9
                    y = 48 - v[1] * 20 * math.exp(-d * d) + max(0, d) ** 1.4 * 8
                    y = min(81, max(25, y))
                    if ant is not None:
                        l.linea(x - 1, ant, x, y)
                    ant = y
            else:
                a, d, s, r = v[:4]
                xa = x0 + 5 + a * 18
                xd, ys = xa + 2 + d * 18, 80 - 53 * s
                pts = [(x0 + 4, 80), (xa, 27), (xd, ys), (x0 + 59, ys), (x0 + 60 + r * 20, 80)]
                for (ax, ay), (bx, by) in zip(pts, pts[1:]):
                    l.linea(ax, ay, bx, by)
                for x, y in pts[1:4]:
                    l.lleno(int(x + .5) - 1, int(y + .5) - 1, 3, 3)
    else:
        mandos(0, 8, 16)
    figura = entero(trozos(m.get(20, ""), 2)[1])
    if figura:                                             # repitiendo: velocidades en lugar de paginas
        pest = ["1/4", "1/8", "1/8T", "1/16", "1/16T", "1/32"] if figura < 7 else ["1/32T", "1/64"]
        pagina = figura if figura < 7 else figura - 6
    for i, n in enumerate(pest[:6]):
        s = i + 1 == pagina
        (l.lleno if s else l.caja)(i * 60 + 1, 86, 58, 10)
        l.c5(i * 60 + 30, 87, n, 0 if s else 1)
    return l


# cubo HP STUDIO, 96 x 92 puntos, un bit por punto
CUBO = base64.b64decode(
    "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAADwAAAAAAAAAAAAAAf+AAAAAAAAAAAAAD//wAAAAAAAAAAAAfH4+AAAAAAAAAAAD4H4HwAAA"
    "AAAAAAAf8H4P+AAAAAAAAAD5+AAfjwAAAAAAAAeB+AAfweAAAAAAAH+B+AAfwP4AAAAAA+fgAD4AA+fAAAAAHw/gAH8AB/D4AAAA+A/gAH8AB/"
    "AfAAAH3wfgIH8CB/D74AA+P4AB+AAPgAH8fAHwP4AB/AAfwAH8D4PgP4AB/AAfwAH8B8P8AAPB/AgfweAAH8P/AAfgAD4AA/AAf8MfwAfwAH8A"
    "B/AD/MMH+AfwAH8AB/AP4MGB/gfgcH8DA/A/gIGAP4AA/AAPwAD+AYGAD/AB/AAPwAP4AYGAA/wB/AAPwB/gAYGAAH+A/AAPwH+AAYGBAB/gAD"
    "8AAf4AAYGB4Af4AD8AB/AAAYGB+AD/AD+AP8AAAYGB/gA/wD+A/wA/AQDB/4AP8AAD/AD/gwDB/8AB/gAP8AP/gwDB/8AAf4A/wA//wwDB/8AA"
    "H/H+AD//wwDB/8AAB//4Af//wwDB/8AYAP/gB///wwDB/8AeAD+AH///ggDA/8AfgB8Af/7/ggBA/8Af8B8B//j/BgBg/+Af/B8H//D/BgBg/+"
    "Af/B8H/8D/BgBg/+Af/B8H/wD+BgBg/+Af/B8H/wD8BgBg//gf/B8H/wH8BgBg//4f/B8H/wf4BABg//+f/B8H/x/wBABg/////B8H/3/gDAAg"
    "f////B4H///ADAAwf////B4H//+ADAAwf////B4H//8ADAAwf////B4H//wADAAwf////B4H//AADAAwf////B4H/8AACAAwf+P//B4H/wAACA"
    "Awf+D//B4P/gAAGAAQf/A//B4P/gAAGAAQf/Af/B4P/gAAGAAYP/AP/B4P/gAAGAAYD/AP/B4P/gAAGAAYA/AP/B4P/gAAEAAZgPAP/B4P/gAB"
    "kAAZ4DAP/B4P/gAHkAAY+BAP/B4P/gAfMAAYfgAP/B4P/gA+MAAMHwAP/B4P/gD4MAAHB8AP/B4P/gPg4AABg/AP/B4P/AfDgAAA4PwP/B4P+B"
    "8GAAAAOD4D/B4P4H4cAAAADg+A/B4PgPgwAAAABwfgPB4PA+DgAAAAAcH4DB4MB8OAAAAAAHB+AB4AHwcAAAAAADgfAB4AfBwAAAAAAA4PwB4A"
    "+DAAAAAAAAOD8B4D4OAAAAAAAAHA/B4PwYAAAAAAAABwPh4fBwAAAAAAAAAcH558HAAAAAAAAAAOB554OAAAAAAAAAADgZ5g4AAAAAAAAAAA4J"
    "4BgAAAAAAAAAAAeB4HAAAAAAAAAAAAHB4cAAAAAAAAAAAABx44AAAAAAAAAAAAAd7gAAAAAAAAAAAAAP/AAAAAAAAAAAAAAD8AAAAAAAAAAAAA"
    "AAwAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA")


def portada(linea, paso=None):
    """Logo de HP STUDIO, con una linea de texto y un punto que avanza si se da el paso."""
    l = Lienzo()
    for y in range(92):
        for x in range(96):
            if CUBO[y * 12 + x // 8] >> (7 - x % 8) & 1:
                l.p(x + 8, y + 2)
    e, x = 4, 126
    for c in "HP STUDIO":
        for j, fila in enumerate(F5[c]):
            for i in range(5):
                if fila >> (4 - i) & 1:
                    l.lleno(x + i * e, 16 + j * e, e, e)
        x += 6 * e
    l.c5(232, 55, linea)
    if paso is None:
        l.linea(162, 75, 301, 75)
    else:
        for k in range(9):
            (l.lleno if k == paso % 9 else l.caja)(182 + k * 12, 72, 6, 6)
    return l


# ---------------------------------------------------------------- copia para el PC
_mem = None


def memoria(crear=False):
    """Zona compartida con la ventana del PC: contador y 96 filas de 360 bits."""
    from multiprocessing import shared_memory
    try:
        return shared_memory.SharedMemory("HPStudioPantalla", create=crear, size=4 + 45 * ALTO if crear else 0)
    except FileExistsError:
        return shared_memory.SharedMemory("HPStudioPantalla")


def espejo(l):
    if _mem is not None:
        b = b"".join(int(bytes(48 + v for v in f), 2).to_bytes(45, "big") for f in l.f)
        _mem.buf[4:4 + 45 * ALTO] = b
        _mem.buf[:4] = struct.pack("<I", (struct.unpack("<I", bytes(_mem.buf[:4]))[0] + 1) & 0xFFFFFFFF)


class Ventana:
    """Abre y cierra la ventana que muestra la pantalla de la MPC en el PC."""
    def __init__(self):
        self.p = None

    def abierta(self):
        return self.p is not None and self.p.poll() is None

    def cambia(self):
        if self.abierta():
            self.cierra()
        else:
            self.p = subprocess.Popen([sys.executable, os.path.join(CARPETA, "hp_studio_mpc.pyw"), "--pantalla"], cwd=CARPETA)

    def cierra(self):
        if self.abierta():
            self.p.terminate()
        self.p = None


ventana = Ventana()


def programas():
    """Nombres de los programas abiertos en Windows, o None si no se puede saber."""
    if sys.platform != "win32":
        return None
    import ctypes
    from ctypes import wintypes as w

    class Entrada(ctypes.Structure):
        _fields_ = [("dwSize", w.DWORD), ("cntUsage", w.DWORD), ("th32ProcessID", w.DWORD),
                    ("th32DefaultHeapID", ctypes.c_size_t), ("th32ModuleID", w.DWORD), ("cntThreads", w.DWORD),
                    ("th32ParentProcessID", w.DWORD), ("pcPriClassBase", w.LONG), ("dwFlags", w.DWORD),
                    ("szExeFile", w.WCHAR * 260)]
    k = ctypes.WinDLL("kernel32")
    k.CreateToolhelp32Snapshot.restype = w.HANDLE
    k.CreateToolhelp32Snapshot.argtypes = [w.DWORD, w.DWORD]
    k.Process32FirstW.argtypes = k.Process32NextW.argtypes = [w.HANDLE, ctypes.POINTER(Entrada)]
    k.CloseHandle.argtypes = [w.HANDLE]
    h = k.CreateToolhelp32Snapshot(2, 0)
    if not h or h == ctypes.c_void_p(-1).value:
        return None
    try:
        e, r = Entrada(), []
        e.dwSize = ctypes.sizeof(Entrada)
        hay = k.Process32FirstW(h, ctypes.byref(e))
        while hay:
            r.append(e.szExeFile.lower())
            hay = k.Process32NextW(h, ctypes.byref(e))
        return r or None
    finally:
        k.CloseHandle(h)


def es_reason(n):
    return n.startswith("reason") and n.endswith(".exe") and "companion" not in n


def es_akai(n):
    return n.startswith("mpc") and n.endswith(".exe") and not n.startswith(("mpc-hc", "mpc-be", "mpc_hc"))


class Oyente:
    """Con Reason cerrado, atiende los botones de la MPC. La entrada MPC Public solo admite
    un programa, asi que se suelta en cuanto se abre Reason o el software de Akai."""
    def __init__(self, rtmidi):
        self.rtmidi, self.p, self.espera = rtmidi, None, 0

    def cierra(self):
        if self.p:
            self.p.close_port()
            self.p = None

    def revisa(self, con_reason):
        l = programas()
        if con_reason:
            self.cierra()
            if l and any(es_reason(n) for n in l) and not os.path.exists(CONOCE):
                open(CONOCE, "w").close()                  # se confirma que sabemos reconocer a Reason
            return
        if not l or any(es_reason(n) or es_akai(n) for n in l) or not os.path.exists(CONOCE):
            self.cierra()
            self.espera = time.time() + 1.5
        elif not self.p and time.time() > self.espera:
            p = self.rtmidi.MidiIn()
            i, _ = busca(p, ["mpc public"])
            try:
                if i is not None:
                    p.open_port(i)
                    self.p = p
            except Exception:
                self.espera = time.time() + 5

    def browser(self):
        """True si se ha pulsado BROWSER."""
        si = False
        while self.p:
            m = self.p.get_message()
            if not m:
                break
            si = si or (m[0][0] == 0x90 and m[0][1] == 50 and m[0][2] > 0)
        return si


class Compas:
    """Sigue el MIDI Clock que Reason manda por el cable (24 avisos por negra).
    Cada aviso baila unos ms y los del arranque llegan pronto: se usa la media de los ultimos."""
    def __init__(self, reloj):
        self.reloj, self.n, self.corre, self.v, self.van = reloj, 0, False, [], 0

    def recibe(self, b):
        if b[0] == 0xF8:
            if self.corre:
                self.v.append((self.n, time.perf_counter()))
                self.n += 1
                self.van += 1
                if self.van == 12:                         # los primeros avisos tras arrancar ya no cuentan
                    self.v = self.v[6:]
                self.v = self.v[-24:]
                if self.van < 4 or self.van % 3 == 0:      # (momento medio, posicion media en 1/48 de negra)
                    self.reloj.pulso = (sum(t for _, t in self.v) / len(self.v), (self.v[0][0] + self.v[-1][0]) % 48)
        elif b[0] == 0xFA:                                 # desde el principio
            self.n, self.corre, self.v, self.van = 0, True, [], 0
        elif b[0] == 0xF2 and len(b) > 2:                  # posicion, en semicorcheas
            self.n, self.v, self.van = (b[1] + b[2] * 128) * 6, [], 0
        elif b[0] == 0xFB:
            self.corre, self.v, self.van = True, [], 0
        elif b[0] == 0xFC:
            self.corre, self.reloj.pulso, self.reloj.para = False, None, True
        self.reloj.vivo = self.corre


class Reloj(threading.Thread):
    """Mientras NOTE REPEAT esta activo, avisa a Reason cada 4 ms por el cable virtual."""
    def __init__(self, sal):
        super().__init__(daemon=True)
        self.sal, self.activo, self.fin, self.preset, self.pagina = sal, False, False, None, None
        self.bateria, self.luces, self.rep = None, None, None
        self.pulso, self.para, self.vivo = None, False, False
        self.start()

    def tic(self):
        """La hora en ms (14 bits), en un mensaje normal: el reloj que Reason da a los codecs se atrasa."""
        ms = int(time.perf_counter() * 1000) & 0x3FFF
        self.sal.send_message([0xEF, ms & 0x7F, ms >> 7])

    def run(self):
        while not self.fin:
            if self.para or self.pulso is not None:        # MIDI Clock: a que hora se paso por que punto de la negra
                t, self.pulso = self.pulso, None
                para, self.para = self.para, False
                try:
                    if para:
                        self.sal.send_message([0xF0, 0x7D, 0x48, 0x59, 0xF7])
                    if t is not None:
                        self.tic()
                        ms = int(t[0] * 1000) & 0x3FFF
                        self.sal.send_message([0xEE, ms & 0x7F, ms >> 7])
                        self.sal.send_message([0xBF, 0x58, t[1]])
                except Exception:
                    pass
            if self.pagina is not None:                    # pagina del aparato MIDI de esta pista
                n, self.pagina = self.pagina, None
                try:
                    self.sal.send_message([0xF0, 0x7D, 0x48, 0x54, n, 0xF7])
                except Exception:
                    pass
            if self.bateria is not None:                   # pads de esta pista como los de la MC-909
                n, self.bateria = self.bateria, None
                try:
                    self.sal.send_message([0xF0, 0x7D, 0x48, 0x55, n[0], n[1], 0xF7])
                except Exception:
                    pass
            if self.rep is not None:                       # adelanto guardado de NOTE REPEAT
                n, self.rep = self.rep, None
                try:
                    self.sal.send_message([0xF0, 0x7D, 0x48, 0x57, n, 0xF7])
                except Exception:
                    pass
            if self.luces is not None:                     # estilo de luces guardado
                n, self.luces = self.luces, None
                try:
                    self.sal.send_message([0xF0, 0x7D, 0x48, 0x56, n, 0xF7])
                except Exception:
                    pass
            if self.preset is not None:                    # preset elegido con el raton en un VST
                n, self.preset = self.preset, None
                try:
                    self.sal.send_message([0xF0, 0x7D, 0x48, 0x53, n, 0xF7])
                except Exception:
                    pass
            if self.activo:
                try:
                    self.tic()
                except Exception:
                    time.sleep(0.5)
                time.sleep(0.004)
            else:
                time.sleep(0.004 if self.vivo else 0.02)


# ---------------------------------------------------------------- puente
class Nombres:
    """Pone nombre a los presets de los VST que solo dan el numero, leyendo sus carpetas de bancos."""
    def __init__(self):
        self.rutas, self.pasos, self.cache = {}, None, {}
        self.lector, self.pedido, self.desde = None, None, 0
        self.archivo = os.path.join(CARPETA, "VST", "bancos.json")
        try:
            with open(self.archivo, encoding="utf-8") as f:
                self.elegido = json.load(f)                # pista -> banco
        except (OSError, ValueError):
            self.elegido = {}
        try:
            for a in os.listdir(os.path.join(CARPETA, "VST")):
                if a.endswith(".paginas.txt"):
                    with open(os.path.join(CARPETA, "VST", a), encoding="utf-8-sig", errors="replace") as f:
                        d = dict(x.strip().split(":", 1) for x in f if x.startswith(("TITULO:", "BANCOS:")))
                    if len(d) == 2:
                        self.rutas[d["TITULO"].strip().upper()] = os.path.expandvars(d["BANCOS"].strip())
        except OSError:
            pass

    def bancos(self, ruta):
        t, r = self.cache.get(ruta, (0, None))
        if r is None or time.time() - t > 10:
            r = sorted((b for b in os.listdir(ruta) if "--" not in b and os.path.isdir(os.path.join(ruta, b))), key=str.lower)
            self.cache[ruta] = (time.time(), r)
        return r

    def presets(self, carpeta):
        """numero -> nombre, a partir de "#022 BIT 99 Funk EP #ep.opxpreset"."""
        t, d = self.cache.get(carpeta, (0, None))
        if d is None or time.time() - t > 10:
            d = {}
            for a in os.listdir(carpeta):
                m = re.match(r"#(\d+)\s+(.*?)\s*(#\w*)?\.\w+$", a)
                if m:
                    d[int(m.group(1))] = unicodedata.normalize("NFD", m.group(2)).encode("ascii", "ignore").decode()
            self.cache[carpeta] = (time.time(), d)
        return d

    def aplica(self, fichas):
        try:
            return self._aplica(fichas)
        except OSError:
            return fichas                                  # sin acceso a la carpeta: se queda el numero

    def _guarda(self, pista, banco):
        if self.elegido.get(pista) != banco:
            self.elegido[pista] = banco
            with open(self.archivo, "w", encoding="utf-8") as f:
                json.dump(self.elegido, f, ensure_ascii=False, indent=1)

    def todos(self, ruta):
        return [(b, n, t) for b in self.bancos(ruta) for n, t in sorted(self.presets(os.path.join(ruta, b)).items())]

    def lee(self):
        """Arranca el lector de la ventana del VST, que averigua el banco solo."""
        if self.rutas and os.name == "nt":
            try:
                sys.path.insert(0, CARPETA)
                import hp_studio_lector
                self.lector = hp_studio_lector.Lector()
                self.lector.start()
            except Exception as x:
                print("Lector de presets no disponible: %s" % x)

    def sincroniza(self, fichas, ahora):
        """Dice al lector que mirar. Devuelve el numero de preset que hay que comunicar a Reason, o None."""
        if not self.lector:
            return None
        titulo, _, pista = trozos(fichas.get(1, ""), 3)
        ruta = self.rutas.get(titulo.upper())
        if not ruta or not pista:
            self.lector.objetivo = None
            return None
        n = entero(trozos(fichas.get(23, ""), 2)[1])
        if (pista, n) != self.pedido:
            self.pedido, self.desde = (pista, n), ahora
            self.lector.prisa = ahora + 5
        self.lector.objetivo = (pista, self.elegido.get(pista), lambda: self.todos(ruta), n)
        r = self.lector.leido
        if r and r[0] == pista:
            try:
                self._guarda(pista, r[1])
            except OSError:
                pass
            if r[2] != n and ahora - self.desde > 3.5 and self.lector.mirado > self.desde + 2:
                self.desde = ahora
                return r[2]
        return None

    def _aplica(self, fichas):
        titulo, medio, pista = trozos(fichas.get(1, ""), 3)
        ruta = self.rutas.get(titulo.upper())
        n = entero(trozos(fichas.get(23, "0"), 2)[0])
        d, self.pasos = (0 if self.pasos is None else n - self.pasos), n
        m = re.match(r"PRESET (\d+)$", medio)
        if not ruta or not (d or m or medio == "BANCO"):
            return fichas
        lista = self.bancos(ruta)
        if not lista:
            return fichas
        banco = self.elegido.get(pista)
        k = lista.index(banco) if banco in lista else 0
        if d:
            k = max(0, min(len(lista) - 1, k + d))
            self._guarda(pista, lista[k])
        if medio == "BANCO":
            medio = "BANCO: " + lista[k].replace("_", " ")
        elif m:
            r = self.lector and self.lector.leido
            if r and r[0] == pista and r[2] == int(m.group(1)):
                nombre_p = r[3]
            else:
                nombre_p = self.presets(os.path.join(ruta, lista[k])).get(int(m.group(1)))
            if nombre_p:
                medio = m.group(1) + " " + nombre_p.replace("_", " ")
        return {**fichas, 1: "\t".join((titulo, medio, pista))}


class Aparatos:
    """Pistas MIDI Out: abre la pagina del aparato segun el nombre de la pista, o la ultima que se eligio en ella."""
    NOMBRES = ((r"S ?[56]000|AKAI", 2), (r"909", 3), (r"\bOP ?-? ?1\b", 4), (r"\b[RT]D ?-? ?[39]\b", 6))

    def __init__(self):
        self.archivo = os.path.join(CARPETA, "VST", "aparatos.json")
        self.pista, self.meta, self.pagina, self.hasta = None, None, 0, 0
        try:
            with open(self.archivo, encoding="utf-8") as f:
                self.elegida = json.load(f)                # pista -> pagina
        except (OSError, ValueError):
            self.elegida = {}
        self.arch_bat, self.bat, self.pedida = os.path.join(CARPETA, "VST", "bateria.json"), {}, 0
        try:
            with open(self.arch_bat, encoding="utf-8") as f:
                self.bat = json.load(f)                    # pista -> pads como los de la MC-909
        except (OSError, ValueError):
            pass
        self.arch_luz, self.luz = os.path.join(CARPETA, "VST", "luces.txt"), 0
        try:
            with open(self.arch_luz) as f:
                self.luz = max(0, min(4, int(f.read())))   # estilo de luces de los pads
        except (OSError, ValueError):
            pass

        self.arch_rep, self.rep, self.pedida_rep = os.path.join(CARPETA, "VST", "repeat.txt"), None, 0
        try:
            with open(self.arch_rep) as f:
                self.rep = max(-100, min(300, int(f.read())))   # ms de adelanto de NOTE REPEAT
        except (OSError, ValueError):
            pass

    def repeticion(self, fichas, ahora):
        """Adelanto de NOTE REPEAT que hay que mandar a la MPC, o None. Si el usuario lo cambia, lo guarda."""
        t = trozos(fichas.get(24, ""), 5)
        if not t[0]:
            return None
        try:
            n = int(t[4])
        except ValueError:
            if self.rep is not None and ahora - self.pedida_rep > 0.5:
                self.pedida_rep = ahora
                return (self.rep + 100) // 5
            return None
        if n != self.rep:
            self.rep = n
            try:
                with open(self.arch_rep, "w") as f:
                    f.write(str(n))
            except OSError:
                pass
        return None

    def luces(self, fichas, ahora):
        """Estilo de luces que hay que mandar a la MPC, o None. Si el usuario lo cambia, lo guarda."""
        if 24 not in fichas:
            return None
        n = entero(trozos(fichas[24], 4)[3])
        if n and n != self.luz:
            self.luz = n
            try:
                with open(self.arch_luz, "w") as f:
                    f.write(str(n))
            except OSError:
                pass
        elif not n and self.luz and ahora - self.pedida > 0.5:
            self.pedida = ahora
            return self.luz
        return None

    def bateria(self, fichas, ahora):
        """Devuelve lo que hay que mandar a la MPC para esta pista, o None. Si el usuario lo cambia, lo guarda."""
        _, pista, si = trozos(fichas.get(24, ""), 3)
        if not pista:
            return None
        if si == "":
            if pista in self.bat and ahora - self.pedida > 0.5:
                self.pedida = ahora
                return int(self.bat[pista]), sum(pista.encode("ascii", "ignore")) % 128
        elif self.bat.get(pista) != (si == "1"):
            self.bat[pista] = si == "1"
            try:
                os.makedirs(os.path.dirname(self.arch_bat), exist_ok=True)
                with open(self.arch_bat, "w", encoding="utf-8") as f:
                    json.dump(self.bat, f, ensure_ascii=False, indent=1)
            except OSError:
                pass
        return None

    def mira(self, fichas, ahora):
        """Devuelve la pagina que hay que abrir, o None. Si el usuario abre otra, la recuerda."""
        titulo, _, pista = trozos(fichas.get(1, ""), 3)
        pagina = entero(trozos(fichas.get(2, ""), 1)[0])
        if titulo != "MIDI OUT" or not pista or not pagina:
            self.pista = None
            return None
        if pista != self.pista:
            self.pista, self.pagina, self.hasta = pista, pagina, ahora + 1.5
            self.meta = self.elegida.get(pista)
            for patron, n in self.NOMBRES:
                if not self.meta and re.search(patron, pista.upper()):
                    self.meta = n
            return self.meta if self.meta and self.meta != pagina else None
        if ahora < self.hasta:                             # aun se esta abriendo la suya
            self.pagina = pagina
            if self.meta in (None, pagina):
                self.hasta = 0
        elif pagina != self.pagina:
            self.pagina = pagina
            self.elegida[pista] = pagina
            try:
                os.makedirs(os.path.dirname(self.archivo), exist_ok=True)
                with open(self.archivo, "w", encoding="utf-8") as f:
                    json.dump(self.elegida, f, ensure_ascii=False, indent=1)
            except OSError:
                pass
        return None


class Puente:
    def __init__(self, enviar):
        self.enviar, self.fichas, self.pant = enviar, {}, Pantalla(enviar, MODELO)
        self.toca, self.recibido, self.adios, self.pide = False, 0, False, None
        self.nombres = Nombres()
        self.aparatos, self.compas = Aparatos(), None

    def recibe(self, b):
        if b[0] in (0xF8, 0xFA, 0xFB, 0xFC, 0xF2):
            if self.compas:
                self.compas.recibe(b)
        elif b[:4] == [0xF0, 0x7D, 0x48, 0x50] and b[-1] == 0xF7:
            if b[4] == 0:
                self.toca = True
            elif b[4] == 126:                              # Reason se cierra
                self.adios = True
                return
            else:
                t = bytes(b[5:-1]).decode("ascii")
                self.fichas[b[4]] = t
            self.recibido += 1
        elif b[:4] == [0xF0, 0x7D, 0x48, 0x52]:            # luces: tipo, numero, color
            for k in range(4, len(b) - 3, 3):
                self.enviar([(0xB0, 0xB9, 0xB1)[b[k] % 3], b[k + 1], b[k + 2]])

    def dibuja(self):
        # tras arrancar espera a tener las fichas basicas
        toca, self.toca = self.toca, False                 # lo que llegue mientras dibuja, para la proxima
        if toca and 1 in self.fichas and 2 in self.fichas:
            self.pant.dibuja(dibuja(self.nombres.aplica(self.fichas)))


def busca(clase, claves):
    for i, n in enumerate(clase.get_ports()):
        if any(k in n.lower() for k in claves):
            return i, n
    return None, None


def nombre(n):
    """Nombre del puerto sin el numero que anade Windows al final."""
    p = n.rsplit(" ", 1)
    return p[0] if len(p) == 2 and p[1].isdigit() else n


def busca_cable(rtmidi):
    """Prueba los cables virtuales: lo que se envia debe volver igual.
    Solo escribe en puertos con nombre de cable virtual, nunca en los de aparatos."""
    marca = [0xF0, 0x7D, 0x48, 0x50, 0x7F, 0x2A, 0xF7]
    salidas = rtmidi.MidiOut().get_ports()
    candidatos = []
    for clave in ("hp studio", "loop", "internal"):
        for i, n in enumerate(rtmidi.MidiIn().get_ports()):
            if clave in n.lower() and (i, n) not in candidatos:
                candidatos.append((i, n))
    for i, n in candidatos:
        o = next((k for k, x in enumerate(salidas) if nombre(x) == nombre(n)), None)
        if o is None:
            print("  %s: no tiene salida, no sirve" % n)
            continue
        e, s = rtmidi.MidiIn(), rtmidi.MidiOut()
        vuelve, ocupado = False, False
        try:
            e.open_port(i)
            e.ignore_types(sysex=False, timing=True, active_sense=True)
            try:
                s.open_port(o)
                s.send_message(marca)
                fin = time.time() + 0.8
                while time.time() < fin and not vuelve:
                    m = e.get_message()
                    vuelve = bool(m) and m[0] == marca
                    time.sleep(0.002)
            except Exception:
                ocupado = True                             # Reason ya lo tiene abierto como salida
        except Exception:
            print("  %s: ocupado por otro programa" % n)
            continue
        finally:
            e.close_port()
            s.close_port()
        if vuelve or ocupado:
            print("  %s: %s" % (n, "SIRVE" if vuelve else "ya lo usa otro programa, lo intento"))
            return i, n
        print("  %s: no devuelve los datos, no sirve" % n)
    return None, None


def estado(fase):
    """Lo lee el panel de escritorio."""
    try:
        with open(ESTADO + ".tmp", "w") as f:
            json.dump({"t": time.time(), "fase": fase}, f)
        os.replace(ESTADO + ".tmp", ESTADO)
    except OSError:
        pass                                               # el panel lo estaba leyendo: ira en el siguiente


PADS = [37, 36, 42, 82, 40, 38, 46, 44, 48, 47, 45, 43, 49, 55, 51, 53]


def guarda_invertidos(aviso):
    if not aviso:
        return
    try:
        sys.path.insert(0, CARPETA)
        import hp_studio_vst
        hp_studio_vst.invierte(os.path.join(CARPETA, "VST"), REMOTE, aviso)
        print("Q-Links invertidos guardados: " + aviso.replace("\t", " / "))
    except Exception as x:
        print("No se han podido guardar los invertidos: %s" % x)


def principal(rtmidi):
    print("HP STUDIO TURBO - MPC Renaissance + Reason\n")
    ent, sal = rtmidi.MidiIn(), rtmidi.MidiOut()
    o, no = busca(sal, ["mpc public"])
    if o is None:
        print("No encuentro la MPC. Comprueba que este encendida y conectada.")
        estado("sin_mpc")
        return 1
    print("Buscando un cable MIDI virtual:")
    i, ni = busca_cable(rtmidi)
    if i is None:
        print("Ningun cable virtual sirve. Abre loopMIDI y crea un puerto con el boton +.")
        print("Entradas MIDI de este PC:")
        for n in rtmidi.MidiIn().get_ports():
            print("   " + n)
        estado("sin_cable")
        return 1
    try:
        sal.open_port(o)
    except Exception:
        print("La salida MPC Public esta ocupada.")
        print("En Reason, la superficie debe tener como SALIDA el cable virtual, no MPC Public.")
        print("Cierra tambien el software MPC de Akai si esta abierto.")
        estado("ocupado")
        return 1
    ent.open_port(i)
    ent.ignore_types(sysex=False, timing=False, active_sense=True)
    tic = rtmidi.MidiOut()
    tic.open_port(next(k for k, x in enumerate(tic.get_ports()) if nombre(x) == nombre(ni)))
    reloj = Reloj(tic)
    print("\nEN REASON, superficie MPC Renaissance Turbo:")
    print("   Entrada: MPC Public\n   Reloj y salida: %s" % nombre(ni))
    print("\nListo. Ctrl+C para salir.")
    # el software de Akai deja la MPC en su modo privado: se devuelve al normal (no se graba)
    sal.send_message([0xF0, 0x47, 0x7F, MODELO, 0x62, 0x00, 0x01, 0x02, 0xF7])
    time.sleep(0.3)
    p = Puente(sal.send_message)
    p.compas = Compas(reloj)
    p.pant.dibuja(portada("INICIANDO", 0))
    for k, n in enumerate(PADS):                           # barrido de pads y carga
        sal.send_message([0xB9, n, 36])
        if k:
            sal.send_message([0xB9, PADS[k - 1], 0])
        if k % 2:
            p.pant.dibuja(portada("INICIANDO", k // 2 + 1))
        time.sleep(0.05)
    sal.send_message([0xB9, PADS[-1], 0])

    def atiende():
        m, n = ent.get_message(), 0
        while m and n < 20:
            p.recibe(m[0])
            m, n = ent.get_message(), n + 1

    p.pant.entre = atiende
    con_reason, ultimo, hasta, luz = False, 0, 0, None
    recupera, ajena, freno = [], None, 0
    inv, guarda = "", 0
    p.adios = False
    p.nombres.lee()
    oyente = Oyente(rtmidi)
    revisa, late, anima, paso = 0, 0, 0, 0

    def apaga():
        for n in PADS:
            sal.send_message([0xB9, n, 0])
        for n in LUCES:
            sal.send_message([0xB0, n, 0])
        for n in range(16, 32):                            # anillos de los Q-Links apagados
            sal.send_message([0xB1, n, 0])

    try:
        while True:
            ahora = time.time()
            if ahora - late > 0.5:
                late = ahora
                estado("conectado" if con_reason else "esperando")
                oyente.revisa(con_reason)
                if os.path.exists(VER):                    # boton del panel
                    os.remove(VER)
                    ventana.cambia()
                if ventana.abierta() != luz or not con_reason:
                    luz = ventana.abierta()
                    sal.send_message([0xB0, 50, 1 if luz else 0])
                if os.path.exists(PARAR):
                    apaga()
                    with open(PARAR) as f:
                        salir = f.read().strip() == "salir"
                    if salir:                              # como recien encendida: modo normal y logo de fabrica
                        p.pant.dibuja(Lienzo())
                        sal.send_message([0xF0, 0x47, 0x7F, MODELO, 0x62, 0x00, 0x01, 0x02, 0xF7])
                        time.sleep(0.2)
                    else:
                        p.pant.dibuja(portada("LISTA PARA EL SOFTWARE DE AKAI"))
                    return 2
            if ahora - revisa > 3:
                revisa = ahora
                if not con_reason and "--fondo" in sys.argv and version_nueva():
                    apaga()
                    return 3
                if nombre(no) not in [nombre(x) for x in rtmidi.MidiOut().get_ports()]:
                    print("La MPC se ha desconectado.")
                    estado("sin_mpc")
                    return 1
            m = ent.get_message()
            n = 0
            while m and n < 200:
                p.recibe(m[0])
                n += 1
                m = ent.get_message()
            if p.recibido:
                p.recibido, ultimo = 0, ahora
                if not con_reason:
                    con_reason, hasta = True, ahora + 1.2
                    recupera, ajena = [ahora + 10, ahora + 30], None   # al cargar la cancion, un VST de Akai puede quedarse la MPC
                    oyente.cierra()
                    p.pant.dibuja(portada("REASON CONECTADO"))
                    print("Recibiendo datos de Reason.")
            if con_reason:
                if ahora >= hasta:
                    p.dibuja()
                pide = p.fichas.get(21)
                if pide is not None and pide != p.pide:    # boton BROWSER de la MPC
                    if p.pide is not None:
                        ventana.cambia()
                    p.pide = pide
                reloj.activo = p.fichas.get(20, "")[:1] == "R"
                b = p.aparatos.bateria(p.fichas, ahora)
                if b:
                    reloj.bateria = b
                b = p.aparatos.luces(p.fichas, ahora)
                if b:
                    reloj.luces = b
                b = p.aparatos.repeticion(p.fichas, ahora)
                if b is not None:
                    reloj.rep = b
                a = trozos(p.fichas[24], 1)[0] if 24 in p.fichas else None
                if a is not None and a != ajena:
                    if ajena is not None and a != "0" and ahora > freno:
                        recupera.insert(0, ahora)
                        print("El software de Akai tenia la MPC: recuperada.")
                    ajena = a
                if recupera and ahora >= recupera[0]:      # modo normal, sin el software de Akai (no se graba)
                    recupera.pop(0)
                    freno = ahora + 3
                    sal.send_message([0xF0, 0x47, 0x7F, MODELO, 0x62, 0x00, 0x01, 0x02, 0xF7])
                    time.sleep(0.25)
                    p.pant = Pantalla(sal.send_message, MODELO)
                    p.pant.entre = atiende
                    p.toca = True
                pagina = p.aparatos.mira(p.fichas, ahora)
                if pagina:
                    reloj.pagina = pagina
                aviso = p.nombres.sincroniza(p.fichas, ahora)
                if aviso:                                  # preset elegido con el raton en el VST
                    reloj.preset = min(127, aviso - 1)
                if p.fichas.get(22, "") != inv:            # SHIFT + Q-LINK TRIGGER: guardar los invertidos
                    inv, guarda = p.fichas[22], ahora + 1
                if guarda and ahora > guarda:
                    guarda = 0
                    guarda_invertidos(inv)
                if p.adios or ahora - ultimo > 5:          # Reason se ha cerrado
                    con_reason, p.adios, p.pide, reloj.activo = False, False, None, False
                    q, q2 = ent.get_message(), 0
                    while q and q2 < 500:                  # restos que quedaran en el cable
                        q, q2 = ent.get_message(), q2 + 1
                    p.fichas, p.toca = {}, False
                    if guarda:
                        guarda_invertidos(inv)
                    inv, guarda, p.nombres.pasos = "", 0, None
                    p.aparatos.pista = None                # al volver, Reason abre la primera pagina: no es una eleccion
                    apaga()
                    print("Reason ha dejado de responder o se ha cerrado.")
            elif ahora - anima > 0.4:
                anima, paso = ahora, paso + 1
                p.pant.dibuja(portada("ESPERANDO A REASON", paso))
            if oyente.browser():
                ventana.cambia()
                late = 0                                   # actualiza ya la luz del boton
            if not n:
                time.sleep(0.002)
    except KeyboardInterrupt:
        apaga()
        p.pant.dibuja(portada("HASTA PRONTO"))
        return 2
    finally:
        if p.nombres.lector:
            p.nombres.lector.fin = True
        oyente.cierra()
        reloj.fin = True
        reloj.join(1)
        for x in (tic, ent, sal):
            x.close_port()


_mio = os.path.getmtime(os.path.abspath(__file__))


def version_nueva():
    """El archivo de este programa ha cambiado y esta completo: hay que arrancar el nuevo."""
    yo = os.path.abspath(__file__)
    try:
        t = os.path.getmtime(yo)
        if t == _mio or time.time() - t < 3:
            return False
        with open(yo, encoding="utf-8") as f:
            compile(f.read(), yo, "exec")
        return True
    except (OSError, ValueError, SyntaxError):
        return False


def relevo():
    """Arranca la version nueva, que espera a que esta termine."""
    print("Version nueva: me reinicio.")
    subprocess.Popen([sys.executable, os.path.abspath(__file__), "--fondo", "--relevo"], cwd=CARPETA,
                     creationflags=0x08000000 if sys.platform == "win32" else 0)


def unico():
    """Impide que haya dos Turbo a la vez."""
    if sys.platform != "win32":
        return object()
    import ctypes
    k = ctypes.WinDLL("kernel32", use_last_error=True)
    k.CreateMutexW.restype, k.CloseHandle.argtypes = ctypes.c_void_p, [ctypes.c_void_p]
    h = k.CreateMutexW(None, False, "HPStudioTurboMPC")
    if h and ctypes.get_last_error() == 183:
        k.CloseHandle(h)                                   # si no, seguiria existiendo por nuestra culpa
        return None
    return h or None


def en_fondo(rtmidi):
    """Sin ventana: espera a la MPC y al cable virtual, y se reconecta solo."""
    if os.path.exists(PARAR):
        os.remove(PARAR)
    global _mem
    try:
        _mem = memoria(True)
    except OSError:
        _mem = None                                        # sin copia en el PC, pero lo demas funciona
    sys.setswitchinterval(0.001)
    sys.stdout = sys.stderr = open(REGISTRO, "w+", encoding="utf-8", buffering=1)
    repetido = ""
    while True:
        antes = sys.stdout.tell()
        if sys.stdout.tell() > 200000:
            sys.stdout.seek(0)
            sys.stdout.truncate()
            antes = 0
        try:
            fin = principal(rtmidi)
            if fin == 2:
                break
            if fin == 3 or version_nueva():
                ventana.cierra()
                relevo()
                return 0
        except Exception as x:
            print("Error: %r" % x)
            estado("error")
        sys.stdout.seek(antes)                             # si dice lo mismo que la vez anterior, no se repite
        dicho = sys.stdout.read()
        if dicho == repetido:
            sys.stdout.seek(antes)
            sys.stdout.truncate()
        repetido = dicho
        for _ in range(6):
            if os.path.exists(PARAR):
                break
            time.sleep(0.5)
        if os.path.exists(PARAR):
            break
    ventana.cierra()
    estado("parado")
    return 0


if __name__ == "__main__":
    if "--inicio" in sys.argv and os.path.exists(MODO):
        with open(MODO) as f:
            if f.read().strip() == "akai":
                sys.exit(0)                                # se dejo en modo Akai: no molestar
    mutex = unico()
    for _ in range(40 if "--relevo" in sys.argv else 0):   # espera a que termine la version anterior
        if mutex is not None:
            break
        time.sleep(0.25)
        mutex = unico()
    if mutex is None:
        print("Turbo ya esta funcionando.")
        sys.exit(0)
    import rtmidi
    sys.exit(en_fondo(rtmidi) if "--fondo" in sys.argv else principal(rtmidi))
