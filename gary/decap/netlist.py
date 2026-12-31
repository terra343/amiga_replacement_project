"""Transistor netlist -> Verilog: python3 netlist.py gary.txt gary_netlist.v

Every net becomes the complement of its pull-down network. The pull-up network must be the exact dual of
that, or this stops. A pair of N and P transistors between two nets is a switch; two of them make a mux."""
import sys, itertools, collections

src, out = sys.argv[1:3]
name, dev = {}, []
for line in open(src):
    p = line.split()
    if p[0] == 'N': name[int(p[1])] = (int(p[2]), p[4])
    else: dev.append((p[1], int(p[2]), int(p[3]), int(p[4])))

# Supplies: the three nets with thousands of contacts. Ground is the one with only N transistors on it.
big = [n for n, (c, _) in name.items() if c > 1000]
on = lambda n: {d[0] for d in dev if n in (d[1], d[3])}
gnd = [n for n in big if on(n) == {'N'}]
vdd = [n for n in big if on(n) == {'P'}]
assert len(gnd) == 1 and len(vdd) == 2, (gnd, vdd)
rail = lambda n: 0 if n in gnd else 1 if n in vdd else None

PADS = {}                                       # pad name -> net: contacts of a pad are 32 or more
for n, (c, labels) in name.items():
    if c >= 32 and rail(n) is None:
        for s in labels.split('|'): PADS[s] = n
INPUTS = 'NOVR C3 C1 NCDAC OVL XRDY NEXP A17 A18 A19 A20 A21 A22 A23 NSEL0 NDBR NBGACK NAS PRW NUDS NLDS NDKWD DKWE NMTR NKRES'.split()
OUTPUTS = 'NRGAE NBLS NRAME NROME NRTCR NRTCW C4 NCDW NCDR MTRXD MTROD DKWDB DKWEB'.split()
DRAINS = 'NVPA NDTACK NHALT NRESET'.split()

dev = [d for d in dev if d[1] != d[3]]
pairs = collections.defaultdict(list)
for i, d in enumerate(dev):
    if rail(d[1]) is None and rail(d[3]) is None: pairs[frozenset((d[1], d[3]))].append(i)
switch, used = collections.defaultdict(list), set()
for k, v in pairs.items():
    if {dev[i][0] for i in v} == {'N', 'P'}:
        n, = {dev[i][2] for i in v if dev[i][0] == 'N'}
        for a in k: switch[a].append((n, *(k - {a})))
        used |= set(v)
chan = collections.defaultdict(list)
for i, d in enumerate(dev):
    if i not in used:
        chan[d[1]].append((d[0], d[2], d[3])); chan[d[3]].append((d[0], d[2], d[1]))

def paths(n, kind, seen):
    for k, g, o in chan[n]:
        if k != kind or o in seen or rail(g) == (0 if kind == 'N' else 1): continue
        c = frozenset() if rail(g) is not None else frozenset([g])
        if rail(o) is not None: yield c
        else:
            for q in paths(o, kind, seen | {o}): yield q | c

w = lambda n: f'n{n}'
gated = {d[2] for d in dev}
body, count = [], 0
for n in sorted(name):
    if rail(n) is not None: continue
    down, up = set(paths(n, 'N', {n})), set(paths(n, 'P', {n}))
    if down and up:
        v = sorted(set().union(*down, *up))
        for bits in itertools.product((0, 1), repeat=len(v)):
            e = dict(zip(v, bits))
            lo, hi = any(all(e[g] for g in p) for p in down), any(all(not e[g] for g in p) for p in up)
            assert lo != hi, f'net {n}: pull-up and pull-down do not match'
        if n in gated or n in PADS.values() or n in switch:
            body.append(f"  assign #D {w(n)} = ~({' | '.join(sorted('&'.join(sorted(map(w, p))) for p in down))});"); count += 1
    elif down and n in PADS.values():
        body.append(f"  assign #D {w(n)} = ({' | '.join(sorted('&'.join(sorted(map(w, p))) for p in down))}) ? 1'b0 : 1'bz;")
    elif n in switch and n in gated and not down and not up:
        (g1, a), (g2, b) = switch[n]
        body.append(f'  assign #D {w(n)} = {w(g1)} ? {w(a)} : {w(b)};'); count += 1
with open(out, 'w') as f:
    f.write('// Extracted from the layout. Not for publication.\n`timescale 1ns/100ps\nmodule gary_chip #(parameter D = 1.0) (\n')
    f.write('  input ' + ', '.join(INPUTS) + ',\n  output ' + ', '.join(OUTPUTS) + ',\n  inout ' + ', '.join(DRAINS) + ');\n')
    ios = {PADS[p] for p in DRAINS}
    f.write('  wire ' + ', '.join(w(n) for n in sorted(name) if rail(n) is None and n not in ios) + ';\n')
    for p in DRAINS: body = [b.replace(f'assign #D {w(PADS[p])} =', f'assign #D {p} =') for b in body]
    for p in DRAINS: body = [__import__('re').sub(rf'\b{w(PADS[p])}\b', p, b) for b in body]
    for p in INPUTS: f.write(f'  assign {w(PADS[p])} = {p};\n')
    for p in OUTPUTS: f.write(f'  assign {p} = {w(PADS[p])};\n')
    f.write('\n'.join(body) + '\nendmodule\n')
print(f'{len(dev)} transistors, {count} gates and muxes, all complementary')
