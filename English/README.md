

https://github.com/user-attachments/assets/75c27648-2b30-49a4-be6e-e73e2d0aadac

<p align="center"><img src="../docs/logo.png" width="180" alt="HP Studio logo: a cube with the letters H and P on a mixing desk"></p>

# MPC Renaissance + Reason

[Español](../README.md) · **English**

Use the **Akai MPC Renaissance** as a full **Reason** controller, without Akai's software. The MPC display shows the controls of whichever instrument is selected.

![Demo](docs/demo.gif)

**[Watch the demo video](docs/demo.mp4)** · **[Printable button sheet (PDF)](docs/button_sheet.pdf)**

## What it does

- **A screen for every instrument:** Subtractor, Thor, Europa, Grain, Malström, Monotone, Kong, Redrum, NN-XT, NN19, Dr. Octo Rex, Combinator, mixer and more.
- **16 Q-Links:** they control the parameters on the page. Filter and envelope curves are drawn as you turn.
- **Pads:** notes, scales, 16 levels, Redrum steps and patterns, mute and solo.
- **NOTE REPEAT** locked to the song's grid.
- **Transport:** loop, metronome, locators, tempo and undo.
- **VSTs:** 8 plugins ready to use, and you can add your own.
- **PC panel:** switch between Reason and the Akai software with one click, and show the MPC display on your monitor.

| Instruments | VSTs | Panel |
|---|---|---|
| ![Kong screen](docs/instruments.png) | ![OP-X PRO-3 with its preset on the MPC](docs/vst.png) | ![HP Studio MPC panel](docs/panel.png) |

## What you need

- Akai MPC Renaissance with its Windows drivers.
- Windows and Reason. The project was tested with Reason 14.
- [loopMIDI](https://www.tobias-erichsen.de/software/loopmidi.html), free for private use. It is not included because its author does not allow redistribution.
- Python 3.12. The installer sets it up if it is missing.

## Installation

1. **loopMIDI.** Download it from [its official page](https://www.tobias-erichsen.de/software/loopmidi.html) and install it. Open it, type `HP STUDIO` as the port name and press **+**. Turn on **Autostart** in its icon, next to the clock.
2. **This program.** On GitHub, go to the [main page](https://github.com/Guspan-HP/MPC-RENAISSANCE-REASON), press **Code > Download ZIP** and extract the whole file. Close Reason, open the `English` folder and run `INSTALL.bat`. It puts the **HP Studio MPC** icon on your desktop.
3. **Reason.** In the preferences, under control surfaces, add **HP Studio - MPC Renaissance Turbo**:

| Field | Port |
|---|---|
| Input 1 | `MPC Public` |
| Input 2 (clock) | `HP STUDIO` (required for NOTE REPEAT) |
| Output | `HP STUDIO` |

The Spanish and English versions share the same folders on your PC: the last one you install is the one that runs.

## Daily use

Open the **HP Studio MPC** icon, press **REASON** and start Reason. To go back to Akai's program, close Reason and press **AKAI SOFTWARE**. Do not keep both open at the same time.

| Control | What it does |
|---|---|
| F1 to F6 | Instrument pages (with SHIFT, pages 7 to 12) |
| Q-Links | The 16 controls on the page |
| Wheel, in PROG mode | Changes the patch |
| Cursor up / down | Changes the track |
| STEP SEQ | Redrum steps on the pads |
| NOTE REPEAT | Repeat; held + F1 to F6, rate |
| BROWSER | Shows the MPC display on the PC |

The full list is in [README.txt](README.txt) and in the [printable sheet](docs/button_sheet.pdf).

## VSTs

Ready to use: OP-X PRO-3, RB338 Smuggler, Spectra, Nautilus, RS_VIV, Little LFO, Munt (MT-32) and MPC64 (this one offers presets only). The plugins are not included.

**Adding another one**

1. In Reason, select the plugin and choose **File > Export Device Remote Info**.
2. In the panel, press **Add a Reason VST** and choose that file.
3. Restart Reason.

**A knob works backwards:** turn it and press **SHIFT + Q-LINK TRIGGER**. The change is saved.

**OP-X PRO-3 presets:** the first time, press **LEA** in the OP-X, turn the MPC wheel and click the preset number. While the OP-X window is open, the program reads the preset name and number in it to show them on the MPC. It does not save or send any image.

## Troubleshooting

- **The display stays on "WAITING FOR REASON":** check the three ports in the table and make sure loopMIDI is running.
- **The MPC does not respond:** close the Akai software and press **REASON** in the panel.
- **Program log:** `%APPDATA%\HP Studio\Turbo\registro.txt`

To remove it, run `UNINSTALL.bat`.

## Folders

- `Remote/`: codec and maps for Reason Remote
- `Turbo/`: the PC program, in Python (code comments are in Spanish)
- `VST/`: parameters and pages for each plugin
- `docs/`: video, images and button sheet

## License

[MIT](../LICENSE). You may use, modify and share it as long as you keep the notice with the author's name. loopMIDI, Reason and the plugins have their own licenses.

## Credits

Created by **Guspan, Habitaculo Perfecto Studios (HP Studio)**, with help from Claude.

The display protocol work builds on [bcrowe306/MPC-Studio-Black](https://github.com/bcrowe306/MPC-Studio-Black).

Independent project, not affiliated with Akai Professional, Reason Studios or the plugin makers. All trademarks belong to their owners.
