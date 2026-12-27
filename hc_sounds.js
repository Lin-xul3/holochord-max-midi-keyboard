/*
 * hc_sounds.js  -  the eight sounds of HOLOCHORD. Change a number, save, reopen the patch: that is all.
 *
 * Every sound is a small synthesiser with these parts:
 *   saws, count, detune, width     a stack of 1-7 sawtooth waves, detuned by some cents, spread between the speakers
 *   pulse, pw, pwm                 a pulse wave, its width, and how much the width moves
 *   sine + ratio, index, itime     a sine wave with frequency modulation (bells, electric pianos);  ratio2, index2, itime2: a second modulator
 *   sub, noise                     a sine one octave lower; noise
 *   a, d, s, r                     loudness: attack, decay, sustain, release (seconds, seconds, 0-1, seconds)
 *   cut, env, fa, fd, fs, fr       filter: cutoff in Hz, envelope in octaves, and the envelope's own times
 *   res, track, touch, drive       resonance, how the filter follows the pitch, how it follows the touch, distortion
 *   vib, vrate, vdelay             vibrato in cents, speed, delay
 *   vowel                          turns the sound into a voice (0-1)
 *   bend, btime                    pitch at the very start, in semitones, and how fast it settles
 *   wob, wrate                     filter movement in octaves; speed in Hz (0 = in time with the beat)
 *   fold                           wave folding (metal, growl)
 *   glide, mono                    slide time in seconds; 1 = one voice only
 *   level, chorus, echo, room, shimmer, hp, shift     loudness, effect sends, high-pass in Hz, transposition in semitones
 */
const ORDER = ["saws", "count", "detune", "pulse", "pw", "pwm", "sine", "ratio", "index", "itime", "ratio2", "index2", "itime2", "sub", "noise", "a", "d", "s", "r", "cut", "env", "fa", "fd", "fs", "fr", "res",
    "track", "touch", "drive", "vib", "vrate", "vdelay", "vowel", "bend", "btime", "level", "chorus", "echo", "room", "glide", "mono", "hp", "wob", "wrate", "fold", "width", "shimmer", "shift"];

const BASE = { count: 1, pw: 0.5, ratio: 1, itime: 1, ratio2: 1, itime2: 0.1, a: 0.003, d: 0.4, s: 0.6, r: 0.25, cut: 2000, fa: 0.003, fd: 0.4, fs: 0.3, fr: 0.25, vrate: 5.4, vdelay: 0.3, btime: 0.05, level: 0.3, hp: 20, wrate: 0.2, width: 0.5 };

const SOUNDS = [
    { name: "HELIOS", about: "SEVEN SAWS, BRIGHT AND WIDE", gm: 81, saws: 1, count: 7, detune: 19, width: 0.9, sub: 0.22, a: 0.004, d: 0.9, s: 0.62, r: 0.38, cut: 900, env: 2.7, fa: 0.004, fd: 0.65, fs: 0.42, fr: 0.4, res: 0.10, track: 0.45, touch: 1.4, level: 0.235, chorus: 0.25, echo: 0.24, room: 0.24, hp: 70, wob: 0.10, wrate: 0.13 },
    { name: "CRYSTAL", about: "FM GLASS, STRUCK AND LEFT TO RING", gm: 14, sine: 1, ratio: 3.0, index: 1.05, itime: 0.85, ratio2: 7.07, index2: 0.85, itime2: 0.10, a: 0.0015, d: 3.4, s: 0, r: 1.5, cut: 16000, track: 0.1, level: 0.22, chorus: 0.22, echo: 0.42, room: 0.48, shimmer: 0.30, hp: 60, vib: 2.5, vrate: 4.2, vdelay: 0.1 },
    { name: "NEBULA", about: "A SLOW CLOUD WITH A SHIMMER ABOVE IT", gm: 89, saws: 0.85, count: 5, detune: 24, width: 1, pulse: 0.22, pw: 0.42, pwm: 0.26, noise: 0.018, a: 0.75, d: 2.5, s: 0.85, r: 1.9, cut: 520, env: 1.5, fa: 1.5, fd: 3, fs: 0.62, fr: 1.8, res: 0.07, track: 0.5, touch: 1.0, level: 0.165, chorus: 0.75, echo: 0.14, room: 0.72, shimmer: 0.75, hp: 95, wob: 0.55, wrate: 0.11 },
    { name: "VOYAGER", about: "BRASS FROM A FILM ABOUT THE FUTURE", gm: 62, saws: 1, count: 3, detune: 13, width: 0.55, pulse: 0.18, pw: 0.5, pwm: 0.12, a: 0.055, d: 1.4, s: 0.80, r: 0.75, cut: 330, env: 2.75, fa: 0.17, fd: 1.6, fs: 0.55, fr: 0.7, res: 0.15, track: 0.5, touch: 1.7, drive: 0.25, vib: 8, vrate: 5.1, vdelay: 0.45, level: 0.19, chorus: 0.42, echo: 0.20, room: 0.60, hp: 50 },
    { name: "SERVO", about: "SHORT AND NERVOUS, MADE FOR THE ARPEGGIO", gm: 38, saws: 0.75, count: 2, detune: 9, width: 0.35, pulse: 0.55, pw: 0.32, pwm: 0.10, a: 0.0012, d: 0.24, s: 0.10, r: 0.13, cut: 300, env: 4.1, fa: 0.001, fd: 0.15, fs: 0.05, fr: 0.10, res: 0.52, track: 0.55, touch: 1.8, drive: 0.35, level: 0.47, chorus: 0.12, echo: 0.42, room: 0.20, hp: 45, wob: 0.7, wrate: 0.07 },
    { name: "LEVIATHAN", about: "A BASS THAT TURNS OVER IN THE DEEP", gm: 87, saws: 0.75, count: 3, detune: 21, width: 0.4, pulse: 0.30, sub: 0.85, a: 0.004, d: 1.2, s: 0.88, r: 0.22, cut: 210, env: 1.7, fa: 0.01, fd: 0.7, fs: 0.55, fr: 0.2, res: 0.42, track: 0.35, touch: 1.3, drive: 1.2, wob: 1.45, wrate: 0, fold: 0.35, level: 0.30, chorus: 0.10, echo: 0.05, room: 0.07, shift: -12, hp: 22 },
    { name: "SIREN", about: "THEREMIN: ONE VOICE, IT SLIDES", gm: 78, sine: 0.85, ratio: 1, index: 0.42, itime: 30, ratio2: 2, index2: 0.16, itime2: 30, a: 0.13, d: 1, s: 0.95, r: 0.32, cut: 5200, track: 0.3, vib: 30, vrate: 5.9, vdelay: 0.22, glide: 0.085, mono: 1, noise: 0.004, level: 0.33, chorus: 0.10, echo: 0.36, room: 0.55, hp: 80 },
    { name: "MONOLITH", about: "A CHOIR WITHOUT WORDS", gm: 52, saws: 1.0, count: 7, detune: 27, width: 1, noise: 0.05, vowel: 0.94, a: 0.42, d: 2, s: 0.9, r: 1.35, cut: 4800, env: 0.6, fa: 0.7, fd: 2, fs: 0.8, fr: 1.4, track: 0.15, touch: 0.7, vib: 13, vrate: 4.7, vdelay: 0.5, level: 0.10, chorus: 0.55, echo: 0.12, room: 0.85, shimmer: 0.30, hp: 95 }
];

// the numbers in the order in which the gen~ engine reads them
function table() {
    const out = new Float32Array(SOUNDS.length * 48);
    SOUNDS.forEach(function (s, i) { ORDER.forEach(function (k, j) { const v = s[k] !== undefined ? s[k] : BASE[k]; out[i * 48 + j] = v === undefined ? 0 : v; }); });
    return out;
}

exports.SOUNDS = SOUNDS;
exports.table = table;
