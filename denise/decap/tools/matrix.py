"""Decoder matrices: each plain circle (r=2.54) on a row/column crossing is a
pull-down transistor: column pulled low when the row is high."""
import collections
from geom import seg_dist

def matrix_transistors(nl, radius=2.54):
    out = []; bad = []
    for (cx, cy, r, layer) in nl.sh.circles:
        if abs(r - radius) > 0.01: continue
        hs = set(); vs = set()
        for i in nl.near((cx, cy, cx, cy), 1):
            k, (x1, y1, x2, y2) = nl.wlist[i]
            if seg_dist(cx, cy, x1, y1, x2, y2) > 0.05: continue
            if abs(y1 - y2) < 0.01: hs.add(k)
            elif abs(x1 - x2) < 0.01: vs.add(k)
        if len(hs) == 1 and len(vs) == 1:
            out.append((hs.pop(), vs.pop(), layer, cx, cy))
        else:
            bad.append((cx, cy, layer, [nl.segname[k] for k in hs], [nl.segname[k] for k in vs]))
    return out, bad
