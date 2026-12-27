# HOLOCHORD: a Holographic MIDI Keyboard in Max/MSP/Jitter

A playable keyboard made of light. Every note sends a wall of light towards the horizon, and the chord you hold floats above the keys as a knot.

![HOLOCHORD plays its demo piece](assets/demo.gif)

**[Watch it with sound](assets/demo_twelve_colours.mp4)** (30 seconds, recorded in Max)

The knot is the chord itself, eight octaves lower, slow enough for the eye. The lowest note runs around a ring, and the other notes wind around it at their own frequencies. A perfect fifth (3:2) is a trefoil knot. A minor second is a dense web.

![A C minor seventh chord](assets/chord.jpg)

## Run it

1. Open `holochord.maxpat` in **Max 9** (tested in 9.1.5 on macOS, Apple silicon). Only built-in objects are used.
2. Play with the letter keys, the mouse, or a MIDI keyboard. MIDI keyboards are found by themselves.
3. Click **DEMO** to hear a short piece.

| Key | What it does |
|---|---|
| `A S D F …`, `W E T Y U …` | play, same layout as Ableton Live and GarageBand |
| `Z` `X` / `C` `V` | octave down, up / touch softer, harder |
| `SPACE`, `←` `→` (hold) | sustain pedal, pitch bend |
| `1` – `8` | sound |
| `TAB` | arpeggio: up, down, up + down, random |
| `Q` | chord: one finger plays a triad, 7th or 9th |
| `B` `N` | scale / next key. Every key then plays a note of the scale |
| `I` | hold: notes stay until the next chord |
| `↑` `↓` | tone, dark or bright |
| `R` | record: saves a `.wav` and a `.mid` with the same name |
| `ENTER` | play the last take as a loop (or the demo) |
| `M` | MIDI out, for Ableton Live, Sibelius or hardware |
| `9` `0` | hide the interface / full screen (`ESC` returns) |
| `BACKSPACE` | all notes off |

With the mouse, the front of a key is loud and the back is soft. Drag over the keys for a glissando. Drag in the sky to shape the sound. To connect a knob of your MIDI keyboard, hold a slider with the mouse and turn the knob.

## What the picture means

| | |
|---|---|
| **Colour** | the note name, after Scriabin's colour circle (1910): neighbours in the circle of fifths are neighbours in the rainbow |
| **Depth** | time |
| **Height** | loudness |
| **Line on the keys** | the sound wave |
| **Knot** | the chord. The piano's major thirds are 14 cents too wide, so their lines do not quite meet again |

The name of the chord, its notes and its frequency ratios are written on the left. On macOS the letter keys are read by their place on the keyboard, not by their character.

The demo piece, *Twelve Colours*, falls a fifth in every bar, so in twelve bars it goes once around the rainbow.

## Files

| File | Role |
|---|---|
| `holochord.maxpat` | the patch. `Cmd-Alt-E` shows the engine room |
| `holochord.js` | keys, mouse, knot, interface |
| `hc_music.js` | scales, chords, chord names, demo piece, MIDI files |
| `hc_sounds.js` | the eight sounds, as readable numbers |
| `hc_scene.jxs`, `hc_final.jxs`, `hc_bloom_*.jxs`, `hc_font.js` | the picture and the lettering |
| `source/*.genexpr` | the two `gen~` sound modules as plain text |
| `tools/build_patch.py` | builds the patch from the sources |

MIDI input goes straight into the audio engine, and the arpeggio runs at audio rate, so the picture does not delay the notes. Every control is also a message to `[send holochord]`, for example `note 60 100`, `sound 3`, `arp 4`, `demo 1`.

If [COLLIDER](https://github.com/Lin-xul3/collider-max-random-dj), the random DJ, is open at the same time, the arpeggio follows its beat and the scale follows the key of its record. So you can improvise over it without wrong notes.

## Limits

- For lower latency, set a smaller I/O vector size in *Options → Audio Status* and switch on *Options → Overdrive*.
- 16 voices.
- MIDI was tested with virtual ports, not yet with a hardware keyboard. Windows is not tested.

## License

MIT
