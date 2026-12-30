MPC RENAISSANCE FOR REASON - HP STUDIO - version 2.8 (English)

INSTALL OR UPDATE
1. Close Reason and open INSTALL.bat. It sets up Python if needed, copies
   the files and puts the HP Studio MPC icon on your desktop.
2. First time only: download loopMIDI from
   https://www.tobias-erichsen.de/software/loopmidi.html and install it.
   Create a port named HP STUDIO with the + button and turn on Autostart
   in its tray icon.
3. First time only: in Reason's preferences, add the control surface
   HP Studio - MPC Renaissance Turbo.
      Input 1: MPC Public
      Input 2 (clock): HP STUDIO    required for NOTE REPEAT
      Output: HP STUDIO
The Spanish and English versions share the same folders: the last one you
install is the one that runs.

HP STUDIO MPC PANEL (desktop icon)
  REASON               The MPC works with Reason
  AKAI SOFTWARE        Frees the MPC for the Akai program
  Show the MPC screen  Shows the MPC display on the PC
  Start with Windows   Gets the MPC ready when the PC starts, in REASON mode
  Quit                 Closes everything and restores the MPC factory state
The X only closes the panel: the MPC stays ready. Opening the icon
activates it by itself.
Do not keep Reason and the Akai software open at the same time.
Log file, if something fails: %APPDATA%\HP Studio\Turbo\registro.txt

ADD A VST
1. In Reason, select the VST in the rack and choose
   File > Export Device Remote Info. Save the text file.
2. In the panel, press Add a Reason VST and choose those files.
3. Close Reason and open it again.
Up to 12 pages per VST: F1-F6, and SHIFT + F1-F6 for the rest.
In VSTs, DATA + / - and the wheel in PROG mode step through the plugin's
own presets.
Included: OP-X PRO-3, RB338 SMUGGLER, SPECTRA, NAUTILUS, RS VIV,
LITTLE LFO, MUNT MT-32 and MPC64 (this one offers presets only).
OP-X PRESETS (first time only): in the OP-X press LEA, turn the MPC wheel
(in PROG mode) and click the preset number.
The display shows the preset name. With the OP-X window open, the bank is
detected automatically. With the window closed, the last detected bank is
used; choose another one with SHIFT + DATA + / -.
If a VST Q-Link works backwards: turn it and press SHIFT + Q-LINK TRIGGER.
The change is saved. Do it again to go back to normal.
To change the layout, edit the .pages.txt files in
%APPDATA%\HP Studio\Turbo\VST and use Add a Reason VST again.

CONTROLS                  (in brackets, with SHIFT held)

Pages and instrument
  F1-F6            Instrument pages  (pages 7-12, in VSTs)
  PROG EDIT        Jump to the filter (or to the drums)
  SAMPLE EDIT      Jump to the oscillator or sound
  SEQ EDIT         Jump to envelopes or modulation
  PROG MIX         Jump to levels, global or master
  CURSOR UP/DOWN   Previous / next track
  DATA + / -       Next / previous patch  (tempo +1 / -1)
  Q-Links          Left half of the display: Q1-Q8; right half: Q9-Q16
  Q-LINK TRIGGER   Fine adjustment  (invert the last one turned, in VSTs)

Wheel: the buttons below choose what it does
  PROG             Change patch
  SAMPLE           Change track
  SEQ              Move by bars
  PROJECT          Change the tempo
  NO FILTER        Move the loop
  TAP TEMPO + wheel   Tempo, without changing mode

Pads
  PAD BANK A-D     Octaves
  FULL LEVEL       Maximum velocity
  16 LEVEL         The last sound at 16 velocities  (SHIFT + pad: other sound)
  STEP SEQ         Redrum steps  (SHIFT + pad: other drum)
  NEXT SEQ         Redrum patterns: pads 1-16 = A1-B8  (C1-D8)
  TRACK MUTE       In Kong, Redrum and the mixer, pads = mute  (solo)
                   Elsewhere, mutes the track  (solo the track)
  ERASE            Restores the automation
                   In STEP SEQ: (clears the drum's steps)
  PAD ASSIGN       Scales: chromatic, major, minor, pentatonic, blues
                   SHIFT + pad 1-12: root note, from C to B
  NOTE REPEAT      Turns repeat on or off; hold a pad
                   With the song playing, it locks to the grid
                   Held + F1-F6: 1/4 1/8 1/8T 1/16 1/16T 1/32

Transport
  PLAY START       Return to the start and play
  PLAY, STOP, REC  (REC: new take)
  OVER DUB         New overdub  (record automation on/off)
  STEP < >         One beat  (one sixteenth)
  BAR << >>        One bar  (left / right locator)
  CURSOR LEFT/RIGHT   One bar  (moves the loop one bar)
  GO TO            Left locator  (right locator)
  MAIN             Loop on/off  (redraw the display)
  WINDOW           Metronome  (precount)
  TAP TEMPO        Tap the tempo
  NUMERIC          Auto-quantize
  UNDO             Undo  (redo)
  SONG             Song view: bar, tempo and states
  BROWSER          Opens or closes the MPC display on the PC

If a button has no function, the display shows its number.
WARNING: SHIFT + wheel changes the display contrast on the MPC itself.
