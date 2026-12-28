"""Propose template/clone families automatically: a minimal drawn rect with
parts, continued (column or row) by empty minimal rects that have wires."""
from rects import find_rects, minimal_rects, chain
from clone import crossings, inside

def propose(nl):
    M = minimal_rects(find_rects(nl.sh.l94))
    ixy = [(float(i.get('x')), float(i.get('y'))) for (p, g), i in nl.sh.insts.items()
           if nl.sch.parts[p].get('deviceset') not in ('VCC', 'GND')]
    def ninst(r): return sum(1 for x, y in ixy if inside(r, x, y))
    fams = []
    for t in M:
        if not ninst(t): continue
        for ax in ('v', 'h'):
            cl = [r for r in chain(M, t, ax) if not ninst(r)]
            # stop chain at first cell with parts
            full = chain(M, t, ax)
            cl = []
            for r in full:
                if ninst(r): break
                if crossings(nl, r): cl.append(r)
            if cl: fams.append((t, ax, cl))
    return fams
