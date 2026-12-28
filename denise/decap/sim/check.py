#!/usr/bin/env python3
"""Self-checking scanline tests for the 8373R4 netlist.

Each test runs sim/tb_line.v (compiled to sim/out/line.vvp by `make sim`)
with one display mode, then compares the run-length RGB log against a
reference model of the colour rules (HRM: normal, EHB, HAM6, dual playfield
with PF2PRI; ECS SHRES as the netlist does it, see below).

Every bitplane fetch repeats the same word per plane, so the expected output
is one 16-pixel period.  Alignment: the first run of the expected sequence is
searched for in the log; the following runs must match in colour, and in
length to within one sample.

SHRES (as the 8373 does it): the four pixels p0..p3 of a 7 MHz cycle address
two copies of COLOR00-15, S = reg[p2*4 + p0] and M = reg[p3*4 + p1], and come
out as S.hi M.hi S.lo M.lo, where .hi/.lo is gun bits 3:2 / 1:0 shown doubled
(UAE pairs p0/p1 and p2/p3 instead; the two agree for palettes set up the
usual way, see README).

Usage: python3 -I sim/check.py [-v] [-j N] [test ...]
"""
import os, re, subprocess, sys
from concurrent.futures import ThreadPoolExecutor

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
VVP = os.path.join(HERE, 'out', 'line.vvp')

# 32 distinct non-black colours
PAL = []
for i in range(32):
    v = (0x135 + i * 0x2f1) & 0xfff
    while v == 0 or v in PAL: v = (v + 0x111) & 0xfff
    PAL.append(v)

def guns(v): return (v >> 8) & 15, (v >> 4) & 15, v & 15
def rgb(r, g, b): return (r << 8) | (g << 4) | b

def pixels(bplcon0, bplcon2, words, pal, bplcon1=0):
    """Expected RGB per pixel for one 16-pixel period of the plane words.
    BPLCON1 delays odd planes (PF1) by bits 3:0 and even planes (PF2) by
    bits 7:4, in lores pixels (2 hires pixels per step)."""
    hires, nplanes = bplcon0 >> 15 & 1, bplcon0 >> 12 & 7
    ham, dpf, shres = bplcon0 >> 11 & 1, bplcon0 >> 10 & 1, bplcon0 >> 6 & 1
    pf2pri = bplcon2 >> 6 & 1
    step = 2 if hires else 1
    dly = [((bplcon1 >> (4 * (k & 1))) & 15) * step for k in range(nplanes)]
    val = lambda i: sum(((words[k] >> (15 - (i - dly[k]) % 16)) & 1) << k for k in range(nplanes))
    out, hold = [], (0, 0, 0)
    if shres:
        for g in range(0, 16, 4):
            p = [val(g + k) & 3 for k in range(4)]
            s, m = pal[p[2] * 4 + p[0]], pal[p[3] * 4 + p[1]]
            hi = lambda c: rgb(*[(x >> 2) * 5 for x in guns(c)])
            lo = lambda c: rgb(*[(x & 3) * 5 for x in guns(c)])
            out += [hi(s), hi(m), lo(s), lo(m)]
        return out
    for i in range(16):
        v = val(i)
        if dpf:
            a = sum(((v >> (2 * k)) & 1) << k for k in range(3))        # planes 1,3,5
            b = sum(((v >> (2 * k + 1)) & 1) << k for k in range(3))    # planes 2,4,6
            order = ((b, 8), (a, 0)) if pf2pri else ((a, 0), (b, 8))
            c = next((pal[x + off] for x, off in order if x), pal[0])
        elif ham and nplanes == 6:
            ctl, d = v >> 4, v & 15
            r, g_, b_ = hold
            if ctl == 0: r, g_, b_ = guns(pal[d])
            elif ctl == 1: b_ = d
            elif ctl == 2: r = d
            else: g_ = d
            hold = (r, g_, b_); c = rgb(*hold)
        elif nplanes == 6 and v >= 32:
            c = rgb(*[x >> 1 for x in guns(pal[v - 32])])
        else:
            c = pal[v]
        out.append(c)
    return out

# name: (bplcon0, bplcon2, stride, plane words 1..n[, bplcon1])
TESTS = {
    'lores1':     (0x1200, 0x24, 8, [0xc5a3]),
    'lores5_hi':  (0x5200, 0x24, 8, [0xaaaa, 0xcccc, 0xf0f0, 0xff00, 0xffff]),
    'lores5_lo':  (0x5200, 0x24, 8, [0xaaaa, 0xcccc, 0xf0f0, 0xff00, 0x0000]),
    'lores5_mix': (0x5200, 0x24, 8, [0xc5a3, 0x3c96, 0xf00f, 0x1234, 0x8e71]),
    'ehb':        (0x6200, 0x24, 8, [0xc5a3, 0x3c96, 0xf00f, 0x1234, 0x8e71, 0xb5d2]),
    'ham6':       (0x6a00, 0x24, 8, [0xc5a3, 0x3c96, 0xf00f, 0x1234, 0x5555, 0x3333]),
    'dpf_pf1pri': (0x6600, 0x24, 8, [0xc5a3, 0x3c96, 0xf00f, 0x1234, 0x8e71, 0xb5d2]),
    'dpf_pf2pri': (0x6600, 0x64, 8, [0xc5a3, 0x3c96, 0xf00f, 0x1234, 0x8e71, 0xb5d2]),
    'hires1':     (0x9200, 0x24, 4, [0xc5a3]),
    'hires4':     (0xc200, 0x24, 4, [0xc5a3, 0x3c96, 0xf00f, 0x9234]),
    'hires_dpf':  (0xc600, 0x64, 4, [0xc5a3, 0x3c96, 0xf00f, 0x9234]),
    'shres1':     (0x1240, 0x24, 2, [0xc5a3]),
    'shres2':     (0x2240, 0x24, 2, [0xc5a3, 0x3c96]),
    'shres2_b':   (0x2240, 0x24, 2, [0x5555, 0x3333]),
    'scroll_pf2': (0x2200, 0x24, 8, [0xc5a3, 0x3c96], 0x30),
    'scroll_pf1': (0x2200, 0x24, 8, [0xc5a3, 0x3c96], 0x05),
    'scroll_dpf': (0x6600, 0x64, 8, [0xc5a3, 0x3c96, 0xf00f, 0x1234, 0x8e71, 0xb5d2], 0x72),
    'scroll_hi':  (0xa200, 0x24, 4, [0xc5a3, 0x3c96], 0x21),
}

def runs(seq):
    out = []
    for c in seq:
        if out and out[-1][0] == c: out[-1][1] += 1
        else: out.append([c, 1])
    return out

def read_log(args, keep_end=False):
    """Run the testbench; [colour, samples, slot] runs (colour None = X/Z)."""
    log = subprocess.run(args, cwd=ROOT, capture_output=True, text=True).stdout
    obs = []
    for line in log.splitlines():
        m = re.search(r'slot\s+(\d+)\s+rgb (\S+) x(\d+)', line)
        if keep_end and 'end rgb' in line:
            e = re.search(r'end rgb (\S+) x(\d+)', line)
            v = int(e.group(1), 16) if re.fullmatch(r'[0-9a-f]{3}', e.group(1)) else None
            obs.append([v, int(e.group(2)), 10 ** 6]); continue
        if m and 'end' not in line:
            v = int(m.group(2), 16) if re.fullmatch(r'[0-9a-f]{3}', m.group(2)) else None
            obs.append([v, int(m.group(3)), int(m.group(1))])
    # a sample that lands on a pixel edge can catch the guns mid-transition
    # (unit gate delays differ per gun): fold 1-sample runs into the next run
    clean = []
    for k, (c, n, sl) in enumerate(obs):
        if n == 1 and 0 < k < len(obs) - 1: obs[k + 1][1] += 1; continue
        if clean and clean[-1][0] == c: clean[-1][1] += n
        else: clean.append([c, n, sl])
    return clean

def run_test(name, verbose=False):
    bplcon0, bplcon2, stride, words, *rest = TESTS[name]
    bplcon1 = rest[0] if rest else 0
    hires, shres = bplcon0 >> 15 & 1, bplcon0 >> 6 & 1
    samp = 8.8125 if shres else 17.625 if hires else 35.25
    nwords = {8: 20, 4: 36, 2: 40}[stride]
    args = ['vvp', '-n', VVP, f'+bplcon0={bplcon0:x}', f'+bplcon2={bplcon2:x}', f'+bplcon1={bplcon1:x}',
            f'+stride={stride}', f'+planes={len(words)}', f'+words={nwords}',
            f'+samp={samp}', f'+fill={words[0]:x}', '+first=38' if stride == 8 else '+first=40']
    args += [f'+fill{k + 1}={w:x}' for k, w in enumerate(words) if k]
    args += [f'+c{i}={v:x}' for i, v in enumerate(PAL)]
    obs = [[c, n] for c, n, slot in read_log(args)]
    per = pixels(bplcon0, bplcon2, words, PAL, bplcon1)
    exp = runs(per * 4)                     # 4 words
    exp = [[c, n * 4] for c, n in exp]      # 4 samples per pixel
    # find where the expected sequence starts (pixel 0 of a word)
    best = None
    for j in range(1, len(obs) - len(exp)):
        if obs[j][0] != exp[0][0]: continue
        bad = [i for i in range(1, len(exp) - 1)
               if obs[j + i][0] != exp[i][0] or abs(obs[j + i][1] - exp[i][1]) > 1]
        if not bad:
            return name, True, f'{len(exp)} runs match'
        if best is None or bad[0] > best[1]: best = (j, bad[0])
    fmt = lambda rs: [f"{c:03x}x{n}" if c is not None else f"XXXx{n}" for c, n in rs]
    if best and verbose:
        j, i = best
        return name, False, (f'best alignment fails at run {i}: got {obs[j + i]}, want {exp[i]}\n'
                             f'  got  {fmt(obs[j:j + 12])}\n  want {fmt(exp[:12])}')
    return name, False, f'expected sequence not found; want {fmt(exp[:8])}' + (
        f'\n  log {fmt([r for r in obs if r[1] > 2][:30])}' if verbose else '')

# ------------------------------------------------------------------ sprites
# Sprites are written once per line (POS, CTL, DATB, DATA; no DMA), so each
# shows one 16-pixel row.  Model (HRM): pixel value = DATB bit << 1 | DATA bit,
# 0 transparent; colour 16 + 4*(n/2) + v, or for an attached pair (ATT on the
# odd sprite) 16 + (odd << 2 | even).  Lower sprite number wins; a pair is in
# front of a non-zero playfield when pair < PFxP (PF2P for a single playfield);
# DPF: the front non-zero playfield (PF2PRI) is chosen first and only its PFxP
# is compared (the 8373 selects APFP/BPFP from it; the HRM leaves the cyclic
# cases, e.g. PF2PRI with PF1P < PF2P, open).
# Shown only inside the display window.  Position: H = HSTART (lores pixels)
# lands on window pixel H - (DIWSTRT.h - 1), i.e. HSTART $80 at the left edge
# of the standard $81 window (netlist, matches the usual OCS rule).
DIW_H = 0x81
UNITS = {'lores': 4, 'hires': 2}          # 35 ns units per playfield pixel

def spr_expect(t):
    bplcon0, bplcon2, words = t['bplcon0'], t.get('bplcon2', 0x24), t['words']
    hires, nplanes, dpf = bplcon0 >> 15 & 1, bplcon0 >> 12 & 7, bplcon0 >> 10 & 1
    upx = UNITS['hires' if hires else 'lores']
    pf1p, pf2p, pf2pri = bplcon2 & 7, bplcon2 >> 3 & 7, bplcon2 >> 6 & 1
    att = {n for n, h, a, b, at in t['sprites'] if at and n & 1}
    def spr_at(x):                        # x in lores pixels -> (pair, colour index) or None
        vals = {}
        for n, h, a, b, at in t['sprites']:
            i = x - (h - (DIW_H - 1))
            if 0 <= i < 16: vals[n] = (b >> (15 - i) & 1) << 1 | (a >> (15 - i) & 1)
        for p in range(4):
            e, o = vals.get(2 * p, 0), vals.get(2 * p + 1, 0)
            if 2 * p + 1 in att:
                if e or o: return p, 16 + (o << 2 | e)
            elif e: return p, 16 + 4 * p + e
            elif o: return p, 16 + 4 * p + o
        return None
    out = []
    for u in range(320 * 4 + 64):
        x = u // 4
        if x >= 320: out.append(PAL[0]); continue
        k = u // upx
        v = sum(((words[j] >> (15 - k % 16)) & 1) << j for j in range(nplanes))
        sp = spr_at(x)
        if dpf:
            a = sum(((v >> (2 * j)) & 1) << j for j in range(3))
            b = sum(((v >> (2 * j + 1)) & 1) << j for j in range(3))
            pfs = [(pf, val, pri) for pf, val, pri in ((1, a, pf1p), (2, b, pf2p)) if val]
            pfs.sort(key=lambda q: q[0] != (2 if pf2pri else 1))
            if pfs and not (sp and sp[0] < pfs[0][2]): c = PAL[pfs[0][1] + (8 if pfs[0][0] == 2 else 0)]
            else: c = PAL[sp[1]] if sp else PAL[0]
        else:
            c = PAL[sp[1]] if sp and (v == 0 or sp[0] < pf2p) else PAL[v]
        out.append(c)
    return out

def S(n, h, data, datb=0, att=False): return (n, h, data, datb, att)
SPR_TESTS = {
    # playfield plane 1 = FFFF keeps it opaque (colour 1): window edge visible
    'spr0':        dict(bplcon0=0x1200, words=[0xffff], sprites=[S(0, 0xa0, 0xf0f0, 0xff00)]),
    'spr_odd':     dict(bplcon0=0x1200, words=[0xffff], sprites=[S(1, 0xa1, 0xc3a5, 0x5a3c)]),
    'spr_all8':    dict(bplcon0=0x1200, words=[0xffff],
                        sprites=[S(n, 0x90 + 24 * n + (n & 1), 0xf0f0 ^ (0x1111 * n), 0xff00 ^ (0x0f0f * (n >> 1))) for n in range(8)]),
    'spr_overlap': dict(bplcon0=0x1200, words=[0xffff],
                        sprites=[S(0, 0xa0, 0xf00f, 0x0ff0), S(1, 0xa4, 0xffff, 0x0000), S(2, 0xa8, 0x00ff, 0xff00), S(3, 0xac, 0xaaaa, 0x5555)]),
    'spr_attach':  dict(bplcon0=0x1200, words=[0xffff],
                        sprites=[S(0, 0xa0, 0xaaaa, 0xcccc), S(1, 0xa0, 0xf0f0, 0xff00, True),
                                 S(6, 0xd3, 0x5555, 0x3333), S(7, 0xd3, 0x0f0f, 0x00ff, True)]),
    'spr_clip':    dict(bplcon0=0x1200, words=[0xffff], sprites=[S(0, 0x78, 0xffff, 0xaaaa), S(2, 0x1b8, 0xffff, 0x5555)]),
    # playfield with holes: plane 1 F0F0, plane 2 CCCC; one sprite per pair across it
    **{f'spr_pf2p{k}': dict(bplcon0=0x2200, bplcon2=k << 3, words=[0xf0f0, 0xcccc],
                            sprites=[S(2 * p + (p & 1), 0xa0 + 20 * p, 0xffff, 0xff00 >> p) for p in range(4)])
       for k in range(5)},
    'spr_lores5':  dict(bplcon0=0x5200, bplcon2=0x10, words=[0xaaaa, 0xcccc, 0xf0f0, 0xff00, 0xffff],
                        sprites=[S(0, 0xa0, 0xffff, 0xf0f0), S(5, 0xc0, 0xffff, 0x0ff0)]),
    'spr_dpf_a':   dict(bplcon0=0x4600, bplcon2=0x08 | 0x01, words=[0xf0f0, 0xff00, 0x0000, 0x0000],
                        sprites=[S(0, 0xa0, 0xffff, 0x3333), S(2, 0xb8, 0xffff, 0x5555), S(4, 0xd0, 0xffff, 0x0f0f)]),
    'spr_dpf_b':   dict(bplcon0=0x4600, bplcon2=0x40 | 0x10 | 0x01, words=[0xf0f0, 0xff00, 0x0000, 0x0000],
                        sprites=[S(0, 0xa0, 0xffff, 0x3333), S(2, 0xb8, 0xffff, 0x5555), S(4, 0xd0, 0xffff, 0x0f0f)]),
    'spr_hires':   dict(bplcon0=0xa200, bplcon2=0x10, words=[0xf0f0, 0xcccc],
                        sprites=[S(0, 0xa0, 0xf0f0, 0xff00), S(3, 0xb5, 0xffff, 0xaaaa)]),
}

def run_spr(name, verbose=False):
    t = SPR_TESTS[name]
    bplcon0, words = t['bplcon0'], t['words']
    stride = 4 if bplcon0 >> 15 & 1 else 8
    args = ['vvp', '-n', VVP, f'+bplcon0={bplcon0:x}', f"+bplcon2={t.get('bplcon2', 0x24):x}",
            f'+stride={stride}', f'+planes={len(words)}', f'+words={20 if stride == 8 else 40}',
            '+samp=8.8125', f'+fill={words[0]:x}', f'+first={0x40 - stride:x}']   # BPL1DAT at slot $3F: playfield from the window's first pixel
    args += [f'+fill{k + 1}={w:x}' for k, w in enumerate(words) if k]
    args += [f'+c{i}={v:x}' for i, v in enumerate(PAL)]
    for n, h, a, b, at in t['sprites']:
        args += [f'+s{n}pos={h >> 1 & 0xff:04x}', f'+s{n}ctl={(h & 1) | (0x80 if at else 0):04x}',
                 f'+s{n}data={a:04x}', f'+s{n}datb={b:04x}']
    exp = spr_expect(t)
    smp = []                              # line 2 (line 1 has only ~5 pixels of border), 4 samples per 35 ns unit
    for c, n, slot in read_log(args):
        if slot >= 300: smp += [c] * n
    s0 = next(i for i, c in enumerate(smp) if c in PAL[1:])   # first window pixel that is not colour 0
    e0 = next(i for i, c in enumerate(exp) if c != PAL[0])
    b = s0 - 4 * e0
    got = [smp[b + 4 * u + 2] if 0 <= b + 4 * u + 2 < len(smp) else None for u in range(-12, len(exp))]
    exp = [PAL[0]] * 12 + exp             # 3 lores pixels of border before the window (hblank ends ~$7C)
    bad = [u for u in range(len(exp)) if got[u] != exp[u]]
    if not bad: return name, True, f'{len(exp)} units match'
    u = bad[0]
    idx = {v: i for i, v in enumerate(PAL)}
    fmt = lambda xs: ' '.join(f'{idx[c]:2d}' if c in idx else f'{c:03x}' if c is not None else 'XX' for c in xs)
    msg = f'{len(bad)} units differ, first at window pixel {(u - 12) / 4:.2f} (colour numbers per lores pixel)'
    if verbose:
        a = max(0, u - 8)
        msg += f'\n  got  {fmt(got[a:a + 96:4])}\n  want {fmt(exp[a:a + 96:4])}'
    return name, False, msg

# ---- collisions: CLXDAT after one line, model per lores pixel of the window
# HRM bit layout; plus what vAmigaTS Sprites/collision documents from photos:
# bit 15 reads 1, nothing is detected outside the display window, a CLXCON
# with no ENBP bits for a playfield matches everywhere, and in single-playfield
# mode the odd (PF1) match also needs the even planes to match.
# Like vAmigaTS the window opens after the playfield data starts (HSTART $91,
# data from $81): CBD opens on the BPL1DAT write, before the first word is out
# of the shifter, so a window opening on the first fetched pixel sees zeros.
CLX_HSTART = 0x91
def clx_model(t, shift=0):
    bplcon0, words, clxcon = t['bplcon0'], t['words'] + [0] * (6 - len(t['words'])), t['clxcon']
    dpf = bplcon0 >> 10 & 1
    ensp = {2 * k + 1 for k in range(4) if clxcon >> (12 + k) & 1}
    enbp, mvbp = clxcon >> 6 & 63, clxcon & 63
    v = 0x8000
    for x in range(t.get('hstart', CLX_HSTART) - DIW_H, 320):
        bp = [(words[j] >> (15 - x % 16)) & 1 for j in range(6)]
        mis = [enbp >> j & 1 and bp[j] != (mvbp >> j & 1) for j in range(6)]
        even = not any(mis[1::2]); odd = not any(mis[0::2]) and (dpf or even)
        sp = [False] * 4
        for n, h, a, b, at in t['sprites']:
            i = x - (h - (DIW_H - 1)) - shift
            if 0 <= i < 16 and (a >> (15 - i) & 1 or b >> (15 - i) & 1) and (n % 2 == 0 or n in ensp): sp[n // 2] = True
        if even and odd: v |= 1
        for p in range(4):
            if sp[p] and odd: v |= 1 << (1 + p)
            if sp[p] and even: v |= 1 << (5 + p)
        for k, (p, q) in enumerate([(0, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3)]):
            if sp[p] and sp[q]: v |= 1 << (9 + k)
    return v

CLX_TESTS = {
    'clx_pf_hit':  dict(bplcon0=0x1200, words=[0xff00], clxcon=0x0041, sprites=[S(0, 0xa0, 0xffff)]),
    'clx_pf_miss': dict(bplcon0=0x1200, words=[0xff00], clxcon=0x0041, sprites=[S(0, 0xa0, 0x003c)]),
    'clx_zero':    dict(bplcon0=0x1200, words=[0xff00], clxcon=0x0000, sprites=[S(2, 0xa0, 0xffff)]),
    'clx_spr':     dict(bplcon0=0x1200, words=[0xffff], clxcon=0x8fc0,
                        sprites=[S(0, 0xa0, 0xffff), S(2, 0xa8, 0xffff), S(5, 0x100, 0xffff),
                                 S(6, 0x140, 0xff00), S(7, 0x148, 0xffff), S(4, 0x154, 0xffff)]),
    'clx_ensp':    dict(bplcon0=0x1200, words=[0xffff], clxcon=0x0fc0,
                        sprites=[S(1, 0xa0, 0xffff), S(3, 0xa8, 0xffff), S(6, 0x140, 0xffff)]),
    'clx_single':  dict(bplcon0=0x2200, words=[0xff00, 0x00ff], clxcon=0x00c3, sprites=[S(0, 0xa0, 0xffff)]),
    'clx_dual':    dict(bplcon0=0x2600, words=[0xff00, 0x00ff], clxcon=0x00c3, sprites=[S(0, 0xa0, 0xffff)]),
    'clx_brd1':    dict(bplcon0=0x1200, words=[0xffff], clxcon=0x0fc0, sprites=[S(0, 0x88, 0xffff)]),
    'clx_brd2':    dict(bplcon0=0x1200, words=[0xffff], clxcon=0x8fc0,
                        sprites=[S(0, 0x50, 0xffff), S(2, 0x54, 0xffff), S(4, 0x7c, 0xffff), S(5, 0x7c, 0xffff),
                                 S(6, 0x1c8, 0xffff), S(7, 0x1cc, 0xffff)]),
    # window opening on the first fetched pixel (HSTART $81): CBD is open before the first
    # word is out of the shifter, the zeros there match.  Netlist behaviour, no hardware reference.
    'clx_dataedge': dict(bplcon0=0x1200, words=[0xffff], clxcon=0x0fc0, hstart=0x81, sprites=[], want=0x8001),
}

def run_clx(name, verbose=False):
    t = CLX_TESTS[name]
    exp = {clx_model(t, d) for d in range(-2, 3)}
    if len(exp) != 1: return name, False, 'test depends on alignment: ' + ' '.join(f'{v:04x}' for v in sorted(exp))
    exp = t.get('want', exp.pop())
    words = t['words'] + [0] * (6 - len(t['words']))
    args = ['vvp', '-n', VVP, f"+bplcon0={t['bplcon0']:x}", '+bplcon2=24', '+stride=8', '+planes=6', '+words=20',
            f'+fill={words[0]:x}', f'+first={0x38:x}', f"+clxcon={t['clxcon']:x}", f"+diwstrt=2c{t.get('hstart', CLX_HSTART):02x}"]
    args += [f'+fill{k + 1}={w:x}' for k, w in enumerate(words) if k]
    for n, h, a, b, at in t['sprites']:
        args += [f'+s{n}pos={h >> 1 & 0xff:04x}', f'+s{n}ctl={(h & 1) | (0x80 if at else 0):04x}',
                 f'+s{n}data={a:04x}', f'+s{n}datb={b:04x}']
    log = subprocess.run(args, cwd=ROOT, capture_output=True, text=True).stdout
    rd = re.findall(r'RD 00e (\S+)', log)
    if len(rd) != 3: return name, False, f'expected 3 CLXDAT reads, got {rd}'
    got, after = rd[1], rd[2]
    ok = got == f'{exp:04x}' and after == '8000'
    return name, ok, f'CLXDAT {got} want {exp:04x}, after read {after} want 8000'

# ---- BPLCON3 (ECS, needs BPLCON0 ECSENA): BRDRBLNK blanks the border to black
B3_TESTS = {
    'b3_brdrblnk':     dict(bplcon0=0x1201, bplcon3=0x20, border=0x000),
    'b3_brdrblnk_off': dict(bplcon0=0x1200, bplcon3=0x20, border=None),   # ECSENA clear: BPLCON3 ignored
    'b3_none':         dict(bplcon0=0x1201, bplcon3=0x00, border=None),
}

def run_b3(name, verbose=False):
    t = B3_TESTS[name]
    border = PAL[0] if t['border'] is None else t['border']
    args = ['vvp', '-n', VVP, f"+bplcon0={t['bplcon0']:x}", f"+bplcon3={t['bplcon3']:x}", '+fill=f00f', '+first=38',
            '+samp=8.8125'] + [f'+c{i}={v:x}' for i, v in enumerate(PAL)]
    smp = []
    for c, n, slot in read_log(args, keep_end=True):
        if slot >= 300: smp += [c] * n
    if PAL[1] not in smp: return name, False, 'no playfield'
    s0 = smp.index(PAL[1]); e0 = len(smp) - 1 - smp[::-1].index(PAL[1])
    before, after, inside = smp[s0 - 12:s0 - 2], smp[e0 + 3:e0 + 12], smp[s0:e0]
    ok = all(c == border for c in before + after) and PAL[0] in inside
    return name, ok, f'border {before[0]:03x}/{after[-1]:03x} want {border:03x}, colour 0 inside window {"kept" if PAL[0] in inside else "LOST"}'

# ZD (genlock key) tests.  Reference: Lisa vdout, which ECS should match:
#   ZD = zdclken ? C14M : blank ? GAUD : ZDPIX
#   ZDPIX (window) = (ZDBPEN & plane[ZDBPSEL]) | (ZDCTEN ? colour bit 15 : pixel == 0)
#   ZDPIX (border) = ~BRDNTRAN & (ZDCTEN ? COLOR00 bit 15 : 1)
# ZD high = transparent (external video shows).  Every sample of the window
# is checked against the model at the RGB alignment (ZD within one sample of
# RGB, edges +-1 sample free); border and blanking samples are checked as a
# whole; ZDCLKEN wants 35 ns half periods (14 MHz) everywhere.
ZD_PAL = [v | (0x8000 if i in (2, 3, 5, 8, 13) else 0) for i, v in enumerate(PAL)]   # bit 15 = genlock key
ZD_TESTS = {
    'zd_lores':    dict(bplcon0=0x1200, words=[0xc5a3], stride=8),
    'zd_lores4':   dict(bplcon0=0x4200, words=[0xc5a3, 0x3c96, 0xf00f, 0x9234], stride=8),
    'zd_hires':    dict(bplcon0=0x9200, words=[0xc5a3], stride=4),
    'zd_shres':    dict(bplcon0=0x1240, words=[0xc5a3], stride=2),
    'zd_shres2':   dict(bplcon0=0x2240, words=[0xc5a3, 0x3c96], stride=2),
    'zd_gaud':     dict(bplcon0=0x1300, words=[0xc5a3], stride=8),
    'zd_bpen':     dict(bplcon0=0x4200, bplcon2=0x1824, words=[0xc5a3, 0x3c96, 0xf00f, 0x9234], stride=8),
    'zd_bpen4':    dict(bplcon0=0x4200, bplcon2=0x3824, words=[0xc5a3, 0x3c96, 0xf00f, 0x9234], stride=8),
    'zd_bpen_hi':  dict(bplcon0=0xc200, bplcon2=0x2824, words=[0xc5a3, 0x3c96, 0xf00f, 0x9234], stride=4),
    'zd_bpen_off': dict(bplcon0=0x4200, bplcon2=0x1024, words=[0xc5a3, 0x3c96, 0xf00f, 0x9234], stride=8),
    'zd_cten':     dict(bplcon0=0x4200, bplcon2=0x0424, words=[0xc5a3, 0x3c96, 0xf00f, 0x9234], stride=8),
    'zd_brdntran': dict(bplcon0=0x1201, bplcon3=0x10, words=[0xc5a3], stride=8),
    'zd_brdntran_off': dict(bplcon0=0x1200, bplcon3=0x10, words=[0xc5a3], stride=8),   # ECSENA clear
    'zd_clk':      dict(bplcon0=0x1201, bplcon3=0x04, words=[0xc5a3], stride=8),
    'zd_clk_off':  dict(bplcon0=0x1200, bplcon3=0x04, words=[0xc5a3], stride=8),       # ECSENA clear
}
ZD_SAMP = 8.8125     # 4 samples per SHRES pixel

def zd_pixels(t):
    """Expected ZD per pixel (one 16-pixel period; SHRES: per quarter, same order as pixels())."""
    b0, b2 = t['bplcon0'], t.get('bplcon2', 0x24)
    n, words = b0 >> 12 & 7, t['words']
    bpen, sel, cten = b2 >> 11 & 1, b2 >> 12 & 7, b2 >> 10 & 1
    out = []
    for i in range(16):
        v = sum(((words[k] >> (15 - i)) & 1) << k for k in range(n))
        z = (v == 0) if not cten else bool(ZD_PAL[v] & 0x8000)
        out.append(int(bool(bpen and (v >> sel) & 1) or z))
    return out

def read_zd(args):
    log = subprocess.run(args, cwd=ROOT, capture_output=True, text=True).stdout
    rgb_s, zd_s, sl = [], [], []
    for line in log.splitlines():
        m = re.search(r'slot\s+(\d+)\s+rgbz (\S+) (\S) x(\d+)', line)
        if not m: continue
        v = int(m.group(2), 16) if re.fullmatch(r'[0-9a-f]{3}', m.group(2)) else None
        z = int(m.group(3)) if m.group(3) in '01' else None
        k = int(m.group(4)); rgb_s += [v] * k; zd_s += [z] * k; sl += [int(m.group(1))] * k
    return rgb_s, zd_s, sl

def run_zd(name, verbose=False):
    t = ZD_TESTS[name]
    b0, b2, b3 = t['bplcon0'], t.get('bplcon2', 0x24), t.get('bplcon3', 0)
    ecs = b0 & 1
    hires, shres = b0 >> 15 & 1, b0 >> 6 & 1
    nwords = {8: 20, 4: 36, 2: 40}[t['stride']]
    w = t['words']
    args = ['vvp', '-n', VVP, '+zd', f'+bplcon0={b0:x}', f'+bplcon2={b2:x}', f'+bplcon3={b3:x}',
            f"+stride={t['stride']}", f'+planes={len(w)}', f'+words={nwords}', f'+samp={ZD_SAMP}',
            f'+fill={w[0]:x}', '+first=38' if t['stride'] == 8 else '+first=40']
    args += [f'+fill{k + 1}={x:x}' for k, x in enumerate(w) if k]
    args += [f'+c{i}={v:x}' for i, v in enumerate(ZD_PAL)]
    rgb_s, zd_s, sl = read_zd(args)
    st = next(i for i, s in enumerate(sl) if s >= 300)
    rgb_s, zd_s = rgb_s[st:], zd_s[st:]
    if None in zd_s: return name, False, f'ZD has X/Z ({zd_s.count(None)} samples)'
    if ecs and b3 & 0x04:                                   # ZDCLKEN
        r = runs(zd_s)[1:-1]
        bad = [n for _, n in r if not 3 <= n <= 5]
        return name, not bad and len(r) > 1000, f'{len(r)} half periods, {len(bad)} off 35 ns (want 4 +-1 samples)'
    spp = 4 if shres else 8 if hires else 16                # samples per pixel (SHRES: per quarter)
    per_rgb = pixels(b0, b2, w, ZD_PAL)
    per_rgb = [c & 0xfff for c in per_rgb]
    per_zd = zd_pixels(t)
    L = 16 * spp * 2
    er = [c for c in per_rgb * 2 for _ in range(spp)]
    ez = [z for z in per_zd * 2 for _ in range(spp)]
    brdc = {c & 0xfff for c in pixels(b0, b2, [0] * len(w), ZD_PAL)}      # border colours (SHRES: split)
    body = [i for i, c in enumerate(rgb_s) if c not in brdc | {0}]
    if not body: return name, False, 'no playfield'
    s0, e0 = body[0], body[-1]
    best = min((sum(a != b for a, b in zip(rgb_s[o:o + L], er)), o) for o in range(s0, min(e0 - L, s0 + 40 * spp)))
    if best[0] > 2 * len(runs(per_rgb * 2)): return name, False, f'RGB does not match the model ({best[0]} samples)'
    o = best[1]
    free = {i + d for i in range(1, L) if ez[i] != ez[i - 1] for d in (-1, 0)}
    res = []
    for d in range(-2, 3):
        bad = sum(zd_s[o + d + i] != ez[i] for i in range(L) if i not in free)
        res.append((bad, abs(d), d))
    bad, _, d = min(res)
    brd = zd_s[s0 - 40:s0 - 8] + zd_s[e0 + 8:e0 + 40]
    want_brd = 0 if ecs and b3 & 0x10 else int(not b2 >> 10 & 1 or bool(ZD_PAL[0] & 0x8000))
    # ZD switches to GAUD one lores pixel after RGB blanks and back one lores
    # pixel after RGB unblanks (netlist timing): skip 20 samples at the edges
    blk = [z for i, z in enumerate(zd_s) if rgb_s[max(0, i - 20):i + 21] == [0] * 41]
    want_blk = b0 >> 8 & 1
    ok = bad == 0 and set(brd) == {want_brd} and blk and set(blk) == {want_blk}
    return name, ok, (f'window {bad} bad samples (ZD {d:+d} samples from RGB), border {sorted(set(brd))} want {want_brd}, '
                      f'blank {sorted(set(blk))} want {want_blk}')

def main():
    argv = sys.argv[1:]
    verbose = '-v' in argv
    jobs = int(argv[argv.index('-j') + 1]) if '-j' in argv else os.cpu_count() or 4
    groups = {'bpl': list(TESTS), 'spr': list(SPR_TESTS), 'clx': list(CLX_TESTS), 'b3': list(B3_TESTS), 'zd': list(ZD_TESTS)}
    alln = list(TESTS) + list(SPR_TESTS) + list(CLX_TESTS) + list(B3_TESTS) + list(ZD_TESTS)
    names = [n for a in argv for n in groups.get(a, [a] if a in alln else [])] or alln
    if not os.path.exists(VVP): sys.exit('build first: make sim')
    run = lambda n: run_spr(n, verbose) if n in SPR_TESTS else run_clx(n, verbose) if n in CLX_TESTS \
        else run_b3(n, verbose) if n in B3_TESTS else run_zd(n, verbose) if n in ZD_TESTS else run_test(n, verbose)
    with ThreadPoolExecutor(jobs) as ex:
        res = list(ex.map(run, names))
    fails = 0
    for name, ok, msg in res:
        print(f"{'PASS' if ok else 'FAIL'} {name:12s} {msg}")
        fails += not ok
    print(f'{len(res) - fails}/{len(res)} passed')
    sys.exit(1 if fails else 0)

if __name__ == '__main__':
    main()
