"""Print the driver cone of nets in a generated netlist (gates, latches,
switches, open-drain, extra items), to chase X sources in simulation.
usage: cone.py netlist.v NET [NET...] [-d depth]"""
import re, sys, collections

def parse(path):
    drv = collections.defaultdict(list)
    for l in open(path):
        code, _, loc = l.partition('//')
        loc = re.sub(r'.*@', '@', loc.strip())
        m = re.match(r'\s*(not|nor|nand|and|or|xor|xnor|buf) #1 (\w+)\((\w+), (.*)\);', code)
        if m: drv[m.group(3)].append((m.group(1), [x.strip() for x in m.group(4).split(',')], loc)); continue
        m = re.match(r'\s*latch_d \w+\(\.d\((\w+)\), \.c\((\w+)\), \.q\((\w+)\)\);', code)
        if m: drv[m.group(3)].append(('latch', [m.group(1), m.group(2)], loc)); continue
        m = re.match(r'\s*assign #1 (\w+) = (\w+) \? 1\'b0 : 1\'bz;', code)
        if m: drv[m.group(1)].append(('od_low_if', [m.group(2)], loc)); continue
        m = re.match(r'\s*bufif0 #1 \w+\((\w+), (\w+), (\w+)\);', code)
        if m: drv[m.group(1)].append(('bufif0', [m.group(2), m.group(3)], loc)); continue
        m = re.match(r'\s*(tranif[01]|rtran) \w+\((\w+), (\w+)(?:, (\w+))?\);', code)
        if m:
            a, b, g = m.group(2), m.group(3), m.group(4)
            drv[a].append((m.group(1), [b] + ([g] if g else []), loc))
            drv[b].append((m.group(1), [a] + ([g] if g else []), loc)); continue
        m = re.match(r'\s*pull(up|down)\((\w+)\);', code)
        if m: drv[m.group(2)].append(('pull' + m.group(1), [], loc)); continue
        m = re.match(r'\s*(mux[48]) \w+\((\w+), (.*)\);', code)
        if m: drv[m.group(2)].append((m.group(1), [x.strip() for x in m.group(3).split(',')], loc)); continue
        m = re.match(r'\s*(\w+)(?: #\(\d+\))? (\w+)\((\..*)\);', code)
        if m and m.group(1) not in ('latch_d', 'dec3to8', 'keeper'):
            for port, net in re.findall(r'\.(\w+)\((\w*)\)', m.group(3)):
                if net: drv[net].append((f'{m.group(1)}.{port}', [], loc))
        m = re.match(r'\s*dec3to8 \w+\((.*)\);', code)
        if m:
            pins = dict(re.findall(r'\.(\w+)\((\w+)\)', m.group(1)))
            ins = [pins[k] for k in ('a', 'b', 'c', 'g1', 'g2a_n', 'g2b_n')]
            for k, v in pins.items():
                if k.startswith('y'): drv[v].append((f'dec3to8.{k}', ins, loc))
    return drv

CLOCKS = {'vcc', 'gnd', 'C7M1', 'C7M2', 'CDAC1', 'CDAC2', 'CK1', 'CK2', 'C7M10', 'C7M20'}

def cone(drv, nets, depth):
    """nets in the driver cone (breadth first, clocks not expanded)"""
    out = []; seen = set(); front = list(nets)
    for d in range(depth + 1):
        nxt = []
        for n in front:
            if n in seen or n in CLOCKS: continue
            seen.add(n); out.append(n)
            for op, ins, loc in drv.get(n, []):
                nxt += [i for i in ins if i]
        front = nxt
    return out

def show(drv, n, depth, d=0, seen=None):
    seen = set() if seen is None else seen
    if n in seen or n in CLOCKS:
        return
    seen.add(n)
    if not drv.get(n):
        print('  ' * d + f'{n}: <no driver>'); return
    for op, ins, loc in drv[n]:
        print('  ' * d + f'{n} <- {op}({", ".join(ins)}) {loc}')
    if d < depth:
        for op, ins, loc in drv[n]:
            for i in ins: show(drv, i, depth, d + 1, seen)

if __name__ == '__main__':
    # cone.py netlist.v NET.. [-d depth] [-probe HIER TIME OUT.v]: with -probe,
    # write a module that prints the value of every net in the cone at TIME.
    args = sys.argv[1:]; depth = 4; probe = None
    if '-d' in args: i = args.index('-d'); depth = int(args[i + 1]); del args[i:i + 2]
    if '-probe' in args: i = args.index('-probe'); probe = args[i + 1:i + 4]; del args[i:i + 4]
    drv = parse(args[0])
    if probe:
        hier, t, out = probe
        with open(out, 'w') as f:
            f.write("`timescale 1ns/100ps\nmodule cone_probe; initial begin #%s;\n" % t)
            for n in cone(drv, args[1:], depth):
                src = '; '.join(f'{op}({",".join(ins)})' for op, ins, loc in drv.get(n, []))[:150]
                f.write(f'  $display("%v %b  {n:28s} <- {src}", {hier}.{n}, {hier}.{n});\n')
            f.write("end endmodule\n")
    else:
        for n in args[1:]: show(drv, n, depth)
