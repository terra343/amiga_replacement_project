"""Build true connectivity for a sheet: Eagle segments are nodes; they are
joined by shared pins, VCC/GND, and plain-text labels (layer 91)."""
import collections, math
from geom import Sheet, text_bbox, rect_seg_dist, seg_dist
import re as _re

def label_score(t, w):
    """Distance from text t to wire w, in the text's local frame (u along the
    baseline, v across).  Penalties: a wire crossing the text axis beyond its
    start/end (perpendicular) +4; a parallel wire on the top side +2."""
    tx, ty, sz = float(t.get('x')), float(t.get('y')), float(t.get('size'))
    L = max(1, len(t.text.strip())) * sz * 0.75
    rot = t.get('rot') or 'R0'
    a = int(_re.sub(r'[^0-9]', '', rot) or 0); mir = 'M' in rot
    r = math.radians(a); c, s = math.cos(r), math.sin(r)
    x1, y1, x2, y2 = w
    def loc(gx, gy):
        gx -= tx; gy -= ty
        u, v = gx*c + gy*s, -gx*s + gy*c
        return (-u if mir else u), v
    u1, v1 = loc(x1, y1); u2, v2 = loc(x2, y2)
    du, dv = u2 - u1, v2 - v1
    n = max(2, int(math.hypot(du, dv)/0.3)+2)
    best = 1e9
    for i in range(n):
        f = i/(n-1); u, v = u1 + du*f, v1 + dv*f
        d = math.hypot(max(-u, 0, u - L), max(-v, 0, v - sz))
        best = min(best, d)
    pen = 0.0
    if abs(du) < 0.01 and abs(dv) > 0.01:          # perpendicular to text
        if min(v1, v2) < sz*0.5 < max(v1, v2):   # passes across the text line
            pen = 4.0
    elif abs(dv) < 0.01 and abs(du) > 0.01:        # parallel
        if v1 > sz*0.6: pen = 2.0
    return best + pen

def cluster(occs, radius):
    """single-link clustering of (x,y,payload) tuples"""
    n = len(occs); parent = list(range(n))
    def f(i):
        while parent[i] != i: parent[i] = parent[parent[i]]; i = parent[i]
        return i
    for i in range(n):
        for j in range(i + 1, n):
            if (occs[i][0]-occs[j][0])**2 + (occs[i][1]-occs[j][1])**2 < radius**2:
                parent[f(j)] = f(i)
    out = collections.defaultdict(list)
    for i in range(n): out[f(i)].append(occs[i])
    return list(out.values())

class UF:
    def __init__(self): self.p = {}
    def find(self, a):
        p = self.p
        p.setdefault(a, a)
        while p[a] != a:
            p[a] = p[p[a]]; a = p[a]
        return a
    def union(self, a, b):
        a, b = self.find(a), self.find(b)
        if a != b: self.p[b] = a
        return a

class Netlist:
    def __init__(self, sch, idx, log=print):
        sh = Sheet(sch, idx)
        self.sh = sh; self.sch = sch; self.log = log
        uf = UF(); self.uf = uf
        self.segwires = {}     # sid -> list of (x1,y1,x2,y2)
        self.segname = {}      # sid -> eagle net name
        self.segpins = {}      # sid -> [pin keys]
        sid = 0
        for n in sh.s.findall('nets/net'):
            nm = n.get('name')
            for seg in n.findall('segment'):
                sid += 1; key = ('S', sid)
                uf.find(key)
                self.segname[key] = nm
                self.segwires[key] = [tuple(float(w.get(k)) for k in ('x1','y1','x2','y2')) for w in seg.findall('wire')]
                self.segpins[key] = []
                for pr in seg.findall('pinref'):
                    pk = ('P', pr.get('part'), pr.get('gate'), pr.get('pin'))
                    self.segpins[key].append(pk)
                    uf.union(key, pk)
                if nm in ('VCC', 'GND'):
                    uf.union(('SUP', nm), key)
        for pk in sh.pins: uf.find(('P',) + pk)
        # the same wire drawn twice in two segments is one connection (the
        # sprite 0 SPR0DATA cells draw their switch-to-latch stub that way)
        wseen = {}
        for k, ws in self.segwires.items():
            for (a, b, c, d) in ws:
                wk = tuple(sorted([(round(a, 2), round(b, 2)), (round(c, 2), round(d, 2))]))
                if wk in wseen and wseen[wk] != k: uf.union(wseen[wk], k)
                wseen.setdefault(wk, k)
        # wire index for labels
        self.wlist = [(k, w) for k, ws in self.segwires.items() for w in ws]
        g = collections.defaultdict(list)
        for i, (k, (x1, y1, x2, y2)) in enumerate(self.wlist):
            for cx in range(int(math.floor(min(x1,x2)/10)), int(math.floor(max(x1,x2)/10))+1):
                for cy in range(int(math.floor(min(y1,y2)/10)), int(math.floor(max(y1,y2)/10))+1):
                    g[(cx, cy)].append(i)
        self.g = g
        self.labels = collections.defaultdict(set)   # name -> set(sid)
        self.seglabels = collections.defaultdict(set)
        self.unattached = []; self.ambiguous = []

    def near(self, bb, pad):
        seen = set()
        for cx in range(int(math.floor((bb[0]-pad)/10)), int(math.floor((bb[2]+pad)/10))+1):
            for cy in range(int(math.floor((bb[1]-pad)/10)), int(math.floor((bb[3]+pad)/10))+1):
                for i in self.g.get((cx, cy), ()):
                    if i not in seen: seen.add(i); yield i

    def add_label(self, name, x, y):
        """Name the wire nearest (x, y) as if a label were drawn there (fixups)."""
        k = min(((min(rect_seg_dist((x, y, x, y), *w) for w in ws), k)
                 for k, ws in self.segwires.items() if ws), key=lambda t: t[0])[1]
        self.attach.append((name, x, y, k)); self.labels[name].add(k); self.seglabels[k].add(name)

    def attach_labels(self, maxd=7.0, tie=0.8, overrides=None):
        """Attach each layer-91 text to a wire segment.
        1. block pins: a wire ends on a drawn (layer 94) line and the text sits
           just beyond it, inside the block -> weak name (box pin).
        2. otherwise nearest wire; near-ties broken by direction-aware score."""
        overrides = overrides or {}
        self.attach = []; self.boxpins = []
        self._l94idx(); self._free_ends()
        for t in self.sh.texts:
            if t.get('layer') != '91' or not t.text: continue
            name = t.text.strip()
            x, y = float(t.get('x')), float(t.get('y'))
            okey = (name, t.get('x'), t.get('y'))
            if okey in overrides and isinstance(overrides[okey], str):
                name = overrides[okey]          # str: the label reads differently
            elif okey in overrides:
                o = overrides[okey]
                if o is None: continue
                # (x, y): attach to the wire passing nearest that point
                k = min(((min(rect_seg_dist((o[0], o[1], o[0], o[1]), *w) for w in ws), k)
                         for k, ws in self.segwires.items()), key=lambda t: t[0])[1]
                self.attach.append((name, x, y, k))
                self.labels[name].add(k); self.seglabels[k].add(name)
                continue
            bb = text_bbox(t)
            raw = {}
            for i in self.near(bb, maxd + 2):
                k, w = self.wlist[i]
                d = rect_seg_dist(bb, *w)
                if d < raw.get(k, (1e9,))[0]: raw[k] = (d, w)
            r = sorted(raw.items(), key=lambda kv: kv[1][0])
            bp = self.box_pin(bb)
            best_sc = min((min(label_score(t, ww) for ww in self.segwires[k]) for k, (d, w) in r[:6] if d <= maxd), default=1e9)
            if bp and (not r or bp[1] <= best_sc + 0.5):
                if bp[3]:     # end lies on a drawn block edge: weak (pin) name
                    self.boxpins.append((name, x, y, bp[0], bp[2]))
                else:
                    self.attach.append((name, x, y, bp[0]))
                    self.labels[name].add(bp[0]); self.seglabels[bp[0]].add(name)
                continue
            if not r or r[0][1][0] > maxd:
                self.unattached.append((name, x, y)); continue
            sc = sorted((min(label_score(t, ww) for ww in self.segwires[k]), d, k) for k, (d, w) in r if d <= maxd)
            k = sc[0][2]
            if len(sc) > 1 and sc[1][0] - sc[0][0] < 0.5 and self.uf.find(sc[1][2]) != self.uf.find(k):
                self.ambiguous.append((name, x, y, [(self.segname[kk], round(s, 2), round(d, 2)) for s, d, kk in sc[:3]]))
            self.attach.append((name, x, y, k))
            self.labels[name].add(k); self.seglabels[k].add(name)
        self.base_uf = dict(self.uf.p)
        self.merge_names()

    def merge_names(self, local=(), radius=150.0, isolate=(), bridges=(), aliases=()):
        """Union segments that carry the same label.  Names in `local` are
        merged only within spatial clusters (single link, `radius` mm).
        Box-pin (weak) names join a regular label of the same name, but never
        each other."""
        self.uf.p = dict(self.base_uf)
        self.seglabels = collections.defaultdict(set)
        occ = collections.defaultdict(list)
        self.isolate = set(isolate) or getattr(self, 'isolate', set())
        for name, x, y, k in self.attach:
            self.seglabels[k].add(name)
            if (name, x, y) in self.isolate: continue      # pad label: names only its own net
            occ[name].append((x, y, k))
        for name, occs in occ.items():
            if name in local:
                for cl in cluster(occs, radius):
                    for o in cl[1:]: self.uf.union(cl[0][2], o[2])
            else:
                for o in occs[1:]: self.uf.union(occs[0][2], o[2])
        for name, a, b in bridges:          # hand-checked joins of local names
            near = lambda p: min(occ[name], key=lambda o: (o[0]-p[0])**2 + (o[1]-p[1])**2)[2]
            self.uf.union(near(a), near(b))
        for a, b in aliases:                # hand-checked: two spellings of one net
            if occ.get(a) and occ.get(b): self.uf.union(occ[a][0][2], occ[b][0][2])
        self.weakname = {}
        for name, x, y, k, side in self.boxpins:
            if self.seglabels.get(k): continue
            self.weakname[k] = name
            if name in occ and name not in local:
                self.uf.union(occ[name][0][2], k)
            elif name in occ:
                best = min(occ[name], key=lambda o: (o[0]-x)**2 + (o[1]-y)**2)
                if (best[0]-x)**2 + (best[1]-y)**2 < radius**2: self.uf.union(best[2], k)
        for k, name in self.weakname.items():
            self.seglabels[k].add(name)

    def _free_ends(self):
        """free (dangling) wire ends lying on a drawn line: (x,y,seg,dir,side)"""
        pinxy = {(round(x, 2), round(y, 2)) for (x, y) in self.sh.pins.values()}
        self.fends = []
        for k, ws in self.segwires.items():
            ends = collections.Counter()
            for (x1, y1, x2, y2) in ws:
                ends[(x1, y1)] += 1; ends[(x2, y2)] += 1
            for (ex, ey), c in ends.items():
                if c != 1 or (round(ex, 2), round(ey, 2)) in pinxy: continue
                for (x1, y1, x2, y2) in ws:
                    if (x1, y1) == (ex, ey): ox, oy = x2, y2; break
                    if (x2, y2) == (ex, ey): ox, oy = x1, y1; break
                dx, dy = ex - ox, ey - oy
                on = False; d = (0, 0)
                if abs(dy) < 0.01 and abs(dx) > 0:      # horizontal wire end
                    on = any(abs(x - ex) < 0.02 and lo - 0.02 <= ey <= hi + 0.02 for x, lo, hi in self.vlines)
                    d = (1 if dx > 0 else -1, 0)
                elif abs(dx) < 0.01 and abs(dy) > 0:
                    on = any(abs(yy - ey) < 0.02 and lo - 0.02 <= ex <= hi + 0.02 for yy, lo, hi in self.hlines)
                    d = (0, 1 if dy > 0 else -1)
                else: d = (0, 0)
                if d != (0, 0): self.fends.append((ex, ey, k, d, on))
        g = collections.defaultdict(list)
        for i, (ex, ey, k, d, on) in enumerate(self.fends):
            g[(int(ex // 10), int(ey // 10))].append(i)
        self.fg = g

    def box_pin(self, bb):
        """Best free end (on a drawn line) pointing into the text bbox."""
        cx, cy = (bb[0] + bb[2]) / 2, (bb[1] + bb[3]) / 2
        best = None
        for gx in range(int((bb[0] - 9) // 10), int((bb[2] + 9) // 10) + 1):
            for gy in range(int((bb[1] - 9) // 10), int((bb[3] + 9) // 10) + 1):
                for i in self.fg.get((gx, gy), ()):
                    ex, ey, k, (ux, uy), on = self.fends[i]
                    # text must lie ahead of the end along the wire direction
                    if ux:
                        ahead = (bb[0] - ex) if ux > 0 else (ex - bb[2])
                        lat = 0 if bb[1] - 0.3 <= ey <= bb[3] + 1.4 else 99
                    else:
                        ahead = (bb[1] - ey) if uy > 0 else (ey - bb[3])
                        lat = 0 if bb[0] - 1.4 <= ex <= bb[2] + 0.3 else 99
                    if -0.5 <= ahead <= 8 and lat == 0:
                        d = max(ahead, 0)
                        if best is None or d < best[1]: best = (k, d, (ex, ey), on)
        return best

    def _l94idx(self):
        self.vlines = [(x1, min(y1, y2), max(y1, y2)) for x1, y1, x2, y2, w in self.sh.l94 if abs(x1 - x2) < 0.01]
        self.hlines = [(y1, min(x1, x2), max(x1, x2)) for x1, y1, x2, y2, w in self.sh.l94 if abs(y1 - y2) < 0.01]

    def touch_check(self):
        """Wire endpoints lying on a different node's wire (visual T without
        Eagle connection)."""
        out = []
        for i, (k, (x1, y1, x2, y2)) in enumerate(self.wlist):
            for (px, py) in ((x1, y1), (x2, y2)):
                for j in self.near((px, py, px, py), 0.1):
                    k2, w2 = self.wlist[j]
                    if self.uf.find(k2) == self.uf.find(k): continue
                    if seg_dist(px, py, *w2) < 0.01:
                        out.append((self.segname[k], self.segname[k2], px, py))
        return out

    def groups(self):
        gr = collections.defaultdict(list)
        for a in list(self.uf.p):
            gr[self.uf.find(a)].append(a)
        return gr
