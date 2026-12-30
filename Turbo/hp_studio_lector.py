# -*- coding: utf-8 -*-
"""
HP Studio Lector - lee en la ventana de un VST el nombre y el numero del preset
Reason no los comunica. Se copia solo la imagen de esa ventana y se compara con los nombres
de los presets que hay en el disco; no se guarda ni se envia ninguna imagen.
"""
import re
import threading
import time
from operator import mul

CIFRAS, ANCHO, ALTO = 18, 96, 10                                       # rejilla en la que se comparan los textos
CLARO = bytes(0 if v < 24 else 1 for v in range(256))
HUECO = re.compile(rb"\0{40,}")


def huella(filas, col=ANCHO):
    """filas: lista de bytes (un gris por punto) -> (proporcion, vector normalizado, ancho) del texto, o None."""
    tope = max(map(max, filas))
    if tope < 90:
        return None
    limpia = bytes(0 if v < tope * 0.4 else v for v in range(256))     # sin los bordes borrosos
    filas = [f.translate(limpia) for f in filas]
    con = [y for y, f in enumerate(filas) if f.strip(b"\0")]
    if not con:
        return None
    filas = filas[con[0]:con[-1] + 1]
    x0 = min(len(f) - len(f.lstrip(b"\0")) for f in filas if f.strip(b"\0"))
    x1 = max(len(f.rstrip(b"\0")) for f in filas)
    w, h = x1 - x0, len(filas)
    if h < 5 or w < 2:
        return None
    acum = [[0] * col for _ in range(ALTO)]
    cortes = [x0 + w * i / col for i in range(col + 1)]
    for y, f in enumerate(filas):
        a, b = y * ALTO / h, (y + 1) * ALTO / h
        cel = []
        for i in range(col):
            p, q = cortes[i], cortes[i + 1]
            ip, iq = int(p), min(int(q), len(f) - 1)
            if ip == iq:
                cel.append(f[ip] * (q - p))
            else:
                cel.append(f[ip] * (ip + 1 - p) + sum(f[ip + 1:iq]) + f[iq] * (q - iq))
        k = int(a)
        while k < b and k < ALTO:
            t = min(b, k + 1) - max(a, k)
            if t > 0:
                fila = acum[k]
                for i in range(col):
                    fila[i] += cel[i] * t
            k += 1
    v = [x for f in acum for x in f]
    m = sum(v) / len(v)
    v = [x - m for x in v]
    n = sum(map(mul, v, v)) ** 0.5
    return (w / h, [x / n for x in v], w) if n else None


def cajas(ancho, alto, datos):
    """datos: BGRA de arriba abajo. Devuelve los recuadros negros del nombre y del numero, o None."""
    paso = ancho * 4
    for y in range(int(alto)):
        fila = datos[y * paso + 1:(y + 1) * paso:4].translate(CLARO)
        t = [(m.start(), m.end()) for m in HUECO.finditer(fila)]
        for (a0, a1), (b0, b1) in zip(t, t[1:]):
            g = a1 - a0
            if g >= 110 and 0 < b0 - a1 < 0.09 * g and 0.14 * g < b1 - b0 < 0.29 * g:
                h = 1
                while y + h < alto:
                    f = datos[(y + h) * paso + 1:(y + h + 1) * paso:4]
                    if f[a0 + 1] >= 24 or f[a1 - 2] >= 24 or f[b0 + 1] >= 24:
                        break
                    h += 1
                if 0.06 * g < h < 0.17 * g:
                    return (a0, y, a1, y + h), (b0, y, b1, y + h)
    return None


def recorta(ancho, datos, c, canal):
    x0, y0, x1, y1 = c
    return [datos[(y * ancho + x0 + 1) * 4 + canal:(y * ancho + x1 - 1) * 4 + canal:4] for y in range(y0 + 1, y1 - 1)]


class Comparador:
    def __init__(self, pinta, pausa=lambda: None, mide=None):
        self.pinta, self.pausa, self.mide, self.memo, self.anchos = pinta, pausa, mide, {}, {}

    def cabe(self, texto, ancho):
        """Descarta sin dibujarlos los nombres que no miden lo que se ve (ancho: parte del recuadro que ocupa)."""
        if not self.mide or not ancho:
            return True
        if texto not in self.anchos:
            self.anchos[texto] = self.mide(texto)
        return abs(ancho / max(1, self.anchos[texto]) / 0.00336 - 1) < 0.07

    def de(self, texto, col):
        if (texto, col) not in self.memo:
            self.memo[texto, col] = huella(self.pinta(texto), col) if texto.strip() else None
        return self.memo[texto, col]

    def parecido(self, h, texto, margen, col=ANCHO):
        c = self.de(texto, col)
        if not c or abs(c[0] / h[0] - 1) > margen:
            return 0
        return sum(map(mul, h[1], c[1]))

    def busca(self, nombre, numero, presets, preferido, pista=None, ancho=None):
        """presets: [(banco, numero, nombre)]. Devuelve el que se ve en la ventana, o None.
        Manda el nombre; se busca antes entre los del numero que pidio la MPC; si hay empate, deciden el numero y el banco de antes."""
        if pista:                                          # lo normal: es el numero que pidio la MPC
            pocos = [p for p in presets if p[1] == pista]
            if len(pocos) < len(presets):
                r = self.busca(nombre, numero, pocos, preferido, None, ancho)
                if r:
                    return r
        notas, mejor = {}, (0, None)
        for k, (banco, n, t) in enumerate(presets):
            if k % 40 == 39:
                self.pausa()
            if t not in notas:
                notas[t] = self.parecido(nombre, t, 0.13) if self.cabe(t, ancho) else 0
            if notas[t] < 0.7:
                continue
            q = self.parecido(numero, str(n), 0.35, CIFRAS)
            total = notas[t] + 0.5 * q + (0.02 if banco == preferido else 0)
            if total > mejor[0]:
                mejor = (total, (banco, n, t))
        return mejor[1]


# ---------------------------------------------------------------- Windows
class Windows:
    def __init__(self):
        import ctypes
        from ctypes import wintypes as w
        self.c, self.w = ctypes, w
        self.u, self.g = ctypes.WinDLL("user32"), ctypes.WinDLL("gdi32")
        P, I = ctypes.c_void_p, ctypes.c_int
        for f, r, a in ((self.u.GetDC, P, [P]), (self.u.ReleaseDC, I, [P, P]), (self.u.GetClientRect, I, [P, P]),
                        (self.u.PrintWindow, I, [P, P, w.UINT]), (self.u.IsWindowVisible, I, [P]), (self.u.IsIconic, I, [P]),
                        (self.u.GetWindowTextW, I, [P, w.LPWSTR, I]), (self.u.ClientToScreen, I, [P, P]),
                        (self.g.CreateCompatibleDC, P, [P]), (self.g.DeleteDC, I, [P]), (self.g.DeleteObject, I, [P]),
                        (self.g.SelectObject, P, [P, P]), (self.g.CreateDIBSection, P, [P, P, w.UINT, P, P, w.DWORD]),
                        (self.g.BitBlt, I, [P, I, I, I, I, P, I, I, w.DWORD]),
                        (self.g.CreateFontW, P, [I] * 5 + [w.DWORD] * 8 + [w.LPCWSTR]),
                        (self.g.SetTextColor, w.DWORD, [P, w.DWORD]), (self.g.SetBkColor, w.DWORD, [P, w.DWORD]),
                        (self.g.TextOutW, I, [P, I, I, w.LPCWSTR, I]), (self.g.PatBlt, I, [P, I, I, I, I, w.DWORD]),
                        (self.g.GetTextExtentPoint32W, I, [P, w.LPCWSTR, I, P]), (self.g.GdiFlush, I, [])):
            f.restype, f.argtypes = r, a
        self.CB = ctypes.WINFUNCTYPE(I, P, P)
        self.u.EnumWindows.argtypes = [self.CB, P]
        try:                                               # medidas reales aunque la pantalla este ampliada
            self.u.SetThreadDpiAwarenessContext.argtypes = [P]
            self.u.SetThreadDpiAwarenessContext.restype = P
            self.u.SetThreadDpiAwarenessContext(P(-4))
        except AttributeError:
            pass
        self.tw, self.th = 640, 40
        self.tdc, self.tbmp, self.tptr = self.lienzo(self.tw, self.th)
        self.g.SelectObject(self.tdc, self.tbmp)
        self.g.SelectObject(self.tdc, self.g.CreateFontW(-24, 0, 0, 0, 400, 0, 0, 0, 0, 0, 0, 4, 0, "Arial"))
        self.g.SetTextColor(self.tdc, 0xFFFFFF)
        self.g.SetBkColor(self.tdc, 0)

    def lienzo(self, ancho, alto):
        import struct
        cab = self.c.create_string_buffer(struct.pack("<IiiHHIIiiII", 40, ancho, -alto, 1, 32, 0, 0, 0, 0, 0, 0), 64)
        ptr = self.c.c_void_p()
        dc = self.g.CreateCompatibleDC(None)
        bmp = self.g.CreateDIBSection(dc, cab, 0, self.c.byref(ptr), None, 0)
        if not bmp:
            self.g.DeleteDC(dc)
            raise OSError("sin memoria para la imagen")
        return dc, bmp, ptr

    def pinta(self, texto):
        self.g.PatBlt(self.tdc, 0, 0, self.tw, self.th, 0x42)      # negro
        self.g.TextOutW(self.tdc, 4, 4, texto, len(texto))
        self.g.GdiFlush()
        d = self.c.string_at(self.tptr, self.tw * self.th * 4)
        return [d[y * self.tw * 4 + 1:(y + 1) * self.tw * 4:4] for y in range(self.th)]

    def mide(self, texto):
        t = self.w.SIZE()
        self.g.GetTextExtentPoint32W(self.tdc, texto, len(texto), self.c.byref(t))
        return t.cx

    def ventana(self, titulo):
        r, b = [], self.c.create_unicode_buffer(200)

        def mira(h, _):
            if self.u.IsWindowVisible(h) and not self.u.IsIconic(h):
                self.u.GetWindowTextW(h, b, 200)
                t = "".join(x for x in b.value if " " <= x <= "~")
                if t[:18] == titulo[:18]:
                    r.append(h)
            return 1
        self.u.EnumWindows(self.CB(mira), None)
        return r[0] if r else None

    def imagenes(self, h):
        """Parte alta de la ventana: primero su contenido propio y, si no vale, lo que se ve en pantalla."""
        q = self.w.RECT()
        self.u.GetClientRect(h, self.c.byref(q))
        ancho, alto = q.right, q.bottom
        if ancho < 200 or alto < 100 or ancho > 8000 or alto > 6000:
            return
        dc, bmp, ptr = self.lienzo(ancho, alto)
        viejo = self.g.SelectObject(dc, bmp)
        arriba = alto * 2 // 5
        try:
            for modo in (0, 1):
                if modo == 0:
                    self.u.PrintWindow(h, dc, 3)
                else:
                    p = self.w.POINT(0, 0)
                    self.u.ClientToScreen(h, self.c.byref(p))
                    s = self.u.GetDC(None)
                    self.g.BitBlt(dc, 0, 0, ancho, arriba, s, p.x, p.y, 0xCC0020)
                    self.u.ReleaseDC(None, s)
                self.g.GdiFlush()
                yield ancho, arriba, self.c.string_at(ptr, ancho * arriba * 4)
        finally:
            self.g.SelectObject(dc, viejo)
            self.g.DeleteObject(bmp)
            self.g.DeleteDC(dc)


class Lector(threading.Thread):
    """objetivo: None o (pista, preferido, presets(), numero de la MPC). leido: None o (pista, banco, numero, nombre)."""
    def __init__(self, sistema=Windows, avisa=print):
        super().__init__(daemon=True)
        self.sistema, self.avisa = sistema, avisa
        self.objetivo, self.leido, self.prisa, self.fin = None, None, 0, False
        self.mirado, self.dichos = 0, 0                    # hora de la ultima lectura buena

    def run(self):
        try:
            s = self.sistema()
            comp = Comparador(s.pinta, lambda: time.sleep(0.001), s.mide)
        except Exception as x:
            self.avisa("Lector de presets no disponible: %s" % x)
            return
        antes, fallos, dicho = None, 0, False
        while not self.fin and fallos < 20:
            time.sleep(0.4 if time.time() < self.prisa else 1.5)
            o = self.objetivo
            if not o:
                antes = None
                continue
            try:
                h = s.ventana(o[0])
                if not h:
                    antes = None
                    self.leido = None
                    continue
                ahora = time.time()
                for ancho, alto, datos in s.imagenes(h):
                    c = cajas(ancho, alto, datos)
                    if c:
                        break
                else:
                    if not dicho:
                        dicho = True
                        self.avisa("No encuentro el nombre del preset en la ventana de " + o[0])
                    continue
                n, m = recorta(ancho, datos, c[0], 1), recorta(ancho, datos, c[1], 2)
                firma = (o[0], tuple(n), tuple(m))
                if firma == antes:
                    self.mirado = ahora
                    continue
                hn, hm = huella(n), huella(m, CIFRAS)
                r = comp.busca(hn, hm, o[2](), o[1], o[3], hn[2] / (c[0][2] - c[0][0])) if hn and hm else None
                antes = firma
                if self.objetivo and self.objetivo[0] == o[0]:
                    self.leido = (o[0],) + r if r else None
                    self.mirado = ahora
                    if r and self.dichos < 30:
                        self.dichos += 1
                        self.avisa("Preset en pantalla: %s / %d %s" % r)
                fallos = 0
            except Exception as x:
                fallos += 1
                if fallos in (1, 20):
                    self.avisa("Lector de presets: %s" % x)
