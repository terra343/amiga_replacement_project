#!/usr/bin/env python3
# SPDX-License-Identifier: CC-BY-NC-4.0
# Copyright 2027 Renee Cousins, The Buffee project
"""True colour in hires with four bitplanes, from half of a HAM mode.

In hires, Denise shifts planes 1 to 4 only, and sends every other pixel through HAM. Planes 5 and 6
keep the word they have, so HAM does the same thing to each of these pixels: replace one gun, and
hold the other two. They come from COLOR00 and stay 0. So a line is

    pixel      0      1      2      3
    shows      G 0-15 R + B  G 0-15 R + B       R + B is one of 16 colours: 4 levels each

and each pair is one pixel of 2:4:2 bits. Which gun gets the 4 bits is up to planes 5 and 6.

    make.py green  out [picture]     4 bits for green on all lines, 640 wide
    make.py rotate out [picture]     green, red, green, blue: new colours on every line, 576 wide

Writes out.trace for sim/replay_tb.sv, out.data for the disk, and out.npz with what to expect.
"""
import sys
import numpy as np

V0, LINES = 0x2C, 256
R, G, B = 0, 1, 2
HAM_CODE = {R: 0b10, G: 0b11, B: 0b01}                        # planes 6 and 5
BPLCON0, BPL1DAT, BPL5DAT, BPL6DAT, SPR0CTL, COLOR = 0x100, 0x110, 0x118, 0x11A, 0x142, 0x180
LOAD, SHOW = 0xEA00, 0xCA00                                   # hires, HAM, colour, and 6 or 4 planes
GAMMA = 2.2


# ---- a picture with a bit of everything: 0 to 1, linear light
def scene(w, h):
    y, x = np.mgrid[0:h, 0:w].astype(float)
    px, py = (x + .5) / w * 2 - 1, 1 - (y + .5) / h * 2
    d = np.stack([px * 1.33, py, np.full_like(px, -1.9)], -1)
    d /= np.linalg.norm(d, axis=-1, keepdims=True)
    o, light = np.array([0, .35, 4.2]), np.array([.55, .75, .45])
    light = light / np.linalg.norm(light)

    def hue(t):
        return np.clip(np.abs((np.asarray(t)[..., None] * 6 + np.array([0, 4, 2])) % 6 - 3) - 1, 0, 1)

    balls = [((-1.55, 0, -.2), .8, (.95, .10, .06)), ((0, .1, .35), .9, None), ((1.6, -.05, -.1), .75, (.08, .25, .95)),
             ((-.75, -.5, 1.5), .3, (.95, .75, .08)), ((.95, -.5, 1.5), .3, (.1, .8, .2))]

    def hit(o, d):
        t, n = np.full(d.shape[:-1], 1e9), np.full(d.shape[:-1], -1)
        for i, (c, r, _) in enumerate(balls):
            oc = o - np.array(c); b = (oc * d).sum(-1); q = b * b - (oc * oc).sum(-1) + r * r
            s = -b - np.sqrt(np.maximum(q, 0)); ok = (q > 0) & (s > 1e-3) & (s < t)
            t, n = np.where(ok, s, t), np.where(ok, i, n)
        return t, n

    def sky(d):
        k = np.clip(d[..., 1:2] * 1.6 + .25, 0, 1)
        return (1 - k) * np.array([1., .55, .3]) + k * np.array([.06, .16, .55])

    def shade(o, d, depth):
        t, n = hit(o, d); col = sky(d)
        f = np.where(d[..., 1] < -1e-4, (-.8 - o[..., 1]) / np.minimum(d[..., 1], -1e-4), 1e9)
        p = o + d * np.minimum(f, 60)[..., None]
        checks = ((np.floor(p[..., 0] * 1.5) + np.floor(p[..., 2] * 1.5)) % 2)[..., None]
        ground = np.where(checks > 0, .75, .12) * np.ones(3)
        dark = hit(p + 1e-3, np.broadcast_to(light, d.shape))[1] >= 0
        ground = ground * np.where(dark, .25, 1.)[..., None]
        haze = np.exp(-np.minimum(f, 60) / 14)[..., None]
        col = np.where(((f > 0) & (f < t))[..., None], ground * haze + sky(d * [1, 0, 1]) * (1 - haze), col)
        for i, (c, r, base) in enumerate(balls):
            p = o + d * np.minimum(t, 60)[..., None]; nn = (p - np.array(c)) / r
            tone = hue(np.arctan2(nn[..., 0], nn[..., 2]) / (2 * np.pi) + .5 + nn[..., 1] * .15) if base is None else np.array(base)
            lit = np.maximum((nn * light).sum(-1), 0)[..., None]
            rd = d - 2 * (d * nn).sum(-1, keepdims=True) * nn
            gloss = np.clip((rd * light).sum(-1), 0, 1)[..., None] ** 60
            mirror = shade(p + nn * 1e-3, rd, depth - 1) if depth else sky(rd)
            col = np.where(((n == i) & (t < np.where(f > 0, f, 1e9)))[..., None], tone * (.12 + .88 * lit) * .85 + .15 * mirror + gloss, col)
        return col

    img = np.clip(shade(np.broadcast_to(o, d.shape), d, 1), 0, 1)
    # two strips at the bottom: every hue from dark to light, and grey
    a, b = int(h * .86), int(h * .95)
    img[a:b] = hue(px[a:b] / 2 + .5) * np.linspace(1, .05, b - a)[:, None, None]
    img[b:] = (((px[b:] + 1) / 2) ** GAMMA)[..., None]
    return img


def load(path, w, h):
    from PIL import Image
    img = Image.open(path).convert('RGB')
    iw, ih = img.size
    cw, ch = min(iw, ih * 4 // 3), min(ih, iw * 3 // 4)
    img = img.crop(((iw - cw) // 2, (ih - ch) // 2, (iw + cw) // 2, (ih + ch) // 2)).resize((w, h))
    return (np.asarray(img) / 255.) ** GAMMA


# ---- colours. An entry is the levels (0 to 3) of R, G and B; only two of them are used on a line.
def palettes(order):
    """Registers for each line, changing as few as possible from one line to the next."""
    regs, out = None, []
    for ham in order:
        a, b = [c for c in (R, G, B) if c != ham]
        want = []
        for i in range(4):
            for j in range(4):
                e = [0, 0, 0]; e[a], e[b] = i, j; want.append(tuple(e))
        if regs is None: new = want
        else:
            keep = [e if e in want else None for e in regs]
            rest = iter([e for e in want if e not in regs])
            new = [e if e is not None else next(rest) for e in keep]
        out.append(new); regs = new
    return out


def encode(img, order, pals):
    """4-bit pixels, with the error of each gun passed on to its neighbours (Floyd-Steinberg, linear light)."""
    h, w, _ = img.shape
    fine, coarse = (np.arange(16) / 15) ** GAMMA, (np.arange(4) / 3) ** GAMMA
    pix = np.zeros((h, w), int)
    err = np.zeros((h + 1, w // 2 + 2, 3))
    for y in range(h):
        ham = order[y]
        index = {e: i for i, e in enumerate(pals[y])}
        for x in range(w // 2):
            entry = [0, 0, 0]
            for c in (R, G, B):
                table = fine if c == ham else coarse
                want = img[y, 2 * x + (c != ham), c] + err[y, x + 1, c]
                level = int(np.abs(table - want).argmin())
                e = np.clip(want - table[level], -.3, .3)
                err[y, x + 2, c] += e * 7 / 16; err[y + 1, x, c] += e * 3 / 16
                err[y + 1, x + 1, c] += e * 5 / 16; err[y + 1, x + 2, c] += e / 16
                if c == ham: pix[y, 2 * x] = level
                else: entry[c] = level
            pix[y, 2 * x + 1] = index[tuple(entry)]
    return pix


def expected(pix, order, pals):
    out = np.zeros(pix.shape + (3,), np.uint8)
    for y, row in enumerate(pix):
        out[y, 0::2, order[y]] = row[0::2]
        out[y, 1::2] = np.array(pals[y])[row[1::2]] * 5
    return out


# ---- the copper list, as pairs of words
def rgb(e): return e[0] * 5 << 8 | e[1] * 5 << 4 | e[2] * 5


def copper(order, pals, width):
    start = 0x3C + (640 - width) // 8                            # 16 hires pixels are 4 CCK, half on each side
    stop = start + width // 4 - 8
    left = 0x81 + (640 - width) // 4
    right = left + width // 2
    modulo = 0
    L = [(0x08E, V0 << 8 | left), (0x090, (V0 + LINES & 0xFF) << 8 | right & 0xFF), (0x092, start), (0x094, stop),
         (0x102, 0), (0x104, 0x24), (0x108, modulo), (0x10A, modulo)]
    for p in range(4): L += [(0x0E0 + 4 * p, ('hi', p)), (0x0E2 + 4 * p, ('lo', p))]
    L += [(SPR0CTL + 8 * i, 0) for i in range(8)]                 # a sprite armed by accident lasts one frame
    L += [(BPLCON0, LOAD)]
    code = HAM_CODE[order[0]]
    L += [(BPL5DAT, 0xFFFF * (code & 1)), (BPL6DAT, 0xFFFF * (code >> 1)), (BPL1DAT, 0)]
    L += [(COLOR + 2 * i, rgb(e)) for i, e in enumerate(pals[0])]
    L += [(BPLCON0, SHOW)]
    most = 0
    for y in range(LINES - 1):
        moves, new = [], HAM_CODE[order[y + 1]]
        if new != code:
            for plane, reg in ((1, BPL5DAT), (2, BPL6DAT)):
                if (new ^ code) & plane: moves.append((reg, 0xFFFF * bool(new & plane)))
            moves = [(BPLCON0, LOAD)] + moves + [(BPL1DAT, 0)]
        for i, (a, b) in enumerate(zip(pals[y], pals[y + 1])):
            if a != b: moves.append((COLOR + 2 * i, rgb(b)))
        if new != code: moves.append((BPLCON0, SHOW))
        code = new
        if moves: L += [(((V0 + y) & 0xFF) << 8 | (start + width // 4) | 1, 0xFFFE)] + moves
        most = max(most, len(moves))
    return L + [(0xFFFF, 0xFFFE)], start, stop, most


# ---- Agnus: who has the bus in each of the 227 cycles of a line
def bus(L, planes, start, stop):
    """Copper and bitplane DMA. The copper gets even cycles, not $E0 and (to be careful) not $E2."""
    first, last = V0 - 14, V0 + LINES + 2
    out, pc, state, latest = [], 0, 'fetch', 0
    for v in range(first, last):
        show = V0 <= v < V0 + LINES
        for h in range(227):
            n = (v - first) * 227 + h
            if h == 1: out.append((n, 0x038 if v < first + 3 else 0x03A if v < first + 6 else 0x03C, 0)); continue
            if show and start <= h < stop + 8:
                p = (3, 1, 2, 0)[(h - start) % 4]                 # planes 4, 2, 3, 1
                out.append((n, 0x110 + 2 * p, int(planes[v - V0, p, (h - start) // 4]))); continue
            if h & 1 or h >= 0xE0 or v < first + 7: continue
            ir1, ir2 = L[pc]
            if state == 'fetch': state = 'second'
            elif state == 'second':
                if ir1 & 1: state = 'wait'
                else:
                    out.append((n, ir1, ir2 if isinstance(ir2, int) else 0)); pc += 1; state = 'fetch'
                    if show and h < 0x80: latest = max(latest, h)
            elif state == 'wait' and ir1 != 0xFFFF and (v & 0xFF, h) >= (ir1 >> 8, ir1 & 0xFE) and v >= V0:
                pc += 1; state = 'fetch'
    assert L[pc][0] == 0xFFFF, 'the copper did not finish'
    assert latest < start - 4, 'the copper is late: $%02X' % latest
    return out, first, last, latest


def main():
    mode, name = sys.argv[1:3]
    width = {'green': 640, 'rotate': 576}[mode]
    order = [G] * LINES if mode == 'green' else [(G, R, G, B)[y % 4] for y in range(LINES)]
    img = load(sys.argv[3], width, LINES) if len(sys.argv) > 3 else scene(width, LINES)
    pals = palettes(order)
    pix = encode(img, order, pals)
    L, start, stop, most = copper(order, pals, width)

    bits = (pix[:, :, None] >> np.arange(4) & 1).astype(np.uint8)          # line, x, plane
    planes = np.packbits(bits.transpose(0, 2, 1), axis=-1).reshape(LINES, 4, width // 16, 2)
    planes = planes[..., 0].astype(int) << 8 | planes[..., 1]
    slots, first, last, latest = bus(L, planes, start, stop)
    print('%s: %d wide, at most %d MOVEs per line, the last one in cycle $%02X of the line, display data from $%02X'
          % (mode, width, most, latest, start))

    with open(name + '.trace', 'w') as f:
        ops = [(16 * n + 4, 0, 'A', reg // 2, 0) for n, reg, _ in slots] + [(16 * n + 12, 1, 'D', 0, d) for n, _, d in slots]
        ops += [(16 * ((v - first) * 227 + 50) + 4, 2, 'L', 0, 0) for v in range(V0 - 4, last)]
        for at, _, op, a, d in sorted(ops): f.write('%d %s %x %x 0\n' % (at, op, a, d))
    # for the disk: planes one after the other, then the copper list with the pointers still to be filled in
    with open(name + '.data', 'wb') as f:
        f.write(planes.transpose(1, 0, 2).astype('>u2').tobytes())
        f.write(np.array([(a, b if isinstance(b, int) else 0) for a, b in L], '>u2').tobytes())
    np.savez(name, img=img, want=expected(pix, order, pals), rows=last - V0 + 4)


main()
