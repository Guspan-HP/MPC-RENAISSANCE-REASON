

https://github.com/user-attachments/assets/fbf94674-cd56-4864-868d-25511bfdde97

<p align="center"><img src="docs/logo.png" width="180" alt="Logo de HP Studio: un cubo con las letras H y P sobre una mesa de mezclas"></p>

# MPC Renaissance + Reason

**Español** · [English](English/README.md)

Usa la **Akai MPC Renaissance** como controlador completo de **Reason**, sin el software de Akai. La pantalla de la MPC muestra los mandos del instrumento que tengas seleccionado.

![Demostración](docs/demo.gif)

**[Ver el vídeo de demostración](docs/demo.mp4)** · **[Plantilla de botones para imprimir (PDF)](docs/plantilla_botones.pdf)**

## Qué hace

- **Pantalla para cada instrumento:** Subtractor, Thor, Europa, Grain, Malström, Monotone, Kong, Redrum, NN-XT, NN19, Dr. Octo Rex, Combinator, mezclador y más.
- **16 Q-Links:** controlan los parámetros de la página. Las curvas de filtro y envolvente se dibujan mientras giras. Los anillos de luces marcan el valor real: se llenan en los mandos continuos, señalan la posición en las selecciones y salen desde el centro en el panorama.
- **Pads:** notas, escalas, 16 niveles, pasos y patrones de Redrum, mute y solo.
- **NOTE REPEAT** sincronizado con el MIDI Clock de Reason. La velocidad cambia en vivo con la rueda o F1 a F6, sin soltar el pad.
- **Luces en los pads:** colores según el sonido y destello al tocar, con cuatro estilos.
- **Sintes y samplers externos:** páginas para las pistas MIDI Out. Probado con Roland MC-909, Akai S5000, teenage engineering OP-1, Behringer RD-9 y TD-3.
- **Transporte:** loop, metrónomo, localizadores, tempo y deshacer.
- **VST:** 8 plugins preparados, y puedes añadir los tuyos.
- **Panel en el PC:** cambia con un clic entre Reason y el software de Akai, y enseña la pantalla de la MPC en el monitor.

| Instrumentos | VST | Panel |
|---|---|---|
| ![Pantalla de Kong](docs/instrumentos.png) | ![OP-X PRO-3 con su preset en la MPC](docs/vst.png) | ![Panel HP Studio MPC](docs/panel.png) |

## Qué necesitas

- Akai MPC Renaissance con sus controladores de Windows.
- Windows y Reason. Probado con Reason 14.
- [loopMIDI](https://www.tobias-erichsen.de/software/loopmidi.html), gratuito para uso privado. No va incluido porque su autor no permite redistribuirlo.
- Python 3.12. El instalador lo prepara si falta.

## Instalación

1. **loopMIDI.** Descárgalo de [su página oficial](https://www.tobias-erichsen.de/software/loopmidi.html) e instálalo. Ábrelo, escribe `HP STUDIO` como nombre de puerto y pulsa **+**. Activa **Autostart** en su icono, junto al reloj.
2. **Este programa.** En GitHub, pulsa **Code > Download ZIP** y descomprime el archivo completo. Cierra Reason y abre `INSTALAR.bat`. Deja el icono **HP Studio MPC** en el escritorio.
3. **Reason.** En las preferencias, en las superficies de control, añade **HP Studio - MPC Renaissance Turbo**:

| Campo | Puerto |
|---|---|
| Entrada 1 | `MPC Public` |
| Entrada 2 (reloj) | `HP STUDIO` (necesaria para NOTE REPEAT) |
| Salida | `HP STUDIO` |

4. **NOTE REPEAT clavado al compás.** En Reason, abre **Settings > Sync** y marca `HP STUDIO` en **Sync Output Port**. Después activa **Options > Sync > Send MIDI Clock**. Mientras un pad repite, **DATA +** adelanta los golpes y **DATA -** los atrasa, de 5 en 5 ms. El ajuste viene en 20 ms y se recuerda.

## Uso diario

Abre el icono **HP Studio MPC**, pulsa **REASON** y arranca Reason. Para volver al programa de Akai, cierra Reason y pulsa **SOFTWARE DE AKAI**. No tengas los dos abiertos a la vez.

| Control | Qué hace |
|---|---|
| F1 a F6 | Páginas del instrumento (con SHIFT, páginas 7 a 12) |
| Q-Links | Los 16 mandos de la página |
| Rueda, con PROG | Cambia de patch |
| Cursor arriba / abajo | Cambia de pista |
| STEP SEQ | Pasos de Redrum en los pads |
| NOTE REPEAT | Repetición; con el pad pulsado, la rueda o F1 a F6 cambian la velocidad |
| SHIFT + PAD BANK A a D | Luces de los pads: colores, ola, fuerza o simples |
| BROWSER | Enseña la pantalla de la MPC en el PC |

La lista completa está en [LEEME.txt](LEEME.txt) y en la [plantilla para imprimir](docs/plantilla_botones.pdf).

## Aparatos MIDI externos

En una pista **MIDI Out** de Reason, la MPC abre la página que corresponde al nombre de la pista:

| Nombre de la pista | Página | Qué ofrece |
|---|---|---|
| contiene `909` | MC-909 | Filtro, envolvente, volumen, reverb y más en los Q-Links |
| contiene `S5000` o `AKAI` | S5000 | Volumen, panorama, modulación y otros |
| `OP-1` | OP-1 | CC 1 a 4, para el LFO MIDI del OP-1 |
| `RD-9` | PADS | Nombres de los tambores en los pads |
| `TD-3` | PADS | Notas; tocar fuerte es acento y ligar dos notas, slide |

En las demás pistas, elige la página con F1 a F6 y se recuerda para esa pista.

- **Modo batería (MC-909 y OP-1):** en la página PADS, pulsa **F6** otra vez. El pad 1 pasa a ser el primero del aparato. Se guarda para cada pista.
- **Cambio de programa:** con la rueda en PROG o DATA + / -. El OP-1 original no lo admite. Si tienes un OP-1 field, pon `FIELD` en el nombre de la pista (no se ha probado con ese modelo).

## VST

Ya preparados: OP-X PRO-3, RB338 Smuggler, Spectra, Nautilus, RS_VIV, Little LFO, Munt (MT-32) y MPC64 (este solo ofrece presets). Los plugins no van incluidos.

**Añadir otro**

1. En Reason, selecciona el plugin y elige **File > Export Device Remote Info**.
2. En el panel, pulsa **Añadir VST de Reason** y elige ese archivo.
3. Reinicia Reason.

**Un mando va al revés:** muévelo y pulsa **SHIFT + Q-LINK TRIGGER**. Se queda guardado.

**Presets del OP-X PRO-3:** la primera vez, pulsa **LEA** en el OP-X, gira la rueda de la MPC y haz clic en el número del preset. Con la ventana del OP-X abierta, el programa lee en ella el nombre y el número para mostrarlos en la MPC. No guarda ni envía ninguna imagen.

## Si algo no funciona

- **Un aparato externo cambia de sonido al abrir la canción:** Reason le envía los valores guardados en su MIDI Out. En la MPC se ven como números; un guion (`-`) indica que no se envía nada. Reinicia ese MIDI Out en el rack para borrarlos.
- **Los pads tocan notas desordenadas o no cambia el banco:** el software de Akai tiene la MPC. Quita de la canción el VST **MPC64** si lo tienes en el rack.
- **La pantalla se queda en "ESPERANDO A REASON":** comprueba los tres puertos de la tabla y que loopMIDI esté abierto.
- **La MPC no responde:** cierra el software de Akai y pulsa **REASON** en el panel.
- **Registro del programa:** `%APPDATA%\HP Studio\Turbo\registro.txt`

Para quitarlo, abre `DESINSTALAR.bat`.

## Carpetas

- `Remote/`: codec y mapas para Reason Remote
- `Turbo/`: el programa del PC, en Python
- `VST/`: parámetros y páginas de cada plugin
- `docs/`: vídeo, imágenes y plantilla
- `English/`: la misma versión, en inglés

## Licencia

[MIT](LICENSE). Puedes usarlo, modificarlo y compartirlo si mantienes el aviso con el nombre de su autor. loopMIDI, Reason y los plugins tienen sus propias licencias.

## Créditos

Creado por **Guspan, Habitaculo Perfecto Studios (HP Studio)**, con ayuda de Claude.

La documentación del protocolo de la pantalla parte del trabajo de [bcrowe306/MPC-Studio-Black](https://github.com/bcrowe306/MPC-Studio-Black).

Proyecto independiente, sin relación con Akai Professional, Reason Studios ni los fabricantes de los plugins. Las marcas son de sus dueños.
