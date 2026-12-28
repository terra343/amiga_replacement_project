"""Hand-drawn multiplexers (not Eagle parts): a drawn box with S0/S1[/S2]
texts, a column of small circles (r=1.27) as data inputs and one circle on
the opposite side as output.  Wires stop a few mm outside the circles.
Input 0 is the TOP circle.  On the 8I ZD bitplane-select muxes that makes
ZDBPSEL = 0 pick BP1 (their selects come from the inverted BPLCON2 latches,
see fixups); on the 9O ZD source selects it gives Lisa's function in three of
the four boxes as drawn."""
import collections, math, re
from clone import inside

def _ends(nl, x1, y1, x2, y2):
    out = []
    for k, ws in nl.segwires.items():
        for w in ws:
            for (px, py) in ((w[0], w[1]), (w[2], w[3])):
                if x1 <= px <= x2 and y1 <= py <= y2: out.append((px, py, k))
    return out

def find_muxes(nl, rects):
    sh = nl.sh
    stexts = [t for t in sh.texts if t.get('layer') == '94' and t.text and t.text.strip() in ('S0', 'S1', 'S2')]
    circ = [(x, y) for (x, y, r, lay) in sh.circles if abs(r - 1.27) < 0.01]
    found = []
    for r in rects:
        st = [t for t in stexts if inside(r, float(t.get('x')), float(t.get('y')))]
        if not any(t.text.strip() == 'S0' for t in st): continue
        cs = [c for c in circ if inside(r, c[0], c[1], 0.5)]
        if len(cs) < 3: continue
        xs = collections.Counter(round(c[0], 1) for c in cs)
        incol = max(xs, key=xs.get)
        ins = sorted([c for c in cs if round(c[0], 1) == incol], key=lambda c: -c[1])  # top first
        outs = [c for c in cs if round(c[0], 1) != incol]
        def side_term(c):
            # nearest wire end horizontally in line with the circle, outside the box
            e = [(abs(px - c[0]), k) for px, py, k in _ends(nl, r[0] - 7, c[1] - 0.05, r[2] + 7, c[1] + 0.05)
                 if px <= r[0] + 0.01 or px >= r[2] - 0.01]
            return min(e)[1] if e else None
        sel = {}
        for t in st:
            sx, sz = float(t.get('x')), float(t.get('size'))
            lo, hi = (sx, sx + sz) if (t.get('rot') or '').startswith('M') else (sx - sz, sx)
            e = [(min(abs(py - r[1]), abs(py - r[3])), k) for px, py, k in _ends(nl, lo - 0.1, r[1] - 5, hi + 0.1, r[3] + 5)
                 if py >= r[3] - 0.01 or py <= r[1] + 0.01]
            if e: sel[t.text.strip()] = min(e)[1]
        found.append(dict(rect=r, ins=[side_term(c) for c in ins], out=side_term(outs[0]) if outs else None, sel=sel))
    return found
