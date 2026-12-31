"""diag.py <shard dir> [row ...]: case parameters and differing runs (x, netlist, denise.sv) per row."""
import json, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import replay

d = sys.argv[1]
order, net, den, nrd, drd = replay.load(d)
cases = {c['row']: c for c in json.load(open(f'{d}/cases.json'))} if os.path.exists(f'{d}/cases.json') else {}
W = len(next(iter(den.values()))); sh = int(replay.DEN_OFF * (W // 716))
rows = [int(x) for x in sys.argv[2:]] or order
for r in rows:
    n, e = net[r], den[r]
    runs, cur = [], None
    for x in range(W):
        if not 0 <= x + sh < W: continue
        a, b = n[x], e[x + sh]
        bad = (a[0] is not None and a[0] != b[0]) or (a[1] is not None and a[1] != b[1])
        if bad:
            key = (a, b)
            if cur and cur[1] == x - 1 and cur[2] == key: cur[1] = x
            else:
                cur = [x, x, key]; runs.append(cur)
    if not runs: continue
    c = cases.get(r, {})
    print(f'== row {r}: ' + ' '.join(f'{k}={v}' for k, v in c.items() if k not in ('row', 'writes', 'pal', 'bpl')))
    if c.get('writes'): print('   writes ' + ' '.join(c['writes']))
    for x0, x1, (a, b) in runs[:40]:
        print(f'   x {x0:4d}-{x1:4d} (lp {x0 / 4:6.2f}) net {a[0]}/{a[1]}  den {b[0]}/{b[1]}')
    if len(runs) > 40: print(f'   ... {len(runs)} runs')
