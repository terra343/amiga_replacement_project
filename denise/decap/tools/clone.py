"""Expand shorthand cells: a drawn cell (clone) that only shows the wires of
a fully drawn template cell gets a copy of the template's parts.

Ports are where wires cross (or end on) the cell boundary.  Template and
clone ports are paired per side (W/E/S/N) in order along that side.  Nets of
the template that never cross its boundary are either global (labelled /
supply) and shared, or internal and duplicated per clone."""
import collections

SIDES = ('W', 'E', 'S', 'N')

def crossings(nl, rect, e=0.03):
    """[(side, pos, segkey)] for net wires crossing or ending on rect edges."""
    x1, y1, x2, y2 = rect
    out = set()
    for k, ws in nl.segwires.items():
        for (a, b, c, d) in ws:
            if max(a, c) < x1 - e or min(a, c) > x2 + e or max(b, d) < y1 - e or min(b, d) > y2 + e: continue
            if abs(b - d) < 1e-6:                      # horizontal wire
                if not (y1 - e <= b <= y2 + e): continue
                lo, hi = min(a, c), max(a, c)
                if abs(b - y1) < e or abs(b - y2) < e: continue   # along an edge
                for xe, s in ((x1, 'W'), (x2, 'E')):
                    if lo - e <= xe <= hi + e and not (abs(lo - xe) < e and abs(hi - xe) < e):
                        out.add((s, round(b, 2), k))
            elif abs(a - c) < 1e-6:                    # vertical wire
                if not (x1 - e <= a <= x2 + e): continue
                lo, hi = min(b, d), max(b, d)
                if abs(a - x1) < e or abs(a - x2) < e: continue
                for ye, s in ((y1, 'S'), (y2, 'N')):
                    if lo - e <= ye <= hi + e:
                        out.add((s, round(a, 2), k))
    return sorted(out)

def inside(rect, x, y, e=0.05):
    return rect[0] - e <= x <= rect[2] + e and rect[1] - e <= y <= rect[3] + e

class Cloner:
    def __init__(self, nl, global_names=()):
        self.nl = nl; self.uf = nl.uf
        self.virtual = []      # (part, gate, original part) of cloned instances
        self.vloc = {}         # cloned part -> (x, y) approx location
        self.report = []
        self.unmatched = []    # parts drawn in a partial copy with no template partner
        self.joined = []       # (family, copy, side, template pos, copy pos) stubs joined in empty copies

    def _overlay(self, tinst, trect, crect, tol=1.5):
        """Parts already drawn in a partial copy: pair each with the template
        part of the same device and gate at the same x offset (nearest y offset
        from the top edge).  Returns {template (p,g): copy (p,g)}."""
        nl = self.nl
        loc = lambda pg: (float(nl.sh.insts[pg].get('x')), float(nl.sh.insts[pg].get('y')))
        dev = lambda pg: (nl.sch.parts[pg[0]].get('deviceset'), pg[1])
        cinst = [(p, g) for (p, g), i in nl.sh.insts.items()
                 if inside(crect, float(i.get('x')), float(i.get('y')))
                 and nl.sch.parts[p].get('deviceset') not in ('VCC', 'GND')]
        pairs = {}; used = set()
        for c in cinst:
            cx, cy = loc(c)
            best = None
            for t in tinst:
                if t in pairs or dev(t) != dev(c): continue
                tx, ty = loc(t)
                if abs((cx - crect[0]) - (tx - trect[0])) > tol: continue
                d = abs((crect[3] - cy) - (trect[3] - ty))
                if best is None or d < best[0]: best = (d, t)
            if best: pairs[best[1]] = c
            else: self.unmatched.append((c, crect))
        return pairs

    def expand(self, name, trect, crects, side_order=None, pin_filter=None, overlay=False):
        nl, uf = self.nl, self.uf
        tinst = [(p, g) for (p, g), i in nl.sh.insts.items()
                 if inside(trect, float(i.get('x')), float(i.get('y')))
                 and nl.sch.parts[p].get('deviceset') not in ('VCC', 'GND')]
        tports = crossings(nl, trect)
        # template pin roots
        tpins = {}
        for (p, g) in tinst:
            for (pp, gg, pn) in nl.sh.pins:
                if pp == p and gg == g: tpins[(p, g, pn)] = uf.find(('P', p, g, pn))
        roots_in = set(tpins.values())
        vcc = uf.find(('SUP', 'VCC')); gnd = uf.find(('SUP', 'GND'))
        # which template nets are ports
        tside = collections.defaultdict(list)
        for s, pos, k in tports:
            r = uf.find(k)
            if r in (vcc, gnd):
                # supply stub: port identity is the segment (its own pins)
                if any(pk[1:] in tpins for pk in nl.segpins.get(k, ())): tside[s].append((pos, ('SEG', k)))
            elif r in roots_in: tside[s].append((pos, r))
        # global: labelled template nets that do not cross the boundary
        crossing_roots = {r for v in tside.values() for _, r in v}
        drawn_parts = lambda r: any(inside(r, float(i.get('x')), float(i.get('y')))
                                    and nl.sch.parts[p].get('deviceset') not in ('VCC', 'GND')
                                    for (p, g), i in nl.sh.insts.items())
        for ci, crect in enumerate(crects):
            cports = crossings(nl, crect)
            cside = collections.defaultdict(list)
            for s, pos, k in cports: cside[s].append((pos, uf.find(k)))
            mapping = {}; problems = []
            for s in SIDES:
                tl = sorted(set(tside[s])); cl = sorted(set(cside[s]))
                # pass-throughs common to both keep identity
                common = {r for _, r in tl if not (isinstance(r, tuple) and r[0] == 'SEG')} & {r for _, r in cl}
                tl2 = [x for x in tl if x[1] not in common]
                cl2 = [x for x in cl if x[1] not in common]
                if s in ('W', 'E'):          # order top to bottom
                    tl2.sort(key=lambda t: -t[0]); cl2.sort(key=lambda t: -t[0])
                if len(tl2) != len(cl2):
                    problems.append(f"{s}: template {len(tl2)} ports, clone {len(cl2)}")
                for (tp, tr), (cp, cr) in zip(tl2, cl2):
                    if tr in mapping and uf.find(mapping[tr]) != uf.find(cr):
                        # one template net leaving on two sides: the copy's two
                        # stubs end inside the (empty) box, i.e. are one node
                        if drawn_parts(crect): problems.append(f"{s}: template net maps to two clone nets")
                        else: uf.union(mapping[tr], cr); self.joined.append((name, ci + 1, s, tp, cp))
                    mapping[tr] = cr
                for r in common: mapping[r] = r
            drawn = self._overlay(tinst, trect, crect) if overlay else {}
            for t, c in drawn.items():          # pins of parts drawn in the copy fix their nets
                for (pp, gg, pn), r in tpins.items():
                    if (pp, gg) != t or r in (vcc, gnd): continue
                    cr = uf.find(('P', c[0], c[1], pn))
                    if r in mapping and uf.find(mapping[r]) != cr:
                        if not (isinstance(mapping[r], tuple) and mapping[r][0] == 'SEG'):
                            problems.append(f"overlay {t[0]}.{pn}: net already mapped elsewhere")
                    mapping.setdefault(r, cr)
            pin_over = {}
            for tr, cr in list(mapping.items()):
                if isinstance(tr, tuple) and tr[0] == 'SEG':
                    for pk in nl.segpins[tr[1]]: pin_over[pk[1:]] = cr
                    del mapping[tr]
            tag = f"{name}_{ci + 1}"
            for (p, g) in tinst:
                if (p, g) in drawn: continue
                np_ = f"{p}__{tag}"
                self.virtual.append((np_, g, p))
                ti = nl.sh.insts[(p, g)]
                self.vloc[np_] = (float(ti.get('x')) + crect[0] - trect[0], float(ti.get('y')) + crect[1] - trect[1])
                for (pp, gg, pn), r in tpins.items():
                    if pp != p or gg != g: continue
                    key = ('P', np_, g, pn)
                    if (pp, gg, pn) in pin_over: uf.union(pin_over[(pp, gg, pn)], key)
                    elif r in mapping: uf.union(mapping[r], key)
                    elif r in (vcc, gnd) or r not in crossing_roots and self._global(r):
                        uf.union(r, key)
                    else:
                        uf.union(('I', tag, r), key)       # internal net copy
            self.report.append((tag, crect, len(tinst) - len(drawn), problems))
        return tinst

    def _global(self, r):
        """template-internal net that carries a label -> shared by all copies"""
        if not hasattr(self, '_lab'):
            self._lab = set()
            for k, labs in self.nl.seglabels.items():
                if labs: self._lab.add(self.uf.find(k))
        return self.uf.find(r) in self._lab
