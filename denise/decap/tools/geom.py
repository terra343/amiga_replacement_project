"""Geometry model of one Eagle sheet: net wires, pins, labels (plain text on
layer 91), drawn boxes (layer 94), decoder circles."""
import math, re, collections
from eagle import Sch, xform

EPS = 0.02

def seg_dist(px, py, x1, y1, x2, y2):
    dx, dy = x2 - x1, y2 - y1
    L = dx*dx + dy*dy
    t = 0 if L == 0 else max(0, min(1, ((px-x1)*dx + (py-y1)*dy)/L))
    cx, cy = x1 + t*dx, y1 + t*dy
    return math.hypot(px-cx, py-cy)

def rect_seg_dist(bb, x1, y1, x2, y2):
    """distance between axis box bb=(xa,ya,xb,yb) and a segment (sampled)."""
    xa, ya, xb, yb = bb
    best = 1e9
    n = max(2, int(math.hypot(x2-x1, y2-y1)/0.5)+2)
    for i in range(n):
        t = i/(n-1)
        px, py = x1+(x2-x1)*t, y1+(y2-y1)*t
        dx = max(xa-px, 0, px-xb); dy = max(ya-py, 0, py-yb)
        best = min(best, math.hypot(dx, dy))
    # also corners to segment
    for cx, cy in ((xa,ya),(xa,yb),(xb,ya),(xb,yb)):
        best = min(best, seg_dist(cx, cy, x1, y1, x2, y2))
    return best

def text_bbox(t):
    x, y, sz = float(t.get('x')), float(t.get('y')), float(t.get('size'))
    n = max(1, len((t.text or '').split('\n')[0]))
    L = n * sz * 0.85
    rot = t.get('rot') or 'R0'
    a = int(re.sub(r'[^0-9]', '', rot) or 0)
    mir = 'M' in rot
    # local box: [0,L] x [0,sz]
    pts = [(0,0),(L,0),(0,sz),(L,sz)]
    out = []
    for px, py in pts:
        if mir: px = -px
        r = math.radians(a)
        out.append((x + px*math.cos(r) - py*math.sin(r), y + px*math.sin(r) + py*math.cos(r)))
    xs = [p[0] for p in out]; ys = [p[1] for p in out]
    return (min(xs), min(ys), max(xs), max(ys))

class Sheet:
    def __init__(self, sch, idx):
        self.sch = sch
        s = sch.sheets[idx]
        self.s = s
        self.insts = {}
        for i in s.findall('instances/instance'):
            self.insts[(i.get('part'), i.get('gate'))] = i
        # nets
        self.wires = []           # (netname, x1,y1,x2,y2)
        self.pinnet = {}          # (part,gate,pin) -> netname
        self.netnames = []
        for n in s.findall('nets/net'):
            nm = n.get('name')
            self.netnames.append(nm)
            for seg in n.findall('segment'):
                for w in seg.findall('wire'):
                    self.wires.append((nm, float(w.get('x1')), float(w.get('y1')), float(w.get('x2')), float(w.get('y2'))))
                for pr in seg.findall('pinref'):
                    self.pinnet[(pr.get('part'), pr.get('gate'), pr.get('pin'))] = nm
        # pins with positions
        self.pins = {}   # (part,gate,pin) -> (x,y)
        for (p, g), inst in self.insts.items():
            sym = sch.sym_of(p, g)
            for pn in sym.findall('pin'):
                self.pins[(p, g, pn.get('name'))] = xform(inst, float(pn.get('x')), float(pn.get('y')))
        pl = s.find('plain')
        self.texts = pl.findall('text')
        self.l94 = [(float(w.get('x1')), float(w.get('y1')), float(w.get('x2')), float(w.get('y2')), w.get('width'))
                    for w in pl.findall('wire') if w.get('layer') == '94']
        self.circles = [(float(c.get('x')), float(c.get('y')), float(c.get('radius')), c.get('layer')) for c in pl.findall('circle')]
        self._grid = None

    # spatial hash on net wires
    def grid(self):
        if self._grid is None:
            g = collections.defaultdict(list)
            for k, (nm, x1, y1, x2, y2) in enumerate(self.wires):
                for cx in range(int(math.floor(min(x1,x2)/10)), int(math.floor(max(x1,x2)/10))+1):
                    for cy in range(int(math.floor(min(y1,y2)/10)), int(math.floor(max(y1,y2)/10))+1):
                        g[(cx, cy)].append(k)
            self._grid = g
        return self._grid

    def wires_near(self, bb, pad=6):
        g = self.grid(); seen = set()
        for cx in range(int(math.floor((bb[0]-pad)/10)), int(math.floor((bb[2]+pad)/10))+1):
            for cy in range(int(math.floor((bb[1]-pad)/10)), int(math.floor((bb[3]+pad)/10))+1):
                for k in g.get((cx, cy), ()):
                    if k not in seen:
                        seen.add(k); yield k

    def attach_label(self, t):
        bb = text_bbox(t)
        best = {}
        for k in self.wires_near(bb):
            nm, x1, y1, x2, y2 = self.wires[k]
            d = rect_seg_dist(bb, x1, y1, x2, y2)
            if d < best.get(nm, 1e9): best[nm] = d
        r = sorted(best.items(), key=lambda kv: kv[1])
        return bb, r
