MPC RENAISSANCE FOR REASON - HP STUDIO - version 2.9 (English)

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

PAD LIGHTS (SHIFT + PAD BANK; the choice is saved)
  A  Colours   Colour by sound; pads flash when hit and fade out
  B  Wave      Soft green; a hit sends a wave that rises to red and fades
  C  Force     Soft hits green, medium amber, hard red
  D  Plain     No colours or effects
Notes: green for the root (C), red for black keys, amber for the rest.
RD-9: red kick, orange snare and clap, amber toms, green cymbals and hats.
Other drums: one colour per row. Changing track or bank sweeps a light
across the pads.

NOTE REPEAT LOCKED TO THE GRID (one-time setup)
In Reason: Settings > Sync > MIDI Clock Sync Out > Sync Output Port, tick
HP STUDIO (you can have several). In Options > Sync, enable Send MIDI Clock.
Leave Send Song Position Pointer and Send Stop/Continue ticked.
Fine tuning: while a pad is repeating, DATA + plays the hits earlier and
DATA - later, in 5 ms steps. It starts at 25 and is saved. It shows (CLOCK)
if MIDI Clock arrives.

IF THE PADS PLAY SCRAMBLED NOTES OR THE BANK DOES NOT CHANGE
Akai's software is holding the MPC. It is usually an Akai VST (MPC64) inside
the Reason song: delete it from the rack, it is not needed. The program tries
to take the MPC back by itself when it notices.

MIDI OUT TRACKS (external synths and samplers)
F1 GENERAL, F2 S5000, F3 MC-909, F4 OP-1, F5 CC (other controllers),
F6 PADS (what each pad plays).
The page opens by itself if the track name contains S5000, AKAI, 909, OP-1,
RD-9 or TD-3. For other tracks, choose the page with F1-F6 and it is
remembered for that track.
"SOUND: SET ON THE UNIT": Reason does not change its sound; you hear the one
selected on the unit. The wheel (in PROG mode) and DATA + / - change the
program. If program change was off in Reason, turning the wheel enables it.
The MPC does not know the values of the unit: the first time you turn a knob
it starts from a normal value (volume 100, pan and filter centred).
A dash (-) means Reason has sent nothing to that knob. If a song opens with
numbers there, those values are sent to the unit and change its sound.
S5000: it only responds to what each program has assigned.
MC-909 drum tracks: on the PADS page press F6 again and the 16 pads of bank A
become the 16 pads of the MC-909 (remembered per track). F6 again: notes in
order. It turns on by itself if the name has 909 and BAT, DRUM or RHY.
OP-1: same thing, F6 on PADS puts pad 1 on its first key (F); the 24 sounds
are on bank A and the first 8 pads of bank B.
The original OP-1 does not change sound over MIDI: choose it on the unit with
its keys 1-8. If you have an OP-1 field, put FIELD in the track name and the
wheel changes them (0-7 synths, 8-15 drums).
OP-1: CC 1-4 move whatever you assign in its MIDI LFO.
RD-9 and TD-3: they take no controllers, so PADS opens instead. On the RD-9 it
shows the drum names. On both, hitting hard is an accent; on the TD-3,
overlapping two notes is a slide.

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
                   The light ring fills with the value; for selections it marks
                   the position, and for pan it starts from the centre
  Q-LINK TRIGGER   Fine adjustment  (invert the last one turned, in VSTs)

Wheel: the buttons below choose what it does
  PROG             Change patch
  SAMPLE           Change track
  SEQ              Move by bars
  PROJECT          Change the tempo
  NO FILTER        Move the loop
  TAP TEMPO + wheel   Tempo, without changing mode

Pads
  PAD BANK A-D     Octaves  (pad light styles)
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
                   While a pad is held, the wheel (right: faster) or F1-F6
                   change the rate live: 1/4 1/8 1/8T 1/16 1/16T 1/32;
                   the wheel also reaches 1/32T and 1/64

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
