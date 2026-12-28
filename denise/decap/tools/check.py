"""Electrical sanity checks on the resolved netlist: multiple push-pull
drivers (shorts), undriven nets with loads, floating inputs."""
import collections
from emit import GATES, OPEN_DRAIN, all_insts

def analyse(nl):
    sch = nl.sch; uf = nl.uf
    drv = collections.defaultdict(list); load = collections.defaultdict(list); sw = collections.defaultdict(list)
    for (p, g, op) in all_insts(nl):
        ds = sch.parts[op].get('deviceset')
        R = lambda pn: uf.find(('P', p, g, pn))
        if ds in GATES:
            op, ins, o = GATES[ds]; drv[R(o)].append((p, g, 'pp'))
            for i in ins: load[R(i)].append((p, g, i))
        elif ds in OPEN_DRAIN:
            ins, o, k = OPEN_DRAIN[ds]; drv[R(o)].append((p, g, 'od'))
            for i in ins: load[R(i)].append((p, g, i))
        elif ds == '74*125':
            drv[R('O')].append((p, g, 'ts')); load[R('I')].append((p, g, 'I')); load[R('OE')].append((p, g, 'OE'))
        elif ds == '74*1G373':
            drv[R('Q')].append((p, g, 'pp')); load[R('D')].append((p, g, 'D')); load[R('C')].append((p, g, 'C'))
        elif ds == '74AC11238':
            for i in range(8): drv[R(f'Y{i}')].append((p, g, 'pp'))
            for i in ('A', 'B', 'C', 'G1', 'G2A', 'G2B'): load[R(i)].append((p, g, i))
        elif ds == 'MAX4613' and g != 'PWR':
            load[R('P$3')].append((p, g, 'gate')); sw[R('P$1')].append((p, g)); sw[R('P$2')].append((p, g))
        elif ds == 'SPDT' and g == 'G$1':
            load[R('A')].append((p, g, 'A'))
            for x in ('Q', 'NC', 'NO'): sw[R(x)].append((p, g))
        elif ds == 'R-EU_':
            sw[R('1')].append((p, g)); sw[R('2')].append((p, g))
    vcc = uf.find(('SUP', 'VCC')); gnd = uf.find(('SUP', 'GND'))
    # a gate whose output is also one of its inputs (same name both sides)
    selfloop = {}
    for r, d in drv.items():
        for (p, g, kind) in d:
            if any(lp == p and lg == g for (lp, lg, _) in load.get(r, ())): selfloop[r] = d
    nl.selfloop = selfloop
    shorts = {r: d for r, d in drv.items() if sum(1 for x in d if x[2] == 'pp') > 1 or
              (any(x[2] == 'pp' for x in d) and len(d) > 1) or r in (vcc, gnd) and d}
    undriven = {r: l for r, l in load.items() if r not in drv and r not in sw and r not in (vcc, gnd)}
    return drv, load, sw, shorts, undriven
