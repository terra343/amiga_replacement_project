"""Emit a structural / switch-level Verilog netlist from a resolved sheet."""
import re, collections

def all_insts(nl):
    """real instances plus clones: (part, gate, original part)"""
    out = [(p, g, p) for (p, g) in sorted(nl.sh.insts)]
    out += sorted(getattr(nl, 'virtual', []))
    return out

GATES = {
    '74*04': ('not',  ['I'], 'O'),
    '74*00': ('nand', ['I0', 'I1'], 'O'),
    '74*02': ('nor',  ['I0', 'I1'], 'O'),
    '74*27': ('nor',  ['I0', 'I1', 'I2'], 'O'),
    '4002':  ('nor',  ['I0', 'I1', 'I2', 'I3'], 'O'),
    '4078':  ('nor',  ['I0', 'I1', 'I2', 'I3', 'I4', 'I5', 'I6', 'I7'], 'J'),
    '74*08': ('and',  ['I0', 'I1'], 'O'),
    '74*11': ('and',  ['I0', 'I1', 'I2'], 'O'),
    '74*21': ('and',  ['I0', 'I1', 'I2', 'I3'], 'O'),
    '74*32': ('or',   ['I0', 'I1'], 'O'),
    '4075':  ('or',   ['I0', 'I1', 'I2'], 'O'),
    '4072':  ('or',   ['I0', 'I1', 'I2', 'I3'], 'O'),
    '74*86': ('xor',  ['I0', 'I1'], 'O'),
    '4077':  ('xnor', ['I0', 'I1'], 'O'),
}
OPEN_DRAIN = {'74*05': (['I'], 'O', 'inv'), '74*07': (['I'], 'O', 'buf'), '74*01': (['I0', 'I1'], 'O', 'nand')}
CLOCKS = {'C7M1', 'C7M2', 'CK1', 'CK2', 'CDAC1', 'CDAC2', 'CAS1', 'CAS2', 'C7M10', 'C7M20'}
OUTPUT_PINS = {'O', 'J', 'Q'} | {f'Y{i}' for i in range(8)}

def sanitize(s):
    s = s.strip().replace('#', '_n').replace('+', '_p').replace('-', '_m')
    s = re.sub(r'[^A-Za-z0-9_]', '_', s)
    if not re.match(r'[A-Za-z_]', s): s = 'n_' + s
    return s

class Emitter:
    def __init__(self, nl, ports=(), extra_items=None, forced=None):
        self.forced = forced or {}
        self.nl = nl; self.sch = nl.sch; self.uf = nl.uf
        self.gr = nl.groups()
        self.ports = set(ports)
        self.extra = extra_items or []
        self.extra_drv = set()   # net names driven by behavioural extra items (muxes)
        self.big_nodes = set()   # nets that get keeper_big (large capacitance)
        self.spdt_swap = set()   # SPDT parts whose NC/NO are drawn the wrong way round
        self.latch_clk = {}      # original part -> clock net replacing the drawn latch clock
        self.pin_rename = {}     # (part, drawn net) -> net that pin really connects to
        self.extra_wires = set() # nets that exist only in extra items (patches)
        self.name = {}; self.alias = {}
        self._name_groups()

    def labels_of(self, root):
        labs = set()
        for m in self.gr[root]:
            if m[0] == 'S': labs |= self.nl.seglabels.get(m, set())
            if m[0] == 'L': labs.add(m[1])
        return labs

    def _name_groups(self):
        used = collections.Counter()
        vcc = self.uf.find(('SUP', 'VCC')); gnd = self.uf.find(('SUP', 'GND'))
        self.conflicts = []
        for n in self.forced.values(): used[n] += 1
        for root, mem in self.gr.items():
            if root in self.forced:
                self.name[root] = self.forced[root]; continue
            if root == vcc: nm = 'vcc'
            elif root == gnd: nm = 'gnd'
            else:
                labs = sorted(self.labels_of(root))
                if labs:
                    pick = sorted(labs, key=lambda l: (len(l), l))[0]
                    nm = sanitize(pick)
                    if len(labs) > 1:
                        self.alias[root] = labs
                        self.conflicts.append(labs)
                else:
                    pins = sorted(m[1:] for m in mem if m[0] == 'P')
                    if pins:
                        p, g, pn = pins[0]
                        nm = sanitize(f'n_{p}_{g}_{pn}')
                    else:
                        nm = 'w_' + str(min(m[1] for m in mem if m[0] == 'S'))
            used[nm] += 1
            if used[nm] > 1: nm = f'{nm}__{used[nm]-1}'
            self.name[root] = nm

    def net(self, key):
        return self.name[self.uf.find(key)]

    def pin(self, p, g, pn):
        n = self.net(('P', p, g, pn))
        return self.pin_rename.get((p, n), n)

    def loc(self, p, g, op):
        if p in getattr(self.nl, 'vloc', {}): return self.nl.vloc[p]
        i = self.nl.sh.insts[(op, g)]; return float(i.get('x')), float(i.get('y'))

    def emit(self, modname, out, select=None, exclude=None, label_ports=False):
        """select(p, g, op, (x, y)) -> bool emits only those instances; nets
        shared with unselected instances (or chip pads) become ports, and with
        label_ports every labelled net used inside too.  exclude(...) drops
        instances replaced by something else (see extra items)."""
        sch = self.sch
        lines = []; decl = set(); drivers = collections.Counter(); sw_nodes = set()
        body = []
        insts = all_insts(self.nl)
        if exclude:
            insts = [i for i in insts if not exclude(i[0], i[1], i[2], self.loc(*i))]
        if select:
            used_in = collections.defaultdict(set)
            for (p, g, op) in insts:
                sel = select(p, g, op, self.loc(p, g, op))
                for (pp, gg, pn) in self.nl.sh.pins:
                    if pp == op and gg == g: used_in[self.pin(p, g, pn)].add(sel)
            insts = [i for i in insts if select(i[0], i[1], i[2], self.loc(*i))]
            boundary = {n for n, s in used_in.items() if True in s and (False in s or n in self.ports)}
            inner = {n for n, s in used_in.items() if True in s}
            if label_ports:
                labelled = {self.name[r] for r in self.gr if self.labels_of(r)}
                boundary |= inner & labelled
            # clocks substituted by fixups are inputs of the block
            subst = {c for (p, g, op) in insts for c in [self.latch_clk.get(op)] if c}
            boundary |= subst; inner |= subst
        # clockogator gates: nets used only as MAX4613 gates of switches that pass a clock
        pinuse = collections.defaultdict(list)
        for (p, g, op) in insts:
            ds_ = sch.parts[op].get('deviceset')
            for (pp, gg, pn) in self.nl.sh.pins:
                if pp == op and gg == g: pinuse[self.pin(p, g, pn)].append((ds_, pn, p, g))
        def boot_clock(n):
            uses = [u for u in pinuse.get(n, []) if u[0] != 'R-EU_']
            if not uses or any(u[0] != 'MAX4613' or u[1] != 'P$3' for u in uses): return None
            for ds_, pn, p, g in uses:
                for other in ('P$1', 'P$2'):
                    c = self.pin(p, g, other)
                    if c in CLOCKS: return c
            return None
        for (p, g, op) in insts:
            inst = self.nl.sh.insts[(op, g)]
            part = sch.parts[op]; ds = part.get('deviceset')
            loc = f"// {p}.{g} @({inst.get('x')},{inst.get('y')})"
            P = lambda pn: self.pin(p, g, pn)
            if ds in GATES:
                op, ins, o = GATES[ds]
                body.append(f"  {op} #1 {sanitize(p+'_'+g)}({P(o)}, {', '.join(P(i) for i in ins)}); {loc}")
                drivers[P(o)] += 1
            elif ds in OPEN_DRAIN:
                ins, o, kind = OPEN_DRAIN[ds]
                if kind == 'inv': cond = P(ins[0])
                elif kind == 'buf': cond = f"~{P(ins[0])}"
                else: cond = f"({P(ins[0])} & {P(ins[1])})"
                body.append(f"  assign #1 {P(o)} = {cond} ? 1'b0 : 1'bz; {loc} {ds} open-drain")
                drivers[P(o)] += 1
            elif ds == '74*125':
                body.append(f"  bufif0 #1 {sanitize(p+'_'+g)}({P('O')}, {P('I')}, {P('OE')}); {loc} 74125 (OE#)")
                drivers[P('O')] += 1
            elif ds == '74*1G373':
                q = P('Q')
                if op in self.latch_clk:
                    body.append(f"  latch_d {sanitize(p+'_'+g)}(.d({P('D')}), .c({self.latch_clk[op]}), .q({q})); {loc} (clock {P('C')} as drawn, see fixups)")
                else:
                    rn = ' (pin relabelled, see fixups)' if any(k[0] == p for k in self.pin_rename) else ''
                    body.append(f"  latch_d {sanitize(p+'_'+g)}(.d({P('D')}), .c({P('C')}), .q({q})); {loc}{rn}")
                drivers[q] += 1
            elif ds == '74AC11238':
                ys = ', '.join(f".y{i}({P('Y'+str(i))})" for i in range(8))
                body.append(f"  dec3to8 {sanitize(p+'_'+g)}(.a({P('A')}), .b({P('B')}), .c({P('C')}), .g1({P('G1')}), .g2a_n({P('G2A')}), .g2b_n({P('G2B')}), {ys}); {loc}")
                for i in range(8): drivers[P('Y'+str(i))] += 1
            elif ds == 'MAX4613':
                if g == 'PWR': continue
                rn = ' (gate relabelled, see fixups)' if any(k[0] == p for k in self.pin_rename) else ''
                body.append(f"  tranif1 {sanitize(p+'_'+g)}({P('P$1')}, {P('P$2')}, {P('P$3')}); {loc}{rn}")
                sw_nodes.add(P('P$1')); sw_nodes.add(P('P$2'))
            elif ds == 'SPDT':
                if g != 'G$1': continue
                nc, no = ('NO', 'NC') if op in self.spdt_swap else ('NC', 'NO')
                tag = ' SPDT (NC/NO swapped, see fixups)' if op in self.spdt_swap else ' SPDT'
                body.append(f"  tranif0 {sanitize(p+'_nc')}({P('Q')}, {P(nc)}, {P('A')}); {loc}{tag}")
                body.append(f"  tranif1 {sanitize(p+'_no')}({P('Q')}, {P(no)}, {P('A')});")
                for x in ('Q', 'NC', 'NO'): sw_nodes.add(P(x))
            elif ds == 'R-EU_':
                a, b = P('1'), P('2')
                if 'vcc' in (a, b): body.append(f"  pullup({b if a == 'vcc' else a}); {loc} R")
                elif 'gnd' in (a, b): body.append(f"  pulldown({b if a == 'gnd' else a}); {loc} R")
                elif boot_clock(b) or boot_clock(a):
                    if not boot_clock(b): a, b = b, a
                    rn = ' (decoder input relabelled, see fixups)' if any(k[0] == p for k in self.pin_rename) else ''
                    body.append(f"  bootstrap {sanitize(p)}(.d({a}), .clk({boot_clock(b)}), .q({b})); {loc} R (clockogator gate){rn}")
                    drivers[b] += 1
                else:
                    body.append(f"  rtran {sanitize(p)}({a}, {b}); {loc} R")
                    sw_nodes.add(a); sw_nodes.add(b)
            elif ds in ('VCC', 'GND'):
                continue
            elif ds in ('1N4148', 'C-EU'):
                pins = ', '.join(f"{pn}={P(pn)}" for (pp, gg, pn) in self.nl.sh.pins if pp == p and gg == g)
                body.append(f"  // {ds} {p} not modelled: {pins} {loc}")
            else:
                body.append(f"  // UNHANDLED {ds} {p}.{g} {loc}")
        for item in self.extra:
            m = re.search(r'@\((-?[\d.]+),(-?[\d.]+)\)', item)
            if select and (not m or not select(None, None, None, (float(m.group(1)), float(m.group(2))))): continue
            body.append(item)
            if select:
                for n in re.findall(r'[(,]\s*(\w+)', item.split('//')[0]): inner.add(n)
        # keepers on switch-only nodes
        keep = sorted(n for n in sw_nodes if not drivers[n] and n not in ('vcc', 'gnd') and n not in self.extra_drv)

        allnets = sorted(set(self.name.values()) - {'vcc', 'gnd'} | self.extra_wires)
        ports = sorted(p for p in self.ports if p in set(allnets))
        if select:
            allnets = sorted(inner - {'vcc', 'gnd'}); ports = sorted(boundary - {'vcc', 'gnd'})
            keep = [n for n in keep if n in inner]
        out.write(f"// Generated from 8373r4_0_cheatsheet_first_pass.sch sheet 1 by decap/tools.  Do not edit.\n")
        for n in keep: body.append(f"  {'keeper_big' if n in self.big_nodes else 'keeper'} k_{n}({n});")
        out.write(f"`timescale 1ns/100ps\n`default_nettype none\nmodule {modname}(\n")
        out.write(',\n'.join(f"  inout wire {p}" for p in ports) + "\n);\n")
        out.write("  supply1 vcc;\n  supply0 gnd;\n")
        for n in allnets:
            if n not in ports: out.write(f"  wire {n};\n")
        for root, labs in sorted(self.alias.items(), key=lambda kv: self.name[kv[0]]):
            if self.name[root] not in allnets and self.name[root] not in ports: continue
            out.write(f"  // alias {self.name[root]}: {' '.join(labs)}\n")
        out.write('\n'.join(body) + "\nendmodule\n")
        return dict(nets=len(allnets), keepers=len(keep), ports=ports)
