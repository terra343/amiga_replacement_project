"""Debug helper: show label attachments for a set of names."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from eagle import Sch
from netbuild import Netlist
sch = Sch(sys.argv[1]); nl = Netlist(sch, 0); nl.attach_labels()
names = set(sys.argv[2:])
for name, x, y, k in nl.attach:
    if name in names:
        ws = nl.segwires[k]
        pins = [m for m in nl.groups()[nl.uf.find(k)] if m[0]=='P'][:4]
        print(name, x, y, nl.segname[k], 'nw', len(ws), ws[:3], pins)
