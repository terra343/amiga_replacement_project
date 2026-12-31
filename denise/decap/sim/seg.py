"""seg.py <shard dir> <row> [x0 x1]: netlist and denise.sv values side by side, as runs."""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import replay
d, r = sys.argv[1], int(sys.argv[2])
x0, x1 = (int(sys.argv[3]), int(sys.argv[4])) if len(sys.argv) > 4 else (0, 1432)
order, net, den, _, _ = replay.load(d)
n, e = net[r], den[r]
O = -int(2 * replay.DEN_OFF)
cur = None
for x in range(max(x0, O), x1):
    v = (n[x], e[x - O])
    if cur and cur[2] == v: cur[1] = x; continue
    if cur: print(f'{cur[0]:4d}-{cur[1]:4d} lp {cur[0]/4:6.2f}  net {cur[2][0][0]}/{cur[2][0][1]}  den {cur[2][1][0]}/{cur[2][1][1]}' + ('' if cur[2][0] == cur[2][1] else '   <<'))
    cur = [x, x, v]
print(f'{cur[0]:4d}-{cur[1]:4d} lp {cur[0]/4:6.2f}  net {cur[2][0][0]}/{cur[2][0][1]}  den {cur[2][1][0]}/{cur[2][1][1]}' + ('' if cur[2][0] == cur[2][1] else '   <<'))
