# -*- coding: utf-8 -*-
"""
HP Studio MPC - panel de escritorio
Elige si la MPC Renaissance trabaja con Reason (Turbo) o con el software de Akai.
"""
import glob
import json
import os
import shutil
import subprocess
import sys
import threading
import time

ORIGEN = os.path.dirname(os.path.abspath(__file__))
DATOS = os.environ.get("APPDATA") or os.path.expanduser("~")
DESTINO = os.path.join(DATOS, "HP Studio", "Turbo")
MENU = os.path.join(DATOS, "Microsoft", "Windows", "Start Menu", "Programs")
ARRANQUE = os.path.join(MENU, "Startup", "HP Studio Turbo.bat")
ARCHIVOS = ["hp_studio_turbo.py", "hp_studio_mpc.pyw", "hp_studio_vst.py", "hp_studio_lector.py", "hp_studio.ico"]
REMOTE = os.path.join(DATOS, "Propellerhead Software", "Remote")
SIN_VENTANA = 0x08000000 if sys.platform == "win32" else 0


def ruta(n):
    return os.path.join(DESTINO, n)


def pythonw():
    """El Python preparado por el instalador, aunque el panel se abra con otro."""
    try:
        with open(ruta("python.txt"), encoding="utf-8") as f:
            p = f.read().strip()
        if os.path.exists(p):
            return p
    except OSError:
        pass
    p = os.path.join(os.path.dirname(sys.executable), "pythonw.exe")
    return p if os.path.exists(p) else sys.executable


def lee_estado():
    """Fase de Turbo, o 'parado' si no ha dado senales en los ultimos segundos."""
    try:
        with open(ruta("estado.json")) as f:
            d = json.load(f)
        return d["fase"] if time.time() - d["t"] < 9 else "parado"
    except (OSError, ValueError, KeyError):
        return "parado"


def modo(nuevo=None):
    if nuevo:
        with open(ruta("modo.txt"), "w") as f:
            f.write(nuevo)
        return nuevo
    try:
        with open(ruta("modo.txt")) as f:
            return f.read().strip()
    except OSError:
        return "reason"


def lanza_turbo():
    if os.path.exists(ruta("parar.txt")):
        os.remove(ruta("parar.txt"))
    subprocess.Popen([pythonw(), ruta("hp_studio_turbo.py"), "--fondo"], cwd=DESTINO, creationflags=SIN_VENTANA)


def para_turbo(como="parar"):
    with open(ruta("parar.txt"), "w") as f:
        f.write(como)


def arranque(si):
    if si:
        os.makedirs(os.path.dirname(ARRANQUE), exist_ok=True)
        with open(ARRANQUE, "w") as f:
            f.write('@echo off\nstart "" "%s" "%%APPDATA%%\\HP Studio\\Turbo\\hp_studio_turbo.py" --fondo --inicio\n' % pythonw())
    elif os.path.exists(ARRANQUE):
        os.remove(ARRANQUE)


def busca_acceso(vale):
    """Primer acceso directo del menu Inicio cuyo nombre cumple la condicion."""
    for base in (os.path.join(os.environ.get("PROGRAMDATA", ""), "Microsoft", "Windows", "Start Menu", "Programs"), MENU):
        for r in sorted(glob.glob(os.path.join(base, "**", "*.lnk"), recursive=True)):
            if vale(os.path.basename(r)[:-4].lower()):
                return r
    return None


def acceso_reason():
    return busca_acceso(lambda n: n == "reason" or (n.startswith("reason ") and n[7:].split(" ")[0].isdigit()))


def acceso_akai():
    return busca_acceso(lambda n: (n == "mpc" or n.startswith("mpc software") or n.startswith("mpc renaissance")
                                   or n in ("mpc 2", "mpc beats", "akai pro mpc")) and "uninstall" not in n)


def loopmidi():
    for v in ("ProgramFiles(x86)", "ProgramFiles"):
        p = os.path.join(os.environ.get(v, ""), "Tobias Erichsen", "loopMIDI", "loopMIDI.exe")
        if os.path.exists(p):
            return p
    return None


def procesos():
    try:
        t = subprocess.run(["tasklist", "/fo", "csv", "/nh"], capture_output=True, text=True, errors="replace",
                           creationflags=SIN_VENTANA, timeout=10).stdout.lower()
    except (OSError, subprocess.SubprocessError):
        return []
    return [l.split('","')[0].strip('"') for l in t.splitlines() if l.startswith('"')]


# ---------------------------------------------------------------- instalacion
def instala():
    os.makedirs(DESTINO, exist_ok=True)
    if lee_estado() != "parado":
        print("Parando Turbo...")
        para_turbo()
        time.sleep(5)
    else:
        para_turbo()
        time.sleep(4)
    if os.path.normcase(ORIGEN) != os.path.normcase(DESTINO):
        for n in ARCHIVOS:
            shutil.copy2(os.path.join(ORIGEN, n), DESTINO)
        for f in glob.glob(os.path.join(glob.escape(os.path.dirname(ORIGEN)), "VST", "*.txt")):
            os.makedirs(ruta("VST"), exist_ok=True)
            shutil.copy2(f, ruta("VST"))
    print("Pantallas de VST:")
    for x in importa_vst([]):
        print("  " + x)
    if not os.path.exists(ruta("modo.txt")):
        modo("reason")
    arranque(True)
    propio = os.path.join(os.path.dirname(sys.executable), "pythonw.exe")
    with open(ruta("python.txt"), "w", encoding="utf-8") as f:
        f.write(propio if os.path.exists(propio) else sys.executable)
    iconos()
    if modo() == "reason":
        lanza_turbo()
    subprocess.Popen([pythonw(), ruta("hp_studio_mpc.pyw")], cwd=DESTINO, creationflags=SIN_VENTANA)


def importa_vst(archivos):
    """Guarda las exportaciones de Reason y rehace las pantallas de todos los VST."""
    sys.path.insert(0, ORIGEN)
    import hp_studio_vst
    os.makedirs(ruta("VST"), exist_ok=True)
    for f in archivos:
        if os.path.normcase(os.path.dirname(os.path.abspath(f))) != os.path.normcase(ruta("VST")):
            shutil.copy2(f, ruta("VST"))
    try:
        return hp_studio_vst.importa(ruta("VST"), REMOTE)
    except (OSError, ValueError) as x:
        return ["No se ha podido: %s" % x]


def escritorios():
    """Carpeta real del escritorio (puede estar en OneDrive) segun Windows, y las habituales por si acaso."""
    r = []
    try:
        import winreg
        with winreg.OpenKey(winreg.HKEY_CURRENT_USER, r"Software\Microsoft\Windows\CurrentVersion\Explorer\User Shell Folders") as k:
            r.append(os.path.expandvars(winreg.QueryValueEx(k, "Desktop")[0]))
    except (ImportError, OSError):
        pass
    casa = os.path.expanduser("~")
    for b in (os.environ.get("OneDrive", ""), os.path.join(casa, "OneDrive"), casa):
        r += [os.path.join(b, "Escritorio"), os.path.join(b, "Desktop")] if b else []
    return next((p for p in r if os.path.isdir(p)), None)


def crea_icono(carpeta):
    """Acceso directo normal; si Windows no deja, uno sencillo. Devuelve si ha quedado hecho."""
    lnk, url = os.path.join(carpeta, "HP Studio MPC.lnk"), os.path.join(carpeta, "HP Studio MPC.url")
    if os.path.exists(lnk):
        try:
            os.remove(lnk)
        except OSError:
            pass
    e = dict(os.environ, HP_PY=pythonw(), HP_APP='"%s"' % ruta("hp_studio_mpc.pyw"), HP_DIR=DESTINO, HP_ICO=ruta("hp_studio.ico"), HP_LNK=lnk)
    orden = ("$ErrorActionPreference='Stop';$w=New-Object -ComObject WScript.Shell;$s=$w.CreateShortcut($env:HP_LNK);"
             "$s.TargetPath=$env:HP_PY;$s.Arguments=$env:HP_APP;$s.WorkingDirectory=$env:HP_DIR;"
             "$s.IconLocation=$env:HP_ICO;$s.Save()")
    try:
        r = subprocess.run(["powershell", "-NoProfile", "-Command", orden], env=e, capture_output=True, text=True, errors="replace", timeout=40)
        error = r.stderr.strip()
    except (OSError, subprocess.SubprocessError) as x:
        error = repr(x)
    if os.path.exists(lnk):
        if os.path.exists(url):
            os.remove(url)
        return True
    if error:
        print("  Aviso de Windows: " + error.splitlines()[0][:150])
    try:
        with open(url, "w") as f:
            f.write("[InternetShortcut]\nURL=file:///%s\nIconFile=%s\nIconIndex=0\n"
                    % (ruta("hp_studio_mpc.pyw").replace("\\", "/").replace(" ", "%20"), ruta("hp_studio.ico")))
        return True
    except OSError as x:
        print("  Aviso de Windows: %s" % x)
        return False


def iconos():
    e = escritorios()
    print("Escritorio: %s" % e)
    hecho = bool(e) and crea_icono(e)
    print("Icono en el escritorio: %s" % ("SI" if hecho else "NO"))
    print("Icono en el menu Inicio: %s" % ("SI" if crea_icono(MENU) else "NO"))
    paquete = os.path.dirname(ORIGEN)
    if os.path.normcase(ORIGEN) != os.path.normcase(DESTINO):
        print("Icono en %s: %s" % (paquete, "SI" if crea_icono(paquete) else "NO"))
    if not hecho:
        print("Windows no deja escribir en el escritorio. Arrastra el icono desde la carpeta del paquete.")


# ---------------------------------------------------------------- panel
FONDO, PANEL, TEXTO, GRIS = "#1d1d20", "#2a2a2e", "#f4f4f5", "#a1a1aa"
AZUL, CLARO, NARANJA, VERDE, ROJO = "#1c30be", "#d7e4ff", "#f59e0b", "#4ade80", "#f87171"
FASES = {
    "sin_mpc": ("MPC NO CONECTADA", "Enciende la MPC y comprueba el cable USB."),
    "sin_cable": ("FALTA LOOPMIDI", "Abre loopMIDI. Debe haber un puerto llamado HP STUDIO."),
    "ocupado": ("MPC OCUPADA", "Otro programa usa la MPC. Cierra el software de Akai y espera unos segundos."),
    "error": ("REINTENTANDO", "Ha habido un error; Turbo lo vuelve a intentar solo."),
    "esperando": ("ESPERANDO A REASON", "Todo listo: ya puedes abrir Reason."),
    "conectado": ("REASON CONECTADO", "La MPC y Reason están trabajando juntos."),
}


def pantalla_pc():
    """Ventana con lo mismo que se ve en la MPC."""
    import struct
    import tkinter as tk
    sys.path.insert(0, ORIGEN)
    import hp_studio_turbo as T
    v = tk.Tk()
    v.title("Pantalla MPC - HP Studio")
    v.configure(bg="#111113")
    try:
        v.iconbitmap(os.path.join(ORIGEN, "hp_studio.ico"))
    except tk.TclError:
        pass
    v.attributes("-topmost", True)
    lcd = tk.Label(v, bg=AZUL, bd=0)
    lcd.pack(expand=True, padx=10, pady=(10, 4))
    pie = tk.Label(v, text="Siempre visible: sí (clic para cambiar)   ·   Arrastra una esquina para cambiar el tamaño",
                   bg="#111113", fg=GRIS, font=("Segoe UI", 9))
    pie.pack(pady=(0, 6))
    s = {"mem": None, "n": None, "z": 0, "arriba": True, "bits": None}
    v.geometry("1100x336")
    v.minsize(380, 140)

    def cambia(_):
        s["arriba"] = not s["arriba"]
        v.attributes("-topmost", s["arriba"])
        pie.configure(text=pie["text"].replace("sí (", "no (") if not s["arriba"] else pie["text"].replace("no (", "sí ("))
    pie.bind("<Button-1>", cambia)

    def ciclo():
        try:
            if s["mem"] is None:
                s["mem"] = T.memoria()
            n = struct.unpack("<I", bytes(s["mem"].buf[:4]))[0]
            z = max(1, min((v.winfo_width() - 20) // 360, (v.winfo_height() - 40) // 96)) if v.winfo_width() > 50 else 3
            if (n, z) != (s["n"], s["z"]):
                s["n"], s["z"] = n, z
                d = bytes(s["mem"].buf[4:4 + 45 * 96])
                a, b = bytes.fromhex(AZUL[1:]), bytes.fromhex(CLARO[1:])
                tabla = [b"".join(b if x >> k & 1 else a for k in range(7, -1, -1)) for x in range(256)] if s["bits"] is None else s["bits"]
                s["bits"] = tabla
                img = tk.PhotoImage(data=b"P6 360 96 255 " + b"".join(tabla[x] for x in d), format="ppm")
                s["i"] = img.zoom(z, z) if z > 1 else img
                lcd.configure(image=s["i"])
        except (OSError, ValueError):
            s["mem"] = None
        v.after(33, ciclo)

    ciclo()
    v.mainloop()


def panel():
    import tkinter as tk
    sys.path.insert(0, ORIGEN)
    import hp_studio_turbo as T

    if sys.platform == "win32":
        import ctypes
        try:
            ctypes.windll.shell32.SetCurrentProcessExplicitAppUserModelID("HPStudio.MPC")
            ctypes.windll.shcore.SetProcessDpiAwareness(1)
        except (OSError, AttributeError):
            pass
    os.makedirs(DESTINO, exist_ok=True)
    v = tk.Tk()
    v.title("HP Studio MPC")
    v.configure(bg=FONDO)
    v.resizable(False, False)
    try:
        v.iconbitmap(os.path.join(ORIGEN, "hp_studio.ico"))
    except tk.TclError:
        pass
    fuente = "Segoe UI"
    vivo = {"reason": False, "akai": False, "cerrar": False, "pidiendo": 0, "loop": 0}

    lcd = tk.Label(v, bg=AZUL, bd=0)
    lcd.pack(padx=20, pady=(20, 14))
    dibujado = {}

    def pantalla(linea, paso):
        if dibujado.get("k") == (linea, paso):
            return
        dibujado["k"] = (linea, paso)
        f = T.portada(linea, paso).f
        a, b = bytes.fromhex(AZUL[1:]), bytes.fromhex(CLARO[1:])
        img = tk.PhotoImage(data=b"P6 360 96 255 " + b"".join(b if p else a for r in f for p in r), format="ppm")
        dibujado["i"] = img.zoom(2, 2)
        lcd.configure(image=dibujado["i"])

    aviso = tk.Label(v, bg=FONDO, fg=TEXTO, font=(fuente, 11), wraplength=700, justify="center", height=2)
    aviso.pack(padx=20)

    fila = tk.Frame(v, bg=FONDO)
    fila.pack(padx=20, pady=(8, 6), fill="x")
    fila.columnconfigure((0, 1), weight=1, uniform="m")

    def boton(padre, texto, orden, tam=11, **k):
        b = tk.Button(padre, text=texto, command=orden, font=(fuente, tam, "bold"), relief="flat", bd=0, cursor="hand2",
                      bg=PANEL, fg=TEXTO, activebackground="#3f3f46", activeforeground=TEXTO, disabledforeground="#71717a", **k)
        return b

    def abre(que):
        try:
            os.startfile(que)
        except (OSError, AttributeError):
            pass

    def a_reason():
        modo("reason")
        vivo["pidiendo"] = time.time()
        if lee_estado() in ("parado", "sin_cable") and loopmidi() and "loopmidi.exe" not in vivo.get("lista", []):
            abre(loopmidi())
        if lee_estado() == "parado":
            lanza_turbo()
        elif os.path.exists(ruta("parar.txt")):            # se estaba parando: relanzar cuando acabe
            v.after(2500, lambda: modo() == "reason" and lanza_turbo())
        refresca()

    def a_akai():
        modo("akai")
        para_turbo()
        refresca()

    b_reason = boton(fila, "REASON", a_reason, 15, pady=12)
    b_akai = boton(fila, "SOFTWARE DE AKAI", a_akai, 15, pady=12)
    b_reason.grid(row=0, column=0, sticky="ew", padx=(0, 6))
    b_akai.grid(row=0, column=1, sticky="ew", padx=(6, 0))
    r_lnk, a_lnk = acceso_reason(), acceso_akai()
    o_reason = boton(fila, "Abrir Reason", lambda: (a_reason(), abre(r_lnk)), 10, pady=6)
    o_akai = boton(fila, "Abrir software MPC", lambda: (a_akai(), v.after(2500, lambda: abre(a_lnk))), 10, pady=6)
    if r_lnk:
        o_reason.grid(row=1, column=0, sticky="ew", padx=(0, 6), pady=(8, 0))
    if a_lnk:
        o_akai.grid(row=1, column=1, sticky="ew", padx=(6, 0), pady=(8, 0))

    def ver():
        with open(ruta("ver.txt"), "w") as f:
            f.write("ver")

    def vst():
        from tkinter import filedialog, messagebox
        f = filedialog.askopenfilenames(parent=v, title="Elige los archivos exportados desde Reason",
                                        filetypes=[("Remote Info de Reason", "*.txt")])
        if f:
            messagebox.showinfo("Pantallas de VST", "\n".join(importa_vst(f)) + "\n\nCierra Reason y vuelve a abrirlo para usarlas.", parent=v)

    o_ver = boton(fila, "Ver la pantalla de la MPC en el PC", ver, 10, pady=6)
    o_ver.grid(row=2, column=0, sticky="ew", padx=(0, 6), pady=(8, 0))
    o_vst = boton(fila, "Añadir VST de Reason", vst, 10, pady=6)
    o_vst.grid(row=2, column=1, sticky="ew", padx=(6, 0), pady=(8, 0))

    def salir():
        if vivo["reason"] and modo() == "reason":
            from tkinter import messagebox
            if not messagebox.askyesno("HP Studio MPC", "Reason está abierto y se quedará sin la pantalla de la MPC.\n\n¿Salir igualmente?", parent=v):
                return
        vivo["saliendo"] = time.time()
        if lee_estado() != "parado":
            para_turbo("salir")
        refresca()

        def acaba():
            if lee_estado() == "parado" or time.time() - vivo["saliendo"] > 8:
                v.destroy()
            else:
                v.after(200, acaba)
        v.after(300, acaba)

    o_salir = boton(fila, "Salir y dejar la MPC como viene de fábrica", salir, 10, pady=6)
    o_salir.grid(row=3, column=0, columnspan=2, sticky="ew", pady=(8, 0))

    pie = tk.Frame(v, bg=FONDO)
    pie.pack(padx=20, pady=(8, 16), fill="x")
    auto = tk.BooleanVar(value=os.path.exists(ARRANQUE))
    tk.Checkbutton(pie, text="Arrancar con Windows", variable=auto, command=lambda: arranque(auto.get()), font=(fuente, 10),
                   bg=FONDO, fg=TEXTO, selectcolor=PANEL, activebackground=FONDO, activeforeground=TEXTO).pack(side="left")
    tk.Label(pie, text="La X solo cierra esta ventana; la MPC sigue lista.", font=(fuente, 10), bg=FONDO, fg=GRIS).pack(side="right")

    def vigila():                                          # en otro hilo para no frenar la ventana
        while not vivo["cerrar"]:
            l = procesos()
            vivo["lista"] = l
            vivo["reason"] = any(T.es_reason(p) for p in l)
            vivo["akai"] = any(T.es_akai(p) for p in l)
            time.sleep(3)

    def refresca():
        m, fase = modo(), lee_estado()
        for b, si in ((b_reason, m == "reason"), (b_akai, m != "reason")):
            b.configure(bg=NARANJA if si else PANEL, fg="#1c1917" if si else TEXTO, activebackground="#fbbf24" if si else "#3f3f46",
                        activeforeground="#1c1917" if si else TEXTO)
        color = TEXTO
        if m == "reason":
            if fase == "parado":
                if time.time() - vivo["pidiendo"] < 10:
                    linea, t = "INICIANDO", "Preparando la MPC..."
                else:
                    linea, t, color = "TURBO PARADO", "Pulsa REASON para activarlo.", NARANJA
            else:
                linea, t = FASES.get(fase, ("INICIANDO", ""))
                color = VERDE if fase in ("esperando", "conectado") else ROJO
                if fase == "esperando" and vivo["reason"]:
                    t, color = ("Reason está abierto, pero no envía datos. Revisa la superficie MPC Renaissance Turbo en sus preferencias.", NARANJA)
                if fase in ("esperando", "conectado") and vivo["akai"]:
                    t, color = "El software de Akai también está abierto. Ciérralo para que no se peleen por la MPC.", NARANJA
        else:
            linea, t = "MODO SOFTWARE DE AKAI", "La MPC está libre: ya puedes abrir el software MPC."
            color = VERDE
            if fase != "parado":
                t, color = "Liberando la MPC...", TEXTO
            elif vivo["reason"]:
                t, color = "Cierra Reason: también está usando la MPC.", NARANJA
        if vivo.get("saliendo"):
            linea, t, color = "HASTA PRONTO", "Cerrando y dejando la MPC como viene de fábrica...", TEXTO
        aviso.configure(text=t, fg=color)
        o_ver.configure(state="normal" if fase in ("esperando", "conectado") else "disabled")
        anim = int(time.time() / 0.5) if linea in ("INICIANDO", "ESPERANDO A REASON") else None
        pantalla(linea, anim)

    def ciclo():
        refresca()
        v.after(500, ciclo)

    threading.Thread(target=vigila, daemon=True).start()
    if modo() == "reason" and lee_estado() == "parado":    # abrir el icono ya lo deja listo
        a_reason()
    ciclo()
    v.mainloop()
    vivo["cerrar"] = True


if __name__ == "__main__":
    if "--instalar" in sys.argv:
        instala()
    elif "--pantalla" in sys.argv:
        pantalla_pc()
    else:
        panel()
