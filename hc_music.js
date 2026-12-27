/*
 * hc_music.js  -  everything HOLOCHORD knows about music: scales, chords, the names of chords, the demo piece, MIDI files.
 */

const SHARP = ["C", "C♯", "D", "D♯", "E", "F", "F♯", "G", "G♯", "A", "A♯", "B"], FLAT = ["C", "D♭", "D", "E♭", "E", "F", "G♭", "G", "A♭", "A", "B♭", "B"];
const ROOT = ["C", "D♭", "D", "E♭", "E", "F", "F♯", "G", "A♭", "A", "B♭", "B"], ROOT_MINOR = ["C", "C♯", "D", "E♭", "E", "F", "F♯", "G", "G♯", "A", "B♭", "B"];

const SCALES = [
    { name: "ALL 12 NOTES", steps: [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11] },
    { name: "MAJOR", steps: [0, 2, 4, 5, 7, 9, 11] },
    { name: "MINOR", steps: [0, 2, 3, 5, 7, 8, 10] },
    { name: "DORIAN", steps: [0, 2, 3, 5, 7, 9, 10] },
    { name: "LYDIAN", steps: [0, 2, 4, 6, 7, 9, 11] },
    { name: "HARMONIC MINOR", steps: [0, 2, 3, 5, 7, 8, 11] },
    { name: "GONG", steps: [0, 2, 4, 7, 9], about: "CHINESE PENTATONIC, GONG MODE" },
    { name: "YU", steps: [0, 3, 5, 7, 10], about: "CHINESE PENTATONIC, YU MODE" },
    { name: "BLUES", steps: [0, 3, 5, 6, 7, 10] },
    { name: "WHOLE TONE", steps: [0, 2, 4, 6, 8, 10] }];
const CHORD_MODES = ["OFF", "TRIAD", "7TH", "9TH"];

// ------------------------------------------------------------------------------------------------ keys -> notes
// table for the gen~ engine: 128 keys x 5 notes. With a scale every key plays the nearest note of the scale: there are no wrong notes.
function keyMap(scale, root, chord) {
    const st = SCALES[scale].steps, n = st.length, out = new Float32Array(128 * 5), all = [];
    for (let m = 0; m < 128; m++) if (st.indexOf(((m - root) % 12 + 12) % 12) >= 0) all.push(m);
    for (let k = 1; k < 128; k++) {
        let best = 0, d = 99;
        for (let i = 0; i < all.length; i++) { const e = Math.abs(all[i] - k) + (all[i] > k ? 0.1 : 0); if (e < d) { d = e; best = i; } }
        const size = [1, 3, 4, 5][chord];
        for (let j = 0; j < size; j++) {
            const note = n == 12 ? all[best] + [0, 3, 7, 10, 14][j] : all[best + 2 * j];            // without a scale: parallel minor chords
            if (note !== undefined && note < 121) out[k * 5 + j] = note;
        }
    }
    return out;
}
function inScale(scale, root, m) { return SCALES[scale].steps.indexOf(((m - root) % 12 + 12) % 12) >= 0; }

// ------------------------------------------------------------------------------------------------ notes -> names
const TYPES = [["", [0, 4, 7]], ["m", [0, 3, 7]], ["dim", [0, 3, 6]], ["aug", [0, 4, 8]], ["sus4", [0, 5, 7]], ["sus2", [0, 2, 7]],
    ["6", [0, 4, 7, 9]], ["m6", [0, 3, 7, 9]], ["7", [0, 4, 7, 10]], ["maj7", [0, 4, 7, 11]], ["m7", [0, 3, 7, 10]], ["m(maj7)", [0, 3, 7, 11]], ["dim7", [0, 3, 6, 9]], ["m7♭5", [0, 3, 6, 10]],
    ["7sus4", [0, 5, 7, 10]], ["7♯5", [0, 4, 8, 10]], ["maj7♯5", [0, 4, 8, 11]], ["add9", [0, 2, 4, 7]], ["m(add9)", [0, 2, 3, 7]], ["6/9", [0, 2, 4, 7, 9]], ["9", [0, 2, 4, 7, 10]], ["maj9", [0, 2, 4, 7, 11]],
    ["m9", [0, 2, 3, 7, 10]], ["7♭9", [0, 1, 4, 7, 10]], ["7♯9", [0, 3, 4, 7, 10]], ["9sus4", [0, 2, 5, 7, 10]], ["m11", [0, 2, 3, 5, 7, 10]], ["13", [0, 2, 4, 7, 9, 10]], ["maj13", [0, 2, 4, 7, 9, 11]],
    ["m13", [0, 2, 3, 7, 9, 10]], ["maj7♯11", [0, 4, 6, 7, 11]], ["maj9♯11", [0, 2, 4, 6, 7, 11]], ["7♯11", [0, 4, 6, 7, 10]], ["m9(maj7)", [0, 2, 3, 7, 11]]];
const JUST = [[1, 1], [16, 15], [9, 8], [6, 5], [5, 4], [4, 3], [45, 32], [3, 2], [8, 5], [5, 3], [9, 5], [15, 8]];
const INTERVALS = ["OCTAVE", "MINOR SECOND", "MAJOR SECOND", "MINOR THIRD", "MAJOR THIRD", "PERFECT FOURTH", "TRITONE", "PERFECT FIFTH", "MINOR SIXTH", "MAJOR SIXTH", "MINOR SEVENTH", "MAJOR SEVENTH"];

function noteName(m, flats) { return (flats ? FLAT : SHARP)[m % 12] + (Math.floor(m / 12) - 1); }
function gcd(a, b) { while (b) { const t = a % b; a = b; b = t; } return a; }

// whole-number proportions of the frequencies, lowest note first ("4 : 5 : 6")
function ratio(notes) {
    const f = notes.map(function (m) { const d = m - notes[0], j = JUST[d % 12]; return [j[0] * Math.pow(2, Math.floor(d / 12)), j[1]]; });
    let l = 1; f.forEach(function (q) { l = l * q[1] / gcd(l, q[1]); });
    let v = f.map(function (q) { return q[0] * l / q[1]; }), g = v[0]; v.forEach(function (x) { g = gcd(g, x); }); v = v.map(function (x) { return x / g; });
    return v;
}

// name of a set of notes: { title, notes, detail }
function describe(list) {
    const notes = list.slice().sort(function (a, b) { return a - b; }); if (!notes.length) return null;
    const pcs = []; notes.forEach(function (m) { if (pcs.indexOf(m % 12) < 0) pcs.push(m % 12); });
    if (pcs.length == 1) {
        const hz = 440 * Math.pow(2, (notes[0] - 69) / 12);
        if (notes.length == 1) return { title: noteName(notes[0], true), notes: "", detail: hz.toFixed(1) + " HZ" };
        const v = ratio(notes); return { title: FLAT[pcs[0]], notes: "OCTAVES", detail: v.join(" : ") };
    }
    if (pcs.length == 2 && notes.length == 2) {
        const d = notes[1] - notes[0], v = ratio(notes), just = 1200 * Math.log2(v[1] / v[0]), off = Math.round(d * 100 - just), o = Math.floor(d / 12);
        const name = d == 12 ? "OCTAVE" : INTERVALS[d % 12] + (o > 0 ? " + " + (o > 1 ? o + " OCTAVES" : "OCTAVE") : "");
        return { title: FLAT[notes[0] % 12] + " " + FLAT[notes[1] % 12], notes: name, detail: v[1] + " : " + v[0] + (off ? "   PIANO TUNING " + (off > 0 ? "+" : "−") + Math.abs(off) + " CENTS" : "") };
    }
    let best = 99, title = "", root = 0;
    pcs.forEach(function (r) {
        const set = pcs.map(function (p) { return (p - r + 12) % 12; });
        TYPES.forEach(function (t, i) {
            let c = r == notes[0] % 12 ? 0 : 0.75; const T = t[1];
            T.forEach(function (x) { if (set.indexOf(x) < 0) c += x == 7 ? 0.45 : (x == 0 ? 3 : 1.5); });
            set.forEach(function (x) { if (T.indexOf(x) < 0) c += 1.6; });
            c += i * 0.004 + T.length * 0.02; if (c < best) { best = c; title = t[0]; root = r; }
        });
    });
    if (pcs.length == 2 && best > 0.6) { title = "5"; root = (pcs[0] - pcs[1] + 12) % 12 == 7 ? pcs[1] : pcs[0]; best = (Math.abs(pcs[0] - pcs[1]) == 7 || Math.abs(pcs[0] - pcs[1]) == 5) ? 0 : 9; }
    const minor = title.charAt(0) == "m" && title.substring(0, 3) != "maj" || title.substring(0, 3) == "dim", R = minor ? ROOT_MINOR : ROOT;
    const flats = R[root].indexOf("♭") >= 0 || root == 5 || (minor && [0, 2, 7].indexOf(root) >= 0) || (title.charAt(0) == "7" || title.charAt(0) == "9") && [0, 2, 7].indexOf(root) >= 0, N = flats ? FLAT : SHARP;
    const v = notes.length <= 6 ? ratio(notes) : [], bass = notes[0] % 12, seen = [], text = [];
    notes.forEach(function (m) { if (seen.indexOf(m % 12) < 0) { seen.push(m % 12); text.push(N[m % 12]); } });
    return { title: best < 1.9 ? R[root] + title + (bass != root ? "/" + N[bass] : "") : text.slice(0, 5).join(" "), notes: best < 1.9 ? text.join("  ") : "A CLUSTER OF " + pcs.length + " NOTES", detail: v.length && v[v.length - 1] < 1000 ? v.join(" : ") : "" };
}

// ------------------------------------------------------------------------------------------------ the demo piece
// TWELVE COLOURS: every bar the harmony falls a fifth, so in twelve bars it passes through all twelve roots, and through the whole rainbow.
function demo() {
    const HELIOS = 0, CRYSTAL = 1, NEBULA = 2, VOYAGER = 3, SERVO = 4, LEVIATHAN = 5, SIREN = 6, MONOLITH = 7, ev = [];
    const put = function (bar, beat, len, note, vel, sound) { const t = bar * 4 + beat; ev.push([t, note, vel, sound]); ev.push([t + len - 0.02, note, 0, sound]); };
    // root in the bass, four voices above it: ii 9 - V 13, down a whole tone, ii 9 - V 13 ...
    const H = [[33, [60, 64, 67, 71]], [38, [60, 64, 66, 71]], [31, [58, 62, 65, 69]], [36, [58, 62, 64, 69]], [29, [56, 60, 63, 67]], [34, [56, 60, 62, 67]],
        [39, [61, 65, 66, 70]], [32, [60, 65, 66, 70]], [37, [59, 63, 64, 68]], [30, [58, 63, 64, 68]], [35, [57, 61, 62, 66]], [28, [56, 61, 62, 66]]];
    // melody: a two-bar thought, each time a whole tone lower; the second half starts an octave higher
    const M = [[0, 1, 71], [1, 0.5, 72], [1.5, 1.5, 76], [3, 0.5, 74], [3.5, 0.5, 72], [4, 2.5, 71], [6.5, 0.5, 69], [7, 1, 66]];
    const pattern = [0, 2, 4, 1, 3, 5, 2, 4];
    for (let b = 0; b < 12; b++) {
        const root = H[b][0], v = H[b][1], late = b >= 6;
        v.forEach(function (n, i) { put(b, 0.01 * i, 3.96, n, late ? 0.48 : 0.54, NEBULA); });
        if (late) v.slice(1).forEach(function (n, i) { put(b, 0, 3.6, n - 12, 0.36 + 0.02 * (b - 6), VOYAGER); });
        [[0, 1.4, 0], [1.5, 0.9, 0], [2.5, 0.45, 12], [3, 0.9, 7]].forEach(function (q) { put(b, q[0], q[1], root + 12 + q[2], q[0] ? 0.5 : 0.66, LEVIATHAN); });
        const up = v.map(function (n) { return n + 12; }).concat(v.slice(0, 2).map(function (n) { return n + 24; }));
        for (let s = 0; s < 8; s++) put(b, s * 0.5, 0.46, up[pattern[s]], (s % 4 == 0 ? 0.68 : 0.50) * (b < 2 ? 0.85 : 1), CRYSTAL);
        if (late) for (let s = 0; s < 16; s++) put(b, s * 0.25, 0.14, v[(s * 3) % 4] + (s % 8 > 4 ? 12 : 0), s % 4 == 0 ? 0.44 : 0.30, SERVO);
    }
    for (let p = 0; p < 6; p++) { const shift = -2 * p + (p >= 3 ? 12 : 0); if (p != 0) M.forEach(function (q) { put(2 * p, q[0], q[1] * 0.97, q[2] + shift, 0.66 + 0.04 * p, p == 3 || p == 4 ? SIREN : HELIOS); }); }
    // home: A minor, F, G, and A major
    [[33, [57, 60, 64, 71], 1], [29, [57, 60, 64, 71], 1], [31, [59, 62, 64, 69], 1], [33, [57, 61, 64, 69], 2]].forEach(function (c, i) {
        const b = 12 + i, len = c[2] * 4 - 0.1; c[1].forEach(function (n, j) { put(b, 0.02 * j, len, n, 0.72, MONOLITH); put(b, 0.02 * j, len, n, 0.38, VOYAGER); }); put(b, 0, len, c[0] + 12, 0.56, LEVIATHAN);
        for (let s = 0; s < (i == 3 ? 5 : 8); s++) put(b, s * 0.5, 0.46, c[1][pattern[s] % 4] + 12 + (pattern[s] > 3 ? 12 : 0), 0.5 - 0.05 * i, CRYSTAL);
    });
    [[12, 0, 2.02, 76], [12, 2, 1.02, 79], [12, 3, 1.02, 83], [13, 0, 3.02, 81], [13, 3, 1.02, 79], [14, 0, 2.02, 78], [14, 2, 2.02, 74], [15, 0, 7.2, 73]].forEach(function (q) { put(q[0], q[1], q[2], q[3], 0.62, SIREN); });
    ev.sort(function (a, b) { return a[0] - b[0] || a[2] - b[2]; });
    return { name: "TWELVE COLOURS", tempo: 92, beats: 72, events: ev };
}

// ------------------------------------------------------------------------------------------------ MIDI file (type 1: one track for every sound)
function midiFile(events, tempo, sounds) {                    // events: [seconds, note, velocity 0-1, sound]
    const PPQ = 480, out = [], push = function (a, s) { for (let i = 0; i < s.length; i++) a.push(s.charCodeAt(i) & 127); }, num = function (a, v, n) { for (let i = n - 1; i >= 0; i--) a.push((v >> (8 * i)) & 255); };
    const vlq = function (a, v) { const b = [v & 127]; while ((v >>= 7) > 0) b.unshift((v & 127) | 128); b.forEach(function (x) { a.push(x); }); };
    const chunk = function (t) { push(out, "MTrk"); num(out, t.length, 4); t.forEach(function (x) { out.push(x); }); };
    const used = []; events.forEach(function (e) { if (e[2] > 0 && used.indexOf(e[3]) < 0) used.push(e[3]); }); used.sort();
    push(out, "MThd"); num(out, 6, 4); num(out, 1, 2); num(out, used.length + 1, 2); num(out, PPQ, 2);
    const head = [0, 255, 3, 9]; push(head, "HOLOCHORD"); head.push(0, 255, 81, 3); num(head, Math.round(60000000 / tempo), 3); head.push(0, 255, 88, 4, 4, 2, 24, 8, 0, 255, 47, 0); chunk(head);
    used.forEach(function (s, i) {
        const ch = i < 9 ? i : i + 1, t = [0, 255, 3, sounds[s].name.length]; let last = 0; push(t, sounds[s].name); t.push(0, 192 | ch, sounds[s].gm);
        const on = {}; events.forEach(function (e) {
            const tick = Math.round(e[0] * tempo / 60 * PPQ), n = Math.round(e[1]);
            if (e[2] > 0 && e[3] == s) { if (on[n]) { vlq(t, Math.max(0, tick - last)); t.push(128 | ch, n, 64); last = Math.max(last, tick); } vlq(t, Math.max(0, tick - last)); t.push(144 | ch, n, Math.max(1, Math.min(127, Math.round(e[2] * 127)))); last = Math.max(last, tick); on[n] = true; }
            else if (e[2] <= 0 && on[n] && (e[3] == s || e[3] > 50)) { vlq(t, Math.max(0, tick - last)); t.push(128 | ch, n, 64); last = Math.max(last, tick); delete on[n]; }
        });
        const end = Math.round(events[events.length - 1][0] * tempo / 60 * PPQ); for (const n in on) { vlq(t, Math.max(0, end - last)); t.push(128 | ch, +n, 64); last = Math.max(last, end); }
        t.push(0, 255, 47, 0); chunk(t);
    });
    return out;
}

exports.SCALES = SCALES; exports.CHORD_MODES = CHORD_MODES; exports.ROOTS = FLAT;
exports.keyMap = keyMap; exports.inScale = inScale; exports.describe = describe; exports.demo = demo; exports.midiFile = midiFile; exports.noteName = noteName;
