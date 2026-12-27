{
 "patcher": {
  "fileversion": 1,
  "appversion": {
   "major": 9,
   "minor": 1,
   "revision": 5,
   "architecture": "x64",
   "modernui": 1
  },
  "classnamespace": "box",
  "rect": [
   60.0,
   80.0,
   1280.0,
   720.0
  ],
  "gridsize": [
   15.0,
   15.0
  ],
  "boxes": [
   {
    "box": {
     "id": "obj-1",
     "maxclass": "jit.pwindow",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      1130.0,
      700.0,
      320.0,
      180.0
     ],
     "outlettype": [
      "jit_matrix",
      ""
     ],
     "presentation": 1,
     "presentation_rect": [
      0.0,
      0.0,
      1280.0,
      720.0
     ],
     "name": "hc_view",
     "idlemouse": 1,
     "border": 0.0,
     "sync": 1
    }
   },
   {
    "box": {
     "id": "obj-2",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      24.0,
      10.0,
      300.0,
      42.36
     ],
     "text": "HOLOCHORD",
     "fontsize": 26.0,
     "textcolor": [
      0.52,
      0.78,
      1.0,
      1.0
     ],
     "linecount": 1,
     "fontface": 1
    }
   },
   {
    "box": {
     "id": "obj-3",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      214.0,
      12.0,
      660.0,
      39.64
     ],
     "text": "A holographic MIDI keyboard. This is the engine room.\nCmd-Alt-E (Ctrl-Alt-E on Windows) switches between this view and the instrument.",
     "fontsize": 12.0,
     "textcolor": [
      0.86,
      0.93,
      1.0,
      1.0
     ],
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "obj-5",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      32.0,
      70.0,
      420.0,
      24.68
     ],
     "text": "1  CONTROL",
     "fontsize": 13.0,
     "textcolor": [
      0.52,
      0.78,
      1.0,
      1.0
     ],
     "linecount": 1,
     "fontface": 1
    }
   },
   {
    "box": {
     "id": "obj-6",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "patching_rect": [
      40.0,
      112.0,
      84.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "r holochord"
    }
   },
   {
    "box": {
     "id": "obj-7",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "patching_rect": [
      140.0,
      112.0,
      74.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "r hc_back"
    }
   },
   {
    "box": {
     "id": "obj-8",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 4,
     "patching_rect": [
      240.0,
      112.0,
      44.0,
      22.0
     ],
     "outlettype": [
      "int",
      "int",
      "int",
      "int"
     ],
     "text": "key"
    }
   },
   {
    "box": {
     "id": "obj-9",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 4,
     "patching_rect": [
      350.0,
      112.0,
      50.0,
      22.0
     ],
     "outlettype": [
      "int",
      "int",
      "int",
      "int"
     ],
     "text": "keyup"
    }
   },
   {
    "box": {
     "id": "obj-10",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "patching_rect": [
      470.0,
      112.0,
      50.0,
      22.0
     ],
     "outlettype": [
      "int"
     ],
     "text": "active"
    }
   },
   {
    "box": {
     "id": "obj-11",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      240.0,
      136.0,
      60.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "pack 0 0"
    }
   },
   {
    "box": {
     "id": "obj-12",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      350.0,
      136.0,
      60.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "pack 0 0"
    }
   },
   {
    "box": {
     "id": "obj-13",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      240.0,
      158.0,
      90.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend key"
    }
   },
   {
    "box": {
     "id": "obj-14",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      350.0,
      158.0,
      104.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend keyup"
    }
   },
   {
    "box": {
     "id": "obj-15",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      470.0,
      142.0,
      108.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend active"
    }
   },
   {
    "box": {
     "id": "obj-16",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      610.0,
      106.0,
      640.0,
      39.64
     ],
     "text": "Any message to [send holochord] works like a button: note 60 100, sound 3, arp 4, tone 0.5, demo 1 ...\n(full list at the top of holochord.js). So a sensor, OSC or another patch can play the keyboard.",
     "fontsize": 12.0,
     "textcolor": [
      0.6,
      0.65,
      0.72,
      1.0
     ],
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "obj-17",
     "maxclass": "newobj",
     "numinlets": 3,
     "numoutlets": 8,
     "patching_rect": [
      40.0,
      182.0,
      1400.0,
      22.0
     ],
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "text": "v8 holochord.js"
    }
   },
   {
    "box": {
     "id": "obj-18",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "patching_rect": [
      740.0,
      148.0,
      82.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "r hc_frame"
    }
   },
   {
    "box": {
     "id": "obj-19",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "patching_rect": [
      1300.0,
      148.0,
      84.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "r hc_mouse"
    }
   },
   {
    "box": {
     "id": "obj-20",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      40.0,
      208.0,
      92.0,
      22.0
     ],
     "text": "s hc_engine"
    }
   },
   {
    "box": {
     "id": "obj-21",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      238.57142857142858,
      208.0,
      92.0,
      22.0
     ],
     "text": "s hc_scene"
    }
   },
   {
    "box": {
     "id": "obj-22",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      437.14285714285717,
      208.0,
      92.0,
      22.0
     ],
     "text": "s hc_final"
    }
   },
   {
    "box": {
     "id": "obj-23",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      635.7142857142857,
      208.0,
      92.0,
      22.0
     ],
     "text": "s hc_textures"
    }
   },
   {
    "box": {
     "id": "obj-24",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      834.2857142857143,
      208.0,
      92.0,
      22.0
     ],
     "text": "s hc_knot"
    }
   },
   {
    "box": {
     "id": "obj-25",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1032.857142857143,
      208.0,
      92.0,
      22.0
     ],
     "text": "s hc_window"
    }
   },
   {
    "box": {
     "id": "obj-26",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1231.4285714285713,
      208.0,
      92.0,
      22.0
     ],
     "text": "s hc_audio"
    }
   },
   {
    "box": {
     "id": "obj-27",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1350.0,
      208.0,
      92.0,
      22.0
     ],
     "text": "s hc_midi"
    }
   },
   {
    "box": {
     "id": "obj-29",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      32.0,
      262.0,
      420.0,
      24.68
     ],
     "text": "2  SOUND",
     "fontsize": 13.0,
     "textcolor": [
      0.52,
      0.78,
      1.0,
      1.0
     ],
     "linecount": 1,
     "fontface": 1
    }
   },
   {
    "box": {
     "id": "obj-30",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      150.0,
      296.0,
      140.0,
      22.0
     ],
     "outlettype": [
      "",
      "",
      ""
     ],
     "text": "route voices effects"
    }
   },
   {
    "box": {
     "id": "obj-31",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "patching_rect": [
      40.0,
      296.0,
      86.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "r hc_engine"
    }
   },
   {
    "box": {
     "id": "obj-32",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 9,
     "patching_rect": [
      40.0,
      326.0,
      260.0,
      22.0
     ],
     "outlettype": [
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal"
     ],
     "text": "gen~ @title voices",
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 1,
       "revision": 5,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "dsp.gen",
      "rect": [
       80.0,
       80.0,
       1170.0,
       880.0
      ],
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "id": "obj-1",
         "maxclass": "codebox",
         "numinlets": 1,
         "numoutlets": 9,
         "patching_rect": [
          30.0,
          70.0,
          1100.0,
          700.0
         ],
         "outlettype": [
          "",
          "",
          "",
          "",
          "",
          "",
          "",
          "",
          ""
         ],
         "code": "// VOICES  -  keys in, sound out: note logic, arpeggio, tape and sixteen voices in one gen~. Everything that must be in time happens here, at audio rate.\n//\n//   buffer~ hc_keys     0-127 velocity of every key that is down, 128 sustain pedal, 129 pitch bend (-1..1), 130 mod wheel\n//   buffer~ hc_map      which notes a key plays: 5 places for every key, 0 = none. holochord.js fills it: scale and chords live there\n//   buffer~ hc_sounds   48 numbers for each of the 8 sounds (see sounds.js)\n//   buffer~ hc_tape     a recorded take or the demo, 4 numbers per event: time in beats, note, velocity (0 = off), sound\n//   buffer~ hc_events   every note that starts or stops: [0] = counter, from [4] on: note, velocity, time in samples, sound\n//   buffer~ hc_tap      what the picture sees: 0-127 loudness of every note, 128... state\n//   buffer~ jam_clock   beat and tempo of COLLIDER, if that patch is open too\n//\n// out1/out2 = the voices, out3/out4 = send to the ensemble chorus, out5 = echo, out6/out7 = space, out8 = shimmer, out9 = tempo  (all of it goes to effects.genexpr)\nblep(t, dt) {                                    // rounds the corners of a sawtooth so that it does not alias\n\tr = 0;\n\tif (t < dt) { a = t/dt; r = a + a - a*a - 1; }\n\tif (t > 1 - dt) { b = (t - 1)/dt; r = b*b + b + b + 1; }\n\treturn r;\n}\nBuffer keys(\"hc_keys\");\nBuffer kmap(\"hc_map\");\nBuffer snd(\"hc_sounds\");\nBuffer tape(\"hc_tape\");\nBuffer events(\"hc_events\");\nBuffer tap(\"hc_tap\");\nBuffer jam(\"jam_clock\");\n\nParam sound(0);                                  // sound for new notes, 0-7\nParam tempo(112);\nParam arp(0);                                    // 0 off, 1 up, 2 down, 3 up and down, 4 random\nParam steps(4);                                  // arpeggio notes per beat\nParam octaves(2);\nParam gatelen(0.6);                                 // length of an arpeggio note, part of a step\nParam hold(0);                                   // 1 = notes stay until the next chord\nParam tone(0); Param motion(0.3);\nParam tapeon(0); Param tapecount(0); Param tapelen(16);   // player for hc_tape\nParam panic(0);                                  // all notes off whenever this changes\n\n// keys and notes\nData seen(128); Data mine(128, 5);               // last velocity of a key, notes it started\nData held(128); Data heldv(128); Data latch(128); Data order(128);\nData queue(512, 3); History qw(0); History qr(0);// note events on their way to the voices: note, velocity, sound (-1 = current)\nData pool(128); Data mark(192); Data onnow(128); // arpeggio: its notes in order; notes that are switched on\nHistory scan(0); History pressed(0); History stamp(0); History pedal(0); History lastpanic(0);\nHistory beat(0); History laststep(-1); History count(0); History arpnote(0); History arpoff(0); History lastarp(0); History prevnote(0);\nHistory tapepos(0); History tapeidx(0); History tapewas(0);\nHistory jamseen(0); History jamage(100000);\nHistory evn(0); History clock(0);\n\n// voices\nData vn(16); Data vv(16); Data vg(16); Data vs(16); Data va(16); Data vt(16);          // note, velocity, gate, sound, age, time since the start\nData ea(16); Data es(16); Data fa(16); Data fs(16);                                    // envelopes: level and stage (amplitude, filter)\nData vp(16); Data vglide(16);                                                           // current pitch\nData ph(16, 12); Data inc(16, 12); Data f1(16, 10); Data fm(16, 12); Data c(16, 24);   // phases, increments, filter states, formant states, control values\nHistory tick(0); History lfo1(0); History lfo2(0); History bend(0); History wheel(0); History ton(0); History mot(0);\n\nHistory tapc(0);\n\nclock = clock + 1;\n\n// ------------------------------------------------------------------------------------------------ time\nbpm = tempo;\njh = peek(jam, 0);\nif (jh != jamseen) { jamage = 0; } else { jamage = min(jamage + 1, 200000); }\njamseen = jh;\njamming = jamage < 0.3*samplerate && peek(jam, 5) > 0 && peek(jam, 1) > 20;\nif (jamming) { bpm = peek(jam, 1); beat = peek(jam, 2); }\nelse { beat = beat + bpm/60/samplerate; }\n\nif (panic != lastpanic) {                        // everything off\n\tfor (i = 0; i < 128; i += 1) { poke(held, 0, i); poke(latch, 0, i); poke(onnow, 0, i); poke(seen, peek(keys, i), i); }\n\tfor (i = 0; i < 16; i += 1) { poke(vg, 0, i); if (peek(es, i) > 0) { poke(es, 3, i); } }\n\tqr = qw; pressed = 0; arpnote = 0;\n\tlastpanic = panic;\n}\n\n// ------------------------------------------------------------------------------------------------ keys: one key per sample, all 128 in 3 ms\nscan = scan >= 127 ? 0 : scan + 1;\nk = scan;\nv = peek(keys, k); was = peek(seen, k);\nped = peek(keys, 128) > 0.4 || hold > 0;\nif (pedal > 0 && ped < 1) {                      // pedal up: let go of everything that only the pedal was holding\n\tfor (i = 0; i < 128; i += 1) {\n\t\tif (peek(latch, i) > 0) {\n\t\t\tpoke(latch, 0, i);\n\t\t\tif (peek(held, i) <= 0 && arp < 0.5) { qw = qw + 1; w = wrap(qw, 0, 512); poke(queue, i, w, 0); poke(queue, 0, w, 1); poke(queue, -1, w, 2); }\n\t\t}\n\t}\n}\npedal = ped;\nif (v > 0 && was <= 0) {                         // ---- a key goes down\n\tif (hold > 0 && pressed <= 0) {              // HOLD: the first key of a new chord lets go of the old chord\n\t\tfor (i = 0; i < 128; i += 1) {\n\t\t\tif (peek(latch, i) > 0) {\n\t\t\t\tpoke(latch, 0, i);\n\t\t\t\tif (peek(held, i) <= 0 && arp < 0.5) { qw = qw + 1; w = wrap(qw, 0, 512); poke(queue, i, w, 0); poke(queue, 0, w, 1); poke(queue, -1, w, 2); }\n\t\t\t}\n\t\t}\n\t}\n\tany = 0;\n\tfor (i = 0; i < 128; i += 1) { any = any + (peek(held, i) > 0 || peek(latch, i) > 0); }\n\tif (any < 1 && arp > 0.5 && jamming < 1) { beat = -0.006*bpm/60; laststep = -1; count = 0; }   // the arpeggio starts with the first key (6 ms later, so that a chord is complete)\n\tpressed = pressed + 1;\n\tstamp = stamp + 1;\n\tfor (j = 0; j < 5; j += 1) {\n\t\tn = peek(kmap, k*5 + j);\n\t\tpoke(mine, n, k, j);\n\t\tif (n > 0) {\n\t\t\tpoke(held, peek(held, n) + 1, n); poke(heldv, v, n); poke(order, stamp + j*0.01, n);\n\t\t\tif (arp < 0.5) { qw = qw + 1; w = wrap(qw, 0, 512); poke(queue, n, w, 0); poke(queue, v*(j > 0 ? 0.86 : 1), w, 1); poke(queue, -1, w, 2); }\n\t\t}\n\t}\n\tpoke(seen, v, k);\n}\nif (v <= 0 && was > 0) {                         // ---- a key comes up\n\tpressed = max(pressed - 1, 0);\n\tfor (j = 0; j < 5; j += 1) {\n\t\tn = peek(mine, k, j);\n\t\tif (n > 0) {\n\t\t\th = max(peek(held, n) - 1, 0);\n\t\t\tpoke(held, h, n);\n\t\t\tif (h <= 0) {\n\t\t\t\tif (ped) { poke(latch, 1, n); }                                          // the pedal keeps it\n\t\t\t\telse { if (arp < 0.5) { qw = qw + 1; w = wrap(qw, 0, 512); poke(queue, n, w, 0); poke(queue, 0, w, 1); poke(queue, -1, w, 2); } }\n\t\t\t}\n\t\t}\n\t}\n\tpoke(seen, 0, k);\n}\n\n// ------------------------------------------------------------------------------------------------ arpeggio\nif ((arp > 0.5) != (lastarp > 0.5)) {            // switched on or off: silence what was sounding\n\tfor (i = 0; i < 128; i += 1) {\n\t\tif (peek(onnow, i) > 0) { qw = qw + 1; w = wrap(qw, 0, 512); poke(queue, i, w, 0); poke(queue, 0, w, 1); poke(queue, -1, w, 2); }\n\t}\n\tarpnote = 0;\n\tlaststep = -1;\n}\nlastarp = arp;\nif (arp > 0.5) {\n\tst = floor(beat*steps + 0.000001);\n\tif (arpnote > 0 && (beat >= arpoff || beat < arpoff - 8)) { qw = qw + 1; w = wrap(qw, 0, 512); poke(queue, arpnote, w, 0); poke(queue, 0, w, 1); poke(queue, -1, w, 2); arpnote = 0; }\n\tif (st != laststep) {\n\t\tlaststep = st;\n\t\tm = 0; vmax = 0;\n\t\tfor (i = 0; i < 128; i += 1) { poke(mark, 0, i); }\n\t\tfor (i = 0; i < 128; i += 1) {\n\t\t\tif (peek(held, i) > 0 || peek(latch, i) > 0) { u = peek(heldv, i); vmax = max(vmax, u); for (j = 0; j < octaves; j += 1) { poke(mark, 1, i + 12*j); } }\n\t\t}\n\t\tfor (i = 0; i < 120; i += 1) { if (peek(mark, i) > 0) { poke(pool, i, m); m = m + 1; } }\n\t\tif (m > 0) {\n\t\t\tq = 0;\n\t\t\tif (arp < 1.5) { q = wrap(count, 0, m); }\n\t\t\telse if (arp < 2.5) { q = m - 1 - wrap(count, 0, m); }\n\t\t\telse if (arp < 3.5) { span = max(2*m - 2, 1); q = wrap(count, 0, span); q = q >= m ? span - q : q; }\n\t\t\telse { q = floor((noise()*0.5 + 0.5)*m*0.99999); if (peek(pool, q) == prevnote) { q = wrap(q + 1, 0, m); } }\n\t\t\tn = peek(pool, q);\n\t\t\tprevnote = n;\n\t\t\tif (arpnote > 0) { qw = qw + 1; w = wrap(qw, 0, 512); poke(queue, arpnote, w, 0); poke(queue, 0, w, 1); poke(queue, -1, w, 2); }\n\t\t\taccent = wrap(st, 0, steps) < 0.5 ? 1 : (wrap(st*2, 0, steps) < 0.5 ? 0.86 : 0.72);\n\t\t\tqw = qw + 1; w = wrap(qw, 0, 512); poke(queue, n, w, 0); poke(queue, vmax*accent, w, 1); poke(queue, -1, w, 2);\n\t\t\tarpnote = n; arpoff = beat + clamp(gatelen, 0.05, 0.98)/steps;\n\t\t\tcount = count + 1;\n\t\t}\n\t}\n}\n\n// ------------------------------------------------------------------------------------------------ tape: demo piece or a recorded take\nif (tapeon > 0.5 && tapewas < 0.5) { tapepos = 0; tapeidx = 0; }\nif (tapeon < 0.5 && tapewas > 0.5) {\n\tfor (i = 0; i < 128; i += 1) { if (peek(onnow, i) > 1.5) { qw = qw + 1; w = wrap(qw, 0, 512); poke(queue, i, w, 0); poke(queue, 0, w, 1); poke(queue, 108, w, 2); } }\n}\ntapewas = tapeon;\nif (tapeon > 0.5) {\n\tif (tapeidx < tapecount && tapepos >= peek(tape, tapeidx*4)) {\n\t\tqw = qw + 1; w = wrap(qw, 0, 512); poke(queue, peek(tape, tapeidx*4 + 1), w, 0); poke(queue, peek(tape, tapeidx*4 + 2), w, 1); poke(queue, 8 + peek(tape, tapeidx*4 + 3), w, 2);\n\t\ttapeidx = tapeidx + 1;\n\t}\n\ttapepos = tapepos + bpm/60/samplerate;\n\tif (tapepos >= tapelen && tapeidx >= tapecount) { tapepos = tapepos - tapelen; tapeidx = 0; }\n}\n\n// ------------------------------------------------------------------------------------------------ one note event per sample goes to a voice\nif (qr < qw) {\n\tqr = qr + 1; w = wrap(qr, 0, 512);\n\tn = peek(queue, w, 0); v = peek(queue, w, 1); s = peek(queue, w, 2); fromtape = s >= 8; s = s < 0 ? floor(sound + 0.5) : s - 8;\n\tmono = peek(snd, s*48 + 40);\n\tif (v > 0) {\n\t\tslot = -1; best = -1;\n\t\tfor (i = 0; i < 16; i += 1) {\n\t\t\tage = peek(va, i); g = peek(vg, i); note = peek(vn, i); kind = peek(vs, i); busy = peek(es, i);     // (gen~ wants no peek inside an \"else if\")\n\t\t\tif (mono > 0.5 && kind == s && g > 0) { slot = i; best = 1000000000; }                                  // one voice, gliding\n\t\t\telse if (g > 0 && note == n && kind == s && best < 500000000) { slot = i; best = 500000000; }           // the same note again\n\t\t\telse if (busy < 0.5) { if (best < 100000000) { slot = i; best = 100000000; } }                          // a free voice\n\t\t\telse { r = min(age/1000, 900000) + (g > 0 ? 0 : 1000000); if (r > best) { slot = i; best = r; } }        // or the oldest one, released ones first\n\t\t}\n\t\tlegato = best > 600000000;\n\t\tif (legato < 1) {\n\t\t\tif (peek(es, slot) < 0.5) {\n\t\t\t\tpoke(ea, 0, slot);\n\t\t\t\tfor (j = 0; j < 12; j += 1) { poke(ph, (noise()*0.5 + 0.5)*(j < 8), slot, j); poke(fm, 0, slot, j); }\n\t\t\t\tfor (j = 0; j < 10; j += 1) { poke(f1, 0, slot, j); }\n\t\t\t}\n\t\t\tpoke(fa, 0, slot); poke(es, 1, slot); poke(fs, 1, slot); poke(vt, 0, slot); poke(vp, n, slot); poke(vv, v, slot); poke(va, 0, slot);\n\t\t}\n\t\tpoke(vn, n, slot); poke(vg, fromtape ? 2 : 1, slot); poke(vs, s, slot);\n\t\tpoke(onnow, fromtape ? 2 : 1, n);\n\t} else {\n\t\tback = 0; bestorder = -1;\n\t\tif (mono > 0.5 && fromtape < 1) { for (i = 0; i < 128; i += 1) { if (i != n && (peek(held, i) > 0 || peek(latch, i) > 0) && peek(order, i) > bestorder) { bestorder = peek(order, i); back = i; } } }\n\t\tfor (i = 0; i < 16; i += 1) {\n\t\t\tif (peek(vn, i) == n && peek(vg, i) == (fromtape ? 2 : 1) && (fromtape < 1 || s > 50 || peek(vs, i) == s)) {\n\t\t\t\tif (back > 0) { poke(vn, back, i); }                                                    // glide back to the key that is still down\n\t\t\t\telse { poke(vg, 0, i); poke(es, 3, i); poke(fs, 3, i); }\n\t\t\t}\n\t\t}\n\t\tpoke(onnow, 0, n);\n\t}\n\tevn = evn + 1; at = 1 + wrap(evn - 1, 0, 1000);\n\tat = at*4; poke(events, n, at); poke(events, v, at + 1); poke(events, clock, at + 2); poke(events, s, at + 3); poke(events, evn, 0);\n}\n\n// ------------------------------------------------------------------------------------------------ slow controls\nks = 1 - exp(-1/(0.03*samplerate)); kb = 1 - exp(-1/(0.006*samplerate));\nbend = bend + (peek(keys, 129)*2 - bend)*kb; wheel = wheel + (peek(keys, 130) - wheel)*ks;\nton = ton + (clamp(tone, -1, 1) - ton)*ks; mot = mot + (clamp(motion, 0, 1) - mot)*ks;\nlfo1 = fract(lfo1 + 0.23/samplerate); lfo2 = fract(lfo2 + bpm/60*0.5/samplerate);\ntick = tick >= 15 ? 0 : tick + 1;\n\n// ------------------------------------------------------------------------------------------------ voices\ndryl = 0; dryr = 0; chol = 0; chor = 0; dela = 0; reva = 0; revb = 0; shin = 0;\nfor (i = 0; i < 16; i += 1) {\n\tstage = peek(es, i);\n\tif (stage > 0.5) {\n\t\tb = peek(vs, i)*48; g = peek(vg, i); vel = peek(vv, i); age = peek(vt, i);\n\t\tif (tick == 0 || age < 1) {                                                                     // ---- every 16 samples: pitch, envelopes, filters\n\t\t\tgl = peek(snd, b + 39); p = peek(vp, i); target = peek(vn, i);\n\t\t\tp = gl > 0 ? p + (target - p)*(1 - exp(-16/(gl*samplerate))) : target; poke(vp, p, i);\n\t\t\ttt = age/samplerate;\n\t\t\tvib = peek(snd, b + 29)*(clamp((tt - peek(snd, b + 31))/0.5, 0, 1)*(0.55 + mot) + wheel*2.5)*0.01;\n\t\t\tq = p + peek(snd, b + 47) + bend + vib*sin(twopi*(age/samplerate*peek(snd, b + 30) + i*0.13)) + peek(snd, b + 33)*exp(-tt/max(peek(snd, b + 34), 0.001)) + 0.03*sin(twopi*(lfo1 + i*0.37));\n\t\t\tf = 440*pow(2, (q - 69)/12)/samplerate;\n\t\t\tns = peek(snd, b + 1); det = peek(snd, b + 2)*(1 + 0.5*mot);\n\t\t\tfor (j = 0; j < ns; j += 1) { x = ns > 1 ? 2*j/(ns - 1) - 1 : 0; poke(inc, min(f*pow(2, (x + 0.11*sin(j*7.1 + i))*det/1200), 0.45), i, j); }\n\t\t\tpoke(inc, min(f, 0.45), i, 7); poke(inc, min(f, 0.45), i, 8); poke(inc, f*peek(snd, b + 7), i, 9); poke(inc, f*peek(snd, b + 10), i, 10); poke(inc, f*0.5, i, 11);\n\t\t\t// envelope speeds\n\t\t\tpoke(c, 1 - exp(-1/(max(peek(snd, b + 15), 0.0007)*0.6*samplerate)), i, 0); poke(c, 1 - exp(-3/(max(peek(snd, b + 16), 0.002)*samplerate)), i, 1); poke(c, 1 - exp(-4/(max(peek(snd, b + 18), 0.004)*samplerate)), i, 2);\n\t\t\tpoke(c, 1 - exp(-1/(max(peek(snd, b + 21), 0.0007)*0.6*samplerate)), i, 3); poke(c, 1 - exp(-3/(max(peek(snd, b + 22), 0.002)*samplerate)), i, 4); poke(c, 1 - exp(-4/(max(peek(snd, b + 24), 0.004)*samplerate)), i, 5);\n\t\t\t// filter\n\t\t\twob = sin(twopi*(peek(snd, b + 43) > 0 ? age/samplerate*peek(snd, b + 43) : lfo2) + i*0.4*(peek(snd, b + 43) > 0));\n\t\t\toct = peek(snd, b + 20)*peek(fa, i)*(0.45 + 0.55*vel) + (p - 60)/12*peek(snd, b + 26) + (vel - 0.7)*peek(snd, b + 27) + wob*peek(snd, b + 42)*(0.3 + 1.4*mot) + ton*3.2;\n\t\t\tfc = clamp(peek(snd, b + 19)*pow(2, oct), 25, min(18500, 0.45*samplerate));\n\t\t\tw = tan(pi*fc/samplerate); r = 1/(0.62 + 6*peek(snd, b + 25)); a1 = 1/(1 + w*(w + r)); poke(c, a1, i, 6); poke(c, w*a1, i, 7); poke(c, w*w*a1, i, 8);\n\t\t\tr = 1/0.60; a1 = 1/(1 + w*(w + r)); poke(c, a1, i, 9); poke(c, w*a1, i, 10); poke(c, w*w*a1, i, 11);\n\t\t\t// voice formants: ah <-> oo\n\t\t\tif (peek(snd, b + 32) > 0) {\n\t\t\t\tm = clamp(0.5 + 0.5*sin(twopi*(age/samplerate*0.19 + i*0.21))*(0.4 + mot) - 0.35 + 0.3*vel, 0, 1);\n\t\t\t\tw = tan(pi*mix(340, 760, m)/samplerate); poke(c, w, i, 12); w = tan(pi*mix(780, 1180, m)/samplerate); poke(c, w, i, 13); w = tan(pi*2750/samplerate); poke(c, w, i, 14);\n\t\t\t}\n\t\t\t// where it sits between the speakers, how loud it is\n\t\t\tpan = clamp((p - 62)/60 + 0.16*sin(i*2.4), -0.6, 0.6); poke(c, cos((pan + 1)*pi/4), i, 15); poke(c, sin((pan + 1)*pi/4), i, 16);\n\t\t\tpoke(c, peek(snd, b + 35)*(0.22 + 0.78*pow(vel, 1.4)), i, 17);\n\t\t\tpoke(c, exp(-tt/max(peek(snd, b + 9), 0.003)), i, 18); poke(c, exp(-tt/max(peek(snd, b + 12), 0.003)), i, 19);\n\t\t\tpoke(c, 1 - exp(-twopi*max(peek(snd, b + 41), 8)/samplerate), i, 20);\n\t\t}\n\t\t// envelopes\n\t\ta = peek(ea, i);\n\t\tif (stage < 1.5) { a = a + (1.25 - a)*peek(c, i, 0); if (a >= 1) { a = 1; poke(es, 2, i); } }\n\t\telse if (stage < 2.5) { a = a + (peek(snd, b + 17) - a)*peek(c, i, 1); if (a < 0.0002) { poke(es, 0, i); poke(vg, 0, i); } }\n\t\telse { a = a - a*peek(c, i, 2); if (a < 0.0002) { poke(es, 0, i); a = 0; } }\n\t\tpoke(ea, a, i);\n\t\tx = peek(fa, i); st2 = peek(fs, i);\n\t\tif (st2 < 1.5) { x = x + (1.25 - x)*peek(c, i, 3); if (x >= 1) { x = 1; poke(fs, 2, i); } }\n\t\telse if (st2 < 2.5) { x = x + (peek(snd, b + 23) - x)*peek(c, i, 4); }\n\t\telse { x = x - x*peek(c, i, 5); }\n\t\tpoke(fa, x, i);\n\n\t\t// oscillators\n\t\tl = 0; r = 0;\n\t\tlev = peek(snd, b);\n\t\tif (lev > 0) {\n\t\t\tns = peek(snd, b + 1); wid = peek(snd, b + 45); nn = lev/sqrt(ns);\n\t\t\tfor (j = 0; j < ns; j += 1) {\n\t\t\t\tdt = peek(inc, i, j); t = peek(ph, i, j) + dt; t = t >= 1 ? t - 1 : t; poke(ph, t, i, j);\n\t\t\t\ts = (2*t - 1 - blep(t, dt))*nn; x = ns > 1 ? (2*j/(ns - 1) - 1)*wid*(j - 2*floor(j/2) > 0 ? 1 : -1) : 0;\n\t\t\t\tl = l + s*(1 - x*0.5); r = r + s*(1 + x*0.5);\n\t\t\t}\n\t\t}\n\t\tlev = peek(snd, b + 3);\n\t\tif (lev > 0) {\n\t\t\tdt = peek(inc, i, 7); t = peek(ph, i, 7) + dt; t = t >= 1 ? t - 1 : t; poke(ph, t, i, 7);\n\t\t\tpw = clamp(peek(snd, b + 4) + peek(snd, b + 5)*sin(twopi*(lfo1*2 + i*0.23)), 0.06, 0.94);\n\t\t\ts = (t < pw ? 1 : -1) + blep(t, dt); t2 = t + 1 - pw; t2 = t2 >= 1 ? t2 - 1 : t2; s = (s - blep(t2, dt))*lev; l = l + s; r = r + s;\n\t\t}\n\t\tlev = peek(snd, b + 6);\n\t\tif (lev > 0) {\n\t\t\tt = peek(ph, i, 9) + peek(inc, i, 9); t = t - floor(t); poke(ph, t, i, 9); t2 = peek(ph, i, 10) + peek(inc, i, 10); t2 = t2 - floor(t2); poke(ph, t2, i, 10);\n\t\t\tt3 = peek(ph, i, 8) + peek(inc, i, 8); t3 = t3 - floor(t3); poke(ph, t3, i, 8);\n\t\t\tbright = pow(2, ton*1.6)*(0.35 + 0.9*vel);\n\t\t\ts = sin(twopi*t3 + peek(snd, b + 8)*bright*peek(c, i, 18)*sin(twopi*t) + peek(snd, b + 11)*bright*peek(c, i, 19)*sin(twopi*t2))*lev; l = l + s; r = r + s;\n\t\t}\n\t\tlev = peek(snd, b + 13);\n\t\tif (lev > 0) { t = peek(ph, i, 11) + peek(inc, i, 11); t = t >= 1 ? t - 1 : t; poke(ph, t, i, 11); s = sin(twopi*t)*lev; l = l + s; r = r + s; }\n\t\tlev = peek(snd, b + 14);\n\t\tif (lev > 0) { s = noise()*lev; l = l + s; r = r + noise()*lev; }\n\t\tfolds = peek(snd, b + 44);\n\t\tif (folds > 0) { d = 1 + folds*(1 + 2*peek(fa, i) + 1.5*mot); l = sin(l*d*1.3); r = sin(r*d*1.3); }\n\n\t\t// 24 dB low-pass\n\t\ta1 = peek(c, i, 6); a2 = peek(c, i, 7); a3 = peek(c, i, 8); b1 = peek(c, i, 9); b2 = peek(c, i, 10); b3 = peek(c, i, 11); dr = peek(snd, b + 28);\n\t\tif (dr > 0) { l = tanh(l*(1 + dr)); r = tanh(r*(1 + dr)); }\n\t\ty1 = peek(f1, i, 0); y2 = peek(f1, i, 1); u3 = l - y2; u1 = a1*y1 + a2*u3; u2 = y2 + a2*y1 + a3*u3; poke(f1, 2*u1 - y1, i, 0); poke(f1, 2*u2 - y2, i, 1); l = u2;\n\t\ty1 = peek(f1, i, 2); y2 = peek(f1, i, 3); u3 = l - y2; u1 = b1*y1 + b2*u3; u2 = y2 + b2*y1 + b3*u3; poke(f1, 2*u1 - y1, i, 2); poke(f1, 2*u2 - y2, i, 3); l = u2;\n\t\ty1 = peek(f1, i, 4); y2 = peek(f1, i, 5); u3 = r - y2; u1 = a1*y1 + a2*u3; u2 = y2 + a2*y1 + a3*u3; poke(f1, 2*u1 - y1, i, 4); poke(f1, 2*u2 - y2, i, 5); r = u2;\n\t\ty1 = peek(f1, i, 6); y2 = peek(f1, i, 7); u3 = r - y2; u1 = b1*y1 + b2*u3; u2 = y2 + b2*y1 + b3*u3; poke(f1, 2*u1 - y1, i, 6); poke(f1, 2*u2 - y2, i, 7); r = u2;\n\n\t\t// voice formants\n\t\tlev = peek(snd, b + 32);\n\t\tif (lev > 0) {\n\t\t\tsl = 0; sr2 = 0;\n\t\t\tfor (j = 0; j < 3; j += 1) {\n\t\t\t\tw = peek(c, i, 12 + j); kq = j == 0 ? 0.14 : (j == 1 ? 0.11 : 0.09); am = j == 0 ? 1 : (j == 1 ? 0.62 : 0.30); a1 = 1/(1 + w*(w + kq)); a2 = w*a1; a3 = w*a2;\n\t\t\t\ty1 = peek(fm, i, j*4); y2 = peek(fm, i, j*4 + 1); u3 = l - y2; u1 = a1*y1 + a2*u3; u2 = y2 + a2*y1 + a3*u3; poke(fm, 2*u1 - y1, i, j*4); poke(fm, 2*u2 - y2, i, j*4 + 1); sl = sl + u1*kq*am*4;\n\t\t\t\ty1 = peek(fm, i, j*4 + 2); y2 = peek(fm, i, j*4 + 3); u3 = r - y2; u1 = a1*y1 + a2*u3; u2 = y2 + a2*y1 + a3*u3; poke(fm, 2*u1 - y1, i, j*4 + 2); poke(fm, 2*u2 - y2, i, j*4 + 3); sr2 = sr2 + u1*kq*am*4;\n\t\t\t}\n\t\t\tl = mix(l, sl, lev); r = mix(r, sr2, lev);\n\t\t}\n\t\t// high-pass, amplitude\n\t\tkh = peek(c, i, 20); y1 = peek(f1, i, 8); y1 = y1 + (l - y1)*kh; poke(f1, y1, i, 8); l = l - y1; y1 = peek(f1, i, 9); y1 = y1 + (r - y1)*kh; poke(f1, y1, i, 9); r = r - y1;\n\t\tam = a*peek(c, i, 17); l = l*am*peek(c, i, 15)*1.414; r = r*am*peek(c, i, 16)*1.414;\n\t\tdryl = dryl + l; dryr = dryr + r;\n\t\tx = peek(snd, b + 36); chol = chol + l*x; chor = chor + r*x;\n\t\tx = peek(snd, b + 37); dela = dela + (l + r)*0.5*x;\n\t\tx = peek(snd, b + 38); reva = reva + l*x; revb = revb + r*x;\n\t\tshin = shin + (l + r)*peek(snd, b + 46);\n\t\tpoke(vt, age + 1, i); poke(va, peek(va, i) + 1, i);\n\t}\n}\n\nout1 = dryl; out2 = dryr; out3 = chol; out4 = chor; out5 = dela; out6 = reva; out7 = revb; out8 = shin; out9 = bpm;\n\n// ------------------------------------------------------------------------------------------------ for the picture\ntapc = tapc + 1;\nif (tapc >= 256) {\n\ttapc = 0;\n\tfor (i = 0; i < 128; i += 1) { poke(mark, 0, i); }\n\tfor (i = 0; i < 16; i += 1) {\n\t\tu = peek(es, i);\n\t\tif (u > 0.5) { n = peek(vn, i); x = peek(ea, i)*(0.25 + 0.75*peek(vv, i)); y = peek(mark, n); poke(mark, x > y ? x : y, n); }\n\t}\n\tfor (i = 0; i < 128; i += 1) { poke(tap, peek(mark, i), i); }\n\tpoke(tap, wrap(clock, 0, 1000000), 128); poke(tap, wrap(beat, 0, 4096), 129); poke(tap, jamming ? 1 : 0, 130); poke(tap, bpm, 131);\n\tpoke(tap, tapepos, 134); poke(tap, bend, 135); poke(tap, samplerate, 136); poke(tap, floor(clock/1000000), 137);\n}\n",
         "fontface": 0,
         "fontname": "<Monospaced>",
         "fontsize": 12.0
        }
       },
       {
        "box": {
         "id": "obj-2",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          30.0,
          25.0,
          45.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 1"
        }
       },
       {
        "box": {
         "id": "obj-3",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          30.0,
          790.0,
          50.0,
          22.0
         ],
         "text": "out 1"
        }
       },
       {
        "box": {
         "id": "obj-4",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          100.0,
          790.0,
          50.0,
          22.0
         ],
         "text": "out 2"
        }
       },
       {
        "box": {
         "id": "obj-5",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          170.0,
          790.0,
          50.0,
          22.0
         ],
         "text": "out 3"
        }
       },
       {
        "box": {
         "id": "obj-6",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          240.0,
          790.0,
          50.0,
          22.0
         ],
         "text": "out 4"
        }
       },
       {
        "box": {
         "id": "obj-7",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          310.0,
          790.0,
          50.0,
          22.0
         ],
         "text": "out 5"
        }
       },
       {
        "box": {
         "id": "obj-8",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          380.0,
          790.0,
          50.0,
          22.0
         ],
         "text": "out 6"
        }
       },
       {
        "box": {
         "id": "obj-9",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          450.0,
          790.0,
          50.0,
          22.0
         ],
         "text": "out 7"
        }
       },
       {
        "box": {
         "id": "obj-10",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          520.0,
          790.0,
          50.0,
          22.0
         ],
         "text": "out 8"
        }
       },
       {
        "box": {
         "id": "obj-11",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          590.0,
          790.0,
          50.0,
          22.0
         ],
         "text": "out 9"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-2",
          0
         ],
         "destination": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          0
         ],
         "destination": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          1
         ],
         "destination": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          2
         ],
         "destination": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          3
         ],
         "destination": [
          "obj-6",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          4
         ],
         "destination": [
          "obj-7",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          5
         ],
         "destination": [
          "obj-8",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          6
         ],
         "destination": [
          "obj-9",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          7
         ],
         "destination": [
          "obj-10",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          8
         ],
         "destination": [
          "obj-11",
          0
         ]
        }
       }
      ]
     }
    }
   },
   {
    "box": {
     "id": "obj-33",
     "maxclass": "newobj",
     "numinlets": 9,
     "numoutlets": 4,
     "patching_rect": [
      40.0,
      362.0,
      260.0,
      22.0
     ],
     "outlettype": [
      "signal",
      "signal",
      "signal",
      "signal"
     ],
     "text": "gen~ @title effects",
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 1,
       "revision": 5,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "dsp.gen",
      "rect": [
       80.0,
       80.0,
       1170.0,
       880.0
      ],
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "id": "obj-1",
         "maxclass": "codebox",
         "numinlets": 9,
         "numoutlets": 4,
         "patching_rect": [
          30.0,
          70.0,
          1100.0,
          700.0
         ],
         "outlettype": [
          "",
          "",
          "",
          ""
         ],
         "code": "// EFFECTS  -  ensemble chorus, echo, space with a shimmer, limiter, volume.\n// in1/in2 = the voices, in3/in4 = send to the ensemble chorus, in5 = echo, in6/in7 = space, in8 = shimmer, in9 = tempo\n// out1/out2 = to the speakers, out3/out4 = the same before the volume control (recorder)\nBuffer tap(\"hc_tap\");\nBuffer scope(\"hc_scope\");                        // the last 1024 samples of the output: the string of light on the seam\nParam space(0.5); Param motion(0.3); Param volume(0.8);\n\nHistory lfo1(0); History spc(0.5); History mot(0.3); History vol(0);\nDelay chl(4096); Delay chr(4096);\nDelay pl(131072); Delay pr(131072); History dtime(20000); History dl1(0); History dl2(0); History dh1(0); History dh2(0);\nDelay ap1(2048); Delay ap2(2048); Delay ap3(2048); Delay ap4(2048);\nDelay z1(8192); Delay z2(8192); Delay z3(8192); Delay z4(8192); Delay z5(8192); Delay z6(8192); Delay z7(8192); Delay z8(8192);\nHistory l1(0); History l2(0); History l3(0); History l4(0); History l5(0); History l6(0); History l7(0); History l8(0);\nHistory rh1(0); History rh2(0); Delay shim(16384); History shf(0); History sw(0);\nHistory hpl(0); History hpr(0); History airl(0); History airr(0); History lim(1);\nHistory scw(0); History peakl(0);\n\nbpm = max(in9, 20); reva = in6; revb = in7; dela = in5;\nks = 1 - exp(-1/(0.03*samplerate));\nspc = spc + (clamp(space, 0, 1) - spc)*ks; mot = mot + (clamp(motion, 0, 1) - mot)*ks; vol = vol + (clamp(volume, 0, 1) - vol)*ks;\nlfo1 = fract(lfo1 + 0.23/samplerate);\n\n// ------------------------------------------------------------------------------------------------ ensemble chorus\ncd = 0.0032*(0.5 + mot); w1 = lfo1*3; w2 = lfo1*23;\nd1 = (0.009 + cd*(0.7*sin(twopi*w1) + 0.12*sin(twopi*w2)))*samplerate; d2 = (0.009 + cd*(0.7*sin(twopi*(w1 + 0.333)) + 0.12*sin(twopi*(w2 + 0.333))))*samplerate; d3 = (0.009 + cd*(0.7*sin(twopi*(w1 + 0.667)) + 0.12*sin(twopi*(w2 + 0.667))))*samplerate;\nc1 = chl.read(d1); c2 = chl.read(d2); c3 = chr.read(d2); c4 = chr.read(d3); chl.write(in3); chr.write(in4);\noutl = in1 + 0.55*(c1 - c2 + 0.6*c4); outr = in2 + 0.55*(c4 - c3 + 0.6*c1);\nreva = reva + 0.3*(c1 - c2); revb = revb + 0.3*(c4 - c3);\n\n// ------------------------------------------------------------------------------------------------ echo, a dotted eighth, from side to side\ndtime = dtime + (clamp(0.75*60/bpm, 0.05, 1.9)*samplerate - dtime)*0.0002;\ne1 = pl.read(dtime); e2 = pr.read(dtime);\nkl = 1 - exp(-twopi*4200/samplerate); kh = 1 - exp(-twopi*260/samplerate);\ndl1 = dl1 + (e1 - dl1)*kl; dl2 = dl2 + (e2 - dl2)*kl; dh1 = dh1 + (dl1 - dh1)*kh; dh2 = dh2 + (dl2 - dh2)*kh;\nfb = 0.30 + 0.32*spc;\npl.write(dela + (dl2 - dh2)*fb); pr.write((dl1 - dh1)*fb*1.15);\neg = 0.25 + 0.95*spc;\noutl = outl + e1*eg*0.62; outr = outr + e2*eg*0.62; reva = reva + e1*0.35; revb = revb + e2*0.35;\n\n// ------------------------------------------------------------------------------------------------ space: diffusers, an eight-line network, an octave of shimmer\nshim.write(in8*0.5 + shf*0.42); sw = fract(sw + 1/(0.09*samplerate)); w0 = 0.09*samplerate;        // two reading heads that run at double speed\ns1 = shim.read(1 + (1 - sw)*w0); g1 = 0.5 - 0.5*cos(twopi*sw); t2 = fract(sw + 0.5); s2 = shim.read(1 + (1 - t2)*w0); shm = s1*g1 + s2*(1 - g1);\ni1 = reva + shm*0.8; i2 = revb + shm*0.8;\nrh1 = rh1 + (i1 - rh1)*(1 - exp(-twopi*160/samplerate)); rh2 = rh2 + (i2 - rh2)*(1 - exp(-twopi*160/samplerate)); i1 = i1 - rh1; i2 = i2 - rh2;\nt1 = ap1.read(347*samplerate/44100); x = i1 - 0.62*t1; ap1.write(x); i1 = t1 + 0.62*x; t1 = ap2.read(509*samplerate/44100); x = i1 - 0.62*t1; ap2.write(x); i1 = t1 + 0.62*x;\nt1 = ap3.read(389*samplerate/44100); x = i2 - 0.62*t1; ap3.write(x); i2 = t1 + 0.62*x; t1 = ap4.read(557*samplerate/44100); x = i2 - 0.62*t1; ap4.write(x); i2 = t1 + 0.62*x;\nkd = 1 - exp(-twopi*(3600 + 2600*spc)/samplerate); m1 = 7*sin(twopi*lfo1); m2 = 7*cos(twopi*lfo1);\nl1 = l1 + (z1.read(1789*samplerate/44100 + 8 + m1) - l1)*kd; l2 = l2 + (z2.read(2143*samplerate/44100 + 8 + m2) - l2)*kd; l3 = l3 + (z3.read(2503*samplerate/44100 + 8 - m1) - l3)*kd; l4 = l4 + (z4.read(2897*samplerate/44100 + 8 - m2) - l4)*kd;\nl5 = l5 + (z5.read(3251*samplerate/44100) - l5)*kd; l6 = l6 + (z6.read(3613*samplerate/44100) - l6)*kd; l7 = l7 + (z7.read(4007*samplerate/44100) - l7)*kd; l8 = l8 + (z8.read(4447*samplerate/44100) - l8)*kd;\ns1 = l1 + l2; s2 = l1 - l2; s3 = l3 + l4; s4 = l3 - l4; s5 = l5 + l6; s6 = l5 - l6; s7 = l7 + l8; s8 = l7 - l8;\nq1 = s1 + s3; q2 = s2 + s4; q3 = s1 - s3; q4 = s2 - s4; q5 = s5 + s7; q6 = s6 + s8; q7 = s5 - s7; q8 = s6 - s8;\nfbk = 0.353553*(0.80 + 0.165*spc);\nz1.write(i1 + fbk*(q1 + q5)); z2.write(i2 + fbk*(q2 + q6)); z3.write(i1 + fbk*(q3 + q7)); z4.write(i2 + fbk*(q4 + q8));\nz5.write(fbk*(q1 - q5) - i1); z6.write(fbk*(q2 - q6) - i2); z7.write(fbk*(q3 - q7) - i1); z8.write(fbk*(q4 - q8) - i2);\nwl = l1 + l3 - l5 - l7; wr = l2 + l4 - l6 - l8; shf = (wl + wr)*0.10;\nrg = 0.05 + 0.42*spc;\noutl = outl + wl*rg; outr = outr + wr*rg;\n\n// ------------------------------------------------------------------------------------------------ out: no rumble, a little air, a gentle limiter, volume\nkh = 1 - exp(-twopi*24/samplerate); hpl = hpl + (outl - hpl)*kh; hpr = hpr + (outr - hpr)*kh; outl = (outl - hpl)*0.72; outr = (outr - hpr)*0.72;\nka = 1 - exp(-twopi*4800/samplerate); airl = airl + (outl - airl)*ka; airr = airr + (outr - airr)*ka; outl = outl + 0.5*(outl - airl); outr = outr + 0.5*(outr - airr);\npk = max(abs(outl), abs(outr)); want = pk > 0.80 ? 0.80/pk : 1; lim = want < lim ? lim + (want - lim)*(1 - exp(-1/(0.0006*samplerate))) : lim + (want - lim)*(1 - exp(-1/(0.16*samplerate)));\noutl = outl*lim; outr = outr*lim; al = abs(outl); ar = abs(outr);\noutl = al < 0.85 ? outl : sign(outl)*(0.85 + 0.14*tanh((al - 0.85)/0.14)); outr = ar < 0.85 ? outr : sign(outr)*(0.85 + 0.14*tanh((ar - 0.85)/0.14));\nout1 = outl*vol*vol; out2 = outr*vol*vol; out3 = outl; out4 = outr;\n\n// ------------------------------------------------------------------------------------------------ for the picture\nscw = scw >= 1023 ? 0 : scw + 1; poke(scope, (outl + outr)*0.5, scw); poke(tap, scw, 132);\npeakl = max(pk*lim, peakl*exp(-1/(0.12*samplerate))); poke(tap, peakl, 133);\n",
         "fontface": 0,
         "fontname": "<Monospaced>",
         "fontsize": 12.0
        }
       },
       {
        "box": {
         "id": "obj-2",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          30.0,
          25.0,
          45.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 1"
        }
       },
       {
        "box": {
         "id": "obj-3",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          100.0,
          25.0,
          45.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 2"
        }
       },
       {
        "box": {
         "id": "obj-4",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          170.0,
          25.0,
          45.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 3"
        }
       },
       {
        "box": {
         "id": "obj-5",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          240.0,
          25.0,
          45.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 4"
        }
       },
       {
        "box": {
         "id": "obj-6",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          310.0,
          25.0,
          45.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 5"
        }
       },
       {
        "box": {
         "id": "obj-7",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          380.0,
          25.0,
          45.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 6"
        }
       },
       {
        "box": {
         "id": "obj-8",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          450.0,
          25.0,
          45.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 7"
        }
       },
       {
        "box": {
         "id": "obj-9",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          520.0,
          25.0,
          45.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 8"
        }
       },
       {
        "box": {
         "id": "obj-10",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          590.0,
          25.0,
          45.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 9"
        }
       },
       {
        "box": {
         "id": "obj-11",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          30.0,
          790.0,
          50.0,
          22.0
         ],
         "text": "out 1"
        }
       },
       {
        "box": {
         "id": "obj-12",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          100.0,
          790.0,
          50.0,
          22.0
         ],
         "text": "out 2"
        }
       },
       {
        "box": {
         "id": "obj-13",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          170.0,
          790.0,
          50.0,
          22.0
         ],
         "text": "out 3"
        }
       },
       {
        "box": {
         "id": "obj-14",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          240.0,
          790.0,
          50.0,
          22.0
         ],
         "text": "out 4"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-2",
          0
         ],
         "destination": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-3",
          0
         ],
         "destination": [
          "obj-1",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-4",
          0
         ],
         "destination": [
          "obj-1",
          2
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-5",
          0
         ],
         "destination": [
          "obj-1",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-6",
          0
         ],
         "destination": [
          "obj-1",
          4
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-7",
          0
         ],
         "destination": [
          "obj-1",
          5
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-8",
          0
         ],
         "destination": [
          "obj-1",
          6
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-9",
          0
         ],
         "destination": [
          "obj-1",
          7
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-10",
          0
         ],
         "destination": [
          "obj-1",
          8
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          0
         ],
         "destination": [
          "obj-11",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          1
         ],
         "destination": [
          "obj-12",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          2
         ],
         "destination": [
          "obj-13",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          3
         ],
         "destination": [
          "obj-14",
          0
         ]
        }
       }
      ]
     }
    }
   },
   {
    "box": {
     "id": "obj-34",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      320.0,
      296.0,
      250.0,
      55.96
     ],
     "text": "Keys, arpeggio, tape, 16 voices with 8 sounds;\nthen ensemble, echo, space, limiter. Everything\nthat must be in time happens in these two.",
     "fontsize": 12.0,
     "textcolor": [
      0.6,
      0.65,
      0.72,
      1.0
     ],
     "linecount": 3
    }
   },
   {
    "box": {
     "id": "obj-35",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      40.0,
      394.0,
      300.0,
      39.64
     ],
     "text": "Shared memory. The names say what is inside;\nthe list is at the top of source/voices.genexpr.",
     "fontsize": 12.0,
     "textcolor": [
      0.6,
      0.65,
      0.72,
      1.0
     ],
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "obj-36",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      40.0,
      440.0,
      240.0,
      22.0
     ],
     "outlettype": [
      "float",
      "bang"
     ],
     "text": "buffer~ hc_keys @samps 160"
    }
   },
   {
    "box": {
     "id": "obj-37",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      300.0,
      440.0,
      240.0,
      22.0
     ],
     "outlettype": [
      "float",
      "bang"
     ],
     "text": "buffer~ hc_map @samps 640"
    }
   },
   {
    "box": {
     "id": "obj-38",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      40.0,
      468.0,
      240.0,
      22.0
     ],
     "outlettype": [
      "float",
      "bang"
     ],
     "text": "buffer~ hc_sounds @samps 384"
    }
   },
   {
    "box": {
     "id": "obj-39",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      300.0,
      468.0,
      240.0,
      22.0
     ],
     "outlettype": [
      "float",
      "bang"
     ],
     "text": "buffer~ hc_tape @samps 16384"
    }
   },
   {
    "box": {
     "id": "obj-40",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      40.0,
      496.0,
      240.0,
      22.0
     ],
     "outlettype": [
      "float",
      "bang"
     ],
     "text": "buffer~ hc_events @samps 4096"
    }
   },
   {
    "box": {
     "id": "obj-41",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      300.0,
      496.0,
      240.0,
      22.0
     ],
     "outlettype": [
      "float",
      "bang"
     ],
     "text": "buffer~ hc_tap @samps 160"
    }
   },
   {
    "box": {
     "id": "obj-42",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      40.0,
      524.0,
      240.0,
      22.0
     ],
     "outlettype": [
      "float",
      "bang"
     ],
     "text": "buffer~ hc_scope @samps 1024"
    }
   },
   {
    "box": {
     "id": "obj-43",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      300.0,
      524.0,
      240.0,
      22.0
     ],
     "outlettype": [
      "float",
      "bang"
     ],
     "text": "buffer~ jam_clock @samps 16"
    }
   },
   {
    "box": {
     "id": "obj-44",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      40.0,
      600.0,
      90.0,
      22.0
     ],
     "outlettype": [
      "",
      "",
      ""
     ],
     "text": "route on rec"
    }
   },
   {
    "box": {
     "id": "obj-45",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      40.0,
      632.0,
      84.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "start"
    }
   },
   {
    "box": {
     "id": "obj-46",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 0,
     "patching_rect": [
      40.0,
      700.0,
      70.0,
      22.0
     ],
     "text": "dac~ 1 2"
    }
   },
   {
    "box": {
     "id": "obj-47",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      180.0,
      700.0,
      84.0,
      22.0
     ],
     "outlettype": [
      "signal"
     ],
     "text": "sfrecord~ 2"
    }
   },
   {
    "box": {
     "id": "obj-48",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      280.0,
      696.0,
      280.0,
      39.64
     ],
     "text": "REC writes recordings/<name>.wav here;\nholochord.js writes the .mid next to it",
     "fontsize": 12.0,
     "textcolor": [
      0.6,
      0.65,
      0.72,
      1.0
     ],
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "obj-49",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "patching_rect": [
      40.0,
      570.0,
      80.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "r hc_audio"
    }
   },
   {
    "box": {
     "id": "obj-51",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      32.0,
      916.0,
      420.0,
      24.68
     ],
     "text": "3  MIDI",
     "fontsize": 13.0,
     "textcolor": [
      0.52,
      0.78,
      1.0,
      1.0
     ],
     "linecount": 1,
     "fontface": 1
    }
   },
   {
    "box": {
     "id": "obj-52",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 9,
     "patching_rect": [
      40.0,
      982.0,
      330.0,
      22.0
     ],
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "text": "route in1 in2 in3 in4 out send alloff scan"
    }
   },
   {
    "box": {
     "id": "obj-53",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "patching_rect": [
      40.0,
      950.0,
      74.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "r hc_midi"
    }
   },
   {
    "box": {
     "id": "obj-54",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      40.0,
      1046.0,
      74.0,
      22.0
     ],
     "text": "s hc_back"
    }
   },
   {
    "box": {
     "id": "obj-55",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      40.0,
      1014.0,
      70.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "p midi_in",
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 1,
       "revision": 5,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       120.0,
       120.0,
       820.0,
       380.0
      ],
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "id": "obj-1",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20.0,
          8.0,
          760.0,
          23.32
         ],
         "text": "Notes go straight into buffer~ hc_keys (0-127 = velocity of each key, 128 = pedal, 129 = pitch bend, 130 = mod wheel).",
         "fontsize": 12.0,
         "textcolor": [
          0.86,
          0.93,
          1.0,
          1.0
         ],
         "linecount": 1
        }
       },
       {
        "box": {
         "id": "obj-2",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          30.0,
          40.0,
          30.0,
          30.0
         ],
         "outlettype": [
          ""
         ],
         "comment": "port <name>"
        }
       },
       {
        "box": {
         "id": "obj-3",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          30.0,
          80.0,
          90.0,
          22.0
         ],
         "outlettype": [
          "int"
         ],
         "text": "midiin none"
        }
       },
       {
        "box": {
         "id": "obj-4",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 8,
         "patching_rect": [
          30.0,
          112.0,
          200.0,
          22.0
         ],
         "outlettype": [
          "",
          "",
          "",
          "",
          "",
          "",
          "",
          ""
         ],
         "text": "midiparse @hires 1"
        }
       },
       {
        "box": {
         "id": "obj-5",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          30.0,
          160.0,
          80.0,
          22.0
         ],
         "outlettype": [
          "int",
          "int"
         ],
         "text": "unpack 0 0"
        }
       },
       {
        "box": {
         "id": "obj-6",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          91.0,
          190.0,
          50.0,
          22.0
         ],
         "outlettype": [
          "float"
         ],
         "text": "/ 127."
        }
       },
       {
        "box": {
         "id": "obj-7",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          30.0,
          222.0,
          80.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "pack 0 0."
        }
       },
       {
        "box": {
         "id": "obj-8",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          200.0,
          160.0,
          50.0,
          22.0
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "t l l"
        }
       },
       {
        "box": {
         "id": "obj-9",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 3,
         "patching_rect": [
          200.0,
          190.0,
          80.0,
          22.0
         ],
         "outlettype": [
          "",
          "",
          ""
         ],
         "text": "route 64 1"
        }
       },
       {
        "box": {
         "id": "obj-10",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          200.0,
          222.0,
          50.0,
          22.0
         ],
         "outlettype": [
          "float"
         ],
         "text": "/ 127."
        }
       },
       {
        "box": {
         "id": "obj-11",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          260.0,
          222.0,
          50.0,
          22.0
         ],
         "outlettype": [
          "float"
         ],
         "text": "/ 127."
        }
       },
       {
        "box": {
         "id": "obj-12",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          400.0,
          222.0,
          84.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "prepend 129"
        }
       },
       {
        "box": {
         "id": "obj-13",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          200.0,
          252.0,
          53.599999999999994,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "128 $1"
        }
       },
       {
        "box": {
         "id": "obj-14",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          260.0,
          252.0,
          53.599999999999994,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "130 $1"
        }
       },
       {
        "box": {
         "id": "obj-15",
         "maxclass": "newobj",
         "numinlets": 3,
         "numoutlets": 1,
         "patching_rect": [
          30.0,
          300.0,
          100.0,
          22.0
         ],
         "outlettype": [
          "float"
         ],
         "text": "peek~ hc_keys"
        }
       },
       {
        "box": {
         "id": "obj-16",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          520.0,
          300.0,
          30.0,
          30.0
         ],
         "comment": "controllers, for the sliders"
        }
       },
       {
        "box": {
         "id": "obj-17",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          520.0,
          222.0,
          84.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "prepend ctl"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-2",
          0
         ],
         "destination": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-3",
          0
         ],
         "destination": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-4",
          0
         ],
         "destination": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-5",
          1
         ],
         "destination": [
          "obj-6",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-6",
          0
         ],
         "destination": [
          "obj-7",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-5",
          0
         ],
         "destination": [
          "obj-7",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-4",
          2
         ],
         "destination": [
          "obj-8",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-8",
          0
         ],
         "destination": [
          "obj-9",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-9",
          0
         ],
         "destination": [
          "obj-10",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-9",
          1
         ],
         "destination": [
          "obj-11",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-10",
          0
         ],
         "destination": [
          "obj-13",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-11",
          0
         ],
         "destination": [
          "obj-14",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-4",
          5
         ],
         "destination": [
          "obj-12",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-7",
          0
         ],
         "destination": [
          "obj-15",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-13",
          0
         ],
         "destination": [
          "obj-15",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-14",
          0
         ],
         "destination": [
          "obj-15",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-12",
          0
         ],
         "destination": [
          "obj-15",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-8",
          1
         ],
         "destination": [
          "obj-17",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-17",
          0
         ],
         "destination": [
          "obj-16",
          0
         ]
        }
       }
      ]
     }
    }
   },
   {
    "box": {
     "id": "obj-56",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      124.0,
      1014.0,
      70.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "p midi_in",
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 1,
       "revision": 5,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       120.0,
       120.0,
       820.0,
       380.0
      ],
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "id": "obj-1",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20.0,
          8.0,
          760.0,
          23.32
         ],
         "text": "Notes go straight into buffer~ hc_keys (0-127 = velocity of each key, 128 = pedal, 129 = pitch bend, 130 = mod wheel).",
         "fontsize": 12.0,
         "textcolor": [
          0.86,
          0.93,
          1.0,
          1.0
         ],
         "linecount": 1
        }
       },
       {
        "box": {
         "id": "obj-2",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          30.0,
          40.0,
          30.0,
          30.0
         ],
         "outlettype": [
          ""
         ],
         "comment": "port <name>"
        }
       },
       {
        "box": {
         "id": "obj-3",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          30.0,
          80.0,
          90.0,
          22.0
         ],
         "outlettype": [
          "int"
         ],
         "text": "midiin none"
        }
       },
       {
        "box": {
         "id": "obj-4",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 8,
         "patching_rect": [
          30.0,
          112.0,
          200.0,
          22.0
         ],
         "outlettype": [
          "",
          "",
          "",
          "",
          "",
          "",
          "",
          ""
         ],
         "text": "midiparse @hires 1"
        }
       },
       {
        "box": {
         "id": "obj-5",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          30.0,
          160.0,
          80.0,
          22.0
         ],
         "outlettype": [
          "int",
          "int"
         ],
         "text": "unpack 0 0"
        }
       },
       {
        "box": {
         "id": "obj-6",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          91.0,
          190.0,
          50.0,
          22.0
         ],
         "outlettype": [
          "float"
         ],
         "text": "/ 127."
        }
       },
       {
        "box": {
         "id": "obj-7",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          30.0,
          222.0,
          80.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "pack 0 0."
        }
       },
       {
        "box": {
         "id": "obj-8",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          200.0,
          160.0,
          50.0,
          22.0
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "t l l"
        }
       },
       {
        "box": {
         "id": "obj-9",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 3,
         "patching_rect": [
          200.0,
          190.0,
          80.0,
          22.0
         ],
         "outlettype": [
          "",
          "",
          ""
         ],
         "text": "route 64 1"
        }
       },
       {
        "box": {
         "id": "obj-10",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          200.0,
          222.0,
          50.0,
          22.0
         ],
         "outlettype": [
          "float"
         ],
         "text": "/ 127."
        }
       },
       {
        "box": {
         "id": "obj-11",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          260.0,
          222.0,
          50.0,
          22.0
         ],
         "outlettype": [
          "float"
         ],
         "text": "/ 127."
        }
       },
       {
        "box": {
         "id": "obj-12",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          400.0,
          222.0,
          84.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "prepend 129"
        }
       },
       {
        "box": {
         "id": "obj-13",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          200.0,
          252.0,
          53.599999999999994,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "128 $1"
        }
       },
       {
        "box": {
         "id": "obj-14",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          260.0,
          252.0,
          53.599999999999994,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "130 $1"
        }
       },
       {
        "box": {
         "id": "obj-15",
         "maxclass": "newobj",
         "numinlets": 3,
         "numoutlets": 1,
         "patching_rect": [
          30.0,
          300.0,
          100.0,
          22.0
         ],
         "outlettype": [
          "float"
         ],
         "text": "peek~ hc_keys"
        }
       },
       {
        "box": {
         "id": "obj-16",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          520.0,
          300.0,
          30.0,
          30.0
         ],
         "comment": "controllers, for the sliders"
        }
       },
       {
        "box": {
         "id": "obj-17",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          520.0,
          222.0,
          84.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "prepend ctl"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-2",
          0
         ],
         "destination": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-3",
          0
         ],
         "destination": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-4",
          0
         ],
         "destination": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-5",
          1
         ],
         "destination": [
          "obj-6",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-6",
          0
         ],
         "destination": [
          "obj-7",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-5",
          0
         ],
         "destination": [
          "obj-7",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-4",
          2
         ],
         "destination": [
          "obj-8",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-8",
          0
         ],
         "destination": [
          "obj-9",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-9",
          0
         ],
         "destination": [
          "obj-10",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-9",
          1
         ],
         "destination": [
          "obj-11",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-10",
          0
         ],
         "destination": [
          "obj-13",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-11",
          0
         ],
         "destination": [
          "obj-14",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-4",
          5
         ],
         "destination": [
          "obj-12",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-7",
          0
         ],
         "destination": [
          "obj-15",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-13",
          0
         ],
         "destination": [
          "obj-15",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-14",
          0
         ],
         "destination": [
          "obj-15",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-12",
          0
         ],
         "destination": [
          "obj-15",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-8",
          1
         ],
         "destination": [
          "obj-17",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-17",
          0
         ],
         "destination": [
          "obj-16",
          0
         ]
        }
       }
      ]
     }
    }
   },
   {
    "box": {
     "id": "obj-57",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      208.0,
      1014.0,
      70.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "p midi_in",
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 1,
       "revision": 5,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       120.0,
       120.0,
       820.0,
       380.0
      ],
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "id": "obj-1",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20.0,
          8.0,
          760.0,
          23.32
         ],
         "text": "Notes go straight into buffer~ hc_keys (0-127 = velocity of each key, 128 = pedal, 129 = pitch bend, 130 = mod wheel).",
         "fontsize": 12.0,
         "textcolor": [
          0.86,
          0.93,
          1.0,
          1.0
         ],
         "linecount": 1
        }
       },
       {
        "box": {
         "id": "obj-2",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          30.0,
          40.0,
          30.0,
          30.0
         ],
         "outlettype": [
          ""
         ],
         "comment": "port <name>"
        }
       },
       {
        "box": {
         "id": "obj-3",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          30.0,
          80.0,
          90.0,
          22.0
         ],
         "outlettype": [
          "int"
         ],
         "text": "midiin none"
        }
       },
       {
        "box": {
         "id": "obj-4",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 8,
         "patching_rect": [
          30.0,
          112.0,
          200.0,
          22.0
         ],
         "outlettype": [
          "",
          "",
          "",
          "",
          "",
          "",
          "",
          ""
         ],
         "text": "midiparse @hires 1"
        }
       },
       {
        "box": {
         "id": "obj-5",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          30.0,
          160.0,
          80.0,
          22.0
         ],
         "outlettype": [
          "int",
          "int"
         ],
         "text": "unpack 0 0"
        }
       },
       {
        "box": {
         "id": "obj-6",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          91.0,
          190.0,
          50.0,
          22.0
         ],
         "outlettype": [
          "float"
         ],
         "text": "/ 127."
        }
       },
       {
        "box": {
         "id": "obj-7",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          30.0,
          222.0,
          80.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "pack 0 0."
        }
       },
       {
        "box": {
         "id": "obj-8",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          200.0,
          160.0,
          50.0,
          22.0
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "t l l"
        }
       },
       {
        "box": {
         "id": "obj-9",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 3,
         "patching_rect": [
          200.0,
          190.0,
          80.0,
          22.0
         ],
         "outlettype": [
          "",
          "",
          ""
         ],
         "text": "route 64 1"
        }
       },
       {
        "box": {
         "id": "obj-10",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          200.0,
          222.0,
          50.0,
          22.0
         ],
         "outlettype": [
          "float"
         ],
         "text": "/ 127."
        }
       },
       {
        "box": {
         "id": "obj-11",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          260.0,
          222.0,
          50.0,
          22.0
         ],
         "outlettype": [
          "float"
         ],
         "text": "/ 127."
        }
       },
       {
        "box": {
         "id": "obj-12",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          400.0,
          222.0,
          84.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "prepend 129"
        }
       },
       {
        "box": {
         "id": "obj-13",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          200.0,
          252.0,
          53.599999999999994,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "128 $1"
        }
       },
       {
        "box": {
         "id": "obj-14",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          260.0,
          252.0,
          53.599999999999994,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "130 $1"
        }
       },
       {
        "box": {
         "id": "obj-15",
         "maxclass": "newobj",
         "numinlets": 3,
         "numoutlets": 1,
         "patching_rect": [
          30.0,
          300.0,
          100.0,
          22.0
         ],
         "outlettype": [
          "float"
         ],
         "text": "peek~ hc_keys"
        }
       },
       {
        "box": {
         "id": "obj-16",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          520.0,
          300.0,
          30.0,
          30.0
         ],
         "comment": "controllers, for the sliders"
        }
       },
       {
        "box": {
         "id": "obj-17",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          520.0,
          222.0,
          84.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "prepend ctl"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-2",
          0
         ],
         "destination": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-3",
          0
         ],
         "destination": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-4",
          0
         ],
         "destination": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-5",
          1
         ],
         "destination": [
          "obj-6",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-6",
          0
         ],
         "destination": [
          "obj-7",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-5",
          0
         ],
         "destination": [
          "obj-7",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-4",
          2
         ],
         "destination": [
          "obj-8",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-8",
          0
         ],
         "destination": [
          "obj-9",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-9",
          0
         ],
         "destination": [
          "obj-10",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-9",
          1
         ],
         "destination": [
          "obj-11",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-10",
          0
         ],
         "destination": [
          "obj-13",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-11",
          0
         ],
         "destination": [
          "obj-14",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-4",
          5
         ],
         "destination": [
          "obj-12",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-7",
          0
         ],
         "destination": [
          "obj-15",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-13",
          0
         ],
         "destination": [
          "obj-15",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-14",
          0
         ],
         "destination": [
          "obj-15",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-12",
          0
         ],
         "destination": [
          "obj-15",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-8",
          1
         ],
         "destination": [
          "obj-17",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-17",
          0
         ],
         "destination": [
          "obj-16",
          0
         ]
        }
       }
      ]
     }
    }
   },
   {
    "box": {
     "id": "obj-58",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      292.0,
      1014.0,
      70.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "p midi_in",
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 1,
       "revision": 5,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       120.0,
       120.0,
       820.0,
       380.0
      ],
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "id": "obj-1",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20.0,
          8.0,
          760.0,
          23.32
         ],
         "text": "Notes go straight into buffer~ hc_keys (0-127 = velocity of each key, 128 = pedal, 129 = pitch bend, 130 = mod wheel).",
         "fontsize": 12.0,
         "textcolor": [
          0.86,
          0.93,
          1.0,
          1.0
         ],
         "linecount": 1
        }
       },
       {
        "box": {
         "id": "obj-2",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          30.0,
          40.0,
          30.0,
          30.0
         ],
         "outlettype": [
          ""
         ],
         "comment": "port <name>"
        }
       },
       {
        "box": {
         "id": "obj-3",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          30.0,
          80.0,
          90.0,
          22.0
         ],
         "outlettype": [
          "int"
         ],
         "text": "midiin none"
        }
       },
       {
        "box": {
         "id": "obj-4",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 8,
         "patching_rect": [
          30.0,
          112.0,
          200.0,
          22.0
         ],
         "outlettype": [
          "",
          "",
          "",
          "",
          "",
          "",
          "",
          ""
         ],
         "text": "midiparse @hires 1"
        }
       },
       {
        "box": {
         "id": "obj-5",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          30.0,
          160.0,
          80.0,
          22.0
         ],
         "outlettype": [
          "int",
          "int"
         ],
         "text": "unpack 0 0"
        }
       },
       {
        "box": {
         "id": "obj-6",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          91.0,
          190.0,
          50.0,
          22.0
         ],
         "outlettype": [
          "float"
         ],
         "text": "/ 127."
        }
       },
       {
        "box": {
         "id": "obj-7",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          30.0,
          222.0,
          80.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "pack 0 0."
        }
       },
       {
        "box": {
         "id": "obj-8",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          200.0,
          160.0,
          50.0,
          22.0
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "t l l"
        }
       },
       {
        "box": {
         "id": "obj-9",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 3,
         "patching_rect": [
          200.0,
          190.0,
          80.0,
          22.0
         ],
         "outlettype": [
          "",
          "",
          ""
         ],
         "text": "route 64 1"
        }
       },
       {
        "box": {
         "id": "obj-10",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          200.0,
          222.0,
          50.0,
          22.0
         ],
         "outlettype": [
          "float"
         ],
         "text": "/ 127."
        }
       },
       {
        "box": {
         "id": "obj-11",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          260.0,
          222.0,
          50.0,
          22.0
         ],
         "outlettype": [
          "float"
         ],
         "text": "/ 127."
        }
       },
       {
        "box": {
         "id": "obj-12",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          400.0,
          222.0,
          84.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "prepend 129"
        }
       },
       {
        "box": {
         "id": "obj-13",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          200.0,
          252.0,
          53.599999999999994,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "128 $1"
        }
       },
       {
        "box": {
         "id": "obj-14",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          260.0,
          252.0,
          53.599999999999994,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "130 $1"
        }
       },
       {
        "box": {
         "id": "obj-15",
         "maxclass": "newobj",
         "numinlets": 3,
         "numoutlets": 1,
         "patching_rect": [
          30.0,
          300.0,
          100.0,
          22.0
         ],
         "outlettype": [
          "float"
         ],
         "text": "peek~ hc_keys"
        }
       },
       {
        "box": {
         "id": "obj-16",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          520.0,
          300.0,
          30.0,
          30.0
         ],
         "comment": "controllers, for the sliders"
        }
       },
       {
        "box": {
         "id": "obj-17",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          520.0,
          222.0,
          84.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "prepend ctl"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-2",
          0
         ],
         "destination": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-3",
          0
         ],
         "destination": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-4",
          0
         ],
         "destination": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-5",
          1
         ],
         "destination": [
          "obj-6",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-6",
          0
         ],
         "destination": [
          "obj-7",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-5",
          0
         ],
         "destination": [
          "obj-7",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-4",
          2
         ],
         "destination": [
          "obj-8",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-8",
          0
         ],
         "destination": [
          "obj-9",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-9",
          0
         ],
         "destination": [
          "obj-10",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-9",
          1
         ],
         "destination": [
          "obj-11",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-10",
          0
         ],
         "destination": [
          "obj-13",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-11",
          0
         ],
         "destination": [
          "obj-14",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-4",
          5
         ],
         "destination": [
          "obj-12",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-7",
          0
         ],
         "destination": [
          "obj-15",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-13",
          0
         ],
         "destination": [
          "obj-15",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-14",
          0
         ],
         "destination": [
          "obj-15",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-12",
          0
         ],
         "destination": [
          "obj-15",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-8",
          1
         ],
         "destination": [
          "obj-17",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-17",
          0
         ],
         "destination": [
          "obj-16",
          0
         ]
        }
       }
      ]
     }
    }
   },
   {
    "box": {
     "id": "obj-59",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      420.0,
      1046.0,
      76.0,
      22.0
     ],
     "text": "p midi_out",
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 1,
       "revision": 5,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       120.0,
       120.0,
       960.0,
       700.0
      ],
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "id": "obj-1",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20.0,
          8.0,
          860.0,
          23.32
         ],
         "text": "The engine writes every note it starts or stops into buffer~ hc_events: [0] = counter, event n at 4 * (1 + n % 1000) = note, velocity ...",
         "fontsize": 12.0,
         "textcolor": [
          0.86,
          0.93,
          1.0,
          1.0
         ],
         "linecount": 1
        }
       },
       {
        "box": {
         "id": "obj-2",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          30.0,
          40.0,
          30.0,
          30.0
         ],
         "outlettype": [
          ""
         ],
         "comment": "send 0/1, port <name>, alloff"
        }
       },
       {
        "box": {
         "id": "obj-3",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 4,
         "patching_rect": [
          30.0,
          80.0,
          160.0,
          22.0
         ],
         "outlettype": [
          "",
          "",
          "",
          ""
         ],
         "text": "route send out alloff"
        }
       },
       {
        "box": {
         "id": "obj-4",
         "maxclass": "toggle",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          30.0,
          110.0,
          24.0,
          24.0
         ],
         "outlettype": [
          "int"
         ],
         "parameter_enable": 0
        }
       },
       {
        "box": {
         "id": "obj-5",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          30.0,
          142.0,
          60.0,
          22.0
         ],
         "outlettype": [
          "bang"
         ],
         "text": "metro 1"
        }
       },
       {
        "box": {
         "id": "obj-6",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          30.0,
          174.0,
          60.0,
          22.0
         ],
         "outlettype": [
          "bang",
          "bang"
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "obj-7",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          120.0,
          174.0,
          32.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "0"
        }
       },
       {
        "box": {
         "id": "obj-8",
         "maxclass": "newobj",
         "numinlets": 3,
         "numoutlets": 1,
         "patching_rect": [
          120.0,
          204.0,
          110.0,
          22.0
         ],
         "outlettype": [
          "float"
         ],
         "text": "peek~ hc_events"
        }
       },
       {
        "box": {
         "id": "obj-9",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 3,
         "patching_rect": [
          30.0,
          236.0,
          60.0,
          22.0
         ],
         "outlettype": [
          "bang",
          "bang",
          "int"
         ],
         "text": "uzi 12"
        }
       },
       {
        "box": {
         "id": "obj-10",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          30.0,
          268.0,
          40.0,
          22.0
         ],
         "outlettype": [
          "int"
         ],
         "text": "i"
        }
       },
       {
        "box": {
         "id": "obj-11",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          30.0,
          298.0,
          50.0,
          22.0
         ],
         "outlettype": [
          "int"
         ],
         "text": "- 0"
        }
       },
       {
        "box": {
         "id": "obj-13",
         "maxclass": "newobj",
         "numinlets": 3,
         "numoutlets": 2,
         "patching_rect": [
          30.0,
          328.0,
          90.0,
          22.0
         ],
         "outlettype": [
          "int",
          "int"
         ],
         "text": "split -900 -1"
        }
       },
       {
        "box": {
         "id": "obj-14",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          30.0,
          358.0,
          40.0,
          22.0
         ],
         "outlettype": [
          "bang"
         ],
         "text": "t b"
        }
       },
       {
        "box": {
         "id": "obj-15",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "patching_rect": [
          140.0,
          358.0,
          50.0,
          22.0
         ],
         "outlettype": [
          "bang",
          ""
         ],
         "text": "sel 0"
        }
       },
       {
        "box": {
         "id": "obj-16",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          175.0,
          388.0,
          40.0,
          22.0
         ],
         "outlettype": [
          "bang"
         ],
         "text": "t b"
        }
       },
       {
        "box": {
         "id": "obj-17",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          250.0,
          388.0,
          40.0,
          22.0
         ],
         "outlettype": [
          "int"
         ],
         "text": "i"
        }
       },
       {
        "box": {
         "id": "obj-18",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          30.0,
          388.0,
          40.0,
          22.0
         ],
         "outlettype": [
          "int"
         ],
         "text": "i"
        }
       },
       {
        "box": {
         "id": "obj-19",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          30.0,
          418.0,
          60.0,
          22.0
         ],
         "outlettype": [
          "int",
          "int"
         ],
         "text": "t i i"
        }
       },
       {
        "box": {
         "id": "obj-20",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          110.0,
          448.0,
          40.0,
          22.0
         ],
         "outlettype": [
          "int"
         ],
         "text": "+ 1"
        }
       },
       {
        "box": {
         "id": "obj-21",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          30.0,
          478.0,
          180.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "expr 4 * (1 + $i1 % 1000)"
        }
       },
       {
        "box": {
         "id": "obj-22",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          30.0,
          508.0,
          60.0,
          22.0
         ],
         "outlettype": [
          "int",
          "int"
         ],
         "text": "t i i"
        }
       },
       {
        "box": {
         "id": "obj-23",
         "maxclass": "newobj",
         "numinlets": 3,
         "numoutlets": 1,
         "patching_rect": [
          30.0,
          568.0,
          110.0,
          22.0
         ],
         "outlettype": [
          "float"
         ],
         "text": "peek~ hc_events"
        }
       },
       {
        "box": {
         "id": "obj-24",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          170.0,
          538.0,
          40.0,
          22.0
         ],
         "outlettype": [
          "int"
         ],
         "text": "+ 1"
        }
       },
       {
        "box": {
         "id": "obj-25",
         "maxclass": "newobj",
         "numinlets": 3,
         "numoutlets": 1,
         "patching_rect": [
          170.0,
          568.0,
          110.0,
          22.0
         ],
         "outlettype": [
          "float"
         ],
         "text": "peek~ hc_events"
        }
       },
       {
        "box": {
         "id": "obj-26",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          170.0,
          598.0,
          200.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "expr ceil($f1 * 127. - 0.02)"
        }
       },
       {
        "box": {
         "id": "obj-27",
         "maxclass": "newobj",
         "numinlets": 3,
         "numoutlets": 0,
         "patching_rect": [
          30.0,
          640.0,
          100.0,
          22.0
         ],
         "text": "noteout none"
        }
       },
       {
        "box": {
         "id": "obj-28",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          420.0,
          110.0,
          47.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "123 0"
        }
       },
       {
        "box": {
         "id": "obj-29",
         "maxclass": "newobj",
         "numinlets": 3,
         "numoutlets": 0,
         "patching_rect": [
          420.0,
          172.0,
          90.0,
          22.0
         ],
         "text": "ctlout none"
        }
       },
       {
        "box": {
         "id": "obj-30",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          420.0,
          142.0,
          80.0,
          22.0
         ],
         "outlettype": [
          "int",
          "int"
         ],
         "text": "unpack 0 0"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-2",
          0
         ],
         "destination": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-3",
          0
         ],
         "destination": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-4",
          0
         ],
         "destination": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-5",
          0
         ],
         "destination": [
          "obj-6",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-6",
          1
         ],
         "destination": [
          "obj-7",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-7",
          0
         ],
         "destination": [
          "obj-8",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-6",
          0
         ],
         "destination": [
          "obj-9",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-9",
          0
         ],
         "destination": [
          "obj-10",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-10",
          0
         ],
         "destination": [
          "obj-11",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-8",
          0
         ],
         "destination": [
          "obj-11",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-11",
          0
         ],
         "destination": [
          "obj-13",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-13",
          0
         ],
         "destination": [
          "obj-14",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-13",
          1
         ],
         "destination": [
          "obj-15",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-15",
          1
         ],
         "destination": [
          "obj-16",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-16",
          0
         ],
         "destination": [
          "obj-17",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-8",
          0
         ],
         "destination": [
          "obj-17",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-17",
          0
         ],
         "destination": [
          "obj-10",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-14",
          0
         ],
         "destination": [
          "obj-18",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-10",
          0
         ],
         "destination": [
          "obj-18",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-18",
          0
         ],
         "destination": [
          "obj-19",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-19",
          1
         ],
         "destination": [
          "obj-20",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-20",
          0
         ],
         "destination": [
          "obj-10",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-19",
          0
         ],
         "destination": [
          "obj-21",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-21",
          0
         ],
         "destination": [
          "obj-22",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-22",
          0
         ],
         "destination": [
          "obj-23",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-22",
          1
         ],
         "destination": [
          "obj-24",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-24",
          0
         ],
         "destination": [
          "obj-25",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-25",
          0
         ],
         "destination": [
          "obj-26",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-26",
          0
         ],
         "destination": [
          "obj-27",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-23",
          0
         ],
         "destination": [
          "obj-27",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-3",
          1
         ],
         "destination": [
          "obj-27",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-3",
          2
         ],
         "destination": [
          "obj-28",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-28",
          0
         ],
         "destination": [
          "obj-30",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-30",
          1
         ],
         "destination": [
          "obj-29",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-30",
          0
         ],
         "destination": [
          "obj-29",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-3",
          1
         ],
         "destination": [
          "obj-29",
          0
         ]
        }
       }
      ]
     }
    }
   },
   {
    "box": {
     "id": "obj-60",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      420.0,
      1014.0,
      92.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend out"
    }
   },
   {
    "box": {
     "id": "obj-61",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      520.0,
      1014.0,
      92.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend send"
    }
   },
   {
    "box": {
     "id": "obj-62",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      620.0,
      1014.0,
      60.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "alloff"
    }
   },
   {
    "box": {
     "id": "obj-63",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      40.0,
      928.0,
      320.0,
      23.32
     ],
     "text": "four input ports; notes go straight to the engine",
     "fontsize": 12.0,
     "textcolor": [
      0.6,
      0.65,
      0.72,
      1.0
     ],
     "linecount": 1
    }
   },
   {
    "box": {
     "id": "obj-64",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      420.0,
      984.0,
      200.0,
      23.32
     ],
     "text": "notes to other programs",
     "fontsize": 12.0,
     "textcolor": [
      0.6,
      0.65,
      0.72,
      1.0
     ],
     "linecount": 1
    }
   },
   {
    "box": {
     "id": "obj-65",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      780.0,
      950.0,
      60.0,
      22.0
     ],
     "outlettype": [
      "bang",
      "bang"
     ],
     "text": "t b b"
    }
   },
   {
    "box": {
     "id": "obj-66",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      900.0,
      950.0,
      36.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "-1"
    }
   },
   {
    "box": {
     "id": "obj-67",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      860.0,
      982.0,
      180.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "midiinfo @autopollinput 1"
    }
   },
   {
    "box": {
     "id": "obj-68",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      1060.0,
      982.0,
      190.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "midiinfo @autopolloutput 1"
    }
   },
   {
    "box": {
     "id": "obj-69",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      860.0,
      1014.0,
      150.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend midiports in"
    }
   },
   {
    "box": {
     "id": "obj-70",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1060.0,
      1014.0,
      160.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend midiports out"
    }
   },
   {
    "box": {
     "id": "obj-71",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      860.0,
      928.0,
      440.0,
      23.32
     ],
     "text": "names of the ports; a keyboard that is plugged in later is found too",
     "fontsize": 12.0,
     "textcolor": [
      0.6,
      0.65,
      0.72,
      1.0
     ],
     "linecount": 1
    }
   },
   {
    "box": {
     "id": "obj-73",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      612.0,
      262.0,
      420.0,
      24.68
     ],
     "text": "4  PICTURE",
     "fontsize": 13.0,
     "textcolor": [
      0.52,
      0.78,
      1.0,
      1.0
     ],
     "linecount": 1,
     "fontface": 1
    }
   },
   {
    "box": {
     "id": "obj-74",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 9,
     "patching_rect": [
      620.0,
      326.0,
      420.0,
      22.0
     ],
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "text": "route keys strip history hud text ring labels picture"
    }
   },
   {
    "box": {
     "id": "obj-75",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "patching_rect": [
      620.0,
      296.0,
      92.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "r hc_textures"
    }
   },
   {
    "box": {
     "id": "obj-76",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      1060.0,
      296.0,
      390.0,
      22.0
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "jit.gl.texture hc @rectangle 0 @name hc_keys @type float32 @filter nearest nearest"
    }
   },
   {
    "box": {
     "id": "obj-77",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      1060.0,
      322.0,
      390.0,
      22.0
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "jit.gl.texture hc @rectangle 0 @name hc_strip @type float32 @filter linear linear @wrap clampedge clampedge"
    }
   },
   {
    "box": {
     "id": "obj-78",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      1060.0,
      348.0,
      390.0,
      22.0
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "jit.gl.texture hc @rectangle 0 @name hc_history @type float32 @filter linear linear @wrap clampedge repeat"
    }
   },
   {
    "box": {
     "id": "obj-79",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      1060.0,
      374.0,
      390.0,
      22.0
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "jit.gl.texture hc @rectangle 0 @name hc_hud @type char"
    }
   },
   {
    "box": {
     "id": "obj-80",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      1060.0,
      400.0,
      390.0,
      22.0
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "jit.gl.texture hc @rectangle 0 @name hc_text @type char"
    }
   },
   {
    "box": {
     "id": "obj-81",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      1060.0,
      426.0,
      390.0,
      22.0
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "jit.gl.texture hc @rectangle 0 @name hc_ring @type char"
    }
   },
   {
    "box": {
     "id": "obj-82",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      1060.0,
      452.0,
      390.0,
      22.0
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "jit.gl.texture hc @rectangle 0 @name hc_labels @type char"
    }
   },
   {
    "box": {
     "id": "obj-83",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      620.0,
      394.0,
      420.0,
      36.0
     ],
     "outlettype": [
      "",
      "",
      ""
     ],
     "text": "jit.gl.node hc @name hc_knot @capture 1 @type float16 @adapt 0 @dim 2560 1440 @erase_color 0 0 0 0"
    }
   },
   {
    "box": {
     "id": "obj-84",
     "maxclass": "newobj",
     "numinlets": 9,
     "numoutlets": 2,
     "patching_rect": [
      620.0,
      470.0,
      420.0,
      36.0
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "jit.gl.mesh hc_knot @draw_mode tri_grid @lighting_enable 0 @blend_enable 1 @blend_mode 1 1 @depth_enable 0 @transform_reset 2 @auto_normals 0 @color 1 1 1 1"
    }
   },
   {
    "box": {
     "id": "obj-85",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 4,
     "patching_rect": [
      700.0,
      440.0,
      160.0,
      22.0
     ],
     "outlettype": [
      "",
      "",
      "",
      ""
     ],
     "text": "route size points colors"
    }
   },
   {
    "box": {
     "id": "obj-86",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "patching_rect": [
      620.0,
      440.0,
      74.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "r hc_knot"
    }
   },
   {
    "box": {
     "id": "obj-87",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      1300.0,
      480.0,
      60.0,
      22.0
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "t l l"
    }
   },
   {
    "box": {
     "id": "obj-88",
     "maxclass": "newobj",
     "numinlets": 5,
     "numoutlets": 2,
     "patching_rect": [
      620.0,
      530.0,
      500.0,
      22.0
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "jit.gl.slab hc @file hc_scene.jxs @inputs 5 @adapt 0 @dim 2560 1440 @type float16 @rectangle 0"
    }
   },
   {
    "box": {
     "id": "obj-89",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "patching_rect": [
      1140.0,
      530.0,
      78.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "r hc_scene"
    }
   },
   {
    "box": {
     "id": "obj-90",
     "maxclass": "newobj",
     "numinlets": 3,
     "numoutlets": 1,
     "patching_rect": [
      760.0,
      576.0,
      70.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "p bloom",
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 1,
       "revision": 5,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       120.0,
       120.0,
       1120.0,
       520.0
      ],
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "id": "obj-1",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20.0,
          8.0,
          760.0,
          23.32
         ],
         "text": "BLOOM: the bright parts of the picture are shrunk six times, then blurred and added on the way back up.",
         "fontsize": 12.0,
         "textcolor": [
          0.86,
          0.93,
          1.0,
          1.0
         ],
         "linecount": 1
        }
       },
       {
        "box": {
         "id": "obj-2",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          30.0,
          40.0,
          30.0,
          30.0
         ],
         "outlettype": [
          ""
         ],
         "comment": "scene"
        }
       },
       {
        "box": {
         "id": "obj-3",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          180.0,
          40.0,
          30.0,
          30.0
         ],
         "outlettype": [
          ""
         ],
         "comment": "knot"
        }
       },
       {
        "box": {
         "id": "obj-4",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          330.0,
          40.0,
          30.0,
          30.0
         ],
         "outlettype": [
          ""
         ],
         "comment": "interface"
        }
       },
       {
        "box": {
         "id": "obj-5",
         "maxclass": "newobj",
         "numinlets": 3,
         "numoutlets": 2,
         "patching_rect": [
          30.0,
          90.0,
          560.0,
          22.0
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "jit.gl.slab hc @file hc_bloom_down.jxs @type float16 @rectangle 0 @inputs 3 @dimscale 0.5 0.5 @param uFirst 1."
        }
       },
       {
        "box": {
         "id": "obj-6",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "patching_rect": [
          640.0,
          118.0,
          440.0,
          22.0
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "jit.gl.slab hc @file hc_bloom_up.jxs @type float16 @rectangle 0 @dimscale 2 2"
        }
       },
       {
        "box": {
         "id": "obj-7",
         "maxclass": "newobj",
         "numinlets": 3,
         "numoutlets": 2,
         "patching_rect": [
          30.0,
          150.0,
          560.0,
          22.0
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "jit.gl.slab hc @file hc_bloom_down.jxs @type float16 @rectangle 0 @inputs 3 @dimscale 0.5 0.5"
        }
       },
       {
        "box": {
         "id": "obj-8",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "patching_rect": [
          640.0,
          178.0,
          440.0,
          22.0
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "jit.gl.slab hc @file hc_bloom_up.jxs @type float16 @rectangle 0 @dimscale 2 2"
        }
       },
       {
        "box": {
         "id": "obj-9",
         "maxclass": "newobj",
         "numinlets": 3,
         "numoutlets": 2,
         "patching_rect": [
          30.0,
          210.0,
          560.0,
          22.0
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "jit.gl.slab hc @file hc_bloom_down.jxs @type float16 @rectangle 0 @inputs 3 @dimscale 0.5 0.5"
        }
       },
       {
        "box": {
         "id": "obj-10",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "patching_rect": [
          640.0,
          238.0,
          440.0,
          22.0
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "jit.gl.slab hc @file hc_bloom_up.jxs @type float16 @rectangle 0 @dimscale 2 2"
        }
       },
       {
        "box": {
         "id": "obj-11",
         "maxclass": "newobj",
         "numinlets": 3,
         "numoutlets": 2,
         "patching_rect": [
          30.0,
          270.0,
          560.0,
          22.0
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "jit.gl.slab hc @file hc_bloom_down.jxs @type float16 @rectangle 0 @inputs 3 @dimscale 0.5 0.5"
        }
       },
       {
        "box": {
         "id": "obj-12",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "patching_rect": [
          640.0,
          298.0,
          440.0,
          22.0
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "jit.gl.slab hc @file hc_bloom_up.jxs @type float16 @rectangle 0 @dimscale 2 2"
        }
       },
       {
        "box": {
         "id": "obj-13",
         "maxclass": "newobj",
         "numinlets": 3,
         "numoutlets": 2,
         "patching_rect": [
          30.0,
          330.0,
          560.0,
          22.0
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "jit.gl.slab hc @file hc_bloom_down.jxs @type float16 @rectangle 0 @inputs 3 @dimscale 0.5 0.5"
        }
       },
       {
        "box": {
         "id": "obj-14",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "patching_rect": [
          640.0,
          358.0,
          440.0,
          22.0
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "jit.gl.slab hc @file hc_bloom_up.jxs @type float16 @rectangle 0 @dimscale 2 2"
        }
       },
       {
        "box": {
         "id": "obj-15",
         "maxclass": "newobj",
         "numinlets": 3,
         "numoutlets": 2,
         "patching_rect": [
          30.0,
          390.0,
          560.0,
          22.0
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "jit.gl.slab hc @file hc_bloom_down.jxs @type float16 @rectangle 0 @inputs 3 @dimscale 0.5 0.5"
        }
       },
       {
        "box": {
         "id": "obj-16",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          30.0,
          118.0,
          60.0,
          22.0
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "t l l"
        }
       },
       {
        "box": {
         "id": "obj-17",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          30.0,
          178.0,
          60.0,
          22.0
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "t l l"
        }
       },
       {
        "box": {
         "id": "obj-18",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          30.0,
          238.0,
          60.0,
          22.0
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "t l l"
        }
       },
       {
        "box": {
         "id": "obj-19",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          30.0,
          298.0,
          60.0,
          22.0
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "t l l"
        }
       },
       {
        "box": {
         "id": "obj-20",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          30.0,
          358.0,
          60.0,
          22.0
         ],
         "outlettype": [
          "",
          ""
         ],
         "text": "t l l"
        }
       },
       {
        "box": {
         "id": "obj-21",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          640.0,
          60.0,
          30.0,
          30.0
         ],
         "comment": "glow"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-2",
          0
         ],
         "destination": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-3",
          0
         ],
         "destination": [
          "obj-5",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-4",
          0
         ],
         "destination": [
          "obj-5",
          2
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-5",
          0
         ],
         "destination": [
          "obj-16",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-16",
          0
         ],
         "destination": [
          "obj-7",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-16",
          1
         ],
         "destination": [
          "obj-6",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-7",
          0
         ],
         "destination": [
          "obj-17",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-17",
          0
         ],
         "destination": [
          "obj-9",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-17",
          1
         ],
         "destination": [
          "obj-8",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-9",
          0
         ],
         "destination": [
          "obj-18",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-18",
          0
         ],
         "destination": [
          "obj-11",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-18",
          1
         ],
         "destination": [
          "obj-10",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-11",
          0
         ],
         "destination": [
          "obj-19",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-19",
          0
         ],
         "destination": [
          "obj-13",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-19",
          1
         ],
         "destination": [
          "obj-12",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-13",
          0
         ],
         "destination": [
          "obj-20",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-20",
          0
         ],
         "destination": [
          "obj-15",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-20",
          1
         ],
         "destination": [
          "obj-14",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-15",
          0
         ],
         "destination": [
          "obj-14",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-14",
          0
         ],
         "destination": [
          "obj-12",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-12",
          0
         ],
         "destination": [
          "obj-10",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-10",
          0
         ],
         "destination": [
          "obj-8",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-8",
          0
         ],
         "destination": [
          "obj-6",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-6",
          0
         ],
         "destination": [
          "obj-21",
          0
         ]
        }
       }
      ]
     }
    }
   },
   {
    "box": {
     "id": "obj-91",
     "maxclass": "newobj",
     "numinlets": 7,
     "numoutlets": 2,
     "patching_rect": [
      620.0,
      616.0,
      560.0,
      22.0
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "jit.gl.slab hc @file hc_final.jxs @inputs 7 @adapt 0 @dim 2560 1440 @type char @rectangle 0"
    }
   },
   {
    "box": {
     "id": "obj-92",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "patching_rect": [
      1200.0,
      616.0,
      78.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "r hc_final"
    }
   },
   {
    "box": {
     "id": "obj-93",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      620.0,
      576.0,
      60.0,
      22.0
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "t l l"
    }
   },
   {
    "box": {
     "id": "obj-94",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1300.0,
      616.0,
      84.0,
      22.0
     ],
     "text": "s hc_picture"
    }
   },
   {
    "box": {
     "id": "obj-96",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      612.0,
      676.0,
      420.0,
      24.68
     ],
     "text": "5  WINDOW",
     "fontsize": 13.0,
     "textcolor": [
      0.52,
      0.78,
      1.0,
      1.0
     ],
     "linecount": 1,
     "fontface": 1
    }
   },
   {
    "box": {
     "id": "obj-97",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "patching_rect": [
      1130.0,
      676.0,
      84.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "r hc_picture"
    }
   },
   {
    "box": {
     "id": "obj-98",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1366.0,
      676.0,
      84.0,
      22.0
     ],
     "text": "s hc_mouse"
    }
   },
   {
    "box": {
     "id": "obj-99",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 5,
     "patching_rect": [
      620.0,
      730.0,
      200.0,
      22.0
     ],
     "outlettype": [
      "",
      "",
      "",
      "",
      ""
     ],
     "text": "route view full screen clean"
    }
   },
   {
    "box": {
     "id": "obj-100",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "patching_rect": [
      620.0,
      702.0,
      86.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "r hc_window"
    }
   },
   {
    "box": {
     "id": "obj-101",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      660.0,
      762.0,
      112.0,
      22.0
     ],
     "text": "s hc_full_window"
    }
   },
   {
    "box": {
     "id": "obj-102",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      780.0,
      762.0,
      74.0,
      22.0
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "screensize"
    }
   },
   {
    "box": {
     "id": "obj-103",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      780.0,
      792.0,
      98.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend screen"
    }
   },
   {
    "box": {
     "id": "obj-104",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      890.0,
      762.0,
      46.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "clean"
    }
   },
   {
    "box": {
     "id": "obj-105",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      890.0,
      792.0,
      80.0,
      22.0
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "thispatcher"
    }
   },
   {
    "box": {
     "id": "obj-106",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      780.0,
      822.0,
      76.0,
      22.0
     ],
     "text": "s hc_back"
    }
   },
   {
    "box": {
     "id": "obj-107",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "patching_rect": [
      990.0,
      702.0,
      72.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "r hc_save"
    }
   },
   {
    "box": {
     "id": "obj-108",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      990.0,
      730.0,
      60.0,
      22.0
     ],
     "outlettype": [
      "bang",
      ""
     ],
     "text": "t b s"
    }
   },
   {
    "box": {
     "id": "obj-109",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "patching_rect": [
      1050.0,
      822.0,
      56.0,
      22.0
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "zl reg"
    }
   },
   {
    "box": {
     "id": "obj-110",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1190.0,
      576.0,
      72.0,
      22.0
     ],
     "text": "s hc_save"
    }
   },
   {
    "box": {
     "id": "obj-111",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      990.0,
      758.0,
      60.0,
      22.0
     ],
     "outlettype": [
      "bang",
      "int"
     ],
     "text": "t b 1"
    }
   },
   {
    "box": {
     "id": "obj-112",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      990.0,
      786.0,
      66.0,
      22.0
     ],
     "outlettype": [
      "bang"
     ],
     "text": "delay 200"
    }
   },
   {
    "box": {
     "id": "obj-113",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      980.0,
      822.0,
      60.0,
      22.0
     ],
     "outlettype": [
      "bang",
      "int"
     ],
     "text": "t b 0"
    }
   },
   {
    "box": {
     "id": "obj-114",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      900.0,
      850.0,
      60.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-115",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "patching_rect": [
      800.0,
      850.0,
      84.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "r hc_picture"
    }
   },
   {
    "box": {
     "id": "obj-116",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      980.0,
      850.0,
      130.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "exportimage $1 png"
    }
   },
   {
    "box": {
     "id": "obj-117",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      620.0,
      866.0,
      236.0,
      22.0
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "jit.matrix 4 char 1280 720 @adapt 1"
    }
   },
   {
    "box": {
     "id": "obj-119",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      32.0,
      1100.0,
      420.0,
      24.68
     ],
     "text": "6  3D ENGINE AND FULL SCREEN",
     "fontsize": 13.0,
     "textcolor": [
      0.52,
      0.78,
      1.0,
      1.0
     ],
     "linecount": 1,
     "fontface": 1
    }
   },
   {
    "box": {
     "id": "obj-120",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      40.0,
      1132.0,
      440.0,
      22.0
     ],
     "outlettype": [
      "",
      "",
      ""
     ],
     "text": "jit.world hc @enable 1 @visible 0 @displaylink 1 @sync 1 @erase_color 0 0 0 1"
    }
   },
   {
    "box": {
     "id": "obj-121",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      253.0,
      1168.0,
      82.0,
      22.0
     ],
     "text": "s hc_frame"
    }
   },
   {
    "box": {
     "id": "obj-122",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      345.0,
      1160.0,
      210.0,
      39.64
     ],
     "text": "draws off screen and sends one\nbang before every frame",
     "fontsize": 12.0,
     "textcolor": [
      0.6,
      0.65,
      0.72,
      1.0
     ],
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "obj-123",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "patching_rect": [
      620.0,
      1132.0,
      110.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "r hc_full_window"
    }
   },
   {
    "box": {
     "id": "obj-124",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "patching_rect": [
      830.0,
      1132.0,
      84.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "r hc_picture"
    }
   },
   {
    "box": {
     "id": "obj-125",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      740.0,
      1132.0,
      80.0,
      22.0
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "route visible"
    }
   },
   {
    "box": {
     "id": "obj-126",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      740.0,
      1168.0,
      109.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-127",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      930.0,
      1168.0,
      510.0,
      22.0
     ],
     "outlettype": [
      "",
      "",
      ""
     ],
     "text": "jit.world hc_full @enable 0 @visible 0 @fsmenubar 0 @esc_fullscreen 0 @size 640 360"
    }
   },
   {
    "box": {
     "id": "obj-128",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1356.0,
      1132.0,
      84.0,
      22.0
     ],
     "text": "s hc_mouse"
    }
   },
   {
    "box": {
     "id": "obj-129",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      930.0,
      1134.0,
      230.0,
      23.32
     ],
     "text": "full screen has a window of its own",
     "fontsize": 12.0,
     "textcolor": [
      0.6,
      0.65,
      0.72,
      1.0
     ],
     "linecount": 1
    }
   },
   {
    "box": {
     "id": "obj-4",
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20.0,
      62.0,
      1440.0,
      178.0
     ],
     "bgcolor": [
      0.095,
      0.11,
      0.14,
      1.0
     ],
     "border": 1,
     "bordercolor": [
      0.2,
      0.25,
      0.32,
      1.0
     ],
     "rounded": 8,
     "mode": 0,
     "background": 1
    }
   },
   {
    "box": {
     "id": "obj-28",
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20.0,
      254.0,
      560.0,
      640.0
     ],
     "bgcolor": [
      0.095,
      0.11,
      0.14,
      1.0
     ],
     "border": 1,
     "bordercolor": [
      0.2,
      0.25,
      0.32,
      1.0
     ],
     "rounded": 8,
     "mode": 0,
     "background": 1
    }
   },
   {
    "box": {
     "id": "obj-50",
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20.0,
      908.0,
      1440.0,
      170.0
     ],
     "bgcolor": [
      0.095,
      0.11,
      0.14,
      1.0
     ],
     "border": 1,
     "bordercolor": [
      0.2,
      0.25,
      0.32,
      1.0
     ],
     "rounded": 8,
     "mode": 0,
     "background": 1
    }
   },
   {
    "box": {
     "id": "obj-72",
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      600.0,
      254.0,
      860.0,
      400.0
     ],
     "bgcolor": [
      0.095,
      0.11,
      0.14,
      1.0
     ],
     "border": 1,
     "bordercolor": [
      0.2,
      0.25,
      0.32,
      1.0
     ],
     "rounded": 8,
     "mode": 0,
     "background": 1
    }
   },
   {
    "box": {
     "id": "obj-95",
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      600.0,
      668.0,
      860.0,
      226.0
     ],
     "bgcolor": [
      0.095,
      0.11,
      0.14,
      1.0
     ],
     "border": 1,
     "bordercolor": [
      0.2,
      0.25,
      0.32,
      1.0
     ],
     "rounded": 8,
     "mode": 0,
     "background": 1
    }
   },
   {
    "box": {
     "id": "obj-118",
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20.0,
      1092.0,
      1440.0,
      116.0
     ],
     "bgcolor": [
      0.095,
      0.11,
      0.14,
      1.0
     ],
     "border": 1,
     "bordercolor": [
      0.2,
      0.25,
      0.32,
      1.0
     ],
     "rounded": 8,
     "mode": 0,
     "background": 1
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "obj-8",
      0
     ],
     "destination": [
      "obj-11",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-8",
      1
     ],
     "destination": [
      "obj-11",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-11",
      0
     ],
     "destination": [
      "obj-13",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-9",
      0
     ],
     "destination": [
      "obj-12",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-9",
      1
     ],
     "destination": [
      "obj-12",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-12",
      0
     ],
     "destination": [
      "obj-14",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-10",
      0
     ],
     "destination": [
      "obj-15",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-6",
      0
     ],
     "destination": [
      "obj-17",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      0
     ],
     "destination": [
      "obj-17",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-13",
      0
     ],
     "destination": [
      "obj-17",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-14",
      0
     ],
     "destination": [
      "obj-17",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-15",
      0
     ],
     "destination": [
      "obj-17",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-18",
      0
     ],
     "destination": [
      "obj-17",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-19",
      0
     ],
     "destination": [
      "obj-17",
      2
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-17",
      0
     ],
     "destination": [
      "obj-20",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-17",
      1
     ],
     "destination": [
      "obj-21",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-17",
      2
     ],
     "destination": [
      "obj-22",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-17",
      3
     ],
     "destination": [
      "obj-23",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-17",
      4
     ],
     "destination": [
      "obj-24",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-17",
      5
     ],
     "destination": [
      "obj-25",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-17",
      6
     ],
     "destination": [
      "obj-26",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-17",
      7
     ],
     "destination": [
      "obj-27",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-31",
      0
     ],
     "destination": [
      "obj-30",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-30",
      0
     ],
     "destination": [
      "obj-32",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-30",
      1
     ],
     "destination": [
      "obj-33",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-32",
      0
     ],
     "destination": [
      "obj-33",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-32",
      1
     ],
     "destination": [
      "obj-33",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-32",
      2
     ],
     "destination": [
      "obj-33",
      2
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-32",
      3
     ],
     "destination": [
      "obj-33",
      3
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-32",
      4
     ],
     "destination": [
      "obj-33",
      4
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-32",
      5
     ],
     "destination": [
      "obj-33",
      5
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-32",
      6
     ],
     "destination": [
      "obj-33",
      6
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-32",
      7
     ],
     "destination": [
      "obj-33",
      7
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-32",
      8
     ],
     "destination": [
      "obj-33",
      8
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-49",
      0
     ],
     "destination": [
      "obj-44",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-44",
      0
     ],
     "destination": [
      "obj-45",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-44",
      1
     ],
     "destination": [
      "obj-47",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-45",
      0
     ],
     "destination": [
      "obj-46",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-33",
      0
     ],
     "destination": [
      "obj-46",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-33",
      1
     ],
     "destination": [
      "obj-46",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-33",
      2
     ],
     "destination": [
      "obj-47",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-33",
      3
     ],
     "destination": [
      "obj-47",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-53",
      0
     ],
     "destination": [
      "obj-52",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-52",
      0
     ],
     "destination": [
      "obj-55",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-55",
      0
     ],
     "destination": [
      "obj-54",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-52",
      1
     ],
     "destination": [
      "obj-56",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-56",
      0
     ],
     "destination": [
      "obj-54",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-52",
      2
     ],
     "destination": [
      "obj-57",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-57",
      0
     ],
     "destination": [
      "obj-54",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-52",
      3
     ],
     "destination": [
      "obj-58",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-58",
      0
     ],
     "destination": [
      "obj-54",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-52",
      4
     ],
     "destination": [
      "obj-60",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-60",
      0
     ],
     "destination": [
      "obj-59",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-52",
      5
     ],
     "destination": [
      "obj-61",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-61",
      0
     ],
     "destination": [
      "obj-59",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-52",
      6
     ],
     "destination": [
      "obj-62",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-62",
      0
     ],
     "destination": [
      "obj-59",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-52",
      7
     ],
     "destination": [
      "obj-65",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-65",
      1
     ],
     "destination": [
      "obj-66",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-66",
      0
     ],
     "destination": [
      "obj-67",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-65",
      0
     ],
     "destination": [
      "obj-68",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-67",
      0
     ],
     "destination": [
      "obj-69",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-68",
      0
     ],
     "destination": [
      "obj-70",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-69",
      0
     ],
     "destination": [
      "obj-54",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-70",
      0
     ],
     "destination": [
      "obj-54",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-75",
      0
     ],
     "destination": [
      "obj-74",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-74",
      0
     ],
     "destination": [
      "obj-76",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-74",
      1
     ],
     "destination": [
      "obj-77",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-74",
      2
     ],
     "destination": [
      "obj-78",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-74",
      3
     ],
     "destination": [
      "obj-79",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-74",
      4
     ],
     "destination": [
      "obj-80",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-74",
      5
     ],
     "destination": [
      "obj-81",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-74",
      6
     ],
     "destination": [
      "obj-82",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-86",
      0
     ],
     "destination": [
      "obj-85",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-85",
      0
     ],
     "destination": [
      "obj-83",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-85",
      1
     ],
     "destination": [
      "obj-84",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-85",
      2
     ],
     "destination": [
      "obj-84",
      3
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-89",
      0
     ],
     "destination": [
      "obj-88",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-92",
      0
     ],
     "destination": [
      "obj-91",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      0
     ],
     "destination": [
      "obj-87",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-87",
      1
     ],
     "destination": [
      "obj-91",
      6
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-87",
      0
     ],
     "destination": [
      "obj-88",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-77",
      0
     ],
     "destination": [
      "obj-88",
      3
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-78",
      0
     ],
     "destination": [
      "obj-88",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-83",
      0
     ],
     "destination": [
      "obj-88",
      2
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-82",
      0
     ],
     "destination": [
      "obj-88",
      4
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-83",
      0
     ],
     "destination": [
      "obj-90",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-83",
      0
     ],
     "destination": [
      "obj-91",
      2
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-79",
      0
     ],
     "destination": [
      "obj-90",
      2
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-79",
      0
     ],
     "destination": [
      "obj-91",
      3
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-80",
      0
     ],
     "destination": [
      "obj-91",
      4
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-81",
      0
     ],
     "destination": [
      "obj-91",
      5
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-88",
      0
     ],
     "destination": [
      "obj-93",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-93",
      1
     ],
     "destination": [
      "obj-91",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-93",
      0
     ],
     "destination": [
      "obj-90",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-90",
      0
     ],
     "destination": [
      "obj-91",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-91",
      0
     ],
     "destination": [
      "obj-94",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-97",
      0
     ],
     "destination": [
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-1",
      1
     ],
     "destination": [
      "obj-98",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-100",
      0
     ],
     "destination": [
      "obj-99",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-99",
      0
     ],
     "destination": [
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-99",
      1
     ],
     "destination": [
      "obj-101",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-99",
      2
     ],
     "destination": [
      "obj-102",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-99",
      3
     ],
     "destination": [
      "obj-104",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-104",
      0
     ],
     "destination": [
      "obj-105",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-102",
      0
     ],
     "destination": [
      "obj-103",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-103",
      0
     ],
     "destination": [
      "obj-106",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-74",
      7
     ],
     "destination": [
      "obj-110",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-107",
      0
     ],
     "destination": [
      "obj-108",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-108",
      1
     ],
     "destination": [
      "obj-109",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-108",
      0
     ],
     "destination": [
      "obj-111",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-111",
      1
     ],
     "destination": [
      "obj-114",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-111",
      0
     ],
     "destination": [
      "obj-112",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-112",
      0
     ],
     "destination": [
      "obj-113",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-113",
      1
     ],
     "destination": [
      "obj-114",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-113",
      0
     ],
     "destination": [
      "obj-109",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-109",
      0
     ],
     "destination": [
      "obj-116",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-116",
      0
     ],
     "destination": [
      "obj-117",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-115",
      0
     ],
     "destination": [
      "obj-114",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-114",
      0
     ],
     "destination": [
      "obj-117",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-120",
      1
     ],
     "destination": [
      "obj-121",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-123",
      0
     ],
     "destination": [
      "obj-125",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-123",
      0
     ],
     "destination": [
      "obj-127",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-125",
      0
     ],
     "destination": [
      "obj-126",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-124",
      0
     ],
     "destination": [
      "obj-126",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-126",
      0
     ],
     "destination": [
      "obj-127",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-127",
      2
     ],
     "destination": [
      "obj-128",
      0
     ]
    }
   }
  ],
  "openinpresentation": 1,
  "toolbarvisible": 0,
  "enablehscroll": 1,
  "enablevscroll": 1,
  "statusbarvisible": 0,
  "default_fontsize": 12.0,
  "title": "HOLOCHORD",
  "bgcolor": [
   0.0,
   0.0,
   0.0,
   1.0
  ],
  "editing_bgcolor": [
   0.05,
   0.06,
   0.08,
   1.0
  ],
  "locked_bgcolor": [
   0.0,
   0.0,
   0.0,
   1.0
  ],
  "description": "HOLOCHORD - a holographic MIDI keyboard",
  "digest": "Sci-fi MIDI keyboard: every chord becomes a knot of light"
 }
}