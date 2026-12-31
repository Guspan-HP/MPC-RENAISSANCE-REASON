-- MPC Renaissance para Reason - HP Studio
-- Codec Remote propio: dibuja cada instrumento en la pantalla de la MPC.
-- Compatible con Lua 5.0/5.1. Protocolo: puerto MPC Public, modelo SysEx 7F.

PANTALLAS = {
  ["SUBTRACTOR"] = {
    { "OSC", {"WAVE 2","OCT 2","SEMI 2","CENT 2","WAVE 1","OCT 1","SEMI 1","CENT 1","PHASE 2","MODE 2","OSC2 ON","RINGMOD","PHASE 1","MODE 1","MIX","FM"}, {}, a="1113111321112122" },
    { "FILTRO", {"ATTACK","DECAY","SUSTAIN","RELEASE","FREQ","RES","ENV AMT","KBD"}, {{"F",5,6},{"E",1,2,3,4}}, a="22222222" },
    { "ENV", {"MA","MD","MS","MR","FA","FD","FS","FR"}, {{"E",5,6,7,8},{"E",1,2,3,4}}, a="22222222" },
    { "LFO", {"SYNC","MOD AMT","MOD DST","","L1 RATE","L1 AMT","L1 WAVE","L1 DEST","","","","","L2 RATE","L2 AMT","L2 DLY","L2 DEST"}, {}, a="1210221100002221" },
    { "FILT 2", {"N LEVEL","","","","TYPE","F2 ON","F2 FREQ","F2 RES","","","","","F2 LINK","NOISE","N DEC","N COLOR"}, {}, a="2000112200001122" },
    { "GLOBAL", {"W FREQ","W RES","W LFO","","LEVEL","PORTA","POLY","LEGATO","","","","","BEND","V AMP","V F ENV","V FM"}, {}, a="3330221100001333" },
  },
  ["THOR"] = {
    { "OSC", {"O2 TUNE","O2 MOD","O3 TYPE","O3 OCT","O1 TYPE","O1 OCT","O1 SEMI","O1 TUNE","O3 SEMI","O3 TUNE","O3 MOD","AM 2-1","O1 MOD","O2 TYPE","O2 OCT","O2 SEMI"}, {}, a="3211111313222111" },
    { "FILTRO", {"ATTACK","DECAY","SUSTAIN","RELEASE","FREQ","RES","ENV AMT","DRIVE"}, {{"F",5,6},{"E",1,2,3,4}}, a="22222222" },
    { "F2 F3", {"F3 TYPE","F3 FREQ","F3 RES","F3 ENV","F2 TYPE","F2 FREQ","F2 RES","F2 ENV","F3 DRV","F3 KBD","SHAPER","SHP DRV","F2 DRV","F2 KBD","F1 TYPE","F1 KBD"}, {}, a="1222122222122212" },
    { "ENV", {"M ATT","M DEC","M REL","M DLY","ATTACK","DECAY","SUSTAIN","RELEASE"}, {{"E",5,6,7,8},{"E",1,2,0,3}}, a="22222222" },
    { "LFO FX", {"CHO AMT","CHO MIX","DELAY","DLY TIM","L1 RATE","L1 WAVE","L1 DLY","L2 RATE","DLY FB","DLY RAT","DLY AMT","DLY MIX","L2 WAVE","L2 DLY","CHORUS","CHO RAT"}, {}, a="2212212222221212" },
    { "GLOBAL", {"PAN","LEVEL","PORTA","POLY","ROT 1","ROT 2","BUT 1","BUT 2","","","","","OSC1-2","BALANCE","OSC 3","GAIN"}, {}, a="3221221100002322" },
  },
  ["EUROPA"] = {
    { "OSC 1", {"MOD 1","MOD 2","UNI CNT","DETUNE","ON","WAVE","SHAPE","SHP AMT","SPREAD","FLT FRQ","FLT RES","PAN","OCT","SEMI","TUNE","LEVEL"}, {}, a="2212112222231122" },
    { "OSC 2", {"MOD 1","MOD 2","UNI CNT","DETUNE","ON","WAVE","SHAPE","SHP AMT","SPREAD","FLT FRQ","FLT RES","PAN","OCT","SEMI","TUNE","LEVEL"}, {}, a="2212112222231122" },
    { "OSC 3", {"MOD 1","MOD 2","UNI CNT","DETUNE","ON","WAVE","SHAPE","SHP AMT","SPREAD","FLT FRQ","FLT RES","PAN","OCT","SEMI","TUNE","LEVEL"}, {}, a="2212112222231122" },
    { "FILTRO", {"ATTACK","DECAY","SUSTAIN","RELEASE","FREQ","RES","DRIVE","TYPE"}, {{"F",5,6},{"E",1,2,3,4}}, a="22222221" },
    { "MOD", {"E1 RATE","E2 RATE","E3 RATE","E4 RATE","L1 RATE","L1 WAVE","L1 DLY","L2 RATE","F KBD","F MOD","F VEL","PORTA","L2 WAVE","L2 DLY","L3 RATE","L3 WAVE"}, {}, a="2222212222221221" },
    { "FX", {"MOD AMT","MOD RAT","EQ FREQ","EQ GAIN","DRIVE","DIST","DELAY","DLY FB","CP THR","CP RAT","DLY PAN","MASTER","REVERB","RV DEC","RV SIZE","RV DAMP"}, {}, a="2222222222322222" },
  },
  ["GRAIN"] = {
    { "SAMPLE", {"OCT","SEMI","TUNE","FORMANT","POS","END","SPEED","MOTION","X FADE","SPREAD","P JITT","LEVEL","JITTER","ALGOR","LENGTH","RATE"}, {}, a="1122222122222122" },
    { "FILTRO", {"ATTACK","DECAY","SUSTAIN","RELEASE","FREQ","RES","ENV AMT","TYPE"}, {{"F",5,6},{"E",1,2,3,4}}, a="22222221" },
    { "OSC", {"LEVEL","PORTA","PAN","GAIN","ON","WAVE","OCT","MOD"}, {}, a="22321112" },
    { "LFO", {"L2 WAVE","L2 DLY","L3 RATE","L3 WAVE","L1 RATE","L1 WAVE","L1 DLY","L2 RATE"}, {}, a="12212122" },
    { "FX", {"MOD AMT","MOD RAT","EQ FREQ","EQ GAIN","DRIVE","DIST","DELAY","DLY FB","CP THR","CP RAT","DLY PAN","MASTER","REVERB","RV DEC","RV SIZE","RV DAMP"}, {}, a="2222222222322222" },
  },
  ["MALSTROM"] = {
    { "OSC A", {"OCT","SEMI","CENT","GAIN","ON","INDEX","MOTION","SHIFT","","","","","ATTACK","DECAY","SUSTAIN","RELEASE"}, {}, a="1132123300002222" },
    { "OSC B", {"OCT","SEMI","CENT","GAIN","ON","INDEX","MOTION","SHIFT","","","","","ATTACK","DECAY","SUSTAIN","RELEASE"}, {}, a="1132123300002222" },
    { "FILTRO", {"ATTACK","DECAY","SUSTAIN","RELEASE","FREQ","RES","MODE","ENV AMT"}, {{"F",5,6},{"E",1,2,3,4}}, a="22222212" },
    { "FILT B", {"SHAPER","SHP MOD","SHP AMT","F A ON","F B ON","F B FRQ","F B RES","F B MOD"}, {}, a="11211221" },
    { "MOD", {"B ON","B RATE","B CURVE","B LEVEL","A ON","A RATE","A CURVE","A PITCH","B FILT","B MOD A","B MOTN","B SYNC","A INDEX","A SHIFT","A SYNC","A 1SHOT"}, {}, a="1213121333313311" },
    { "GLOBAL", {"LEGATO","BEND","","","LEVEL","SPREAD","PORTA","POLY"}, {}, a="11002221" },
  },
  ["MONOTONE"] = {
    { "OSC", {"FM ENV","PIT LFO","LFO RAT","LFO WAV","WAVE 1","OCT 1","WAVE 2","OCT 2","PORTA","VOLUME","","","PITCH 2","DETUNE","MIX","NOISE"}, {}, a="2221111122001222" },
    { "FILTRO", {"ATTACK","DECAY","SUSTAIN","RELEASE","FREQ","RES","ENV AMT","DRIVE"}, {{"F",5,6},{"E",1,2,3,4}}, a="22222222" },
    { "F ENV", {"KEY","LFO","F VEL","A VEL","ATTACK","DECAY","SUSTAIN","RELEASE"}, {{"E",5,6,7,8}}, a="22222222" },
    { "FX", {"DLY TIM","DLY FB","PINGPNG","","CHORUS","CHO RAT","CHO SPR","DELAY"}, {}, a="12102222" },
  },
  ["KONG"] = {
    { "DRUM", {"PAN","BUS FX","AUX 1","AUX 2","PITCH","DECAY","TONE","LEVEL"}, {{"K",0}}, a="32223332" },
    { "MODULO", {"FX1 P1","FX1 P2","FX2 P1","FX2 P2","M PITCH","M DEC","M VAR","M LEVEL"}, {{"K",0}}, a="22223222" },
    { "NIVEL", {"DRUM 1","DRUM 2","DRUM 3","DRUM 4","DRUM 5","DRUM 6","DRUM 7","DRUM 8","DRUM 9","DRUM 10","DRUM 11","DRUM 12","DRUM 13","DRUM 14","DRUM 15","DRUM 16"}, {}, a="2222222222222222" },
    { "PAN", {"DRUM 1","DRUM 2","DRUM 3","DRUM 4","DRUM 5","DRUM 6","DRUM 7","DRUM 8","DRUM 9","DRUM 10","DRUM 11","DRUM 12","DRUM 13","DRUM 14","DRUM 15","DRUM 16"}, {}, a="3333333333333333" },
    { "PITCH", {"DRUM 1","DRUM 2","DRUM 3","DRUM 4","DRUM 5","DRUM 6","DRUM 7","DRUM 8","DRUM 9","DRUM 10","DRUM 11","DRUM 12","DRUM 13","DRUM 14","DRUM 15","DRUM 16"}, {}, a="3333333333333333" },
    { "MASTER", {"MST ON","MST P1","MST P2","LEVEL","BUS ON","BUS P1","BUS P2","BUS-MST"}, {}, a="12221222" },
  },
  ["REDRUM"] = {
    { "NIVEL", {"DRUM 1","DRUM 2","DRUM 3","DRUM 4","DRUM 5","DRUM 6","DRUM 7","DRUM 8","DRUM 9","DRUM 10","","","EDITAR","PASOS","FLAM","MASTER"}, {}, a="2222222222001122" },
    { "PITCH", {"DRUM 1","DRUM 2","DRUM 3","DRUM 4","DRUM 5","DRUM 6","DRUM 7","DRUM 8","DRUM 9","DRUM 10","","","EDITAR","PASOS","FLAM","MASTER"}, {}, a="3333333333001122" },
    { "LENGTH", {"DRUM 1","DRUM 2","DRUM 3","DRUM 4","DRUM 5","DRUM 6","DRUM 7","DRUM 8","DRUM 9","DRUM 10","","","EDITAR","PASOS","FLAM","MASTER"}, {}, a="2222222222001122" },
    { "TONE", {"DRUM 1","DRUM 2","DRUM 3","DRUM 4","DRUM 5","DRUM 6","DRUM 7","DRUM 8","DRUM 9","DRUM 10","","","EDITAR","PASOS","FLAM","MASTER"}, {}, a="3322222223001122" },
    { "PAN", {"DRUM 1","DRUM 2","DRUM 3","DRUM 4","DRUM 5","DRUM 6","DRUM 7","DRUM 8","DRUM 9","DRUM 10","","","EDITAR","PASOS","FLAM","MASTER"}, {}, a="3333333333001122" },
    { "SEND 1", {"DRUM 1","DRUM 2","DRUM 3","DRUM 4","DRUM 5","DRUM 6","DRUM 7","DRUM 8","DRUM 9","DRUM 10","","","EDITAR","PASOS","FLAM","MASTER"}, {}, a="2222222222001122" },
  },
  ["NN-XT"] = {
    { "GLOBAL", {"RELEASE","MOD DEC","VOLUME","","FREQ","RES","ATTACK","DECAY"}, {}, a="33203333" },
  },
  ["NN19"] = {
    { "FILTRO", {"ATTACK","DECAY","SUSTAIN","RELEASE","FREQ","RES","ENV AMT","MODE"}, {{"F",5,6},{"E",1,2,3,4}}, a="22222221" },
    { "F ENV", {"KBD","F ON","V F ENV","V AMP","ATTACK","DECAY","SUSTAIN","RELEASE"}, {{"E",5,6,7,8}}, a="21332222" },
    { "OSC LFO", {"L DEST","SPREAD","PORTA","POLY","START","OCT","SEMI","FINE","LEVEL","","","","OSC ENV","L RATE","L AMT","L WAVE"}, {}, a="1221211320003221" },
  },
  ["ID8"] = {
    { "SONIDO", {"SOUND","PRESET","","","PARAM 1","PARAM 2","VOLUME","CATEG"}, {}, a="11002221" },
  },
  ["KLANG"] = {
    { "FILTRO", {"ATTACK","DECAY","SUSTAIN","RELEASE","FREQ","RES","ENV AMT","KBD"}, {{"F",5,6},{"E",1,2,3,4}}, a="22222222" },
    { "F ENV", {"TYPE","ON","VEL","AMT","ATTACK","DECAY","SUSTAIN","RELEASE"}, {{"E",5,6,7,8}}, a="11222222" },
    { "SONIDO", {"FINE","A VEL","VOLUME","","INSTR","START","OCT","SEMI"}, {}, a="22201211" },
    { "DELAY", {"AMOUNT","SYNC","SYN TIM","PINGPNG","ON","TIME","FEEDBK","DAMP"}, {}, a="21111222" },
    { "REVERB", {"LO DAMP","AMOUNT","","","ON","TIME","PREDLY","HI DAMP"}, {}, a="22001222" },
  },
  ["HUMANA"] = {
    { "FILTRO", {"ATTACK","DECAY","SUSTAIN","RELEASE","FREQ","RES","ENV AMT","KBD"}, {{"F",5,6},{"E",1,2,3,4}}, a="22222222" },
    { "F ENV", {"TYPE","ON","VEL","AMT","ATTACK","DECAY","SUSTAIN","RELEASE"}, {{"E",5,6,7,8}}, a="11222222" },
    { "SONIDO", {"FINE","A VEL","VOLUME","","INSTR","START","OCT","SEMI"}, {}, a="22201211" },
    { "DELAY", {"AMOUNT","SYNC","SYN TIM","PINGPNG","ON","TIME","FEEDBK","DAMP"}, {}, a="21111222" },
    { "REVERB", {"LO DAMP","AMOUNT","","","ON","TIME","PREDLY","HI DAMP"}, {}, a="22001222" },
  },
  ["PANGEA"] = {
    { "FILTRO", {"ATTACK","DECAY","SUSTAIN","RELEASE","FREQ","RES","ENV AMT","KBD"}, {{"F",5,6},{"E",1,2,3,4}}, a="22222222" },
    { "F ENV", {"TYPE","ON","VEL","AMT","ATTACK","DECAY","SUSTAIN","RELEASE"}, {{"E",5,6,7,8}}, a="11222222" },
    { "SONIDO", {"FINE","A VEL","VOLUME","","INSTR","START","OCT","SEMI"}, {}, a="22201211" },
    { "DELAY", {"AMOUNT","SYNC","SYN TIM","PINGPNG","ON","TIME","FEEDBK","DAMP"}, {}, a="21111222" },
    { "REVERB", {"LO DAMP","AMOUNT","","","ON","TIME","PREDLY","HI DAMP"}, {}, a="22001222" },
  },
  ["RADICAL KEYS"] = {
    { "SONIDO", {"KEY DWN","KEY UP","PEDAL","RESON","CHARACT","BLEND","ATTACK","DECAY","","","","","RELEASE","TUNE","DRIFT","VOLUME"}, {}, a="2222222200002222" },
    { "FX 1", {"EQ ON","EQ LO","EQ MID","EQ HI","TREM ON","TR DEPT","TR SPD","TR WID","COMP ON","COMP","","","OD ON","OD DRV","OD PRES","OD TYPE"}, {}, a="1222122212001221" },
    { "FX 2", {"AMB TYP","","","","PH ON","PH RATE","PH DEPT","CHO ON","","","","","CHO INT","CHO MIX","AMB ON","AMB LEV"}, {}, a="1000122100002212" },
  },
  ["RADICAL PIANO"] = {
    { "SONIDO", {"TUNE","DRIFT","KEY DWN","KEY UP","CHARACT","MIC 1","MIC 2","BLEND","PEDAL","RESON","","","ATTACK","DECAY","RELEASE","VOLUME"}, {}, a="2222111222002222" },
    { "FX", {"AMB LEV","AMB TYP","WIDTH","COMP","EQ ON","EQ LO","EQ MID","EQ HI"}, {}, a="21221222" },
  },
  ["COMBINATOR"] = {
    { "CONTROL", {"BUT 1","BUT 2","BUT 3","BUT 4","ROT 1","ROT 2","ROT 3","ROT 4"}, {}, a="11112222" },
  },
  ["DR OCTO REX"] = {
    { "FILTRO", {"ATTACK","DECAY","SUSTAIN","RELEASE","FREQ","RES","ENV AMT","MODE"}, {{"F",5,6},{"E",1,2,3,4}}, a="22222221" },
    { "GLOBAL", {"LEVEL","OCT","FINE","OSC ENV","L RATE","L AMT","L WAVE","L DEST"}, {}, a="21332211" },
  },
  ["MIXER"] = {
    { "NIVEL", {"NIVEL 1","NIVEL 2","NIVEL 3","NIVEL 4","NIVEL 5","NIVEL 6","NIVEL 7","NIVEL 8","PAN 1","PAN 2","PAN 3","PAN 4","PAN 5","PAN 6","PAN 7","PAN 8"}, {{"M",0}}, a="2222222233333333" },
    { "SENDS", {"S2 CH1","S2 CH2","S2 CH3","S2 CH4","S1 CH1","S1 CH2","S1 CH3","S1 CH4","S2 CH5","S2 CH6","S2 CH7","S2 CH8","S1 CH5","S1 CH6","S1 CH7","S1 CH8"}, {}, a="2222222222222222" },
    { "EQ", {"LO CH1","LO CH2","LO CH3","LO CH4","HI CH1","HI CH2","HI CH3","HI CH4","LO CH5","LO CH6","LO CH7","LO CH8","HI CH5","HI CH6","HI CH7","HI CH8"}, {}, a="3333333333333333" },
    { "COMP", {"RAT CH1","RAT CH2","RAT CH3","RAT CH4","THR CH1","THR CH2","THR CH3","THR CH4","RAT CH5","RAT CH6","RAT CH7","RAT CH8","THR CH5","THR CH6","THR CH7","THR CH8"}, {}, a="2222222222222222" },
    { "MUTE", {"SOLO 1","SOLO 2","SOLO 3","SOLO 4","MUTE 1","MUTE 2","MUTE 3","MUTE 4","SOLO 5","SOLO 6","SOLO 7","SOLO 8","MUTE 5","MUTE 6","MUTE 7","MUTE 8"}, {}, a="1111111111111111" },
    { "MASTER", {"RET 1","RET 2","RET 3","RET 4","LEVEL","CTRL RM","THRESH","RATIO","RET 5","RET 6","RET 7","RET 8","ATTACK","RELEASE","MAKE UP","COMP ON"}, {}, a="2222222122221121" },
  },
  ["MIDI OUT"] = {
    { "GENERAL", {"SUSTAIN","PORTA T","PORTA","AFTER","VOLUME","PAN","EXPRES","MOD"}, {}, a="12122322" },
    { "S5000", {"BREATH","FOOT","EXPRES","AFTER","VOLUME","PAN","MOD","SUSTAIN"}, {}, a="22222321" },
    { "MC-909", {"VOLUME","PAN","EXPRES","REVERB","CUTOFF","RESON","ATTACK","DECAY","BALANCE","SUSTAIN","BREATH","FOOT","RELEASE","MOD","PORTA T","PORTA"}, {}, a="2322222231222221" },
    { "OP-1", {"","","","","CC 1","CC 2","CC 3","CC 4"}, {}, a="00002222" },
    { "CC", {"CC 80","CC 81","CC 82","CC 83","CC 12","CC 13","CC 16","CC 17","CC 91","CC 93","CC 94","CC 95","CC 18","CC 19","CC 20","CC 21"}, {}, a="2222222222222222" },
    { "PADS", {}, {{"P",0}}, a="" },
  },
  ["CANAL"] = {
    { "CANAL", {"FX ON 2","SEND 2","","","LEVEL","PAN","WIDTH","GAIN","","","","","MUTE","SOLO","FX ON 1","SEND 1"}, {}, a="1200232300001112" },
    { "EQ", {"LMF Q","LF GAIN","LF FREQ","LPF ON","EQ ON","HF GAIN","HF FREQ","HMF GN","LPF","HPF ON","HPF","","HMF FRQ","HMF Q","LMF GN","LMF FRQ"}, {}, a="2321132321202232" },
    { "DINAM", {"G RANGE","G HOLD","G REL","","COMP ON","THRESH","RATIO","RELEASE","","","","","PEAK","FAST","GATE ON","G THR"}, {}, a="2220122200001112" },
  },
}
--@VST INICIO
PANTALLAS["LITTLE LFO"] = {
  { "LFO 1", {"SOURCE","F MIDI","KEYSYNC","PORTA","ON","WAVE","FREQ","SYNC","AM","FM","PM","MOD SYN","AMP","PHASE","PW","FINE"}, {}, {}, a="1212112122212222" },
  { "LFO 2", {"SOURCE","F MIDI","KEYSYNC","PORTA","ON","WAVE","FREQ","SYNC","AM","FM","PM","MOD SYN","AMP","PHASE","PW","FINE"}, {}, {}, a="1212112122212222" },
  { "LFO 3", {"SOURCE","F MIDI","KEYSYNC","PORTA","ON","WAVE","FREQ","SYNC","AM","FM","PM","MOD SYN","AMP","PHASE","PW","FINE"}, {}, {}, a="1212112122212222" },
  { "LFO 4", {"SOURCE","F MIDI","KEYSYNC","PORTA","ON","WAVE","FREQ","SYNC","AM","FM","PM","MOD SYN","AMP","PHASE","PW","FINE"}, {}, {}, a="1212112122212222" },
  { "AMP", {"VOLUME","LEGATO","","","ATTACK","DECAY","SUSTAIN","RELEASE","","","","","","","",""}, {{"E",5,6,7,8}}, {}, a="2100222200000000" },
}
PANTALLAS["MPC64"] = {
  { "PRESETS", {"","","","","","","","","","","","","","","",""}, {}, {}, a="0000000000000000" },
}
PANTALLAS["MUNT MT-32"] = {
  { "SONIDO", {"DAC","MIDI DL","AMP RMP","PAN","GAIN","REV GAI","REV MOD","REV TIM","PMIX","DUAL","GM/GS","RESET","REV LEV","TRANSP","PARTIAL","STEREO"}, {}, {}, a="1123221221222222" },
}
PANTALLAS["NAUTILUS"] = {
  { "FILTRO", {"ATTACK","DECAY","SUSTAIN","RELEASE","FREQ","RES","ENV AMT","VELOC","","","","","","","",""}, {{"F",5,6},{"E",1,2,3,4}}, {}, a="2222222200000000" },
  { "AMP", {"VELOC","VOLUME","COMP","GLIDE","ATTACK","DECAY","SUSTAIN","RELEASE","","","","","","","",""}, {{"E",5,6,7,8}}, {}, a="2212222200000000" },
  { "SAW", {"RND PHS","","","","VOLUME","PAN","PHASE","TUNE","","","","","SHAPER","PRE SHP","LFO AMT","LFO RAT"}, {}, {}, a="1000232200002122" },
  { "SQUARE", {"RND PHS","","","","VOLUME","PAN","PHASE","TUNE","","","","","SHAPER","PRE SHP","LFO AMT","LFO RAT"}, {}, {}, a="1000232200002122" },
  { "SINE", {"RND PHS","","","","VOLUME","PAN","PHASE","TUNE","","","","","SHAPER","PRE SHP","LFO AMT","LFO RAT"}, {}, {}, a="1000232200002122" },
  { "GLOBAL", {"RETRIG","BEND","MODW","EXPRES","F LFO R","F LFO A","OCTAVE","POLY","","","","","","","",""}, {}, {}, a="1222221100000000" },
}
PANTALLAS["OP-X PRO-3"] = {
  { "OSC", {"SAW 2","PULSE 2","FREQ 2","PITCH 2","SAW 1","PULSE 1","FREQ 1","PITCH 1","QUANT 2","DETUNE","SPREAD","X-MOD","QUANT 1","OSC1 ON","PW","SYNC"}, {}, {}, a="2222222222222121" },
  { "FILTRO", {"ATTACK","DECAY","SUSTAIN","RELEASE","FREQ","RES","ENV AMT","KBD","","","","","","","",""}, {{"F",5,6},{"E",1,2,3,4}}, {}, a="2222222200000000" },
  { "AMP", {"VOLUME","VELOC","VEL TOP","VEL BOT","ATTACK","DECAY","SUSTAIN","RELEASE","","","","","","","",""}, {{"E",5,6,7,8}}, {}, a="2222222200000000" },
  { "LFO", {"OSC 1","OSC 2","FILTER","FLT MIX","RATE","SINE","SQUARE","S/H","PW 1","PW 2","AMP","","SYNC","F DEPTH","PW DEPT","PHASE"}, {}, {}, a="2222222222201222" },
  { "FX", {"FX ON","","","","DLY AMT","DLY TIM","DLY FB","DLY SYN","","","","","REV AMT","REV SIZ","REV DMP","REV WID"}, {}, {}, a="1000222100002222" },
  { "GLOBAL", {"OCT LOW","OCT MID","OCT HI","BEND UP","POLY","UNISON","PORTA","PORTDET","BEND DN","PEDAL","MODW","VOLUME","LEGATO","LEG MOD","M TUNE","OSC TUN"}, {}, {}, a="1112222222221122" },
  { "FILTRO 2", {"OSC2 FL","OSC2 HF","RING","XMD DEP","TYPE","MIX","P24DB","P+12","ENV4 RI","ENV4 DR","ENV4 RE","PWM TRK","F TUNE","KEYTRK","NOISE F","NOISE H"}, {}, {}, a="2222122222222222" },
  { "MOD ENV", {"L3 RATE","L3 WAVE","L3 DLY","L3 SYNC","MENV RI","MENV DR","MENV RE","PENV AM","L3 KEY","VIB RAT","VIB WAV","VIB KEY","PENV TI","PENV RE","PENV PO","PENV OS"}, {}, {}, a="2121222222122222" },
  { "ARP", {"","","","","ARP ON","SPEED","STEPS","SYNC","","","","","","","",""}, {}, {}, a="0000222100000000" },
  { "MATRIZ", {"M3 SRC","M3 DST","M3 AMT","M3 LOW","M1 SRC","M1 DST","M1 AMT","M1 LOW","MATR ON","P1 SRC","P1 DST","P1 AMT","M2 SRC","M2 DST","M2 AMT","M2 LOW"}, {}, {}, a="1122112211121122" },
  { "VOCES", {"MUTE 1","MUTE 2","MUTE 3","MUTE 4","PAN 1","PAN 2","PAN 3","PAN 4","MUTE 5","MUTE 6","","","PAN 5","PAN 6","PAN MOD","RESET"}, {}, {}, a="1111333311003322" },
  { "AJUSTE", {"DEC 1","DEC 2","DEC 3","DEC 4","VCF 1","VCF 2","VCF 3","VCF 4","DEC 5","DEC 6","","","VCF 5","VCF 6","",""}, {}, {}, a="2222222222002200" },
}
PANTALLAS["RB338 SMUGGLER"] = {
  { "303-1", {"PAN","DELAY","DIST","PCF","WAVE","TUNE","CUTOFF","RES","COMP","MIX","","","ENV MOD","DECAY","ACCENT","LEVEL"}, {}, {}, a="3211122211002222" },
  { "303-2", {"PAN","DELAY","DIST","PCF","WAVE","TUNE","CUTOFF","RES","COMP","MIX","","","ENV MOD","DECAY","ACCENT","LEVEL"}, {}, {}, a="3211122211002222" },
  { "808", {"OH DEC","CP LEV","RS LEV","CB LEV","BD LEV","BD TONE","BD DEC","SD LEV","CY LEV","CY TONE","CY DEC","ACCENT","SD TONE","SD SNAP","CH LEV","OH LEV"}, {}, {}, a="2222222222222222" },
  { "909", {"HH LEV","CH DEC","OH DEC","CP LEV","BD LEV","BD TUNE","BD ATT","BD DEC","RS LEV","CC LEV","RC LEV","ACCENT","SD LEV","SD TUNE","SD TONE","SD SNAP"}, {}, {}, a="2222222222222222" },
  { "MEZCLA", {"PAN 1","PAN 2","PAN 808","PAN 909","303-1","303-2","808","909","DLY 1","DLY 2","DLY 808","DLY 909","MASTER","SHUFFLE","",""}, {}, {}, a="3333222222222200" },
  { "FX", {"DLY ON","DLY STP","DLY FB","DLY PAN","PCF ON","PCF FRQ","PCF Q","PCF AMT","TRIPLET","DIST ON","DIST AM","DIST SH","PCF DEC","PCF PAT","LP/HP","COMP ON"}, {}, {}, a="1223122211222111" },
  { "808 TOMS", {"HT LEV","HT TUNE","HT/HC","RS/CL","LT LEV","LT TUNE","LT/LC","MT LEV","CP/MA","","","","MT TUNE","MT/MC","",""}, {}, {}, a="2211221210002100" },
  { "909 TOMS", {"HT LEV","HT TUNE","HT DEC","CC TUNE","LT LEV","LT TUNE","LT DEC","MT LEV","RC TUNE","FLAM","","","MT TUNE","MT DEC","",""}, {}, {}, a="2222222222002200" },
  { "ENVIOS", {"MST CMP","CMP RAT","CMP THR","BYPASS","808 DST","808 PCF","808 CMP","808 MIX","","","","","909 DST","909 PCF","909 CMP","909 MIX"}, {}, {}, a="1221111100001111" },
}
PANTALLAS["RS VIV"] = {
  { "TIMBRE", {"MODE","OCTAVE","SEMI","CENT","FLAVOR","TANG","NOISE","CHORUS","","","","","","","",""}, {}, {}, a="1112222100000000" },
  { "FILTRO", {"ATTACK","DECAY","SUSTAIN","RELEASE","FREQ","RES","ENV AMT","MIX","","","","","","","",""}, {{"F",5,6},{"E",1,2,3,4}}, {}, a="2222222200000000" },
  { "GLOBAL", {"POLY","LEG TIM","LEG CUR","BEND","F TYPE","SLOPE","PIT TRK","VOLUME","","","","","","","",""}, {}, {}, a="1111112200000000" },
}
PANTALLAS["SPECTRA"] = {
  { "GEN 1", {"MULTI","SINGLE","MORPH 1","MORPH 2","ON","SPECTRM","LEVEL","PAN","H ENV","X SYNTH","U TUNE","U SPRD","COARSE","FINE","NAVIG","UNISON"}, {}, {}, a="2222122312222211" },
  { "GEN 2", {"MULTI","SINGLE","MORPH 1","MORPH 2","ON","SPECTRM","LEVEL","PAN","H ENV","X SYNTH","U TUNE","U SPRD","COARSE","FINE","NAVIG","UNISON"}, {}, {}, a="2222122312222211" },
  { "FILTROS", {"F2 FREQ","F2 TYPE","F2 MRPH","F2 TRK","F1 FREQ","F1 TYPE","F1 MRPH","F1 TRK","F2 ENV","F2 VEL","G1-F2","G2-F2","F1 ENV","F1 VEL","G1-F1","G2-F1"}, {}, {}, a="2122212222112211" },
  { "LFO", {"L2 WAVE","L2 RATE","L2 SYNC","L2 S RAT","L1 WAVE","L1 RATE","L1 SYNC","L1 S RAT","L2 MODE","L2 TRIG","L2 DLY","L2 FADE","L1 MODE","L1 TRIG","L1 DLY","L1 FADE"}, {}, {}, a="1211121111221122" },
  { "MOD 1-4", {"SRC 3","DST 3","AMT 3","MAP 3","SRC 1","DST 1","AMT 1","MAP 1","SRC 4","DST 4","AMT 4","MAP 4","SRC 2","DST 2","AMT 2","MAP 2"}, {}, {}, a="1121112111211121" },
  { "GLOBAL", {"POLY","KBD MOD","PORTA T","PORTA A","VOLUME","AMP LEV","NOISE","NOI LEV","XY1 X","XY1 Y","XY2 X","XY2 Y","NOI PAN","NOI-F1","NOI-F2","RING"}, {}, {}, a="1122221222223112" },
  { "MOD 5-8", {"SRC 7","DST 7","AMT 7","MAP 7","SRC 5","DST 5","AMT 5","MAP 5","SRC 8","DST 8","AMT 8","MAP 8","SRC 6","DST 6","AMT 6","MAP 6"}, {}, {}, a="1121112111211121" },
  { "MOD 9-10", {"SRC 10","DST 10","AMT 10","MAP 10","SRC 9","DST 9","AMT 9","MAP 9","","","","","","","",""}, {}, {}, a="1121112100000000" },
}
--@VST FIN
F3 = {["A"]={2,5,7,5,5},["B"]={6,5,6,5,6},["C"]={3,4,4,4,3},["D"]={6,5,5,5,6},["E"]={7,4,6,4,7},["F"]={7,4,6,4,4},["G"]={3,4,5,5,3},["H"]={5,5,7,5,5},["I"]={7,2,2,2,7},["J"]={1,1,1,5,2},["K"]={5,5,6,5,5},["L"]={4,4,4,4,7},["M"]={5,7,7,5,5},["N"]={6,5,5,5,5},["O"]={2,5,5,5,2},["P"]={6,5,6,4,4},["Q"]={2,5,5,6,3},["R"]={6,5,6,5,5},["S"]={3,4,2,1,6},["T"]={7,2,2,2,2},["U"]={5,5,5,5,7},["V"]={5,5,5,5,2},["W"]={5,5,7,7,5},["X"]={5,5,2,5,5},["Y"]={5,5,2,2,2},["Z"]={7,1,2,4,7},["0"]={7,5,5,5,7},["1"]={2,6,2,2,7},["2"]={7,1,7,4,7},["3"]={7,1,7,1,7},["4"]={5,5,7,1,1},["5"]={7,4,7,1,7},["6"]={7,4,7,5,7},["7"]={7,1,1,2,2},["8"]={7,5,7,5,7},["9"]={7,5,7,1,7},["-"]={0,0,7,0,0},["+"]={0,2,7,2,0},["."]={0,0,0,0,2},["/"]={1,1,2,4,4},[":"]={0,2,0,2,0},["%"]={5,1,2,4,5},["#"]={5,7,5,7,5},[" "]={0,0,0,0,0}}
F5 = {["A"]={14,17,17,31,17,17,17},["B"]={30,17,17,30,17,17,30},["C"]={14,17,16,16,16,17,14},["D"]={30,17,17,17,17,17,30},["E"]={31,16,16,30,16,16,31},["F"]={31,16,16,30,16,16,16},["G"]={14,17,16,23,17,17,15},["H"]={17,17,17,31,17,17,17},["I"]={14,4,4,4,4,4,14},["J"]={7,2,2,2,2,18,12},["K"]={17,18,20,24,20,18,17},["L"]={16,16,16,16,16,16,31},["M"]={17,27,21,21,17,17,17},["N"]={17,17,25,21,19,17,17},["O"]={14,17,17,17,17,17,14},["P"]={30,17,17,30,16,16,16},["Q"]={14,17,17,17,21,18,13},["R"]={30,17,17,30,20,18,17},["S"]={15,16,16,14,1,1,30},["T"]={31,4,4,4,4,4,4},["U"]={17,17,17,17,17,17,14},["V"]={17,17,17,17,17,10,4},["W"]={17,17,17,21,21,27,17},["X"]={17,17,10,4,10,17,17},["Y"]={17,17,10,4,4,4,4},["Z"]={31,1,2,4,8,16,31},["0"]={14,17,19,21,25,17,14},["1"]={4,12,4,4,4,4,14},["2"]={14,17,1,2,4,8,31},["3"]={31,2,4,2,1,17,14},["4"]={2,6,10,18,31,2,2},["5"]={31,16,30,1,1,17,14},["6"]={6,8,16,30,17,17,14},["7"]={31,1,2,4,8,8,8},["8"]={14,17,17,14,17,17,14},["9"]={14,17,17,15,1,2,12},["-"]={0,0,0,31,0,0,0},["."]={0,0,0,0,0,12,12},["/"]={0,1,2,4,8,16,0},[":"]={0,12,12,0,12,12,0},["+"]={0,4,4,31,4,4,0},["#"]={10,10,31,10,31,10,10},[" "]={0,0,0,0,0,0,0}}

ANCHO, ALTO = 360, 96
MAX = 1016                 -- resolucion de los Q-Links hacia Reason (127 x 8)
MINIMO = 280               -- bytes minimos por envio (Reason limita a unos 3125 por segundo)
-- orden de envio: pestanas, cabecera, nombres, valores y por ultimo los graficos
ORDEN = {}
do
  local visto = {}
  local tramos = {{87,96},{1,12},{14,18},{50,54},{39,43},{75,79},{19,38},{55,74},{1,96}}
  for t = 1, table.getn(tramos) do
    for y = tramos[t][1], tramos[t][2] do
      if not visto[y] then visto[y] = true; table.insert(ORDEN, y) end
    end
  end
end
PADS = {37,36,42,82,40,38,46,44,48,47,45,43,49,55,51,53}
-- nota del boton -> {accion, accion con SHIFT}; una accion es un control de Reason o una funcion
DIRECTOS = {[12]="F1",[13]="F2",[14]="F3",[15]="F4",[33]="F5",[34]="F6"}
BOTONES = {
  [56]={"ARRIBA"}, [57]={"ABAJO"}, [65]={"COMPAS-","LOOP-"}, [66]={"COMPAS+","LOOP+"},
  [71]={"COMPAS-","LOC IZQ"}, [72]={"COMPAS+","LOC DER"}, [70]={"LOC IZQ","LOC DER"},
  [54]={"PATCH+","BPM+"}, [55]={"PATCH-","BPM-"}, [67]={"UNDO","REDO"},
  [52]={"LOOP"}, [51]={"CLICK","PRECUENTA"}, [53]={"TAP"}, [111]={"CUANTIZAR"},
}
TRANSPORTE = {[117]={"STOP"},[118]={"PLAY"},[119]={"REC","TOMA"},[114]={"OVERDUB","AUTOREC"}}
RUEDAS = {[44]="TEMPO",[45]="COMPAS",[46]="PATCH",[47]="PISTA",[48]="LOOP"}   -- que hace la rueda
SALTOS = {[2]={"FILTRO","DRUM","NIVEL"},[3]={"GLOBAL","MASTER","NIVEL","CANAL"},
          [5]={"ENV","F ENV","MOD","LFO","LFO FX"},[6]={"OSC","SAMPLE","SONIDO","OSC 1","OSC A","MODULO","PITCH"}}
ESCALAS = {{"CROMATICA",{0,1,2,3,4,5,6,7,8,9,10,11}},{"MAYOR",{0,2,4,5,7,9,11}},{"MENOR",{0,2,3,5,7,8,10}},
           {"PENTA MENOR",{0,3,5,7,10}},{"BLUES",{0,3,5,6,7,10}}}
FIGURAS = {{"1/4",1},{"1/8",2},{"1/8T",3},{"1/16",4},{"1/16T",6},{"1/32",8},{"1/32T",12},{"1/64",16}}
modo = ""                  -- modo de los pads: "", MUTE, SOLO o PATRON
rueda, escala, raiz, fino, cancion = 46, 1, 0, false, false
repetir, figura, nr_pulsado, siguiente, ultgolpe = false, 4, false, {}, {}
adelanto, adelanto_puesto = 20, false                -- ms que se adelantan los golpes: Reason avisa tarde de su posicion
tecla = {}                 -- pagina que pidio cada F al pulsarla
PPQ = 15360                -- pulsos por negra de Reason
ritmo = {}                 -- fase de la cancion, para clavar NOTE REPEAT al compas
fuerza, corte = {}, {}     -- repeticion: fuerza de cada pad y momento de soltar la nota
ventana = 0                -- veces que se ha pedido la pantalla en el PC
tap_pulsado = false
-- valores de partida en aparatos MIDI: Reason no sabe el del aparato y pone 0
INICIO = {VOLUME=100, EXPRES=127, PAN=64, BALANCE=64, CUTOFF=64, RESON=64, ATTACK=64, DECAY=64, RELEASE=64}
tocado, prog_t = {}, -10000
visto, bancos = {}, 0         -- numero de preset conocido de cada pista, y pasos de banco pedidos a Turbo
girado, invertidos = nil, "" -- ultimo Q-Link movido, y aviso a Turbo de los que van al reves
msg, msg_t = nil, -10000

idx = {}                   -- nombre de control -> indice
ajena = 0                   -- notas de pads que no son de la MPC en modo normal
ligado = nil                 -- si el anillo de luces mueve el contador del Q-Link (se averigua al girar)
padnum = {}                -- nota del pad -> 1..16
sonando = {}               -- pad -> nota enviada al pulsar
kn = {}                    -- estado de cada Q-Link
leds, ledsenv = {}, {}
fb, enviado = {}, {}
sucio, banco, pasos, shift = true, 0, false, false
niveles, lleno_on, ultimo = false, false, 36   -- 16 LEVEL, FULL LEVEL y ultima nota tocada
NOTAS = {"C","C#","D","D#","E","F","F#","G","G#","A","A#","B"}
aviso, aviso_t = nil, -10000
dispositivo = ""
graf = {}                  -- valores usados en los graficos; se congelan al girar
giro_t, medidor_t = -10000, -10000
pendiente = false

function suelo(x) return math.floor(x + 0.5) end
function resto(a, b) return a - math.floor(a / b) * b end

-- ------------------------------------------------------------ dibujo
function limpia()
  for y = 1, ALTO do
    local f = fb[y]
    if not f then f = {}; fb[y] = f end
    for x = 1, ANCHO do f[x] = 0 end
  end
end
function px(x, y, v)
  if x >= 0 and x < ANCHO and y >= 0 and y < ALTO then fb[y + 1][x + 1] = v or 1 end
end
function linea(x0, y0, x1, y1, v)
  x0, y0, x1, y1 = suelo(x0), suelo(y0), suelo(x1), suelo(y1)
  local n = math.max(math.abs(x1 - x0), math.abs(y1 - y0), 1)
  for i = 0, n do px(suelo(x0 + (x1 - x0) * i / n), suelo(y0 + (y1 - y0) * i / n), v) end
end
function lleno(x, y, w, h, v)
  for j = y, y + h - 1 do for i = x, x + w - 1 do px(i, j, v) end end
end
function caja(x, y, w, h)
  linea(x, y, x + w - 1, y); linea(x, y + h - 1, x + w - 1, y + h - 1)
  linea(x, y, x, y + h - 1); linea(x + w - 1, y, x + w - 1, y + h - 1)
end
function letras(fuente, w, x, y, s, v)
  s = string.upper(s or "")
  for c = 1, string.len(s) do
    local g = fuente[string.sub(s, c, c)]
    if g then
      for j = 1, table.getn(g) do
        local b = g[j]
        for i = w - 1, 0, -1 do
          if resto(b, 2) == 1 then px(x + i, y + j - 1, v) end
          b = math.floor(b / 2)
        end
      end
    end
    x = x + w + 1
  end
end
function t3(x, y, s, v) letras(F3, 3, x, y, s, v) end
function t5(x, y, s, v) letras(F5, 5, x, y, s, v) end
function c3(cx, y, s, v) t3(cx - math.floor((string.len(s) * 4 - 1) / 2), y, s, v) end
function c5(cx, y, s, v) t5(cx - math.floor((string.len(s) * 6 - 1) / 2), y, s, v) end
function corta(s, n) return string.sub(s or "", 1, n) end

ARCO = {}                  -- puntos del arco de los mandos, calculados una vez
for g = -135, 135, 5 do
  local a = math.rad(g - 90)
  table.insert(ARCO, {suelo(9 * math.cos(a)), suelo(9 * math.sin(a)),
                      suelo(8 * math.cos(a)), suelo(8 * math.sin(a)), (g + 135) / 270})
end
function mando(cx, cy, v, nombre, texto)
  c3(cx, cy - 16, corta(nombre, 10))
  for i = 1, table.getn(ARCO) do
    local p = ARCO[i]
    px(cx + p[1], cy + p[2])
    if p[5] <= v then px(cx + p[3], cy + p[4]) end
  end
  local a = math.rad(-135 + 270 * v - 90)
  linea(cx, cy, cx + 6 * math.cos(a), cy + 6 * math.sin(a))
  c3(cx, cy + 9, corta(texto, 10))
end

function filtro(x0, f, r)
  caja(x0, 15, 84, 68); t3(x0 + 4, 18, "FILTER")
  local corte, ant = x0 + 6 + f * 66, nil
  for x = x0 + 3, x0 + 80 do
    local d = (x - corte) / 9
    local y = 48 - r * 20 * math.exp(-d * d)
    if d > 0 then y = y + math.pow(d, 1.4) * 8 end
    y = math.min(81, math.max(25, y))
    if ant then linea(x - 1, ant, x, y) end
    ant = y
  end
end
function envolvente(x0, a, d, s, r)
  caja(x0, 15, 84, 68); t3(x0 + 4, 18, "ENV")
  local xs, ys = {x0 + 4}, {80}
  local ys2 = 80 - 53 * s
  xs[2], ys[2] = x0 + 5 + a * 18, 27
  xs[3], ys[3] = xs[2] + 2 + d * 18, ys2
  xs[4], ys[4] = x0 + 59, ys2
  xs[5], ys[5] = x0 + 60 + r * 20, 80
  for i = 1, 4 do linea(xs[i], ys[i], xs[i + 1], ys[i + 1]) end
  for i = 2, 4 do lleno(suelo(xs[i]) - 1, suelo(ys[i]) - 1, 3, 3) end
end

-- ------------------------------------------------------------ datos de Reason
function activo(n) return remote.is_item_enabled(idx[n]) end
function texto(n)
  if not activo(n) then return "" end
  return remote.get_item_text_value(idx[n]) or ""
end
function valor(n) if activo(n) then return remote.get_item_value(idx[n]) or 0 end return 0 end
function lista_inv()                                 -- Q-Links al reves de la pagina actual (solo en VST)
  local nom, n = ficha()
  local d = PANTALLAS[nom]
  return d and d[n] and d[n][4], nom, n
end
function al_reves(i)
  local l = lista_inv()
  return l and l[i]
end
function nivel(i)                                    -- Q-Link i, de 0 a 1
  local k = kn[i]
  local v = k.p
  if not v then v = remote.get_item_value(idx["Q-Link " .. i]) or 0 end
  v = math.max(0, math.min(1, v / MAX))
  if al_reves(i) then v = 1 - v end
  return v
end
function ficha()                                     -- "SUBTRACTOR;2"
  local s = texto("Dispositivo")
  local p = string.find(s, ";", 1, true)
  if not p then return "NINGUNO", 1 end
  return string.sub(s, 1, p - 1), tonumber(string.sub(s, p + 1)) or 1
end
function sin_enviar(i)                                -- aparatos MIDI: Reason no ha mandado nada a este controlador
  local nom, n = ficha()
  if nom ~= "MIDI OUT" or valor("Q-Link " .. i) > 0 then return false end
  local d = PANTALLAS[nom]
  return not tocado[texto("Pista") .. "/" .. etiqueta(d[n] or d[1], i)]
end
function lectura(q)                                  -- valor en texto; los VST sin unidades salen en %
  if sin_enviar(tonumber(string.sub(q, 8))) then return "-" end
  local s = remote.get_item_text_value(idx[q]) or ""
  local n = tonumber(s)
  if n and math.abs(n) > 9999 then
    local v = remote.get_item_value(idx[q]) or 0
    v = v / MAX
    if al_reves(tonumber(string.sub(q, 8))) then v = 1 - v end
    return suelo(v * 100) .. "%"
  end
  return s
end
function mas_paginas(d, n)                           -- aviso cuando hay mas de seis paginas
  if d and d[7] and rotulo() == "" then
    if n > 6 then return "PAGINAS 7-12" end
    return "PAGINAS 1-6   SHIFT+F: MAS"
  end
  return rotulo()
end
function etiqueta(pag, i)
  if pag and pag[2][i] and pag[2][i] ~= "" then return pag[2][i] end
  return remote.get_item_short_name(idx["Q-Link " .. i]) or ""
end

function nombre_mando(i)                             -- nombre completo; en aparatos MIDI, rotulo y controlador
  local s = remote.get_item_name(idx["Q-Link " .. i]) or ""
  local nom, n = ficha()
  if nom == "MIDI OUT" then
    local e = etiqueta(PANTALLAS[nom][n], i)
    if e ~= s then s = e .. " (" .. s .. ")" end
  end
  return s
end
function nompatron()
  local p = valor("Patron")
  if p < 0 then return "-" end
  return string.char(65 + math.floor(p / 8)) .. (resto(p, 8) + 1)
end
function numero_preset()
  if visto[texto("Pista")] then return visto[texto("Pista")] end
  return math.floor(math.max(0, valor("PRESET")) / 10)
end
function rotulo()                                    -- aviso, modo de los pads o patch
  if msg then if type(msg) == "function" then return msg() end return msg end
  if modo == "MUTE" then return "PADS: MUTE" elseif modo == "SOLO" then return "PADS: SOLO" end
  if modo == "PATRON" then return "PADS: PATRON " .. nompatron() end
  if niveles then
    local i = ultimo - 35
    if i >= 1 and i <= 16 and activo("Drum " .. i) then return "16 LEVEL - DRUM " .. i end
    return "16 LEVEL - " .. NOTAS[resto(ultimo, 12) + 1] .. (math.floor(ultimo / 12) - 2)
  end
  if not pasos then
    -- los VST que cambian de preset por numero: Turbo pone el nombre
    if activo("PRESET") and (valor("PRESET") > 0 or visto[texto("Pista")]) then return "PRESET " .. (numero_preset() + 1) end
    if activo("PROGRAMA") then
      if sin_programa() then return "SONIDO: ELIGELO EN EL OP-1" end
      if valor("PROG ON") > 0 then return "PROG " .. texto("PROGRAMA") end
      return "SONIDO: EL DEL APARATO"
    end
    return texto("Patch")
  end
  for i = 1, 16 do if valor("Drum " .. i) > 0 then return "PASOS - DRUM " .. i end end
  return "PASOS"
end

function di(t) aviso = nil; msg, msg_t, sucio = t, remote.get_time_ms(), true end
function sino(n) if valor(n) > 0 then return "SI" end return "NO" end
function estados()
  local t = {}
  if valor("LOOP") > 0 then table.insert(t, "LOOP") end
  if valor("CLICK") > 0 then table.insert(t, "CLICK") end
  if valor("PRECUENTA") > 0 then table.insert(t, "PRECUENTA") end
  if valor("CUANTIZAR") > 0 then table.insert(t, "AUTO-Q") end
  if valor("T MUTE") > 0 then table.insert(t, "MUTE") end
  if valor("T SOLO") > 0 then table.insert(t, "SOLO") end
  if repetir then table.insert(t, "REPEAT " .. FIGURAS[figura][1]) end
  return table.concat(t, "  ")
end

-- ------------------------------------------------------------ pantallas
function cabecera(titulo)
  local w = string.len(titulo) * 6 + 5
  lleno(0, 0, w, 11); t5(3, 2, titulo, 0)
  if aviso then
    local q = "Q-Link " .. aviso
    local s = corta(nombre_mando(aviso), 26)
    t5(w + 5, 2, s)
    t5(w + 5 + (string.len(s) + 1) * 6, 2, corta(lectura(q), 10))
  else
    t5(w + 5, 2, corta(rotulo(), math.floor((ANCHO - 90 - w) / 6)))
    local s = corta(texto("Pista"), 18)
    t3(ANCHO - 1 - string.len(s) * 4, 3, s)
  end
  linea(0, 11, ANCHO - 1, 11)
end
function pestanas(d, n)
  if repitiendo() then d, n = FIGURAS, figura end
  local base = 0; if n > 6 then base = 6 end
  n = n - base
  for i = 1, 6 do
    if d[i + base] then
      local x = (i - 1) * 60
      if i == n then lleno(x + 1, 86, 58, 10) else caja(x + 1, 86, 58, 10) end
      local v = 1; if i == n then v = 0 end
      c5(x + 30, 87, d[i + base][1], v)
    end
  end
end
function mandos(pag, x0, columnas, n)
  for i = 1, n do
    if activo("Q-Link " .. i) then
      -- misma colocacion que los Q-Links reales: Q1-Q4 abajo; Q9-Q16 a la derecha
      local bloque = math.floor((i - 1) / 8)
      mando(x0 + 22 + (resto(i - 1, 4) + bloque * 4) * 45,
            65 - resto(math.floor((i - 1) / 4), 2) * 36,
            nivel(i), etiqueta(pag, i), lectura("Q-Link " .. i))
    end
  end
end
function mezclador()
  for i = 1, 8 do
    local x = (i - 1) * 45
    if activo("Q-Link " .. i) then
      local n = texto("Nombre " .. i); if n == "" then n = "CH " .. i end
      c3(x + 22, 14, corta(n, 10))
      linea(x + 15, 22, x + 15, 76)
      local y = suelo(74 - nivel(i) * 50)
      lleno(x + 9, y - 2, 13, 5); linea(x + 11, y, x + 19, y, 0)
      linea(x + 28, 76, x + 35, 76)
      for k = 0, valor("Medidor " .. i) - 1 do lleno(x + 28, 72 - k * 6, 8, 3) end
      c3(x + 22, 79, corta(remote.get_item_text_value(idx["Q-Link " .. i]) or "", 10))
    end
    if i > 1 then linea(x, 14, x, 83) end
  end
end
function rejilla()
  for i = 1, 16 do
    local x, y = 1 + resto(i - 1, 4) * 43, 68 - math.floor((i - 1) / 4) * 18
    local s = valor("Drum " .. i) > 0
    if s then lleno(x, y, 41, 16) else caja(x, y, 41, 16) end
    local v = 1; if s then v = 0 end
    c3(x + 20, y + 6, "DRUM " .. i, v)
  end
end
function rejilla_notas()
  for i = 1, 16 do
    local x, y, s = 1 + resto(i - 1, 4) * 43, 68 - math.floor((i - 1) / 4) * 18, nombre_pad(i)
    if s ~= "" then
      local v = 1
      if nota_de(i) == ultimo then v = 0; lleno(x, y, 41, 16) else caja(x, y, 41, 16) end
      if externo() == "RD" then c3(x + 20, y + 6, s, v) else c5(x + 20, y + 5, s, v) end
    end
  end
  local e = externo()
  if e == "RD" or e == "TD" then c5(268, 30, "TOQUE FUERTE: ACENTO") end
  if e == "MC" or e == "OC" then c5(268, 30, "PULSA F6 PARA BATERIA") end
  if e == "MB" then c5(268, 30, "BATERIA MC-909") elseif e == "OB" then c5(268, 30, "BATERIA OP-1") end
  if e == "MB" or e == "OB" then c5(268, 46, "PULSA F6 PARA NOTAS") end
  if e == "TD" then c5(268, 46, "NOTAS LIGADAS: SLIDE") end
  c5(268, 66, "BANCO " .. string.char(65 + banco))
end
function dibuja()
  limpia()
  local nom, n = ficha()
  local d = PANTALLAS[nom]
  if cancion then d = nil end
  if not d then
    if cancion then cabecera("CANCION") else cabecera("REASON") end
    local alguno = false
    if not cancion then for i = 1, 16 do if activo("Q-Link " .. i) then alguno = true end end end
    if alguno then mandos(nil, 0, 8, 16)
    else
      c5(180, 28, corta(texto("Pista"), 50))
      c5(180, 44, "COMPAS " .. texto("Compas") .. "." .. texto("Pulso") .. "   TEMPO " .. texto("Tempo"))
      c5(180, 60, corta(estados(), 58))
    end
    return
  end
  local pag = d[n] or d[1]
  cabecera(nom)
  local tipo = pag[3][1] and pag[3][1][1]
  if tipo == "M" then mezclador()
  elseif tipo == "K" then rejilla(); mandos(pag, 178, 4, 8)
  elseif tipo == "P" then rejilla_notas()
  elseif tipo then
    mandos(pag, 0, 4, 8)
    local quieto = remote.get_time_ms() - giro_t > 200
    for g = 1, table.getn(pag[3]) do
      local z = pag[3][g]
      local q = graf[g]
      if quieto or not q then
        q = {}
        for i = 2, 5 do
          if z[i] and z[i] > 0 and activo("Q-Link " .. z[i]) then q[i - 1] = nivel(z[i]) else q[i - 1] = 0 end
        end
        graf[g] = q
      end
      if z[1] == "F" then filtro(94 + 90 * g, q[1], q[2])
      else envolvente(94 + 90 * g, q[1], q[2], q[3], q[4]) end
    end
  else mandos(pag, 0, 8, 16) end
  pestanas(d, n)
end

-- ------------------------------------------------------------ modo Turbo
-- En vez de pixeles manda fichas de datos; HP Studio Turbo las dibuja en la MPC.
-- F0 7D 48 50 <ficha> <texto> F7 ; la ficha 0 significa "ya puedes dibujar"
menv, confirma, turno, turno_t, SEP = {}, true, 1, 0, string.char(9)
function limpio(t)
  local o = {}
  for i = 1, string.len(t) do
    local b = string.byte(t, i)
    if b == 9 or (b >= 32 and b < 127) then table.insert(o, string.char(b)) end
  end
  return table.concat(o)
end
function fichas()
  local m, nom, n = {}, ficha()
  local d = PANTALLAS[nom]
  if cancion then d = nil end
  local pag = d and (d[n] or d[1])
  local medio = mas_paginas(d, n)
  if aviso then
    medio = corta(nombre_mando(aviso), 26) .. " " ..
            corta(lectura("Q-Link " .. aviso), 10)
  end
  local titulo = nom; if cancion then titulo = "CANCION" elseif not d then titulo = "REASON" end
  m[1] = titulo .. SEP .. corta(medio, 50) .. SEP .. corta(texto("Pista"), 18)
  local base = 0; if n > 6 then base = 6 end
  local t = {tostring(n - base)}                              -- pagina, graficos y pestanas
  local g = ""
  if pag then for i = 1, table.getn(pag[3]) do g = g .. table.concat(pag[3][i], ",") .. " " end
  else g = "N" end
  table.insert(t, g)
  if d then for i = base + 1, base + 6 do if d[i] then table.insert(t, d[i][1]) end end end
  m[2] = table.concat(t, SEP)
  for i = 1, 16 do
    local q = "Q-Link " .. i
    if activo(q) and not cancion then
      m[2 + i] = suelo(nivel(i) * 127) .. SEP .. corta(etiqueta(pag, i), 10) .. SEP ..
                 corta(lectura(q), 10)
    else m[2 + i] = "" end
  end
  local tipo = pag and pag[3][1] and pag[3][1][1]
  m[19] = ""
  if tipo == "K" then for i = 1, 16 do if valor("Drum " .. i) > 0 then m[19] = tostring(i) end end
  elseif tipo == "P" and not cancion then            -- aparato, banco, pad activo y nombre de cada pad
    local s, t = 0, ""
    for i = 1, 16 do t = t .. SEP .. nombre_pad(i); if nota_de(i) == ultimo then s = i end end
    m[19] = externo() .. SEP .. string.char(65 + banco) .. SEP .. s .. t
  elseif tipo == "M" then
    for i = 1, 8 do m[19] = m[19] .. valor("Medidor " .. i) .. SEP .. corta(texto("Nombre " .. i), 10) .. SEP end
  elseif not d then m[19] = texto("Compas") .. SEP .. texto("Pulso") .. SEP .. texto("Tempo") .. SEP .. corta(estados(), 58) end
  m[20] = ""                                         -- con repeticion activa, Turbo envia el reloj
  if repetir then m[20] = "R" end
  if repitiendo() then m[20] = m[20] .. SEP .. figura end   -- y las pestanas ensenan las velocidades
  m[21] = tostring(ventana)
  m[24] = tostring(ajena) .. SEP .. clave_pista() .. SEP
  if bateria[clave_pista()] ~= nil then if bateria[clave_pista()] then m[24] = m[24] .. "1" else m[24] = m[24] .. "0" end end
  m[24] = m[24] .. SEP .. (estilo or "") .. SEP
  if adelanto_puesto then m[24] = m[24] .. adelanto end
  m[22] = invertidos
  m[23] = tostring(bancos) .. SEP
  if activo("PRESET") and (valor("PRESET") > 0 or visto[texto("Pista")]) then m[23] = m[23] .. (numero_preset() + 1) end
  return m
end
function mensaje(n, t)
  t = limpio(t)
  local ev = {240, 125, 72, 80, n}
  for i = 1, string.len(t) do ev[5 + i] = string.byte(t, i) end
  table.insert(ev, 247)
  ev.size = table.getn(ev); ev.port = 1
  return ev
end
function turbo(out, bytes, maximo)
  local ahora = remote.get_time_ms()
  if sucio then mdatos = fichas(); sucio = false; pendiente = true end
  if pendiente then
    pendiente = false
    for n = 1, 24 do
      if menv[n] ~= mdatos[n] then
        if bytes >= math.max(maximo or 0, MINIMO) then pendiente = true; return out end
        local ev = mensaje(n, mdatos[n])
        menv[n] = mdatos[n]; confirma = true
        table.insert(out, ev); bytes = bytes + ev.size
      end
    end
    if confirma then table.insert(out, mensaje(0, "")); confirma = false end
  elseif mdatos and ahora - turno_t > 150 then         -- repaso: por si Turbo arranca despues
    turno_t = ahora; turno = resto(turno, 24) + 1
    table.insert(out, mensaje(turno, mdatos[turno])); table.insert(out, mensaje(0, ""))
    if turno == 21 then ledsenv = {} end
  end
  return out
end

-- ------------------------------------------------------------ luces
function nombre_modo() if modo == "MUTE" then return "Mute " end return "Solo " end
ESTILOS = {"COLORES", "OLA", "FUERZA", "SIMPLES"}    -- SHIFT + PAD BANK A-D
estilo, tintes, tocado_t, tocado_v, barrido_t, pista_luz = nil, nil, {}, {}, -10000, nil
ROJO, NARANJA, AMBAR, LIMA, VERDE = {7, 0}, {7, 2}, {7, 6}, {3, 7}, {0, 7}
TINTE_RD9 = {BASS=ROJO, RIM=NARANJA, SNARE=NARANJA, CLAP=NARANJA, ["CH HAT"]=VERDE, ["OP HAT"]=VERDE,
             ["LO TOM"]=AMBAR, ["MID TOM"]=AMBAR, ["HI TOM"]=AMBAR, CRASH=LIMA, RIDE=LIMA}
FILAS = {ROJO, NARANJA, AMBAR, VERDE}
function color_led(t, nivel)                         -- tono y brillo (0 a 1) -> valor del LED
  local r, g = math.floor(t[1] * nivel + 0.5), math.floor(t[2] * nivel + 0.5)
  if nivel > 0 then
    if t[1] > 0 and r < 1 then r = 1 end
    if t[2] > 0 and g < 1 then g = 1 end
  end
  return math.min(7, r) * 8 + math.min(7, g)
end
function calcula_tintes()                            -- tono de cada pad segun lo que toca; false = no suena
  tintes = {}
  local e, tambor = externo(), activo("Drum 1")
  local fila = tambor or es_bateria()
  for i = 1, 16 do
    if e == "RD" and banco == 0 then tintes[i] = TINTE_RD9[RD9[nota_de(i)] or ""] or false
    elseif fila then tintes[i] = FILAS[math.floor((i - 1) / 4) + 1]
      if e == "OB" and nombre_pad(i) == "" then tintes[i] = false end
      if tambor and banco == 0 and not activo("Drum " .. i) then tintes[i] = false end
    else
      local n = nota_de(i)
      local d = resto(n - raiz, 12)
      if d == 0 then tintes[i] = VERDE                 -- tonica
      elseif escala == 1 and (d == 1 or d == 3 or d == 6 or d == 8 or d == 10) then tintes[i] = ROJO   -- teclas negras
      else tintes[i] = AMBAR end
    end
  end
end
CALOR = {{0, 1}, {1, 5}, {6, 6}, {7, 3}, {7, 0}}    -- de suave a fuerte
function calor(e)                                    -- intensidad (0 a 1) -> verde suave, ambar, naranja, rojo
  if e <= 0 then return 0 end
  local p = math.min(0.999, e) * 4
  local a = math.floor(p)
  local u, w, q = CALOR[a + 1], CALOR[a + 2], p - a
  return math.floor(u[1] + (w[1] - u[1]) * q + 0.5) * 8 + math.floor(u[2] + (w[2] - u[2]) * q + 0.5)
end
function luz_pad(i, ahora)
  local x, y = resto(i - 1, 4), math.floor((i - 1) / 4)
  if ahora - barrido_t < 420 then                    -- cambio de pista o de banco: una franja cruza los pads
    local d = math.abs((ahora - barrido_t) / 60 - (x + y))
    if d < 1.2 then return color_led(FILAS[banco + 1], 1 - d / 2) end
  end
  local t = tintes[i]
  if estilo == 2 then                                -- la ola sube al llegar a cada pad y se desvanece despacio
    local e = 0
    if t then e = 0.01 end
    if sonando[i] then e = 0.45 end
    for k = 1, 16 do
      local p = ahora - (tocado_t[k] or -10000)
      if p < 1500 then
        local dx, dy = x - resto(k - 1, 4), y - math.floor((k - 1) / 4)
        local d = math.sqrt(dx * dx + dy * dy)
        local u = p - d * 95                         -- lo que lleva la ola en este pad
        if u >= 0 then
          local w
          if u < 110 then w = 0.35 + 0.65 * u / 110 else w = math.max(0, 1 - (u - 110) / 750) end
          w = w * w * (1 - d * 0.13) * (0.45 + 0.55 * (tocado_v[k] or 100) / 127)
          if w > e then e = w end
        end
      end
    end
    return calor(e)
  end
  local base = 0.25
  if activo("Drum " .. i) and valor("Drum " .. i) > 0 and not activo("Paso 1") then base = 0.55 end   -- tambor elegido
  local n, tono = base, t or AMBAR
  if not t then n = 0 end
  local pasado = ahora - (tocado_t[i] or -10000)
  if pasado < 450 or sonando[i] then
    local v = (tocado_v[i] or 100) / 127
    if estilo == 3 then                              -- flojo verde, medio ambar, fuerte rojo
      if v < 0.4 then tono = VERDE elseif v < 0.75 then tono = AMBAR else tono = ROJO end
    end
    local pico = 0.6 + 0.4 * v
    local cae = pico * (1 - pasado / 450)
    if sonando[i] and cae < 0.55 then cae = 0.55 end
    n = math.max(n, cae)
  end
  if n <= 0 then return 0 end
  return color_led(tono, math.min(1, n))
end
function luces()
  leds = {}
  local ahora = remote.get_time_ms()
  if sucio or not tintes then calcula_tintes() end
  if sucio then
    local p = texto("Pista") .. "/" .. banco
    if pista_luz and p ~= pista_luz and estilo ~= 4 then barrido_t = ahora end
    pista_luz = p
  end
  for i = 1, 16 do
    local c = 9                                       -- ambar tenue
    if modo == "MUTE" or modo == "SOLO" then
      local n = nombre_modo() .. i
      if not activo(n) then c = 0
      elseif valor(n) > 0 then if modo == "MUTE" then c = 56 else c = 7 end end
    elseif modo == "PATRON" then
      local p = i - 1; if shift then p = p + 16 end
      if valor("Patron") == p then c = 7 end
    elseif niveles and not shift then                     -- mas brillo, mas fuerte
      if sonando[i] then c = 56 else c = math.ceil(i * 7 / 16) * 9 end
    elseif pasos and shift then                           -- eligiendo tambor
      if not activo("Drum " .. i) then c = 0
      elseif valor("Drum " .. i) > 0 then c = 7 end
    elseif pasos and activo("Paso " .. i) then
      if valor("Paso " .. i) > 0 then c = 56 else c = 1 end
    elseif estilo ~= 4 then c = luz_pad(i, ahora)
    elseif sonando[i] then c = 63
    elseif en_pads() and nombre_pad(i) == "" then c = 0 end   -- la RD-9 no suena con este pad
    leds[1000 + PADS[i]] = c
  end
  local dn, dp = ficha()
  local dd = PANTALLAS[dn]
  local an = dd and (dd[dp] or dd[1]).a
  for i = 1, 16 do                                    -- anillos de los Q-Links: valor real
    leds[15 + i], leds[2015 + i] = 0, 0
    if activo("Q-Link " .. i) and not cancion then
      leds[15 + i] = suelo(nivel(i) * 127)
      leds[2015 + i] = tonumber(string.sub(an or "", i, i)) or 2   -- 1 posicion, 2 se llena, 3 desde el centro
      if leds[2015 + i] == 0 then leds[2015 + i] = 2 end
      if sin_enviar(i) then leds[2015 + i] = 0 end
    end
  end
  for b = 0, 3 do if b == banco then leds[35 + b] = 2 else leds[35 + b] = 0 end end
  local function luz(n, on, color) if on then leds[n] = color or 1 else leds[n] = 0 end end
  for n in pairs(RUEDAS) do luz(n, n == rueda) end
  luz(8, cancion, 2); luz(11, repetir); luz(112, escala > 1); luz(113, fino)
  luz(52, valor("LOOP") > 0, 2); luz(51, valor("CLICK") > 0)
  luz(43, modo == "MUTE" or modo == "SOLO" or valor("T MUTE") > 0)
  luz(42, modo == "PATRON")
  if pasos then leds[41] = 1 else leds[41] = 0 end
  if niveles then leds[40] = 1 else leds[40] = 0 end
  if lleno_on then leds[39] = 1 else leds[39] = 0 end
  if valor("PLAY") > 0 then leds[82] = 1 else leds[82] = 0 end
  if valor("REC") > 0 then leds[73] = 1 else leds[73] = 0 end
end

function todo_de_nuevo()
  enviado = {}
  for y = 1, ALTO do enviado[y] = {} end
  ledsenv = {}; graf = {}; sucio = true
  menv = {}; confirma = true
end

-- ------------------------------------------------------------ llamadas de Remote
function remote_init(fabricante, modelo)
  TURBO = modelo == "MPC Renaissance Turbo"
  local items = {}
  local function pon(t) table.insert(items, t); idx[t.name] = table.getn(items) end
  pon{name="Keyboard", input="keyboard"}
  for i = 1, 16 do pon{name="Q-Link " .. i, input="value", output="value", min=0, max=MAX} end
  for i = 1, 12 do pon{name="F" .. i, input="button", output="value", min=0, max=1} end
  for i = 1, 16 do pon{name="Drum " .. i, input="button", output="value", min=0, max=1} end
  for i = 1, 16 do pon{name="Paso " .. i, input="button", output="value", min=0, max=1} end
  local b = {"STOP","PLAY","INICIO","REC","OVERDUB","TOMA","AUTOREC","ARRIBA","ABAJO","COMPAS-","COMPAS+",
             "LOOP-","LOOP+","LOC IZQ","LOC DER","PATCH+","PATCH-","BPM+","BPM-","UNDO","REDO","LOOP","CLICK",
             "PRECUENTA","TAP","CUANTIZAR","AUTOMAT","T MUTE","T SOLO"}
  for i = 1, 16 do table.insert(b, "Mute " .. i); table.insert(b, "Solo " .. i) end
  for i = 1, table.getn(b) do pon{name=b[i], input="button", output="value", min=0, max=1} end
  local w = {"R PATCH","R PISTA","R SEIS"}
  for i = 1, table.getn(w) do pon{name=w[i], input="delta"} end
  pon{name="Compas", input="delta", output="text"}
  pon{name="Pulso", input="delta", output="text"}
  pon{name="Patron", input="value", output="value", min=-1, max=31}
  pon{name="PROGRAMA", input="delta", output="text"}
  pon{name="PROG ON", input="button", output="value", min=0, max=1}
  pon{name="PRESET", input="value", output="value", min=0, max=1270}
  pon{name="Cancion", output="value", min=0, max=2147483646}
  pon{name="TempoV", output="value", min=1000, max=999999}
  local t = {"Dispositivo","Patch","Pista","Tempo"}
  for i = 1, table.getn(t) do pon{name=t[i], output="text"} end
  for i = 1, 8 do
    pon{name="Nombre " .. i, output="text"}
    pon{name="Medidor " .. i, output="value", min=0, max=9}
  end
  remote.define_items(items)
  for i = 1, 16 do padnum[PADS[i]] = i; kn[i] = {t = -10000} end
  todo_de_nuevo()
end

function remote_probe()
  return { request = "f0 7e 7f 06 01 f7",
    response = "f0 7e 00 06 02 47 7f 00 19 ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? f7" }
end

function manda(ev, n, v)
  remote.handle_input{time_stamp=ev.time_stamp, item=idx[n], value=v}
end
function pulsa(ev, n) manda(ev, n, 1); manda(ev, n, 0) end

function gira(ev, i, nuevo)
  local k, n, ahora = kn[i], "Q-Link " .. i, remote.get_time_ms()
  local viejo = k.abs
  -- el anillo de luces puede mover o no el contador del mando: se parte del valor mas cercano
  if k.anillo and viejo and math.abs(k.anillo - viejo) > 12 then     -- lejos uno de otro: se ve cual manda
    ligado = math.abs(nuevo - k.anillo) < math.abs(nuevo - viejo)
  end
  if k.anillo and ligado ~= false and (viejo and math.abs(nuevo - k.anillo) < math.abs(nuevo - viejo)
                   or not viejo and math.abs(nuevo - k.anillo) <= 24) then viejo = k.anillo end
  k.anillo = nil; ledsenv[15 + i] = nil
  k.abs = nuevo
  if not viejo or not activo(n) or nuevo == viejo then return end
  girado = texto("Dispositivo") .. "/" .. i
  if al_reves(i) then viejo, nuevo = 127 - viejo, 127 - nuevo end
  local actual = remote.get_item_value(idx[n]) or 0
  -- si el valor cambio fuera de la MPC, se parte del valor de Reason
  if not k.p or (ahora - k.t > 400 and k.rep ~= actual) then k.p = actual; k.rep = actual end
  local nom, n0 = ficha()
  if nom == "MIDI OUT" then
    local e = etiqueta(PANTALLAS[nom][n0], i)
    local clave = texto("Pista") .. "/" .. e
    if k.p == 0 and INICIO[e] and not tocado[clave] then k.p = INICIO[e] * MAX / 127 end
    tocado[clave] = true
  end
  local d = nuevo - viejo
  if fino then k.p = math.max(0, math.min(MAX, k.p + d * 2))
  elseif d > 0 then k.p = k.p + d * (MAX - k.p) / (127 - viejo)
  else k.p = k.p + d * k.p / viejo end
  k.t = ahora
  manda(ev, n, suelo(k.p))
  msg = nil
  aviso, aviso_t, giro_t, sucio = i, ahora, ahora, true
end

-- remote.get_time_ms() se atrasa si se consulta a menudo (pierde la fraccion en cada llamada):
-- la hora buena la manda Turbo en cada tic, en ms modulo 16384
hora_t, hora_g, hora_m = nil, 0, nil
function hora()
  local g = remote.get_time_ms()
  if not hora_t then hora_t, hora_g = g, g end
  return hora_t + math.max(0, math.min(g - hora_g, 100000))
end
function tic(m)
  local ahora = hora()
  if hora_m then
    local d = resto(m - hora_m, 16384)
    -- si ha pasado mucho sin tics, las vueltas completas las dice el otro reloj
    d = d + 16384 * math.max(0, math.floor((ahora - hora_t - d) / 16384 + 0.5))
    hora_t = hora_t + d
  else hora_t = ahora end
  hora_m, hora_g = m, remote.get_time_ms()
end
function suena(ev, nota, vel)
  local v = 0; if vel > 0 then v = 1 else vel = 64 end
  if v == 1 then
    for i = 1, 16 do if sonando[i] == nota then tocado_t[i], tocado_v[i] = remote.get_time_ms(), vel end end
  end
  remote.handle_input{time_stamp=ev.time_stamp, item=idx["Keyboard"], value=v, note=nota, velocity=vel}
end
RD9 = {[36]="BASS",[37]="RIM",[39]="CLAP",[40]="SNARE",[42]="CH HAT",[45]="LO TOM",
       [46]="OP HAT",[47]="MID TOM",[49]="CRASH",[50]="HI TOM",[51]="RIDE"}
bateria = {}                                          -- pistas de la MC-909: pads como los suyos (notas 59 a 74)
function clave_pista() return limpio(corta(texto("Pista"), 18)) end
function suma(t) local s = 0; for i = 1, string.len(t) do s = resto(s + string.byte(t, i), 128) end return s end
function base_bateria()                              -- primera nota de bateria: MC-909 si2 (59), OP-1 fa2 (53)
  local p = " " .. string.upper(texto("Pista"))
  if string.find(p, "909") then return 59 elseif string.find(p, "[^%a]OP[ %-]*1") then return 53 end
end
function sin_programa()                              -- el OP-1 original no cambia de sonido por MIDI (el field si)
  return base_bateria() == 53 and not string.find(string.upper(texto("Pista")), "FIELD")
end
function es_bateria()
  if not activo("PROGRAMA") or not base_bateria() then return false end
  local p = clave_pista()
  if bateria[p] ~= nil then return bateria[p] end
  p = string.upper(p)
  return (string.find(p, "BAT") or string.find(p, "DRUM") or string.find(p, "RHY") or string.find(p, "RITMO")) ~= nil
end
function externo()                                   -- aparato MIDI segun el nombre de la pista
  if not activo("PROGRAMA") then return "" end
  local p = string.upper(texto("Pista"))
  if string.find(p, "RD[ %-]*9") then return "RD" elseif string.find(p, "TD[ %-]*3") then return "TD"
  elseif string.find(p, "909") then if es_bateria() then return "MB" end return "MC"
  elseif base_bateria() then if es_bateria() then return "OB" end return "OC" end
  return ""
end
function en_pads()                                   -- pagina PADS de los aparatos MIDI
  local nom, n = ficha()
  return nom == "MIDI OUT" and n == 6 and not cancion
end
function nombre_pad(i)                               -- tambor de la RD-9 o nota
  local n = nota_de(i)
  if externo() == "RD" and n <= 51 then return RD9[n] or "" end
  if banco == 0 and externo() == "MB" then return "PAD " .. i end
  if externo() == "OB" then                           -- 24 sonidos: banco A y medio B
    if banco * 16 + i <= 24 then return "PAD " .. (banco * 16 + i) end
    return ""
  end
  return NOTAS[resto(n, 12) + 1] .. (math.floor(n / 12) - 2)
end
function nota_de(i)                                  -- nota del pad segun banco y escala
  local b = banco; if pasos then b = 0 end
  local n = b * 16 + i - 1
  if es_bateria() then return math.min(127, base_bateria() + n) end
  if escala == 1 or activo("Drum 1") or externo() == "RD" then return 36 + n end
  local g = ESCALAS[escala][2]
  local l = table.getn(g)
  return math.min(127, 36 + raiz + math.floor(n / l) * 12 + g[resto(n, l) + 1])
end
-- Reason informa de la posicion a saltos y con retraso variable. Se guarda la fase de
-- cada aviso y manda la mas adelantada de las ultimas: es la que llego con menos retraso.
function pulso(ev, edad)                                 -- MIDI Clock de Reason: acaba de empezar una negra (hace "edad" ms)
  local ahora = hora() - edad
  local vel = valor("TempoV") / 60000000 * PPQ
  if vel <= 0 then return end
  if not ritmo.reloj or ritmo.vel ~= vel then ritmo = {vel = vel, n = 0, f = {}, reloj = true, raro = 0} end
  local fase = -vel * ahora
  if ritmo.n > 0 then
    local d = resto(fase - ritmo.fase + PPQ / 2, PPQ) - PPQ / 2
    fase = ritmo.fase + d
    ritmo.t = ahora
    if math.abs(d) > PPQ / 16 then                   -- uno suelto que llega tarde no cuenta; dos seguidos, si
      ritmo.raro = ritmo.raro + 1
      if ritmo.raro < 2 then return end
      ritmo.n, ritmo.f = 0, {}
    end
  end
  ritmo.raro = 0
  ritmo.n = ritmo.n + 1
  ritmo.f[resto(ritmo.n, 8) + 1] = fase
  ritmo.fase = fase
  for i = 1, 8 do if ritmo.f[i] and ritmo.f[i] > ritmo.fase then ritmo.fase = ritmo.f[i] end end
  ritmo.t = ahora
end
function marca_cancion()
  local ahora, pos = hora(), valor("Cancion")
  if ritmo.reloj then
    if ahora - ritmo.t < 3500 then return end        -- el reloj manda sobre la posicion, que llega con retraso
    ritmo = {}
  end
  local vel = valor("TempoV") / 60000000 * PPQ        -- pulsos por ms
  if vel <= 0 then return end
  if ritmo.vel ~= vel then ritmo = {vel = vel, n = 0, f = {}} end
  local fase = pos - vel * ahora
  if ritmo.n > 0 and math.abs(fase - ritmo.fase) > PPQ / 4 then ritmo = {vel = vel, n = 0, f = {}} end
  ritmo.n = ritmo.n + 1
  ritmo.f[resto(ritmo.n, 24) + 1] = fase
  ritmo.fase = ritmo.f[resto(ritmo.n, 24) + 1]
  for i = 1, 24 do if ritmo.f[i] and ritmo.f[i] > ritmo.fase then ritmo.fase = ritmo.f[i] end end
  ritmo.t = ahora
end
function a_compas(ahora)                             -- solo con la cancion en marcha y datos coherentes
  if ritmo.reloj then return valor("PLAY") > 0 and ahora - ritmo.t < 3500 end
  return ritmo.n and ritmo.n >= 6 and valor("PLAY") > 0 and ahora - ritmo.t < 600
end
function golpe(desde)                                -- momento del siguiente punto de la rejilla
  local g = PPQ / FIGURAS[figura][2]
  local p = ritmo.fase + ritmo.vel * (desde + adelanto)
  return ((math.floor(p / g + 0.0001) + 1) * g - ritmo.fase) / ritmo.vel - adelanto
end
function periodo()                                   -- ms entre repeticiones
  local t = valor("TempoV"); if t < 1000 then t = 120000 end
  return 60000000 / t / FIGURAS[figura][2]
end

function pad(ev, i, vel)
  if vel == 0 then
    if sonando[i] then
      if corte[i] ~= 0 then suena(ev, sonando[i], 0) end
      sonando[i] = nil; siguiente[i] = nil
      if repetir then sucio = true end
    end
    return
  end
  if modo == "MUTE" or modo == "SOLO" then
    if activo(nombre_modo() .. i) then pulsa(ev, nombre_modo() .. i) end
    return
  elseif modo == "PATRON" then
    local p = i - 1; if shift then p = p + 16 end
    manda(ev, "Patron", p); return
  end
  if pasos and not shift and activo("Paso " .. i) then pulsa(ev, "Paso " .. i); return end
  if pasos and not activo("Drum " .. i) then return end
  if shift and escala > 1 and not niveles and not activo("Drum 1") then
    if i <= 12 then raiz = i - 1; di("ESCALA " .. NOTAS[i] .. " " .. ESCALAS[escala][1]) end
    return
  end
  local fija = niveles and not shift                 -- mismo sonido, 16 fuerzas
  if not fija and (banco == 0 or pasos) and activo("Drum " .. i) then pulsa(ev, "Drum " .. i) end
  if sonando[i] and corte[i] ~= 0 then suena(ev, sonando[i], 0) end
  if fija then sonando[i] = ultimo; vel = suelo(i * 127 / 16)
  else
    sonando[i] = nota_de(i)
    if ultimo ~= sonando[i] then ultimo = sonando[i]; if niveles or en_pads() then sucio = true end end
    if lleno_on then vel = 127 end
  end
  local ahora, cada = hora(), periodo()
  siguiente[i], corte[i], fuerza[i], ultgolpe[i] = ahora + cada, ahora + cada / 2, vel, ahora
  if repetir then sucio = true end
  if repetir and a_compas(ahora) then
    siguiente[i] = golpe(ahora)
    if siguiente[i] - ahora < cada * 0.6 then corte[i] = 0; return end   -- espera al siguiente golpe
  end
  suena(ev, sonando[i], vel)
end

function repitiendo()                                -- hay un pad pulsado repitiendo, o NOTE REPEAT pulsado
  if nr_pulsado then return true end
  if not repetir then return false end
  for i = 1, 16 do if sonando[i] then return true end end
  return false
end
function ponfigura(n)                                -- cambia la velocidad en vivo, sin esperar al golpe siguiente
  figura, repetir = math.max(1, math.min(table.getn(FIGURAS), n)), true
  local ahora, cada = hora(), periodo()
  for i = 1, 16 do
    if sonando[i] and siguiente[i] then
      if a_compas(ahora) then siguiente[i] = golpe(math.max(ahora, (ultgolpe[i] or 0) + cada / 2))   -- sin repetir el golpe recien dado
      else
        local s = (ultgolpe[i] or ahora) + cada
        if s < ahora then s = s + math.ceil((ahora - s) / cada) * cada end
        siguiente[i] = s
      end
    end
  end
  di("REPEAT " .. FIGURAS[figura][1])
end
-- la llaman el reloj de Turbo (cada 4 ms) y, si no lo hay, la presion de los pads
function repite(ev)
  local ahora, cada = hora(), periodo()
  if not repetir then return end
  for i = 1, 16 do
    if sonando[i] and siguiente[i] then
      if corte[i] ~= 0 and ahora >= corte[i] then suena(ev, sonando[i], 0); corte[i] = 0 end
      if ahora >= siguiente[i] then
        if corte[i] ~= 0 then suena(ev, sonando[i], 0) end
        suena(ev, sonando[i], fuerza[i]); ultgolpe[i] = siguiente[i]
        siguiente[i] = siguiente[i] + cada
        if a_compas(ahora) then siguiente[i] = golpe(ahora + cada / 2) end
        if siguiente[i] <= ahora then siguiente[i] = ahora + cada end
        corte[i] = ahora + cada / 2
      end
    end
  end
end

function ponmodo(m)                                  -- los modos de pads se excluyen entre si
  local p, n = pasos, niveles
  pasos, niveles, sucio = false, false, true
  local viejo = modo; modo = ""
  if m == "PASOS" then pasos = not p and activo("Paso 1"); if not p and not pasos then di("STEP SEQ: SOLO EN REDRUM") end
  elseif m == "16" then niveles = not n
  elseif m ~= viejo then modo = m end
end
function salta(ev, lista)
  local d = PANTALLAS[ficha()]
  cancion = false; sucio = true
  if not d then return end
  for q = 1, table.getn(lista) do
    for i = 1, 12 do
      if d[i] and (d[i][1] == lista[q] or d[i][1] == lista[q] .. " 1") then pulsa(ev, "F" .. i); return end
    end
  end
  pulsa(ev, "F1")
end

function boton(ev, nota, on)
  if nota == 49 then shift = on; return end
  if on and msg and nota < 84 then msg = nil; sucio = true end
  if nota == 11 then                                 -- NOTE REPEAT: con F1-F6 se elige la figura
    nr_pulsado = on; sucio = true
    if on then repetir = not repetir; if repetir then di("REPEAT " .. FIGURAS[figura][1] .. "   RUEDA O F1-F6") else di("REPEAT NO") end end
    return
  end
  if nota == 53 then tap_pulsado = on end
  if on and (nota == 54 or nota == 55) and repitiendo() and not tap_pulsado then   -- repitiendo: DATA + / - ajusta el compas
    if nota == 54 then adelanto = math.min(300, adelanto + 5) else adelanto = math.max(-100, adelanto - 5) end
    adelanto_puesto = true; tecla[nota] = nil
    ponfigura(figura)
    if ritmo.reloj then di("REPEAT: ADELANTO " .. adelanto .. " MS  (RELOJ)")
    else di("REPEAT: ADELANTO " .. adelanto .. " MS") end
    return
  end
  if on and DIRECTOS[nota] == "F6" and en_pads() and base_bateria() and activo("PROGRAMA") and not repitiendo() then
    bateria[clave_pista()] = not es_bateria(); tecla[nota] = nil
    if es_bateria() then di("PADS: BATERIA") else di("PADS: NOTAS SEGUIDAS") end
    return
  end
  if DIRECTOS[nota] then
    if repitiendo() and (on or not tecla[nota]) then
      if on then ponfigura(tonumber(string.sub(DIRECTOS[nota], 2))) end
    else
      if on and cancion then cancion = false; sucio = true end
      local v = 0; if on then v = 1 end
      if on then
        tecla[nota] = DIRECTOS[nota]
        local otra = "F" .. (tonumber(string.sub(DIRECTOS[nota], 2)) + 6)
        if shift and activo(otra) then tecla[nota] = otra end
      end
      if tecla[nota] then manda(ev, tecla[nota], v) end
      if not on then tecla[nota] = nil end
    end
    return
  end
  if not on or (nota >= 84 and nota <= 99) then return end      -- soltar, o rozar un Q-Link
  if nota >= 35 and nota <= 38 and shift then estilo = nota - 34; di("LUCES: " .. ESTILOS[estilo])
  elseif nota >= 35 and nota <= 38 then banco = nota - 35; di("PADS: BANCO " .. string.char(65 + banco))
  elseif nota == 41 then ponmodo("PASOS")
  elseif nota == 40 then ponmodo("16")
  elseif nota == 39 then lleno_on = not lleno_on; if lleno_on then di("FULL LEVEL SI") else di("FULL LEVEL NO") end
  elseif nota == 43 then
    local m, t = "MUTE", "T MUTE"; if shift then m, t = "SOLO", "T SOLO" end
    if activo("Mute 1") then ponmodo(m)
    else pulsa(ev, t); di(function() return "PISTA: " .. m .. " " .. sino(t) end) end
  elseif nota == 42 then
    if activo("Patron") then ponmodo("PATRON") else di("PATRONES: SOLO EN REDRUM") end
  elseif nota == 9 then                              -- ERASE
    if pasos and shift then
      for i = 1, 16 do if valor("Paso " .. i) > 0 then pulsa(ev, "Paso " .. i) end end
      di("PASOS BORRADOS")
    elseif pasos then di("SHIFT+ERASE: BORRAR PASOS")
    else pulsa(ev, "AUTOMAT"); di("AUTOMATIZACION RESTAURADA") end
  elseif RUEDAS[nota] then rueda = nota; di("RUEDA: " .. RUEDAS[nota])
  elseif nota == 50 then                             -- BROWSER: pantalla en el PC
    if TURBO then ventana = ventana + 1; sucio = true; di("PANTALLA EN EL PC") else di("SOLO CON TURBO") end
  elseif SALTOS[nota] then salta(ev, SALTOS[nota])
  elseif nota == 8 then cancion = not cancion; sucio = true
  elseif nota == 112 then
    if shift then escala = escala - 1 else escala = escala + 1 end
    if escala < 1 then escala = table.getn(ESCALAS) elseif escala > table.getn(ESCALAS) then escala = 1 end
    if activo("Drum 1") then di("ESCALAS: NO EN BATERIAS")
    else di("ESCALA " .. NOTAS[raiz + 1] .. " " .. ESCALAS[escala][1]) end
  elseif nota == 113 and shift then invierte(ev)
  elseif nota == 113 then fino = not fino; if fino then di("Q-LINKS: AJUSTE FINO") else di("Q-LINKS: NORMAL") end
  elseif nota == 52 and shift then todo_de_nuevo()
  elseif BOTONES[nota] then
    local n = BOTONES[nota][1]; if shift and BOTONES[nota][2] then n = BOTONES[nota][2] end
    if activo("PRESET") and (n == "BPM+" or n == "BPM-") then
      if n == "BPM+" then bancos = bancos + 1 else bancos = bancos - 1 end
      di("BANCO"); return
    end
    if activo("PROGRAMA") and n == "PATCH+" then cambia_programa(ev, 1); return end
    if activo("PROGRAMA") and n == "PATCH-" then cambia_programa(ev, -1); return end
    if activo("PRESET") and n == "PATCH+" then cambia_preset(ev, 1); return end
    if activo("PRESET") and n == "PATCH-" then cambia_preset(ev, -1); return end
    pulsa(ev, n)
    if n == "LOOP" or n == "CLICK" or n == "PRECUENTA" or n == "CUANTIZAR" then
      di(function() return n .. ": " .. sino(n) end)
    elseif n == "BPM+" or n == "BPM-" then di(function() return "TEMPO " .. texto("Tempo") end) end
  else di("BOTON " .. nota .. " SIN FUNCION") end
end

function cambia_preset(ev, d)                        -- numero de preset por control MIDI
  local preset = math.max(0, math.min(127, numero_preset() + d))
  visto[texto("Pista")] = preset
  manda(ev, "PRESET", preset * 10 + 3 - math.floor(preset / 127) * 3)
  di("PRESET " .. (preset + 1))
end
function cambia_programa(ev, d)                      -- aparatos MIDI: numero de programa
  if sin_programa() then di("NO CAMBIA POR MIDI: BOTONES 1-8"); return end
  local ahora = remote.get_time_ms()
  if valor("PROG ON") == 0 and ahora - prog_t > 1000 then prog_t = ahora; pulsa(ev, "PROG ON") end
  manda(ev, "PROGRAMA", d); msg = nil; sucio = true
end
function invierte(ev)                                -- cambia el sentido del ultimo Q-Link movido
  local l, nom, n = lista_inv()
  if not l then di("INVERTIR: SOLO EN VST"); return end
  for i = 1, 16 do
    if girado == texto("Dispositivo") .. "/" .. i then
      l[i] = not l[i] or nil
      local t = {}
      for k = 1, 16 do if l[k] then table.insert(t, k) end end
      invertidos = nom .. SEP .. n .. SEP .. table.concat(t, ",")
      kn[i].p = nil; graf = {}
      local s = ": NORMAL"; if l[i] then s = ": INVERTIDO" end
      di(etiqueta(PANTALLAS[nom][n], i) .. s)
      return
    end
  end
  di("MUEVE ANTES EL Q-LINK")
end
function gira_rueda(ev, d)
  if repitiendo() and not tap_pulsado and d ~= 0 then   -- a la derecha, mas rapido
    if d > 0 then ponfigura(figura + 1) else ponfigura(figura - 1) end
    return
  end
  local r = RUEDAS[rueda]
  if tap_pulsado then r = "TEMPO" end
  if r == "PATCH" and activo("PRESET") then cambia_preset(ev, d)
  elseif r == "PATCH" and activo("PROGRAMA") then cambia_programa(ev, d)
  elseif r == "PATCH" then manda(ev, "R PATCH", d)
  elseif r == "PISTA" then manda(ev, "R PISTA", d)
  elseif r == "COMPAS" then manda(ev, "Compas", d)
  else
    local n = "BPM"; if r == "LOOP" then n = "LOOP" end
    if d > 0 then n = n .. "+" else n = n .. "-" end
    for i = 1, math.min(8, math.abs(d)) do pulsa(ev, n) end
    if r == "TEMPO" then di(function() return "TEMPO " .. texto("Tempo") end) end
  end
end
function transporte(ev, b, on)
  if not on then return end
  if b == 113 then pulsa(ev, "INICIO"); pulsa(ev, "PLAY"); return end
  if b == 115 or b == 116 then
    local n, d = "Pulso", 1
    if shift then n = "R SEIS" end
    if b == 115 then d = -1 end
    manda(ev, n, d); return
  end
  local t = TRANSPORTE[b]
  if not t then return end
  local n = t[1]; if shift and t[2] then n = t[2] end
  pulsa(ev, n)
  if n == "TOMA" then di("NUEVA TOMA") elseif n == "OVERDUB" then di("NUEVO OVERDUB")
  elseif n == "AUTOREC" then di(function() return "GRABAR AUTOMATIZACION: " .. sino(n) end) end
end

function remote_process_midi(ev)
  local a, b, c = ev[1], ev[2], ev[3] or 0
  if ev.port and ev.port > 1 or a == 240 or a == 191 or a == 239 then         -- cable virtual: solo interesa el reloj
    if a == 240 and b == 125 and ev[4] == 81 or a == 191 and b == 81 then repite(ev) end
    if a == 239 then tic(b + c * 128); repite(ev) end   -- tic con la hora
    if a == 191 and b == 88 then pulso(ev, c) end
    if a == 240 and b == 125 and ev[4] == 83 and activo("PRESET") then    -- preset elegido en la ventana del VST
      visto[texto("Pista")] = math.min(127, ev[5]); sucio = true
    end
    if a == 240 and b == 125 and ev[4] == 88 then pulso(ev, ev[5]) end
    if a == 240 and b == 125 and ev[4] == 89 then ritmo = {} end   -- cancion parada
    if a == 240 and b == 125 and ev[4] == 87 and not adelanto_puesto then adelanto = ev[5] * 5 - 100; adelanto_puesto = true end   -- ajuste guardado
    if a == 240 and b == 125 and ev[4] == 86 and not estilo then estilo = math.max(1, math.min(4, ev[5])); sucio = true end   -- luces guardadas
    if a == 240 and b == 125 and ev[4] == 85 and ev[6] == suma(clave_pista()) then   -- pista guardada como bateria
      bateria[clave_pista()] = ev[5] == 1; sucio = true
    end
    if a == 240 and b == 125 and ev[4] == 84 and activo("PROGRAMA") and activo("F" .. ev[5]) then   -- pagina del aparato
      pulsa(ev, "F" .. ev[5])
    end
    return true
  end
  if a == 176 then
    if b >= 16 and b <= 31 then gira(ev, b - 15, c)
    elseif b == 100 then if c >= 64 then c = c - 128 end; gira_rueda(ev, c)
    elseif b >= 113 and b <= 119 then transporte(ev, b, c > 0) end
  elseif a == 144 or a == 128 then boton(ev, b, a == 144 and c > 0)
  elseif a == 153 or a == 137 then
    if a == 137 then c = 0 end
    if padnum[b] then pad(ev, padnum[b], c)
    elseif c > 0 then ajena = ajena + 1; sucio = true end   -- nota que la MPC no tiene: la lleva el software de Akai
  elseif a == 169 then repite(ev)
  end
  return true
end

function remote_set_state(cambios)
  local ahora = remote.get_time_ms()
  local prim, medidores = idx["Nombre 1"], false
  for j = 1, table.getn(cambios) do
    if cambios[j] == idx["Cancion"] then marca_cancion()
    elseif cambios[j] >= prim then medidores = true else sucio = true end
  end
  if medidores and ahora - medidor_t > 250 then medidor_t = ahora; sucio = true end
  if giro_t > 0 and ahora - giro_t > 200 then giro_t = -10000; sucio = true end
  local d = texto("Dispositivo")
  local cambiado = d ~= dispositivo
  if cambiado then
    dispositivo = d
    aviso = nil; graf = {}; giro_t = -10000; sucio = true
    if not activo("Paso 1") then pasos = false end
    if not activo("Mute 1") and modo ~= "PATRON" then modo = "" end
    if modo == "PATRON" and not activo("Patron") then modo = "" end
  end
  for j = 1, table.getn(cambios) do
    local i = cambios[j] - idx["Q-Link 1"] + 1
    if i >= 1 and i <= 16 then
      local k = kn[i]
      if ahora - k.t <= 400 and not cambiado then
        if activo("Q-Link " .. i) then k.rep = remote.get_item_value(cambios[j]) end
      else k.p = nil end
    elseif cambios[j] >= idx["Drum 1"] and cambios[j] <= idx["Drum 16"] then
      for q = 1, 16 do kn[q].p = nil end
    end
  end
  if cambiado then for i = 1, 16 do kn[i].p = nil end end
  if msg and ahora - msg_t > 1800 then msg = nil; sucio = true end
  if aviso and (ahora - aviso_t > 1500 or not activo("Q-Link " .. aviso)) then
    aviso = nil; sucio = true
  end
end

function remote_deliver_midi(maximo, puerto)
  local out, bytes = {}, 0
  luces()
  local paq = {240, 125, 72, 82}
  for k = 2016, 2031 do                              -- antes que el valor, el estilo del anillo
    if ledsenv[k] ~= leds[k] then
      ledsenv[k] = leds[k]; ledsenv[k - 2000] = nil
      if TURBO then table.insert(paq, 2); table.insert(paq, k - 2000); table.insert(paq, leds[k])
      else
        local ev = {177, k - 2000, leds[k]}
        ev.size = 3; ev.port = 1
        table.insert(out, ev); bytes = bytes + 3
      end
    end
    leds[k] = nil
  end
  for k, c in pairs(leds) do
    if ledsenv[k] ~= c and k >= 16 and k <= 31 then kn[k - 15].anillo = c end
    if ledsenv[k] ~= c and TURBO then
      ledsenv[k] = c
      if k >= 1000 then table.insert(paq, 1); table.insert(paq, k - 1000) else table.insert(paq, 0); table.insert(paq, k) end
      table.insert(paq, c)
    elseif ledsenv[k] ~= c then
      ledsenv[k] = c
      local ev
      if k >= 1000 then ev = {185, k - 1000, c} else ev = {176, k, c} end
      ev.size = 3; ev.port = 1
      table.insert(out, ev); bytes = bytes + 3
    end
  end
  if TURBO then
    if table.getn(paq) > 4 then
      table.insert(paq, 247); paq.size = table.getn(paq); paq.port = 1
      table.insert(out, paq); bytes = paq.size
    end
    return turbo(out, bytes, maximo)
  end
  if sucio then dibuja(); sucio = false; pendiente = true end
  if not pendiente then return out end
  -- cada fila viaja en trozos sueltos: solo los que cambian, y lo mas util primero
  local tope, quedan = math.max(maximo or 0, MINIMO), false
  for n = 1, ALTO do
    local y = ORDEN[n]
    local f, e, i = fb[y], enviado[y], 1
    while i <= 120 do
      local p = i * 3
      local v = f[p - 2] * 48 + f[p - 1] * 12 + f[p] * 3
      if e[i] ~= v then
        if bytes >= tope then quedan = true; break end
        -- el trozo sigue mientras el hueco sin cambios cueste menos que otro mensaje
        local datos, fin, j = {v}, i, i + 1
        while j <= 120 and j - fin <= 15 do
          p = j * 3
          v = f[p - 2] * 48 + f[p - 1] * 12 + f[p] * 3
          datos[j - i + 1] = v
          if e[j] ~= v then fin = j end
          j = j + 1
        end
        local cnt, x, len = (fin - i + 1) * 3, (i - 1) * 3, 6 + fin - i + 1
        local ev = {240, 71, 127, 127, 4, math.floor(len / 128), resto(len, 128),
                    math.floor(cnt / 128), resto(cnt, 128), math.floor(x / 128), resto(x, 128), 0, y - 1}
        for k = i, fin do e[k] = datos[k - i + 1]; ev[14 + k - i] = e[k] end
        ev[15 + fin - i] = 247
        ev.size = 15 + fin - i; ev.port = 1
        table.insert(out, ev); bytes = bytes + ev.size
        i = fin
      end
      i = i + 1
    end
    if quedan then break end
  end
  pendiente = quedan
  return out
end

function remote_prepare_for_use()
  todo_de_nuevo()
  return {}
end

function remote_release_from_use()
  if TURBO then return { mensaje(126, "") } end      -- aviso de cierre: Turbo muestra HP STUDIO
  local out = {}
  for i = 1, 16 do
    local ev = {185, PADS[i], 0}; ev.size = 3; ev.port = 1
    table.insert(out, ev)
  end
  return out
end
