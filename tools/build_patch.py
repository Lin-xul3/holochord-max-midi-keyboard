"""Builds holochord.maxpat (Max 9) from the sound modules in ../source.

Run:  python3 tools/build_patch.py          (Python 3, no packages)
Note: this OVERWRITES ../holochord.maxpat. If you have edited the patch in Max, save it under another name first.
"""
import json
import os

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
APP = {"major": 9, "minor": 1, "revision": 5, "architecture": "x64", "modernui": 1}
INK, DIM, ACC = [0.86, 0.93, 1.0, 1.0], [0.60, 0.65, 0.72, 1.0], [0.52, 0.78, 1.0, 1.0]


class Patch:
    def __init__(self):
        self.boxes, self.lines, self.n = [], [], 0

    def box(self, maxclass, text, x, y, w, h=22, ins=1, outs=0, types=None, **kw):
        self.n += 1
        b = {"id": f"obj-{self.n}", "maxclass": maxclass, "numinlets": ins, "numoutlets": outs, "patching_rect": [float(x), float(y), float(w), float(h)]}
        if outs:
            b["outlettype"] = types or [""] * outs
        if text is not None:
            b["text"] = text
        b.update(kw)
        self.boxes.append({"box": b})
        return b["id"]

    def obj(self, text, x, y, w=None, ins=1, outs=1, types=None, **kw):
        return self.box("newobj", text, x, y, w or max(44, 6.6 * len(text) + 16), 22, ins, outs, types, **kw)

    def msg(self, text, x, y, w=None):
        return self.box("message", text, x, y, w or max(32, 6.6 * len(text) + 14), 22, 2, 1)

    def note(self, text, x, y, w, size=12.0, color=DIM, bold=False):
        n = text.count("\n") + 1
        return self.box("comment", text, x, y, w, n * size * 1.36 + 7, 1, 0, fontsize=size, textcolor=color, linecount=n, **({"fontface": 1} if bold else {}))

    def area(self, x, y, w, h, title):
        self.box("panel", None, x, y, w, h, 1, 0, bgcolor=[0.095, 0.110, 0.140, 1.0], border=1, bordercolor=[0.20, 0.25, 0.32, 1.0], rounded=8, mode=0, background=1)
        self.note(title, x + 12, y + 8, 420, 13.0, ACC, True)

    def con(self, a, o, b, i=0):
        self.lines.append({"patchline": {"source": [a, o], "destination": [b, i]}})

    def patcher(self, rect, cls="box", **kw):
        return dict({"fileversion": 1, "appversion": APP, "classnamespace": cls, "rect": rect, "gridsize": [15.0, 15.0], "boxes": self.boxes, "lines": self.lines}, **kw)

    def gen(self, name, nin, nout, x, y, w):
        code = open(os.path.join(ROOT, "source", name + ".genexpr"), encoding="utf-8").read()
        s = Patch()
        cb = s.box("codebox", None, 30, 70, 1100, 700, nin, nout, code=code, fontface=0, fontname="<Monospaced>", fontsize=12.0)
        for k in range(nin):
            s.con(s.obj(f"in {k + 1}", 30 + k * 70, 25, 45, 0, 1), 0, cb, k)
        for k in range(nout):
            s.con(cb, k, s.obj(f"out {k + 1}", 30 + k * 70, 790, 50, 1, 0), 0)
        return self.obj(f"gen~ @title {name}", x, y, w, nin, nout, ["signal"] * nout, patcher=s.patcher([80.0, 80.0, 1170.0, 880.0], "dsp.gen"))


SLAB = "@type float16 @rectangle 0"


def bloom():
    """Six halvings of the picture and back up again: a wide, soft glow."""
    s = Patch()
    s.note("BLOOM: the bright parts of the picture are shrunk six times, then blurred and added on the way back up.", 20, 8, 760, color=INK)
    ins = [s.box("inlet", None, 30 + 150 * i, 40, 30, 30, 0, 1, comment=c) for i, c in enumerate(("scene", "knot", "interface"))]
    down, up = [], []
    for i in range(6):
        down.append(s.obj(f"jit.gl.slab hc @file hc_bloom_down.jxs {SLAB} @inputs 3 @dimscale 0.5 0.5" + (" @param uFirst 1." if i == 0 else ""), 30, 90 + i * 60, 560, 3, 2))
        if i < 5:
            up.append(s.obj(f"jit.gl.slab hc @file hc_bloom_up.jxs {SLAB} @dimscale 2 2", 640, 90 + i * 60 + 28, 440, 2, 2))
    for i in range(3):
        s.con(ins[i], 0, down[0], i)
    for i in range(5):
        t = s.obj("t l l", 30, 90 + i * 60 + 28, 60, 1, 2)
        s.con(down[i], 0, t)
        s.con(t, 0, down[i + 1], 0)
        s.con(t, 1, up[i], 1)
    s.con(down[5], 0, up[4], 0)
    for i in range(4, 0, -1):
        s.con(up[i], 0, up[i - 1], 0)
    o = s.box("outlet", None, 640, 60, 30, 30, 1, 0, comment="glow")
    s.con(up[0], 0, o)
    return s.patcher([120.0, 120.0, 1120.0, 520.0])


def midi_in():
    """One hardware port. Notes, pedal, bend and wheel go straight into buffer~ hc_keys, where the engine reads them: nothing waits for the screen."""
    s = Patch()
    s.note("Notes go straight into buffer~ hc_keys (0-127 = velocity of each key, 128 = pedal, 129 = pitch bend, 130 = mod wheel).", 20, 8, 760, color=INK)
    i = s.box("inlet", None, 30, 40, 30, 30, 0, 1, comment="port <name>")
    mi, mp = s.obj("midiin none", 30, 80, 90, 1, 1, ["int"]), s.obj("midiparse @hires 1", 30, 112, 200, 1, 8)
    s.con(i, 0, mi)
    s.con(mi, 0, mp)
    un, dv, pk = s.obj("unpack 0 0", 30, 160, 80, 1, 2, ["int", "int"]), s.obj("/ 127.", 91, 190, 50, 2, 1, ["float"]), s.obj("pack 0 0.", 30, 222, 80, 2, 1)
    s.con(mp, 0, un)
    s.con(un, 1, dv)
    s.con(dv, 0, pk, 1)
    s.con(un, 0, pk, 0)
    ct, rc = s.obj("t l l", 200, 160, 50, 1, 2), s.obj("route 64 1", 200, 190, 80, 1, 3)
    s.con(mp, 2, ct)
    s.con(ct, 0, rc)
    p1, p2, p3 = s.obj("/ 127.", 200, 222, 50, 2, 1, ["float"]), s.obj("/ 127.", 260, 222, 50, 2, 1, ["float"]), s.obj("prepend 129", 400, 222, 84)
    m1, m2 = s.msg("128 $1", 200, 252), s.msg("130 $1", 260, 252)
    s.con(rc, 0, p1)
    s.con(rc, 1, p2)
    s.con(p1, 0, m1)
    s.con(p2, 0, m2)
    s.con(mp, 5, p3)
    ke = s.obj("peek~ hc_keys", 30, 300, 100, 3, 1, ["float"])
    for a in (pk, m1, m2, p3):
        s.con(a, 0, ke)
    o = s.box("outlet", None, 520, 300, 30, 30, 1, 0, comment="controllers, for the sliders")
    pc = s.obj("prepend ctl", 520, 222, 84)
    s.con(ct, 1, pc)
    s.con(pc, 0, o)
    return s.patcher([120.0, 120.0, 820.0, 380.0])


def midi_out():
    """Every millisecond: has the engine started or stopped notes? Then send them."""
    s = Patch()
    s.note("The engine writes every note it starts or stops into buffer~ hc_events: [0] = counter, event n at 4 * (1 + n % 1000) = note, velocity ...", 20, 8, 860, color=INK)
    i = s.box("inlet", None, 30, 40, 30, 30, 0, 1, comment="send 0/1, port <name>, alloff")
    r = s.obj("route send out alloff", 30, 80, 160, 1, 4)
    s.con(i, 0, r)
    tg, me = s.box("toggle", None, 30, 110, 24, 24, 1, 1, ["int"], parameter_enable=0), s.obj("metro 1", 30, 142, 60, 2, 1, ["bang"])
    s.con(r, 0, tg)
    s.con(tg, 0, me)
    t = s.obj("t b b", 30, 174, 60, 1, 2, ["bang", "bang"])
    s.con(me, 0, t)
    z, cnt = s.msg("0", 120, 174), s.obj("peek~ hc_events", 120, 204, 110, 3, 1, ["float"])
    s.con(t, 1, z)
    s.con(z, 0, cnt)
    # up to 12 new events per millisecond: seen = seen + 1 until it reaches the counter
    u = s.obj("uzi 12", 30, 236, 60, 2, 3, ["bang", "bang", "int"])
    s.con(t, 0, u)
    seen, ne, sel = s.obj("i", 30, 268, 40, 2, 1, ["int"]), s.obj("- 0", 30, 298, 50, 2, 1, ["int"]), s.obj("if $i1 < -900 || $i1 > 0 then set out3 1 else if $i1 < 0 then bang", 30, 328, 380, 1, 1)
    s.con(u, 0, seen)
    s.con(seen, 0, ne, 0)
    s.con(cnt, 0, ne, 1)
    s.boxes = [q for q in s.boxes if q["box"]["id"] != sel]
    lt = s.obj("split -900 -1", 30, 328, 90, 3, 2, ["int", "int"])
    s.con(ne, 0, lt)
    st = s.obj("t b", 30, 358, 40, 1, 1, ["bang"])
    s.con(lt, 0, st)
    # out of range (first start, or the counter was reset): jump to the counter
    nz, jt, ci = s.obj("sel 0", 140, 358, 50, 2, 2, ["bang", ""]), s.obj("t b", 175, 388, 40, 1, 1, ["bang"]), s.obj("i", 250, 388, 40, 2, 1, ["int"])
    s.con(lt, 1, nz)
    s.con(nz, 1, jt)
    s.con(jt, 0, ci)
    s.con(cnt, 0, ci, 1)
    s.con(ci, 0, seen, 1)
    s2 = s.obj("i", 30, 388, 40, 2, 1, ["int"])
    s.con(st, 0, s2)
    s.con(seen, 0, s2, 1)
    tt = s.obj("t i i", 30, 418, 60, 1, 2, ["int", "int"])
    s.con(s2, 0, tt)
    inc = s.obj("+ 1", 110, 448, 40, 2, 1, ["int"])
    s.con(tt, 1, inc)
    s.con(inc, 0, seen, 1)
    ex = s.obj("expr 4 * (1 + $i1 % 1000)", 30, 478, 180, 1, 1)
    s.con(tt, 0, ex)
    t3 = s.obj("t i i", 30, 508, 60, 1, 2, ["int", "int"])
    s.con(ex, 0, t3)
    pn, a1, pv = s.obj("peek~ hc_events", 30, 568, 110, 3, 1, ["float"]), s.obj("+ 1", 170, 538, 40, 2, 1, ["int"]), s.obj("peek~ hc_events", 170, 568, 110, 3, 1, ["float"])
    s.con(t3, 0, pn)
    s.con(t3, 1, a1)
    s.con(a1, 0, pv)
    sc, no = s.obj("expr ceil($f1 * 127. - 0.02)", 170, 598, 200, 1, 1), s.obj("noteout none", 30, 640, 100, 3, 0)
    s.con(pv, 0, sc)
    s.con(sc, 0, no, 1)
    s.con(pn, 0, no, 0)
    s.con(r, 1, no, 0)
    # all notes off
    al, cf, co = s.msg("123 0", 420, 110), s.obj("ctlout none", 420, 172, 90, 3, 0), s.obj("unpack 0 0", 420, 142, 80, 1, 2, ["int", "int"])
    s.con(r, 2, al)
    s.con(al, 0, co)
    s.con(co, 1, cf, 0)
    s.con(co, 0, cf, 1)
    s.con(r, 1, cf, 0)
    return s.patcher([120.0, 120.0, 960.0, 700.0])


def build():
    p = Patch()
    # ------------------------------------------------------------------ instrument (presentation mode): only the picture
    view = p.box("jit.pwindow", None, 1130, 700, 320, 180, 1, 2, ["jit_matrix", ""], presentation=1, presentation_rect=[0.0, 0.0, 1280.0, 720.0], name="hc_view", idlemouse=1, border=0.0, sync=1)
    p.note("HOLOCHORD", 24, 10, 300, 26.0, ACC, True)
    p.note("A holographic MIDI keyboard. This is the engine room.\nCmd-Alt-E (Ctrl-Alt-E on Windows) switches between this view and the instrument.", 214, 12, 660, 12.0, INK)

    # ------------------------------------------------------------------ 1 control
    p.area(20, 62, 1440, 178, "1  CONTROL")
    r = p.obj("r holochord", 40, 112, 84, 0, 1)
    rb = p.obj("r hc_back", 140, 112, 74, 0, 1)
    ky, ku = p.obj("key", 240, 112, 44, 0, 4, ["int"] * 4), p.obj("keyup", 350, 112, 50, 0, 4, ["int"] * 4)
    ac = p.obj("active", 470, 112, 50, 0, 1, ["int"])
    q1, q2 = p.obj("pack 0 0", 240, 136, 60, 2, 1), p.obj("pack 0 0", 350, 136, 60, 2, 1)                  # character and place of the key
    k1, k2, k3 = p.obj("prepend key", 240, 158, 90), p.obj("prepend keyup", 350, 158, 104), p.obj("prepend active", 470, 142, 108)
    p.note("Any message to [send holochord] works like a button: note 60 100, sound 3, arp 4, tone 0.5, demo 1 ...\n(full list at the top of holochord.js). So a sensor, OSC or another patch can play the keyboard.", 610, 106, 640)
    js = p.obj("v8 holochord.js", 40, 182, 1400, 3, 8)
    rf, rm = p.obj("r hc_frame", 740, 148, 82, 0, 1), p.obj("r hc_mouse", 1300, 148, 84, 0, 1)
    for a, q, b in ((ky, q1, k1), (ku, q2, k2)):
        p.con(a, 0, q, 0)
        p.con(a, 1, q, 1)
        p.con(q, 0, b)
    p.con(ac, 0, k3)
    for a in (r, rb, k1, k2, k3):
        p.con(a, 0, js, 0)
    p.con(rf, 0, js, 1)
    p.con(rm, 0, js, 2)
    for k, n in enumerate(("engine", "scene", "final", "textures", "knot", "window", "audio", "midi")):
        p.con(js, k, p.obj(f"s hc_{n}", min(40 + k * 1390 / 7.0, 1350), 208, 92, 1, 0))

    # ------------------------------------------------------------------ 2 sound
    p.area(20, 254, 560, 640, "2  SOUND")
    rg = p.obj("route voices effects", 150, 296, 140, 1, 3)
    p.con(p.obj("r hc_engine", 40, 296, 86, 0, 1), 0, rg)
    voices = p.gen("voices", 1, 9, 40, 326, 260)
    fx = p.gen("effects", 9, 4, 40, 362, 260)
    p.con(rg, 0, voices)
    p.con(rg, 1, fx)
    for k in range(9):
        p.con(voices, k, fx, k)
    p.note("Keys, arpeggio, tape, 16 voices with 8 sounds;\nthen ensemble, echo, space, limiter. Everything\nthat must be in time happens in these two.", 320, 296, 250)
    p.note("Shared memory. The names say what is inside;\nthe list is at the top of source/voices.genexpr.", 40, 394, 300)
    for k, (n, size) in enumerate((("hc_keys", 160), ("hc_map", 640), ("hc_sounds", 384), ("hc_tape", 16384), ("hc_events", 4096), ("hc_tap", 160), ("hc_scope", 1024), ("jam_clock", 16))):
        p.obj(f"buffer~ {n} @samps {size}", 40 + 260 * (k % 2), 440 + 28 * (k // 2), 240, 1, 2, ["float", "bang"])
    ra, on = p.obj("route on rec", 40, 600, 90, 1, 3), p.msg("start", 40, 632, 84)
    dac, rec = p.obj("dac~ 1 2", 40, 700, 70, 2, 0), p.obj("sfrecord~ 2", 180, 700, 84, 2, 1, ["signal"])
    p.note("REC writes recordings/<name>.wav here;\nholochord.js writes the .mid next to it", 280, 696, 280)
    p.con(p.obj("r hc_audio", 40, 570, 80, 0, 1), 0, ra)
    p.con(ra, 0, on)
    p.con(ra, 1, rec)
    p.con(on, 0, dac)
    for a, o, b, i in ((fx, 0, dac, 0), (fx, 1, dac, 1), (fx, 2, rec, 0), (fx, 3, rec, 1)):
        p.con(a, o, b, i)

    # ------------------------------------------------------------------ 3 MIDI
    p.area(20, 908, 1440, 170, "3  MIDI")
    rt = p.obj("route in1 in2 in3 in4 out send alloff scan", 40, 982, 330, 1, 9)
    p.con(p.obj("r hc_midi", 40, 950, 74, 0, 1), 0, rt)
    back = p.obj("s hc_back", 40, 1046, 74, 1, 0)
    for k in range(4):
        q = p.obj("p midi_in", 40 + 84 * k, 1014, 70, 1, 1, patcher=midi_in())
        p.con(rt, k, q)
        p.con(q, 0, back)
    po = p.obj("p midi_out", 420, 1046, 76, 1, 0, patcher=midi_out())
    for k, n in ((4, "prepend out"), (5, "prepend send"), (6, "alloff")):
        q = p.obj(n, 420 + 100 * (k - 4), 1014, 92) if k < 6 else p.msg(n, 620, 1014, 60)
        p.con(rt, k, q)
        p.con(q, 0, po)
    p.note("four input ports; notes go straight to the engine", 40, 928, 320)
    p.note("notes to other programs", 420, 984, 200)
    tb, neg = p.obj("t b b", 780, 950, 60, 1, 2, ["bang", "bang"]), p.msg("-1", 900, 950, 36)
    mi, mo = p.obj("midiinfo @autopollinput 1", 860, 982, 180, 2, 1), p.obj("midiinfo @autopolloutput 1", 1060, 982, 190, 2, 1)
    pi, pp = p.obj("prepend midiports in", 860, 1014, 150), p.obj("prepend midiports out", 1060, 1014, 160)
    p.con(rt, 7, tb)
    p.con(tb, 1, neg)
    p.con(neg, 0, mi, 1)
    p.con(tb, 0, mo, 0)
    p.con(mi, 0, pi)
    p.con(mo, 0, pp)
    p.con(pi, 0, back)
    p.con(pp, 0, back)
    p.note("names of the ports; a keyboard that is plugged in later is found too", 860, 928, 440)

    # ------------------------------------------------------------------ 4 picture
    p.area(600, 254, 860, 400, "4  PICTURE")
    tx = p.obj("route keys strip history hud text ring labels picture", 620, 326, 420, 1, 9)
    p.con(p.obj("r hc_textures", 620, 296, 92, 0, 1), 0, tx)
    T = "jit.gl.texture hc @rectangle 0"
    names = [("keys", "@type float32 @filter nearest nearest"), ("strip", "@type float32 @filter linear linear @wrap clampedge clampedge"), ("history", "@type float32 @filter linear linear @wrap clampedge repeat"), ("hud", "@type char"), ("text", "@type char"), ("ring", "@type char"), ("labels", "@type char")]
    tex = [p.obj(f"{T} @name hc_{n} {a}", 1060, 296 + 26 * k, 390, 1, 2) for k, (n, a) in enumerate(names)]
    for k in range(7):
        p.con(tx, k, tex[k])
    # knot: a ribbon mesh, drawn off screen
    node = p.obj("jit.gl.node hc @name hc_knot @capture 1 @type float16 @adapt 0 @dim 2560 1440 @erase_color 0 0 0 0", 620, 394, 420, 1, 3)
    p.boxes[-1]["box"]["patching_rect"][3] = 36.0
    mesh = p.obj("jit.gl.mesh hc_knot @draw_mode tri_grid @lighting_enable 0 @blend_enable 1 @blend_mode 1 1 @depth_enable 0 @transform_reset 2 @auto_normals 0 @color 1 1 1 1", 620, 470, 420, 9, 2)
    p.boxes[-1]["box"]["patching_rect"][3] = 36.0
    rk = p.obj("route size points colors", 700, 440, 160, 1, 4)
    p.con(p.obj("r hc_knot", 620, 440, 74, 0, 1), 0, rk)
    p.con(rk, 0, node)
    p.con(rk, 1, mesh, 0)
    p.con(rk, 2, mesh, 3)
    # scene, glow, final picture
    tk = p.obj("t l l", 1300, 480, 60, 1, 2)
    scene = p.obj(f"jit.gl.slab hc @file hc_scene.jxs @inputs 5 @adapt 0 @dim 2560 1440 {SLAB}", 620, 530, 500, 5, 2)
    p.con(p.obj("r hc_scene", 1140, 530, 78, 0, 1), 0, scene)
    bl = p.obj("p bloom", 760, 576, 70, 3, 1, patcher=bloom())
    fin = p.obj("jit.gl.slab hc @file hc_final.jxs @inputs 7 @adapt 0 @dim 2560 1440 @type char @rectangle 0", 620, 616, 560, 7, 2)
    p.con(p.obj("r hc_final", 1200, 616, 78, 0, 1), 0, fin)
    ts = p.obj("t l l", 620, 576, 60, 1, 2)
    out = p.obj("s hc_picture", 1300, 616, 84, 1, 0)
    for a, o, b, i in ((tex[0], 0, tk, 0), (tk, 1, fin, 6), (tk, 0, scene, 1), (tex[1], 0, scene, 3), (tex[2], 0, scene, 0), (node, 0, scene, 2), (tex[6], 0, scene, 4),
                       (node, 0, bl, 1), (node, 0, fin, 2), (tex[3], 0, bl, 2), (tex[3], 0, fin, 3), (tex[4], 0, fin, 4), (tex[5], 0, fin, 5), (scene, 0, ts, 0), (ts, 1, fin, 1), (ts, 0, bl, 0), (bl, 0, fin, 0), (fin, 0, out, 0)):
        p.con(a, o, b, i)

    # ------------------------------------------------------------------ 5 window
    p.area(600, 668, 860, 226, "5  WINDOW")
    p.con(p.obj("r hc_picture", 1130, 676, 84, 0, 1), 0, view)
    p.con(view, 1, p.obj("s hc_mouse", 1366, 676, 84, 1, 0))
    rv = p.obj("route view full screen clean", 620, 730, 200, 1, 5)
    p.con(p.obj("r hc_window", 620, 702, 86, 0, 1), 0, rv)
    p.con(rv, 0, view)
    sfu = p.obj("s hc_full_window", 660, 762, 112, 1, 0)
    ss, ps = p.obj("screensize", 780, 762, 74, 1, 2), p.obj("prepend screen", 780, 792, 98)
    cl, tp = p.msg("clean", 890, 762, 46), p.obj("thispatcher", 890, 792, 80, 1, 2)
    sb = p.obj("s hc_back", 780, 822, 76, 1, 0)
    for a, o, b, i in ((rv, 1, sfu, 0), (rv, 2, ss, 0), (rv, 3, cl, 0), (cl, 0, tp, 0), (ss, 0, ps, 0), (ps, 0, sb, 0)):
        p.con(a, o, b, i)
    # save a picture: let one frame through to a matrix, then write it to disk
    rps, reg, zl = p.obj("r hc_save", 990, 702, 72, 0, 1), p.obj("t b s", 990, 730, 60, 1, 2, ["bang", ""]), p.obj("zl reg", 1050, 822, 56, 2, 2)
    p.con(tx, 7, p.obj("s hc_save", 1190, 576, 72, 1, 0))
    tb2, dl, tz = p.obj("t b 1", 990, 758, 60, 1, 2, ["bang", "int"]), p.obj("delay 200", 990, 786, 66, 2, 1, ["bang"]), p.obj("t b 0", 980, 822, 60, 1, 2, ["bang", "int"])
    pg, rp = p.obj("gate", 900, 850, 60, 2, 1), p.obj("r hc_picture", 800, 850, 84, 0, 1)
    ex, pm = p.msg("exportimage $1 png", 980, 850, 130), p.obj("jit.matrix 4 char 1280 720 @adapt 1", 620, 866, 236, 1, 2)
    for a, o, b, i in ((rps, 0, reg, 0), (reg, 1, zl, 1), (reg, 0, tb2, 0), (tb2, 1, pg, 0), (tb2, 0, dl, 0), (dl, 0, tz, 0), (tz, 1, pg, 0), (tz, 0, zl, 0), (zl, 0, ex, 0), (ex, 0, pm, 0), (rp, 0, pg, 1), (pg, 0, pm, 0)):
        p.con(a, o, b, i)

    # ------------------------------------------------------------------ 6 3D engine, full screen
    p.area(20, 1092, 1440, 116, "6  3D ENGINE AND FULL SCREEN")
    world = p.obj("jit.world hc @enable 1 @visible 0 @displaylink 1 @sync 1 @erase_color 0 0 0 1", 40, 1132, 440, 1, 3)
    p.con(world, 1, p.obj("s hc_frame", 253, 1168, 82, 1, 0))
    p.note("draws off screen and sends one\nbang before every frame", 345, 1160, 210)
    rfu, rfp = p.obj("r hc_full_window", 620, 1132, 110, 0, 1), p.obj("r hc_picture", 830, 1132, 84, 0, 1)
    rfw, fg = p.obj("route visible", 740, 1132, 80, 1, 2), p.obj("gate", 740, 1168, 109, 2, 1)
    full = p.obj("jit.world hc_full @enable 0 @visible 0 @fsmenubar 0 @esc_fullscreen 0 @size 640 360", 930, 1168, 510, 1, 3)
    for a, o, b, i in ((rfu, 0, rfw, 0), (rfu, 0, full, 0), (rfw, 0, fg, 0), (rfp, 0, fg, 1), (fg, 0, full, 0)):
        p.con(a, o, b, i)
    p.con(full, 2, p.obj("s hc_mouse", 1356, 1132, 84, 1, 0))
    p.note("full screen has a window of its own", 930, 1134, 230)

    p.boxes = [q for q in p.boxes if q["box"]["maxclass"] != "panel"] + [q for q in p.boxes if q["box"]["maxclass"] == "panel"]      # panels behind everything
    top = p.patcher([60.0, 80.0, 1280.0, 720.0], openinpresentation=1, toolbarvisible=0, enablehscroll=1, enablevscroll=1, statusbarvisible=0,
                    default_fontsize=12.0, title="HOLOCHORD", bgcolor=[0.0, 0.0, 0.0, 1.0], editing_bgcolor=[0.05, 0.06, 0.08, 1.0], locked_bgcolor=[0.0, 0.0, 0.0, 1.0],
                    description="HOLOCHORD - a holographic MIDI keyboard", digest="Sci-fi MIDI keyboard: every chord becomes a knot of light")
    path = os.path.join(ROOT, "holochord.maxpat")
    json.dump({"patcher": top}, open(path, "w", encoding="utf-8"), indent=1, ensure_ascii=False)
    print("wrote", path, len(p.boxes), "objects")


if __name__ == "__main__":
    build()
