/*
 * holochord.js  -  the control room of HOLOCHORD (runs in [v8], Max 9)
 *
 * It turns computer keys and the mouse into notes, tells the gen~ engine what every key means (scale, chord), and draws:
 * once per video frame it reads how loud every note is, moves the walls of light, and winds the chord into a knot.
 * The sound itself never waits for this script: notes, arpeggio and envelopes run inside gen~, MIDI input goes there directly.
 *
 * Inlet 0   messages (also from anywhere in Max through [send holochord]):
 *             note <key> <velocity 0-127> | sound <1-8> | octave <-3..3> | scale <0-9> | root <0-11> | chord <0-3> | arp <0-4> | steps <2|3|4|6|8> | octaves <1-3> | tempo <bpm>
 *             tone <-1..1> | space <0..1> | motion <0..1> | volume <0..1> | hold <0|1> | demo <0|1> | record <0|1> | tape <0|1> | panic
 *             midiin <auto|off|port name> | midiout <off|port name> | full <0|1> | hud <0|1> | picture [path]
 * Inlet 1   bang from [jit.world] before every frame
 * Inlet 2   mouse from the view
 * Outlets   0 gen~ parameters   1 scene shader   2 bloom, final picture   3 textures   4 knot mesh   5 window   6 audio on, recorder   7 MIDI ports
 */

autowatch = 0;
inlets = 3;
outlets = 8;

const font = require("hc_font.js"), music = require("hc_music.js"), bank = require("hc_sounds.js");
const me = this, SOUNDS = bank.SOUNDS, SCALES = music.SCALES;

// ------------------------------------------------------------------------------------------------ constants
const ROWS = 512, RATE = 60, SPEED = 13, FIRST = 12, LAST = 63, BLACK_L = 0.62, BLACK_W = 0.285, BLACK_H = 0.42;
const HUE = [[1.00, 0.10, 0.07], [0.42, 0.14, 1.00], [1.00, 0.70, 0.05], [1.00, 0.16, 0.78], [0.08, 0.78, 1.00], [1.00, 0.05, 0.22], [0.16, 0.24, 1.00], [1.00, 0.36, 0.04], [0.72, 0.13, 1.00], [0.16, 1.00, 0.22], [1.00, 0.13, 0.46], [0.08, 0.42, 1.00]];
const WHITE = [0, 0, 1, 1, 2, 3, 3, 4, 4, 5, 5, 6], IS_BLACK = [0, 1, 0, 1, 0, 0, 1, 0, 1, 0, 1, 0], SHIFT = { 1: -0.09, 3: 0.09, 6: -0.13, 8: 0, 10: 0.13 }, WNOTE = [0, 2, 4, 5, 7, 9, 11];
const LETTERS = { a: 0, w: 1, s: 2, e: 3, d: 4, f: 5, t: 6, g: 7, y: 8, h: 9, u: 10, j: 11, k: 12, o: 13, l: 14, p: 15, ";": 16, "'": 17 };      // the same layout as in Ableton Live and GarageBand
const ARPS = ["OFF", "UP", "DOWN", "UP + DOWN", "RANDOM"], STEPS = [[2, "1/8"], [3, "1/8 T"], [4, "1/16"], [6, "1/16 T"], [8, "1/32"]];
const INK = [0.86, 0.93, 1.0], ICE = [0.52, 0.78, 1.0], DARK = [0.02, 0.03, 0.05];

// ------------------------------------------------------------------------------------------------ state
const buf = { keys: new Buffer("hc_keys"), map: new Buffer("hc_map"), sounds: new Buffer("hc_sounds"), tape: new Buffer("hc_tape"), events: new Buffer("hc_events"), tap: new Buffer("hc_tap"), scope: new Buffer("hc_scope") }, jam = new Buffer("jam_clock");
const P = { sound: 0, tempo: 112, arp: 0, steps: 4, octaves: 2, hold: 0, tone: 0, space: 0.5, motion: 0.3, volume: 0.8 }, sent = {};
let scale = 0, root = 0, chord = 0, octave = 0, touch = 0.78, panics = 0;
let started = false, focus = true, full = false, vw = 1280, vh = 720, dpi = 2, screenW = 1470, screenH = 956, waiting = 0, hideIn = 0, cleanIn = 0, last = 0, real = 0, fps = 60, quality = 1, slow = 0;
const down = {}, travel = new Float32Array(128), light = new Float32Array(128), level = new Float32Array(128), body = new Float32Array(128), lastOn = new Float32Array(128).fill(-99), lit = new Float32Array(128).fill(-99), on = new Uint8Array(128);
let phys = [], evSeen = -1, clock = 0, rate = 44100, jamming = false, beat = 0, bpm = 112, hit = 0, loud = 0, sinceNote = 99, everPlayed = false, boot = 0, pan = 35.5, panTo = 35.5, tint = [0.5, 0.7, 1], view = {};
let rec = null, take = null, tapeName = "", tapeOn = 0, tapeBeats = 16, ports = { in: [], out: [] }, inChoice = "auto", outChoice = "off", listening = [];
let mg = null, hud = null, hudW = 0, hudH = 0, dirty = true, lastDraw = 0, zones = [], hover = null, drag = null, idle = 0, letters = 1, hidden = false, message = "", messageT = 0, hudMs = 0, hoverKey = -1, labelOct = 99, labels = 1;
let mgT = null, textM = null, nameW = 0, nameH = 0, nameK = "", nameA = 0, shown = null, nameAt = [0, 0, 1, 1];

// matrices that become textures (Jitter keeps four planes in the order alpha, red, green, blue)
const M = { hist: new JitterMatrix("hc_histm", 1, "float32", 128, ROWS), keys: new JitterMatrix("hc_keym", 4, "float32", 128, 2), strip: new JitterMatrix("hc_stripm", 4, "float32", 512, 2) };
const hist = new Float32Array(128 * ROWS), keyData = new Float32Array(128 * 2 * 4), strip = new Float32Array(512 * 2 * 4); let written = 0;
const N = 4096, mesh = { pos: new JitterMatrix("hc_knotp", 3, "float32", N, 3), col: new JitterMatrix("hc_knotc", 4, "float32", N, 3) }, mp = new Float32Array(N * 9), mc = new Float32Array(N * 12);
const kx = new Float32Array(N), ky = new Float32Array(N), kz = new Float32Array(N); let yaw = 0.35, yawV = 0, lean = 0.95, leanTo = 0.95, knotTime = 100, knotSize = 0;

function clamp(v, a, b) { return v < a ? a : (v > b ? b : v); }
function ease(from, to, dt, t) { return from + (to - from) * (1 - Math.exp(-dt / t)); }
function dir() { const f = me.patcher.filepath; return f ? f.substring(0, f.lastIndexOf("/") + 1) : ""; }
function keepClean() { if (cleanIn <= 0 && !me.patcher.wind.dirty) cleanIn = 1.5; }        // changes made by the instrument itself must not make Max ask "save changes?"
function say(s, t) { message = s; messageT = t || 3; dirty = true; }
const TO = { space: ['effects'], volume: ['effects'], motion: ['voices', 'effects'] };
function set(name, v) { if (sent[name] !== v) { sent[name] = v; (TO[name] || ['voices']).forEach(function (t) { outlet(0, t, name, v); }); } }
function laneX(m) { const p = m % 12, w = 7 * Math.floor(m / 12) + WHITE[p]; return IS_BLACK[p] ? w + 1 + SHIFT[p] : w + 0.5; }
function stamp() { const d = new Date(), z = function (n) { return (n < 10 ? "0" : "") + n; }; return "holochord_" + d.getFullYear() + z(d.getMonth() + 1) + z(d.getDate()) + "_" + z(d.getHours()) + z(d.getMinutes()) + z(d.getSeconds()); }

// ------------------------------------------------------------------------------------------------ playing
function press(key, v) { if (key > 0 && key < 128) { buf.keys.poke(1, key, v); if (v > 0) audio(); } }        // the engine reads this buffer all the time
function note(k, v) { press(Math.round(k), clamp((v === undefined ? 100 : v) / 127, 0, 1)); }
function audio() { outlet(6, "on"); }
function remap() { buf.map.poke(1, 0, Array.from(music.keyMap(scale, root, chord))); dirty = true; }
function param(name, v, lo, hi) { P[name] = clamp(v, lo, hi); set(name, P[name]); dirty = true; }
function sound(n) { param("sound", Math.round(n) - 1, 0, SOUNDS.length - 1); say(SOUNDS[P.sound].about); }
function arp(n) { param("arp", Math.round(n), 0, 4); }
function steps(n) { param("steps", n, 1, 12); }
function octaves(n) { param("octaves", Math.round(n), 1, 3); }
function tempo(v) { param("tempo", v, 30, 240); }
function tone(v) { param("tone", v, -1, 1); }
function space(v) { param("space", v, 0, 1); }
function motion(v) { param("motion", v, 0, 1); }
function hold(v) { param("hold", v === undefined ? 1 - P.hold : v > 0 ? 1 : 0, 0, 1); }
function setscale(n) { scale = clamp(Math.round(n), 0, SCALES.length - 1); remap(); if (SCALES[scale].about) say(SCALES[scale].about); }
function setroot(n) { root = ((Math.round(n) % 12) + 12) % 12; remap(); }
function setchord(n) { chord = clamp(Math.round(n), 0, 3); remap(); }
function setoctave(n) { octave = clamp(Math.round(n), -3, 3); drawLabels(); dirty = true; }
function panic() { set("panic", ++panics % 1000); for (const k in down) delete down[k]; for (let k = 0; k < 131; k++) buf.keys.poke(1, k, 0); on.fill(0); outlet(7, "alloff"); }

// ------------------------------------------------------------------------------------------------ tape: the demo piece, or what you just played
function loadTape(ev, beats, name) {
    const n = Math.min(4096, ev.length), d = new Array(n * 4); for (let i = 0; i < n; i++) for (let j = 0; j < 4; j++) d[4 * i + j] = ev[i][j];
    buf.tape.poke(1, 0, d); set("tapecount", n); set("tapelen", beats); tapeBeats = beats; tapeName = name;
}
function playTape(v) { tapeOn = v; set("tapeon", v); if (v) audio(); else tapeName = ""; dirty = true; }
function demo(v) {
    const want = v === undefined ? !tapeOn : v > 0; if (!want) { playTape(0); return; }
    if (tapeOn) set("tapeon", 0); const d = music.demo(); tempo(d.tempo); loadTape(d.events, d.beats, d.name); const t = new Task(function () { playTape(1); }, me); t.schedule(30); say("TWELVE BARS, TWELVE KEYS: ONCE AROUND THE CIRCLE OF FIFTHS", 6);
}
function tapePlay(v) {
    const want = v === undefined ? !tapeOn : v > 0; if (!want) { playTape(0); return; } if (!take) { demo(1); return; }
    if (tapeOn) set("tapeon", 0); loadTape(take.events, take.beats, "YOUR TAKE"); const t = new Task(function () { playTape(1); }, me); t.schedule(30);
}
function record(v) {                                         // a sound file and a MIDI file with the same name
    const want = v === undefined ? !rec : v > 0; if (want == !!rec) return;
    if (want) { audio(); rec = { name: stamp(), start: clock, tempo: bpm, events: [] }; outlet(6, "rec", "samptype", "int24"); outlet(6, "rec", "open", dir() + "recordings/" + rec.name + ".wav"); outlet(6, "rec", 1); say("RECORDING SOUND AND MIDI"); return; }
    outlet(6, "rec", 0); const r = rec; rec = null; const ev = r.events.map(function (e) { return [Math.max(0, e[0] - r.start) / rate, e[1], e[2], e[3]]; });
    if (!ev.some(function (e) { return e[2] > 0; })) { say("SAVED  " + r.name.toUpperCase() + ".WAV"); return; }
    const f = new File(dir() + "recordings/" + r.name + ".mid", "write", "Midi"); if (f.isopen) { f.eof = 0; const b = music.midiFile(ev, r.tempo, SOUNDS); for (let i = 0; i < b.length; i += 512) f.writebytes(b.slice(i, i + 512)); f.close(); }
    const t0 = ev.find(function (e) { return e[2] > 0; })[0], q = r.tempo / 60, list = [], open = {};                        // the take also goes on the tape, cut to whole bars
    ev.forEach(function (e) { if (e[2] > 0) { list.push([(e[0] - t0) * q, e[1], e[2], e[3]]); open[e[1] + "/" + e[3]] = 1; } else for (const k in open) { const p = k.split("/"); if (+p[0] == e[1] && (+p[1] == e[3] || e[3] > 50)) { list.push([Math.max(0, (e[0] - t0) * q), e[1], 0, +p[1]]); delete open[k]; } } });
    const end = list[list.length - 1][0], beats = Math.max(4, Math.ceil((end - 0.4) / 4) * 4); for (const k in open) { const p = k.split("/"); list.push([beats - 0.02, +p[0], 0, +p[1]]); }
    list.forEach(function (e) { e[0] = Math.min(e[0], beats - 0.01); }); take = { events: list, beats: beats }; say("SAVED  RECORDINGS/" + r.name.toUpperCase() + "  .WAV + .MID     ENTER PLAYS IT", 6);
}
function drain() {                                           // notes that the engine started or stopped since the last frame
    const count = buf.events.peek(1, 0); if (evSeen < 0 || count < evSeen || count - evSeen > 900) evSeen = count;
    for (; evSeen < count; evSeen++) {
        const e = buf.events.peek(1, 4 * (1 + evSeen % 1000), 4), note = e[0], v = e[1], t = e[2], s = e[3];
        if (v > 0) { on[note] = 1; lit[note] = real; hit = 1; sinceNote = 0; if (!everPlayed) { everPlayed = true; dirty = true; } } else on[note] = 0; lastOn[note] = real; if (rec && rec.events.length < 20000) { if (!rec.events.length) rec.tempo = bpm; rec.events.push([t, note, v, s]); }
    }
}

// ------------------------------------------------------------------------------------------------ MIDI ports
function midiports(which) { const a = arrayfromargs(arguments).slice(1); if (a[0] == "clear") ports[which] = []; else if (a[0] == "append") ports[which].push(a.slice(1).join(" ")); const t = new Task(connect, me); t.schedule(60); }
function hardware(n) { return !/^(to|from) max|garageband|库乐队|iac|bus/i.test(n); }
function connect() {                                         // AUTO listens to every hardware port, up to four
    const w = inChoice == "auto" ? ports.in.filter(hardware).slice(0, 4) : inChoice == "off" ? [] : [inChoice]; if (w.join("|") == listening.join("|")) return;
    const fresh = w.filter(function (n) { return listening.indexOf(n) < 0; }); listening = w; for (let i = 0; i < 4; i++) outlet(7, "in" + (i + 1), "port", w[i] || "none"); if (fresh.length) say("MIDI KEYBOARD CONNECTED: " + fresh.join(", ").toUpperCase(), 5); dirty = true;
}
function midiin() { const s = arrayfromargs(arguments).join(" "); inChoice = s.toLowerCase() == "auto" || s.toLowerCase() == "off" ? s.toLowerCase() : s; connect(); dirty = true; }
function midiout() { const s = arrayfromargs(arguments).join(" "); outlet(7, "alloff"); outChoice = s.toLowerCase() == "off" ? "off" : s; outlet(7, "out", "port", outChoice == "off" ? "none" : outChoice); outlet(7, "send", outChoice == "off" ? 0 : 1); if (outChoice != "off") say("NOTES GO TO " + outChoice.toUpperCase() + ". CHOOSE IT AS MIDI INPUT IN YOUR MUSIC PROGRAM", 6); dirty = true; }
function cycleIn() { const l = ["auto"].concat(ports.in, ["off"]); midiin(l[(l.indexOf(inChoice) + 1) % l.length]); }
function cycleOut() { const l = ["off"].concat(ports.out.filter(function (n) { return /^from max/i.test(n); }), ports.out.filter(function (n) { return !/^(to|from) max/i.test(n); })); midiout(l[(l.indexOf(outChoice) + 1) % l.length]); }
function ctl(cc, v) {                                        // knobs of a MIDI keyboard; hold a slider with the mouse and turn a knob to connect them
    v /= 127; if (drag && drag.zone && drag.zone.slider) { learned[cc] = drag.zone.id; say("KNOB " + cc + " NOW MOVES " + drag.zone.id.toUpperCase()); }
    const n = learned[cc]; if (n == "tone") tone(v * 2 - 1); else if (n == "volume") setvolume(v); else if (n == "space") space(v); else if (n == "motion") motion(v); else if (n == "tempo") tempo(60 + 120 * v);
}
const learned = { 74: "tone", 71: "motion", 91: "space", 93: "motion", 7: "volume" };
function setvolume(v) { param("volume", v, 0, 1); }

function anything() {
    const a = arrayfromargs(arguments);
    switch (messagename) {
        case "mouse": case "mouseidle": case "mouseidleout": pointer(messagename, a); break;
        case "volume": setvolume(a[0]); break; case "scale": setscale(a[0]); break; case "root": setroot(a[0]); break; case "chord": setchord(a[0]); break; case "octave": setoctave(a[0]); break; case "tape": tapePlay(a.length ? a[0] : undefined); break;
        case "full": setfull(a.length ? a[0] : !full); break; case "hud": hidden = !(a[0] > 0); idle = 0; dirty = true; break;
        case "size": if (inlet == 2 && full && a[0] > 700) { screenW = a[0]; screenH = a[1]; } break;                     // real size of the full-screen window
    }
}
function setfull(v) {
    full = v > 0; keepClean();
    if (full) { outlet(5, "full", "enable", 1); outlet(5, "full", "visible", 1); outlet(5, "full", "sendwindow", "idlemouse", 1); outlet(5, "full", "fsmenubar", 0); outlet(5, "full", "fullscreen", 1); } else { outlet(5, "full", "fullscreen", 0); hideIn = 0.9; }
    resize(true);
}
function picture() { const a = arrayfromargs(arguments).join(" "); outlet(3, "picture", a || dir() + "recordings/" + stamp()); if (!a) say("PICTURE SAVED IN RECORDINGS"); }
function screen() { const a = arrayfromargs(arguments); if (a.length >= 4) { screenW = a[2] - a[0]; screenH = a[3] - a[1]; } }
function status() { const n = []; for (let i = 0; i < 128; i++) if (level[i] > 0.02) n.push(i + ":" + level[i].toFixed(2)); post("holochord: fps", fps.toFixed(1), "| interface", hudMs.toFixed(1), "ms | quality", quality.toFixed(2), "| sound", SOUNDS[P.sound].name, "| tempo", bpm.toFixed(1), jamming ? "(collider)" : "", "| beat", beat.toFixed(2), "| notes", n.join(" "), "| events", evSeen, "| in", listening.join(","), "| out", outChoice, "| view", vw, vh, dpi, "\n"); }

// ------------------------------------------------------------------------------------------------ computer keyboard
const CODES = { 0: "a", 1: "s", 2: "d", 3: "f", 4: "h", 5: "g", 6: "z", 7: "x", 8: "c", 9: "v", 11: "b", 12: "q", 13: "w", 14: "e", 15: "r", 16: "y", 17: "t", 31: "o", 32: "u", 34: "i", 35: "p", 37: "l", 38: "j", 39: "'", 40: "k", 41: ";", 45: "n", 46: "m" };      // place of a key on a Mac keyboard: works with any layout and input method
function letter(c, code) { return max.os != "windows" && CODES[code] !== undefined ? CODES[code] : String.fromCharCode(c).toLowerCase(); }
function active(v) { focus = v > 0; if (!focus) { for (const c in down) { press(down[c], 0); delete down[c]; } buf.keys.poke(1, 128, 0); buf.keys.poke(1, 129, 0); } }
function key(c, code) {
    if (!focus && !full) return; if (c == 27) { if (full) setfull(0); return; } const ch = letter(c, code);
    if (LETTERS[ch] !== undefined) { if (down[ch] === undefined) { const k = 60 + 12 * octave + LETTERS[ch]; down[ch] = k; press(k, clamp(touch + 0.07 * (Math.random() - 0.5), 0.1, 1)); } return; }
    if (c >= 49 && c <= 56) { sound(c - 48); return; }
    switch (c) {
        case 32: buf.keys.poke(1, 128, 1); break;                                                                          // sustain pedal
        case 28: buf.keys.poke(1, 129, -1); break; case 29: buf.keys.poke(1, 129, 1); break;                               // pitch bend
        case 30: tone(P.tone + 0.1); idle = 0; break; case 31: tone(P.tone - 0.1); idle = 0; break;
        case 9: arp((P.arp + 1) % 5); idle = 0; break; case 13: case 3: tapePlay(); idle = 0; break; case 127: case 8: panic(); say("ALL NOTES OFF"); break;
        case 57: hidden = !hidden; idle = 0; dirty = true; break; case 48: setfull(!full); break; case 44: tempo(Math.round(P.tempo) - 2); idle = 0; break; case 46: tempo(Math.round(P.tempo) + 2); idle = 0; break;
        default: idle = 0; switch (ch) {
            case "z": setoctave(octave - 1); break; case "x": setoctave(octave + 1); break; case "c": touch = clamp(touch - 0.1, 0.18, 0.98); say("TOUCH " + Math.round(touch * 127)); break; case "v": touch = clamp(touch + 0.1, 0.18, 0.98); say("TOUCH " + Math.round(touch * 127)); break;
            case "q": setchord((chord + 1) % 4); break; case "b": setscale((scale + 1) % SCALES.length); break; case "n": setroot(root + 7); break; case "i": hold(); break; case "m": cycleOut(); break; case "r": record(); break;
        }
    }
}
function keyup(c, code) {
    const ch = letter(c, code); if (down[ch] !== undefined) { const k = down[ch]; delete down[ch]; for (const o in down) if (down[o] == k) return; press(k, 0); return; }
    if (c == 32) buf.keys.poke(1, 128, 0); else if (c == 28 || c == 29) buf.keys.poke(1, 129, 0);
}

// ------------------------------------------------------------------------------------------------ mouse
function camera() {                                          // the same camera as in the shader: it always fits 29 white keys into the window
    const asp = vw / vh, f = 2.0, yh = 0.02, span = 29, Zs = f * span / 2 / (0.86 * asp), ys = -0.36, h = (yh - ys) * Zs / f, L = 4.9; let a = 0.2, b = 1.5;
    for (let i = 0; i < 24; i++) { const m = (a + b) / 2, y = f * (-L * Math.sin(m) - h) / (Zs - L * Math.cos(m)) + yh; if (y > -0.93) a = m; else b = m; }
    view = { asp: asp, f: f, yh: yh, Zs: Zs, h: h, L: L, al: (a + b) / 2, k: clamp(Math.min(vw / 1280, vh / 720), 0.5, 2.2), hx: 0.5, hy: 0.725, hr: Math.min(0.215, 0.215 * asp / 1.6) };
}
function keyAt(px, py) {                                     // which key is under this point, and how far along it
    const v = view, X = (px / vw * 2 - 1) * v.asp / v.f, Y = ((1 - py / vh) * 2 - 1 - v.yh) / v.f, sa = Math.sin(v.al), ca = Math.cos(v.al), o = [pan, -v.h * sa + v.Zs * ca, v.h * ca + v.Zs * sa], d = [X, -Y * sa - ca, Y * ca - sa];
    if (d[2] >= 0) return null; let t = (BLACK_H - o[2]) / d[2], x = o[0] + d[0] * t, y = o[1] + d[1] * t; const j = Math.floor(x + 0.5), m = ((j % 7) + 7) % 7;
    if (m != 0 && m != 3 && y > -0.05 && y < v.L * BLACK_L + 0.1) { const n = 12 * Math.floor(j / 7) + WNOTE[m] - 1; if (j > FIRST && j <= LAST && Math.abs(x - laneX(n)) < BLACK_W + 0.03) return { note: n, along: clamp(y / (v.L * BLACK_L), 0, 1) }; }
    t = -o[2] / d[2]; x = o[0] + d[0] * t; y = o[1] + d[1] * t; const i = Math.floor(x); if (y < -0.1 || y > v.L + 0.1 || i < FIRST || i > LAST) return null; return { note: 12 * Math.floor(i / 7) + WNOTE[((i % 7) + 7) % 7], along: clamp(y / v.L, 0, 1) };
}
function zoneAt(x, y) { for (let i = zones.length - 1; i >= 0; i--) { const z = zones[i]; if (x >= z.x0 && x <= z.x1 && y >= z.y0 && y <= z.y1) return z; } return null; }
function slide(z, x) { const v = clamp((x - z.x0) / (z.x1 - z.x0), 0, 1); if (z.id == "tone") tone(Math.abs(v - 0.5) < 0.02 ? 0 : v * 2 - 1); else if (z.id == "volume") setvolume(v); else if (z.id == "space") space(v); else if (z.id == "motion") motion(v); else if (z.id == "tempo") tempo(Math.round(60 + 120 * v)); }
function pointer(kind, a) {
    if (kind == "mouseidleout") { hover = null; hoverKey = -1; dirty = true; return; }
    const x = a[0], y = a[1], press_ = kind == "mouse" && a[2] > 0; idle = 0; const k = keyAt(x, y), z = hidden || k ? null : zoneAt(x, y);
    if (kind == "mouseidle") { const id = z ? z.id + z.arg : "", old = hover ? hover.id + hover.arg : ""; if (id != old) dirty = true; hover = z; hoverKey = k ? k.note : -1; return; }
    if (press_ && !drag) {
        drag = { x: x, y: y, zone: z, kind: k ? "keys" : z ? "zone" : "knot", note: -1 };
        if (k) { drag.note = k.note; press(k.note, 0.34 + 0.62 * k.along); } else if (z) { if (z.slider) slide(z, x); else click(z); } return;
    }
    if (press_ && drag) {
        const dx = x - drag.x, dy = y - drag.y; drag.x = x; drag.y = y;
        if (drag.kind == "keys") { if (k && k.note != drag.note) { const o = drag.note; drag.note = k.note; press(k.note, 0.34 + 0.62 * k.along); if (o >= 0) press(o, 0); } else if (!k && drag.note >= 0) { press(drag.note, 0); drag.note = -1; } hoverKey = drag.note; }
        else if (drag.kind == "zone") { if (drag.zone.slider) slide(drag.zone, x); }
        else { tone(P.tone + dx / (260 * view.k)); space(P.space - dy / (320 * view.k)); yawV += dx * 0.02; leanTo = clamp(leanTo + dy * 0.004, 0.25, 1.45); say("TONE " + (P.tone >= 0 ? "+" : "−") + Math.abs(P.tone).toFixed(2) + "     SPACE " + P.space.toFixed(2)); }
        return;
    }
    if (!press_ && drag) { if (drag.kind == "keys" && drag.note >= 0) press(drag.note, 0); drag = null; dirty = true; }
}
function click(z) {
    switch (z.id) {
        case "sound": sound(z.arg + 1); break; case "arp": arp(z.arg); break; case "steps": steps(z.arg); break; case "octaves": octaves(z.arg); break; case "chord": setchord(z.arg); break;
        case "scale": setscale((scale + z.arg + SCALES.length) % SCALES.length); break; case "root": setroot(root + 7); break; case "hold": hold(); break; case "oct": setoctave(octave + z.arg); break;
        case "min": cycleIn(); break; case "mout": cycleOut(); break; case "demo": demo(); break; case "tape": tapePlay(); break; case "rec": record(); break; case "full": setfull(!full); drag = null; break;
    }
}

// ------------------------------------------------------------------------------------------------ one frame
function bang() {
    if (inlet != 1) return; if (!started) { if (++waiting > 90) begin(); return; }
    const t0 = Date.now(), dt = clamp((t0 - last) / 1000, 0.001, 0.1); last = t0; real += dt; idle += dt; boot = Math.min(4, boot + dt); fps = ease(fps, 1 / dt, dt, 0.5);
    if (Math.floor(real * 4) != Math.floor((real - dt) * 4)) { if (full) outlet(5, "full", "getsize"); resize(false); }
    if (hideIn > 0 && (hideIn -= dt) <= 0 && !full) { outlet(5, "full", "visible", 0); outlet(5, "full", "enable", 0); } if (cleanIn > 0 && (cleanIn -= dt) <= 0) outlet(5, "clean");
    slow = fps < 46 ? slow + dt : Math.max(0, slow - dt); if (slow > 2.5 && quality > 0.45) { quality *= 0.8; slow = 0; resize(true); }          // a slower computer gets a smaller picture

    // what the engine is doing
    const tap = buf.tap.peek(1, 0, 138); clock = tap[137] * 1000000 + tap[128]; rate = tap[136] || 44100; beat = tap[129]; if (jamming != tap[130] > 0) { jamming = tap[130] > 0; dirty = true; jamKey = ""; } if (jamming && Math.floor(real * 3) != Math.floor((real - dt) * 3)) follow(); bpm = tap[131] || P.tempo;
    phys = buf.keys.peek(1, 0, 128); drain(); sinceNote += dt; hit = hit < 0.01 ? 0 : ease(hit, 0, dt, 0.09); let sum = 0, lanes = 0; const row = (written % ROWS) * 128;
    let lo = 999, hi = -1; const win = P.arp ? 1.0 : 0.05, held = [];
    for (let k = 0; k < 128; k++) {
        const l = tap[k] || 0, wave = boot < 1.6 ? Math.max(0, 1 - Math.abs((k - 60) / 52 * 1.2) * 3.0 - Math.abs(boot * 2.6 - 0.8 - Math.abs(k - 60) / 26) * 2.2) : 0; level[k] = l; sum += l; travel[k] = ease(travel[k], phys[k] > 0 || (on[k] && !P.arp) ? 1 : (on[k] ? 0.8 : 0), dt, 0.018);
        const sparkle = !everPlayed && real > 3 ? 0.30 * Math.pow(Math.max(0, Math.sin(real * 0.9 - k * 0.16)), 18) : 0; light[k] = Math.max(l, light[k] * Math.exp(-dt / 0.05), Math.max(0, boot < 1.6 ? 1 - Math.abs(Math.abs(k - 60) / 24 - boot * 1.5) * 4 : 0) * 0.8, sparkle);
        body[k] = Math.max(l, body[k] * Math.exp(-dt / (P.arp ? 0.55 : 0.16))); if (body[k] < 0.004) body[k] = 0; if (l > 0.004) lit[k] = real;
        const q = k * 4; keyData[q] = k == hoverKey ? 1 : 0; keyData[q + 1] = travel[k]; keyData[q + 2] = Math.min(1, light[k] * 1.15); keyData[q + 3] = music.inScale(scale, root, k) ? 1 : 0;
        if (on[k] || real - lastOn[k] < win) held.push(k); if (phys[k] > 0 || on[k]) { lo = Math.min(lo, k); hi = Math.max(hi, k); }
        if (real - lit[k] < 8.6 && lanes < 40) { const u = (128 + lanes) * 4; keyData[u + 1] = laneX(k); keyData[u + 2] = k; keyData[u + 3] = IS_BLACK[k % 12] ? 0.17 : 0.33; lanes++; }
    }
    for (let p = 0; p < 12; p++) { let m = 0; for (let k = p; k < 128; k += 12) m = Math.max(m, body[k]); keyData[(128 + 64 + p) * 4 + 1] = m; }                // how strong each of the twelve notes is: the ring around the knot
    loud = ease(loud, Math.min(1, sum * 0.42), dt, 0.08);
    // follow the player: keys outside the picture move into it
    if (hi >= 0 && !(drag && drag.kind == "keys")) { const a = laneX(lo) - 1.2, b = laneX(hi) + 1.2, half = 14.4; if (b - a < 2 * half) { if (a < panTo - half) panTo = a + half; if (b > panTo + half) panTo = b - half; } } else if (sinceNote > 4 && !drag) panTo = 35.5 + 7 * clamp(octave, -1, 1) * 0.9;
    pan = ease(pan, clamp(panTo, 12 + 14.0, 64 - 14.0), dt, 0.35);

    // time passes: one row of history every 1/60 s
    for (let goal = Math.floor(real * RATE), n = 0; written < goal && n < 12; written++, n++) hist.set(level, (written % ROWS) * 128); if (written < Math.floor(real * RATE)) written = Math.floor(real * RATE);
    strips(lanes); knot(dt); M.hist.copyarraytomatrix(hist); M.keys.copyarraytomatrix(keyData); M.strip.copyarraytomatrix(strip);

    if (messageT > 0) { messageT -= dt; if (messageT <= 0) { message = ""; dirty = true; } }
    const quiet = idle > 5 && !drag && (sinceNote < 6 || tapeOn); letters = ease(letters, hidden || quiet ? 0 : 1, dt, 0.35); labels = ease(labels, hidden || (tapeOn && quiet) ? 0 : 1, dt, 0.5);
    title(held, dt); if (dirty && (letters > 0.01 || !lastDraw) && t0 - lastDraw > 40) { lastDraw = t0; draw(); hudMs = ease(hudMs, Date.now() - t0, 1, 4); }
    const v = view, s = function () { outlet(1, "param", ...arguments); }, f = function () { outlet(2, "param", ...arguments); }, head = ((written % ROWS) + ROWS) % ROWS, bl = 60 / Math.max(bpm, 20), run = P.arp || tapeOn || jamming ? 1 : 0;
    s("uCam", pan, v.h, v.f, v.yh); s("uHead", head); s("uTime", real % 3600); s("uLevel", loud); s("uTint", tint[0], tint[1], tint[2]); s("uLanes", lanes); s("uLabel", labels); s("uBeat", (beat - Math.floor(beat)) * bl, bl, run * Math.min(1, loud * 4));
    f("uTime", real % 3600); f("uLevel", loud); f("uHit", hit); f("uHud", letters); f("uChord", knotSize); f("uTint", tint[0], tint[1], tint[2]); f("uName", nameA);
    outlet(3, "history", "jit_matrix", M.hist.name); outlet(3, "strip", "jit_matrix", M.strip.name); outlet(3, "keys", "jit_matrix", M.keys.name);         // the last one starts the drawing of the frame
}
function follow() {                                           // COLLIDER is open: whenever its record changes the key, the scale of the keys follows
    const a = jam.peek(1, 0, 8), id = a[3] + "/" + a[4]; if (id == jamKey) return; const first = !jamKey; jamKey = id; if (a[4] < 0) return; root = Math.round(a[3]) % 12; scale = a[4] > 0 ? 2 : 1; remap(); say((first ? "PLAYING TOGETHER WITH COLLIDER: " : "THE RECORD CHANGES: ") + music.ROOTS[root] + " " + SCALES[scale].name, 5);
}
let jamKey = "";
function strips(lanes) {                                     // colours along the seam and over the planet, and the wave of the sound
    const w = buf.scope.peek(1, 0, 1024), start = buf.tap.peek(1, 132), v = view, act = []; let g = 0; for (let i = 0; i < 1024; i += 8) g = Math.max(g, Math.abs(w[i])); waveGain = ease(waveGain, g > 0.02 ? Math.min(6, 0.62 / g) : 1, 0.016, 0.4);
    for (let k = 0; k < 128; k++) if (level[k] > 0.004) act.push([laneX(k) - pan, level[k], HUE[k % 12]]);
    for (let i = 0; i < 512; i++) {
        const x = (i + 0.5) / 512, p = i * 4, q = (512 + i) * 4, sx = (x - 0.5) * 32, ax = (x * 2 - 1) * v.asp, a = (start + 2 * i) % 1024; let r = 0, gr = 0, b = 0, R = 0, G = 0, B = 0;
        for (let j = 0; j < act.length; j++) { const e = act[j], d = sx - e[0], l = e[1], c = e[2], s = l * (1.6 * Math.exp(-d * d * 2.2) + 0.35 * Math.exp(-d * d * 0.10)), d2 = (ax - e[0] / 15 * v.asp * 0.86) * 2.6, u = l * Math.exp(-d2 * d2); r += s * c[0]; gr += s * c[1]; b += s * c[2]; R += u * c[0]; G += u * c[1]; B += u * c[2]; }
        strip[p + 1] = strip[p + 1] * 0.35 + 0.65 * 0.5 * (w[a] + w[(a + 1) % 1024]) * waveGain; strip[p + 2] = r; strip[p + 3] = gr; strip[p] = b; strip[q + 1] = R; strip[q + 2] = G; strip[q + 3] = B;
    }
}
let waveGain = 1;

// The knot. The sound is slowed down 256 times (eight octaves), so that the eye can follow it: the lowest note runs around a ring,
// every other note winds around that ring at its own frequency. Two notes with the proportion p : q make a torus knot (p, q):
// a fifth is a trefoil. The piano's thirds are not pure, so their lines do not meet again: that is the beating you hear.
function knot(dt) {
    let n = [], sum = 0, r = 0, g = 0, b = 0; for (let k = 0; k < 128; k++) if (body[k] > 0.02) n.push(k); if (n.length > 7) { const keep = n.slice(0, 1).concat(n.slice(1).sort(function (x, y) { return body[y] - body[x]; }).slice(0, 6)); n = keep.sort(function (x, y) { return x - y; }); }
    n.forEach(function (k) { const a = body[k], c = HUE[k % 12]; sum += a; r += a * c[0]; g += a * c[1]; b += a * c[2]; }); knotSize = ease(knotSize, Math.min(1, sum * 0.7), dt, 0.07);
    if (sum > 0.02) { const m = Math.max(r, g, b) || 1; for (let i = 0; i < 3; i++) tint[i] = ease(tint[i], [r, g, b][i] / m, dt, 0.12); } else for (let i = 0; i < 3; i++) tint[i] = ease(tint[i], ICE[i], dt, 1.5);
    knotTime += dt; yawV *= Math.exp(-dt / 0.6); yaw += dt * (0.16 + yawV); leanTo = drag ? leanTo : ease(leanTo, 0.95, dt, 6); lean = ease(lean, leanTo + 0.10 * Math.sin(real * 0.31), dt, 0.2);
    const idleRing = !n.length, f = idleRing ? [0.35] : n.map(function (k) { return 440 * Math.pow(2, (k - 69) / 12) / 256; }), amp = idleRing ? [1] : n.map(function (k) { return body[k]; }), col = idleRing ? [ICE] : n.map(function (k) { return HUE[k % 12]; }), cnt = f.length;
    const top = f[cnt - 1] / f[0], cyc = Math.min(14, 14 * 7 / Math.max(7, top)), T = cyc / f[0], step = T / (N - 1), up = [0]; let tot = 0; for (let i = 1; i < cnt; i++) { up[i] = Math.pow(f[0] / f[i], 0.35) * Math.min(1, amp[i] / Math.max(amp[0], 0.15)); tot += up[i]; }
    const tube = cnt > 1 ? 0.42 * Math.min(1, 0.55 + 0.25 * (cnt - 1)) * Math.min(1, tot * 1.4) : 0; for (let i = 1; i < cnt; i++) up[i] *= tube / (tot || 1); const R0 = 0.95 - tube;
    const c = [], s = [], dc = [], ds = []; for (let i = 0; i < cnt; i++) { const w = 2 * Math.PI * f[i], a0 = w * (knotTime - T) + i * 0.9; c[i] = Math.cos(a0); s[i] = Math.sin(a0); dc[i] = Math.cos(w * step); ds[i] = Math.sin(w * step); }
    const cy = Math.cos(yaw), sy = Math.sin(yaw), cl = Math.cos(lean), sl = Math.sin(lean), asp = view.asp, hr = view.hr * 2 * (1 + 0.05 * hit) * (0.55 + 0.45 * Math.min(1, idleRing ? 0.5 : 0.25 + knotSize)), hx = view.hx * 2 - 1, hy = view.hy * 2 - 1, bright = idleRing ? 0.16 : Math.min(1.25, 0.25 + 1.3 * knotSize), thick = 0.0034 * (1 + 0.5 * Math.max(0, P.tone)) * (1 + 0.6 * hit);
    for (let i = 0; i < N; i++) {
        let rad = 0, z = 0, cr = 0, cg = 0, cb = 0, cw = 1e-4;
        for (let j = 0; j < cnt; j++) {
            const C = c[j], S = s[j]; if (j) { rad += up[j] * C; z += up[j] * S * (j & 1 ? 1 : -1); } const w = amp[j] * (0.5 + 0.5 * C) * (0.5 + 0.5 * C) + 0.02 * amp[j]; cr += w * col[j][0]; cg += w * col[j][1]; cb += w * col[j][2]; cw += w;
            c[j] = C * dc[j] - S * ds[j]; s[j] = S * dc[j] + C * ds[j]; if (!j) { kx[i] = C; kz[i] = S; }
        }
        const x = (R0 + rad) * kx[i], w = (R0 + rad) * kz[i], y = z * 1.15, X = x * cy + w * sy, W = -x * sy + w * cy, Y = y * cl - W * sl, Z = y * sl + W * cl, per = 1 / (1 - 0.30 * Z);
        kx[i] = X * hr * per; ky[i] = Y * hr * per; kz[i] = per; const age = i / (N - 1), e = bright * (0.10 + 0.78 * Math.pow(age, 1.6)) * (0.62 + 0.38 * per) * (i > N - 50 ? 2.2 : 1), o = (N + i) * 4; mc[o] = (0.82 * cr / cw + 0.18) * e; mc[o + 1] = (0.82 * cg / cw + 0.18) * e; mc[o + 2] = (0.82 * cb / cw + 0.18) * e; mc[o + 3] = 1;
    }
    for (let i = 0; i < N; i++) {                            // a ribbon, bright in the middle and dark at the edges
        const a = i > 0 ? i - 1 : 0, d = i < N - 1 ? i + 1 : i, tx = kx[d] - kx[a], ty = ky[d] - ky[a], l = Math.hypot(tx, ty) + 1e-9, w = thick * kz[i], nx = -ty / l * w, ny = tx / l * w;
        for (let q = 0; q < 3; q++) { const p = (q * N + i) * 3; mp[p] = (kx[i] + (q - 1) * nx) / asp + hx; mp[p + 1] = ky[i] + (q - 1) * ny + hy; mp[p + 2] = 0; }
    }
    mesh.pos.copyarraytomatrix(mp); mesh.col.copyarraytomatrix(mc); outlet(4, "colors", "jit_matrix", mesh.col.name); outlet(4, "points", "jit_matrix", mesh.pos.name);
}
function resize(force) {
    let w, h; if (full) { w = screenW; h = screenH; } else { const s = me.patcher.wind.size; w = Math.max(320, Math.round(s[0])); h = Math.max(200, Math.round(s[1])); } if (!force && w == vw && h == vh) return;
    if (started) keepClean(); vw = w; vh = h; dpi = Math.min(2, 2880 / vw); camera(); const pw = Math.round(vw * dpi / 2) * 2, ph = Math.round(vh * dpi / 2) * 2, q = Math.min(1, 2560 / pw) * quality, v = view;
    if (!full) outlet(5, "view", "presentation_rect", 0, 0, vw, vh);
    outlet(1, "dim", Math.round(pw * q / 2) * 2, Math.round(ph * q / 2) * 2); outlet(4, "size", "dim", pw, ph); outlet(2, "dim", pw, ph);
    outlet(1, "param", "uAspect", v.asp); outlet(1, "param", "uSeam", v.Zs, v.al, v.L); outlet(1, "param", "uSpeed", SPEED); outlet(1, "param", "uTop", v.yh + v.f * (4.75 - v.h) / v.Zs); outlet(2, "param", "uHolo", v.hx, v.hy, v.hr, v.asp); outlet(2, "param", "uSeamY", (v.yh - v.f * v.h / v.Zs) * 0.5 + 0.5); outlet(2, "param", "uUnit", 1 / vw, 1 / vh, v.k);
    nameK = ""; shown = null; dirty = true;
}

// ------------------------------------------------------------------------------------------------ lettering
const SYSTEM = max.os == "windows" ? "Microsoft YaHei" : "PingFang SC";
function colour(c, a) { mg.set_source_rgba(c[0], c[1], c[2], a); }
function width(s, size, track, mixed) { if (font.known(s, mixed)) return font.measure(s, size, track, mixed); mg.select_font_face(SYSTEM); mg.set_font_size(size * 1.42); const m = mg.text_measure(s); return m ? m[0] : s.length * size; }
function text(s, x, y, size, c, a, o) {
    o = o || {}; const track = o.track === undefined ? 2.6 : o.track, mx = o.mixed; let w = width(s, size, track, mx); if (o.max && w > o.max) { size *= Math.max(o.min || 0.5, o.max / w); w = width(s, size, track, mx); while (w > o.max && s.length > 4) { s = s.substring(0, s.length - 2).trim() + "."; w = width(s, size, track, mx); } }
    if (o.align == "r") x -= w; else if (o.align == "c") x -= w / 2; colour(c, a); if (font.known(s, mx)) font.draw(mg, s, x, y, size, track, o.weight || Math.max(1, size * 0.105), mx); else { mg.select_font_face(SYSTEM); mg.set_font_size(size * 1.42); mg.move_to(x, y); mg.show_text(s); } return w;
}
function line(x0, y0, x1, y1, w) { mg.set_line_width(w); mg.move_to(x0, y0); mg.line_to(x1, y1); mg.stroke(); }
function zone(id, arg, x0, y0, x1, y1, slider) { zones.push({ id: id, arg: arg, x0: x0, y0: y0, x1: x1, y1: y1, slider: !!slider }); }
function over(id, arg) { return hover && hover.id == id && hover.arg == arg; }
function surface(m, w, h) { m.clear_surface(); m.identity_matrix(); m.set_line_cap("round"); m.set_line_join("round"); }

function drawLabels() {                                      // letters on the keys: one cell for every white key, one for every black key
    if (!started) return; const m = new JitterObject("jit.mgraphics", 4096, 128), t = new JitterMatrix("hc_labelm", 4, "char", 4096, 128), old = mg; surface(m); mg = m;
    for (const c in LETTERS) { const n = 60 + 12 * octave + LETTERS[c], p = n % 12, w = 7 * Math.floor(n / 12) + WHITE[p] + (IS_BLACK[p] ? 1 : 0) - FIRST; if (w < 0 || w > 63) continue; text(c, w * 64 + 32, IS_BLACK[p] ? 106 : 42, 20, [1, 1, 1], 1, { align: "c", track: 0, weight: 2.6 }); }
    m.matrixcalc(t, t); mg = old; outlet(3, "labels", "jit_matrix", t.name); m.freepeer(); labelKeep = t;
}
let labelKeep = null;
function drawRing() {                                        // the circle of fifths around the knot: it is also the key to the colours
    const S = 720, m = new JitterObject("jit.mgraphics", S, S), t = new JitterMatrix("hc_ringm", 4, "char", S, S), old = mg; surface(m); mg = m; const N12 = ["C", "G", "D", "A", "E", "B", "F♯", "D♭", "A♭", "E♭", "B♭", "F"], R = S / 2 / 1.30 * 1.155;
    for (let i = 0; i < 12; i++) { const a = i * Math.PI / 6, x = S / 2 + R * Math.sin(a), y = S / 2 - R * Math.cos(a); text(N12[i], x, y + 7, 14, [1, 1, 1], 1, { align: "c", track: 0.6, weight: 2.2 }); }
    m.matrixcalc(t, t); mg = old; outlet(3, "ring", "jit_matrix", t.name); m.freepeer(); ringKeep = t;
}
let ringKeep = null;
function title(held, dt) {                                   // the name of what is sounding, a small picture of its own
    const id = held.join(","), k = view.k; if (held.length) { if (id != nameK) { nameK = id; const d = music.describe(held); if (d) { shown = d; drawTitle(d); } } nameA = ease(nameA, 1, dt, 0.03); } else { nameK = ""; nameA = ease(nameA, 0, dt, 0.9); }
}
function drawTitle(d) {
    const k = view.k, w = 400 * k, h = 96 * k, W = Math.round(w * dpi), H = Math.round(h * dpi), old = mg; if (!mgT || W != nameW || H != nameH) { nameW = W; nameH = H; if (mgT) mgT.freepeer(); mgT = new JitterObject("jit.mgraphics", W, H); textM = new JitterMatrix("hc_textm", 4, "char", W, H); }
    outlet(2, "param", "uText", 26 * k, vh * 0.655 - 104 * k, w, h); surface(mgT); mg = mgT; mg.scale(dpi, dpi);
    text(d.title, 8 * k, 44 * k, 29 * k, [1, 1, 1], 1, { track: 1.6, weight: 2.9 * k, max: 380 * k, mixed: true }); if (d.notes) text(d.notes, 8 * k, 66 * k, 8.2 * k, INK, 0.92, { track: 3, max: 380 * k }); if (d.detail) text(d.detail, 8 * k, (d.notes ? 85 : 66) * k, 7.2 * k, INK, 0.66, { track: 3, max: 380 * k });
    mg.matrixcalc(textM, textM); mg = old; outlet(3, "text", "jit_matrix", textM.name);
}

function draw() {
    const W = Math.round(vw * dpi / 2) * 2, H = Math.round(vh * dpi / 2) * 2; if (!mg || W != hudW || H != hudH) { hudW = W; hudH = H; if (mg) mg.freepeer(); mg = new JitterObject("jit.mgraphics", W, H); hud = new JitterMatrix("hc_hudm", 4, "char", W, H); }
    dirty = false; zones = []; surface(mg); mg.scale(W / vw, H / vh); const k = view.k, u = function (v) { return v * k; }, m = u(34), x1 = vw - m, s = SOUNDS[P.sound];
    const option = function (id, arg, label, on_, x, y) { const h = over(id, arg), w = text(label, x, y, u(6.8), on_ ? ICE : INK, on_ || h ? 1 : 0.72, { track: 3 }); if (on_) { colour(ICE, 1); line(x, y + u(5), x + Math.max(w, u(3)), y + u(5), u(1.2)); } zone(id, arg, x - u(6), y - u(14), x + w + u(6), y + u(9)); return w + u(15); };
    const head = function (key_, label, x, y) { text(key_, x, y, u(6.8), ICE, 0.95, { track: 2 }); text(label, x + u(34), y, u(6.8), INK, 0.90, { track: 3 }); };

    // top left: title and the way you play
    text("HOLOCHORD", m, m + u(15), u(15), INK, 1, { track: 7.5, weight: u(2.1) });
    text("COLOUR = NOTE   DEPTH = TIME   HEIGHT = LOUDNESS", m, m + u(38), u(6.2), INK, 0.66, { track: 3 }); text("KNOT = THE CHORD, EIGHT OCTAVES LOWER", m, m + u(53), u(6.2), INK, 0.66, { track: 3 });
    const c0 = m, c1 = m + u(106); let y = m + u(88), x = c1; const row = u(23);
    head("TAB", "ARP", c0, y); ARPS.forEach(function (n, i) { x += option("arp", i, n, P.arp == i, x, y); });
    y += row; x = c1; STEPS.forEach(function (q) { x += option("steps", q[0], q[1], P.steps == q[0], x, y); }); x += u(8); for (const o of [1, 2, 3]) x += option("octaves", o, o + (o == 1 ? " OCT" : ""), P.octaves == o, x, y);
    y += row; x = c1; head("Q", "CHORD", c0, y); music.CHORD_MODES.forEach(function (n, i) { x += option("chord", i, n, chord == i, x, y); });
    y += row; x = c1; head("B", "SCALE", c0, y); x += option("scale", 1, SCALES[scale].name, scale > 0, x, y); if (scale > 0) { text("N", x, y, u(6.8), ICE, 0.95); x += u(14); option("root", 0, "IN " + music.ROOTS[root], true, x, y); }
    y += row; x = c1; head("I", "HOLD", c0, y); option("hold", 0, P.hold ? "ON" : "OFF", P.hold > 0, x, y);
    y += row; x = c1; head("Z X", "OCTAVE", c0, y); x += option("oct", -1, "−", false, x, y); x += text(octave > 0 ? "+" + octave : octave < 0 ? "−" + -octave : "0", x, y, u(6.8), INK, 1) + u(15); option("oct", 1, "+", false, x, y);

    // top right: the sounds
    for (let i = 0; i < SOUNDS.length; i++) { const yy = m + u(9) + i * u(19.5), on_ = i == P.sound, h = over("sound", i), w = text(SOUNDS[i].name, x1 - u(26), yy, u(7.4), on_ ? ICE : INK, on_ || h ? 1 : 0.76, { align: "r", track: 3 }); text(String(i + 1), x1, yy, u(7.4), on_ ? ICE : INK, on_ ? 1 : 0.55, { align: "r" }); if (on_) { colour(ICE, 1); mg.ellipse(x1 - u(26) - w - u(14), yy - u(5.8), u(4), u(4)); mg.fill(); } zone("sound", i, x1 - u(26) - w - u(18), yy - u(13), x1 + u(8), yy + u(6)); }
    // sliders
    const s0 = x1 - u(208), v0 = s0 + u(66), v1 = x1 - u(32); y = m + u(9) + SOUNDS.length * u(19.5) + u(16);
    [["tone", "TONE", (P.tone + 1) / 2, (P.tone > 0 ? "+" : P.tone < 0 ? "−" : "") + Math.abs(Math.round(P.tone * 100))], ["space", "SPACE", P.space, Math.round(P.space * 100)], ["motion", "MOTION", P.motion, Math.round(P.motion * 100)], ["volume", "VOLUME", P.volume, Math.round(P.volume * 100)], ["tempo", "TEMPO", ((jamming ? bpm : P.tempo) - 60) / 120, Math.round(jamming ? bpm : P.tempo)]].forEach(function (q) {
        const h = over(q[0], 0), vx = v0 + (v1 - v0) * clamp(q[2], 0, 1); text(q[1], s0, y, u(6.8), INK, 0.90, { track: 3 }); colour(INK, 0.30); line(v0, y - u(3.2), v1, y - u(3.2), u(1.2)); colour(ICE, 1); line(q[0] == "tone" ? (v0 + v1) / 2 : v0, y - u(3.2), vx, y - u(3.2), u(2)); colour(h ? ICE : [1, 1, 1], 1); mg.ellipse(vx - u(4), y - u(7.2), u(8), u(8)); mg.fill(); text(String(q[3]), x1, y, u(6.8), INK, 0.85, { align: "r" }); zone(q[0], 0, v0, y - u(14), v1, y + u(8), true); y += u(21);
    });
    // MIDI, recording
    y += u(8); const port = function (id, label, name, on_) { text(label, s0, y, u(6.8), INK, 0.90, { track: 3 }); const h = over(id, 0), w = text(name, x1, y, u(6.8), on_ ? ICE : INK, on_ || h ? 1 : 0.72, { align: "r", track: 3, max: u(138), min: 0.8 }); zone(id, 0, x1 - Math.max(w, u(40)) - u(6), y - u(14), x1 + u(8), y + u(8)); y += u(21); };
    port("min", "MIDI IN", inChoice == "auto" ? (listening.length ? listening.join(" + ") : "AUTO") : inChoice.toUpperCase(), listening.length > 0); port("mout", "MIDI OUT", outChoice.toUpperCase(), outChoice != "off");
    y += u(1); x = x1; [["full", full ? "EXIT" : "FULL", false], ["rec", rec ? "STOP" : "REC", !!rec], ["tape", "TAPE", tapeOn && tapeName == "YOUR TAKE"], ["demo", "DEMO", tapeOn && tapeName != "YOUR TAKE"]].forEach(function (q) { const h = over(q[0], 0), w = text(q[1], x, y, u(6.8), q[0] == "rec" && rec ? [1, 0.28, 0.22] : q[2] ? ICE : INK, h || q[2] ? 1 : 0.9, { align: "r", track: 3 }); zone(q[0], 0, x - w - u(6), y - u(14), x + u(6), y + u(9)); x -= w + u(17); });

    if (!everPlayed && !tapeOn) { text("PLAY", vw / 2, vh * (1 - view.hy) + u(2), u(11), INK, 0.95, { align: "c", track: 6, weight: u(1.4) }); text("LETTER KEYS, MOUSE, OR A MIDI KEYBOARD", vw / 2, vh * (1 - view.hy) + u(20), u(5.8), INK, 0.7, { align: "c", track: 3 }); }
    let hint = message; if (!hint && hover) hint = { sound: "1 - 8     " + (hover.id == "sound" ? SOUNDS[hover.arg].about : ""), arp: "TAB     PLAYS THE HELD NOTES ONE AFTER ANOTHER", steps: "NOTES PER BEAT", octaves: "HOW FAR THE ARPEGGIO CLIMBS", chord: "Q     ONE FINGER PLAYS A WHOLE CHORD OF THE SCALE", scale: "B     EVERY KEY PLAYS A NOTE OF THE SCALE: NO WRONG NOTES", root: "N     NEXT KEY, A FIFTH HIGHER", hold: "I     NOTES STAY UNTIL THE NEXT CHORD", oct: "Z X", tone: "UP / DOWN     DARK OR BRIGHT", space: "ECHO AND ROOM", motion: "HOW MUCH THE SOUND MOVES", volume: "VOLUME", tempo: ", .     TEMPO", min: "CLICK FOR THE NEXT PORT", mout: "M     SEND YOUR NOTES TO ABLETON LIVE, SIBELIUS, HARDWARE", demo: "A SHORT PIECE THROUGH ALL TWELVE KEYS", tape: "ENTER     PLAY YOUR LAST TAKE AS A LOOP, AND PLAY ALONG", rec: "R     RECORD SOUND (.WAV) AND NOTES (.MID)", full: "0     FULL SCREEN, ESC RETURNS" }[hover.id] || "";
    if (hint) text(hint, vw / 2, vh * 0.655 - u(9), u(6.4), INK, 0.92, { align: "c", track: 3 });
    mg.matrixcalc(hud, hud); outlet(3, "hud", "jit_matrix", hud.name);
}

// ------------------------------------------------------------------------------------------------ start and stop
function loadbang() { const t = new Task(begin, me); t.schedule(400); }
function begin() {
    if (started) return; last = Date.now(); buf.sounds.poke(1, 0, Array.from(bank.table())); for (let k = 0; k < 160; k++) buf.keys.poke(1, k, 0); for (const k in P) set(k, P[k]); set("tapeon", 0); remap(); outlet(5, "screen");
    started = true; outlet(4, "size", "sendoutput", "rectangle", 0); resize(true); drawLabels(); drawRing(); written = Math.floor(real * RATE); outlet(7, "scan");
}
function notifydeleted() { for (const o of [mg, hud, mgT, textM, labelKeep, ringKeep, M.hist, M.keys, M.strip, mesh.pos, mesh.col]) if (o) o.freepeer(); }
