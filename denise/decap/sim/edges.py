"""edges.py <shard dirs>: per row, where the netlist and denise.sv start and end blank (first black
run of 200+ px between x 150 and 700), with the case's BPLCON0/3."""
import json, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import replay
for d in sys.argv[1:]:
    order, net, den, _, _ = replay.load(d)
    cases = {c['row']: c for c in json.load(open(f'{d}/cases.json'))}
    for r in order:
        n = [v[0] for v in net[r]]; e = [v[0] for v in den[r]][16:] + [None] * 16
        def edge(v):
            for x in range(150, 400):
                if all(c == '000' for c in v[x:x + 200]):
                    y = x
                    while y < len(v) and v[y] == '000': y += 1
                    return x, y, v[x - 1], v[y]
        c = cases[r]
        print(f"{os.path.basename(d)} row {r:2d} {c['mode']} b0={c['b0']} b3={c['b3']} net {edge(n)} den {edge(e)}")
