"""Eagle 6 XML schematic -> netlist model (per sheet)."""
import xml.etree.ElementTree as ET, collections, math, re

class Sch:
    def __init__(self, path):
        self.root = ET.parse(path).getroot()
        s = self.root.find('drawing/schematic')
        self.sch = s
        self.parts = {p.get('name'): p for p in s.find('parts')}
        self.libs = {}
        for lib in s.find('libraries'):
            ln = lib.get('name')
            syms = {sy.get('name'): sy for sy in lib.find('symbols')}
            dss = {}
            for ds in lib.find('devicesets'):
                dss[ds.get('name')] = {g.get('name'): g.get('symbol') for g in ds.find('gates')}
            self.libs[ln] = (syms, dss)
        self.sheets = list(s.find('sheets'))

    def sym_of(self, part, gate):
        p = self.parts[part]
        syms, dss = self.libs[p.get('library')]
        return syms[dss[p.get('deviceset')][gate]]

    def pin_xy(self, inst, pinname):
        sym = self.sym_of(inst.get('part'), inst.get('gate'))
        for pn in sym.findall('pin'):
            if pn.get('name') == pinname:
                return xform(inst, float(pn.get('x')), float(pn.get('y')))
        raise KeyError(pinname)

def xform(inst, x, y):
    rot = inst.get('rot') or 'R0'
    m = 'M' in rot
    a = int(re.sub(r'[^0-9]', '', rot) or 0)
    if m: x = -x
    r = math.radians(a)
    xr = x*math.cos(r) - y*math.sin(r)
    yr = x*math.sin(r) + y*math.cos(r)
    return (round(float(inst.get('x')) + xr, 3), round(float(inst.get('y')) + yr, 3))

def sheet_netlist(sch, idx):
    """Return (instances, nets) for sheet idx (0-based).
    instances: {(part,gate): inst element}
    nets: {netname: set((part,gate,pin))}  (same-name segments merged)"""
    s = sch.sheets[idx]
    insts = {(i.get('part'), i.get('gate')): i for i in s.findall('instances/instance')}
    nets = collections.defaultdict(set)
    labels = collections.defaultdict(list)
    for n in s.findall('nets/net'):
        nm = n.get('name')
        for seg in n.findall('segment'):
            for pr in seg.findall('pinref'):
                nets[nm].add((pr.get('part'), pr.get('gate'), pr.get('pin')))
            for lb in seg.findall('label'):
                labels[nm].append(lb)
    return insts, nets, labels
