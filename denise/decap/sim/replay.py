#!/usr/bin/env python3
"""Lockstep replay: feed one register schedule to the 8373 netlist and to src/denise.sv, compare pixels.

  replay.py trace <trace.tsv> <rows> <outdir> [--setup FILE]
      Rows (comma list) from a prepare_vamiga_trace.rb TSV. Each row is replayed with the row before
      it as warm-up. Writes from the skipped rows that are not per-line (DMA data, strobes) are
      replayed, compressed, in order before it. --setup adds "reg value" lines (hex) first, e.g.
      writes that a trace is missing.
  replay.py scroll <outdir>
      Synthetic horizontal scrolling (what graphics.library does for a scrolled screen): fetch one
      unit early, BPLCON1 = k for both playfields, lores 5 planes and hires 4 planes, distinct words.
  replay.py ecs <outdir>
      Synthetic SHRES (S/M colour lookup, scroll, sprites 0/1/4, mixed sprite pixel pairs), blank,
      display enable and BRDRBLNK lines (COLOR00 is not black, so blank and border show).
  replay.py run <outdir> [--no-netlist]
      Runs both models (netlist about 17 s per line in Icarus; reuses net.log with --no-netlist)
      and compares. ZD pixels right at a BPLCON0/BPLCON3 write are counted, not failed (write_edges).
  replay.py compare <outdir>
  replay.py regress [dir]
      denise.sv only (seconds): every stored schedule in sim/regress/ against its stored netlist
      log. After a change to the netlist (gen/) the logs must be made again with run or fuzz.

  replay.py pins [dir] [--pll 0,4400,..] [--start 0,1,..] [--only NAME,NAME] [--jit PS]
      The whole FPGA top (src/top.sv) at its pins, driven with the Agnus/Denise data sheet
      timing (sim/pins_tb.sv), against the same stored netlist logs. --pll is where the PLL puts its 56 MHz
      edge (ps, 0..17624), --start which of the 16 edges in a CCK it starts on.

Every write lands in the same CCK slot for both models. Rows are compared at 1432 SHRES pixels
(28 MHz) from the row's STRHOR. The two models' capture origins differ by a constant (DEN_OFF, -12
SHRES pixels); the comparison searches the best shift per row and a row only passes
at that shift, so a pipeline that is off in one mode shows up as a wrong shift.
Colours the schedule never writes are zeroed first (they are X in the netlist).
"""
import bisect, os, re, subprocess, sys, time

HERE = os.path.dirname(os.path.abspath(__file__))
DECAP = os.path.dirname(HERE)
DENISE = os.path.dirname(DECAP)
GEN = ['lib/primitives.v', 'lib/colour_ram.v', 'gen/denise8373_sheet1.v', 'gen/blk_9h_gun.v',
       'gen/blk_sprite.v', 'gen/blk_joy.v', 'gen/blk_clx.v']
W, HPX = 716, 70.5
# denise.sv differs from the netlist on purpose here (see src/bitplanes.sv); NETLIST=0 builds it as shipped
NETLIST = [] if os.environ.get('NETLIST') == '0' else ['-DNETLIST_LOAD_RACE']
# capture origin of denise.sv against the netlist, in hires pixels (k SHRES pixels each): constant,
# its latency
DEN_OFF = -6.0


READS = (0x00a, 0x00c, 0x00e, 0x07c)      # JOY0DAT, JOY1DAT, CLXDAT, DENISEID


class Sched:
    """One {reg, data} per CCK slot; reads are slots addressed to READS. pins: input pin state per
    slot (bits 7:0 mouse quadrature phases, see tb_replay.v; bit 8 external blank)."""
    def __init__(self):
        self.s, self.m, self.p = [], [], []
        self.pin = 0

    def put(self, reg, d, mark=0):
        self.s.append((reg & 0x1ff, d & 0xffff)); self.m.append(mark); self.p.append(self.pin)

    def idle(self, n=1):
        for _ in range(n): self.put(0x1fe, 0)

    def write(self, out):
        os.makedirs(out, exist_ok=True)
        open(f'{out}/sched.hex', 'w').write(''.join(f'{a:03x}{d:04x}\n' for a, d in self.s))
        open(f'{out}/marks.hex', 'w').write(''.join(f'{m:03x}\n' for m in self.m))
        open(f'{out}/mouse.hex', 'w').write(''.join(f'{p:03x}\n' for p in self.p))
        rows, pin = 0, 0
        with open(f'{out}/denise.tsv', 'w') as f:
            for n, ((a, d), m, p) in enumerate(zip(self.s, self.m, self.p)):
                T = 16 * (n + 2)
                if p != pin: f.write(f'{T - 17} M 00 {p:04X} -1\n'); pin = p
                if a in READS:
                    f.write(f'{T - 17} R {a >> 1:02X} 0000 -1\n')
                elif a != 0x1fe:
                    f.write(f'{T - 17} A {a >> 1:02X} {d:04X} -1\n{T - 2} D {a >> 1:02X} {d:04X} -1\n')
                if m: f.write(f'{T} L 00 0000 {m - 1}\n'); rows += 1
        open(f'{out}/info.txt', 'w').write(f'{len(self.s)} {rows}\n')
        print(f'{out}: {len(self.s)} slots, {rows} rows')


def per_line(reg):
    """Writes that only matter in their own line: strobes, BPLxDAT, SPRxDATA/DATB."""
    return reg in (0x038, 0x03a, 0x03c, 0x03e) or 0x110 <= reg <= 0x11e or (0x140 <= reg < 0x180 and reg & 4)


def build_trace(tsv, keep, out, setup=None):
    rows = [l.split() for l in open(tsv)]
    L = sorted((int(t) // 16, int(r)) for t, o, a, d, r in rows if o == 'L')
    lrow = {r: s for s, r in L}
    # Strobes in these traces are synthetic (prepare_vamiga_trace.rb); older ones used STREQU
    # ($038), which marks a vertical-blank line. Display lines get STRHOR ($03C).
    ev = sorted(((int(t) + 17) // 16, 0x03c if int(a, 16) == 0x1c else int(a, 16) << 1, int(d, 16))
                for t, o, a, d, r in rows if o == 'A')
    sc = Sched(); sc.idle(8)
    for k in range(32): sc.put(0x180 + 2 * k, 0); sc.idle()
    for line in open(setup) if setup else []:
        line = line.split('#')[0].split()
        if line: sc.put(int(line[0], 16), int(line[1], 16)); sc.idle()
    done = -10 ** 9
    for r in keep:
        s0, s1 = lrow[r - 1], lrow.get(r + 1, lrow[r] + 227)
        for s, a, d in ev:
            if done <= s < s0 and not per_line(a): sc.put(a, d); sc.idle()
        sc.idle(16)
        byslot = {}
        for s, a, d in ev:
            if s0 <= s < s1: byslot.setdefault(s, []).append((a, d))
        for s in range(s0, s1):
            w = byslot.get(s, [(0x1fe, 0)])
            assert len(w) == 1, f'two writes in slot {s}: {w}'
            sc.put(*w[0], mark=(r + 1) if s == lrow[r] else r if s == lrow[r - 1] else 0)
        done = s1
    sc.put(0x03c, 0); sc.idle(31)      # end on a fresh line
    sc.write(out)


SCROLL_CASES = [(m, k) for m in ('lo', 'hi') for k in (0, 3, 7, 8, 13)]
SCROLL_PAL = [0] + [((i * 0x2d7) ^ (i << 7)) & 0xfff for i in range(1, 32)]


def build_scroll(out):
    sc = Sched(); sc.idle(8)
    for i, v in enumerate(SCROLL_PAL): sc.put(0x180 + 2 * i, v); sc.idle()
    for reg, v in [(0x08e, 0x2c81), (0x090, 0x2cc1), (0x104, 0x0024), (0x106, 0x0000)]: sc.put(reg, v); sc.idle()
    word = lambda p, w, k: (0x1234 * (p + 1) + 0x0f0f * w + 0x3c5a * k) & 0xffff
    for row, (mode, k) in enumerate(SCROLL_CASES):
        for rep in range(2):                 # warm-up line, measured line
            line = [(0x1fe, 0)] * 227
            line[0] = (0x03c, 0)
            line[4] = (0x100, 0x5201 if mode == 'lo' else 0xc201); line[6] = (0x102, k | k << 4)
            first, units, order = (0x30, 21, [None, 4, 6, 2, None, 3, 5, 1]) if mode == 'lo' else (0x38, 42, [4, 2, 3, 1])
            for u in range(units):
                for j, p in enumerate(order):
                    if p: line[first + u * len(order) + j] = (0x110 + 2 * (p - 1), word(p, u, k))
            for s, (reg, d) in enumerate(line): sc.put(reg, d, row + 1 if s == 0 and rep == 1 else 0)
    sc.put(0x03c, 0); sc.idle(31)
    sc.write(out)


ECS_CASES = [
    # name, BPLCON0, BPLCON1, BPLCON3, planes, first BPL1DAT group slot, sprites [(n, hstart, data, datb)]
    ('sh2 k0',          0x2241, 0x00, 0x00, 2, 0x38, []),
    ('sh2 k1',          0x2241, 0x11, 0x00, 2, 0x38, []),
    ('sh2 k3',          0x2241, 0x33, 0x00, 2, 0x38, []),
    ('sh2 k5 (=1)',     0x2241, 0x55, 0x00, 2, 0x38, []),
    ('sh2 sprites',     0x2241, 0x00, 0x00, 2, 0x38, [(0, 0xa0, 0xf0f0, 0xcccc), (1, 0xb1, 0xc3a5, 0x0ff0), (4, 0xc0, 0xffff, 0xffff)]),
    ('sh1 brdrblnk',    0x1241, 0x00, 0x20, 1, 0x38, []),
    ('lo1 sprite',      0x1200, 0x00, 0x00, 1, 0x38, [(0, 0x90, 0xffff, 0x0000)]),
    ('lo1 late',        0x1200, 0x00, 0x00, 1, 0x58, [(0, 0x90, 0xffff, 0x0000)]),
    ('lo1 brdrblnk late', 0x1201, 0x00, 0x20, 1, 0x58, [(0, 0x90, 0xffff, 0x0000)]),
    ('lo1 brdrblnk noecs', 0x1200, 0x00, 0x20, 1, 0x58, [(0, 0x90, 0xffff, 0x0000)]),
    # pairs (a,b) = (1,0) (0,1) (2,0) (0,2) (3,0) (0,3) (0,0) (1,2): a 0 half shows COLOR00's half
    ('sh2 sprite pairs', 0x2241, 0x00, 0x00, 2, 0x38, [(0, 0xa0, 0x9092, 0x0991)]),
    ('hi2 sprite',      0xa201, 0x00, 0x00, 2, 0x38, [(0, 0x80, 0xc003, 0x0000)]),
]


def build_ecs(out):
    """SHRES colour lookup (S/M ports), SHRES sprites, BRDRBLNK (border = not (window and BPL1DAT seen))."""
    sc = Sched(); sc.idle(8)
    for i, v in enumerate([0x5a3] + SCROLL_PAL[1:]): sc.put(0x180 + 2 * i, v); sc.idle()  # COLOR00 not black
    for reg, v in [(0x08e, 0x2c81), (0x090, 0x2cc1), (0x104, 0x0024)]: sc.put(reg, v); sc.idle()
    word = lambda p, w: (0x1234 * (p + 1) + 0x0f0f * w + 0x5a3c * (w & 1)) & 0xffff
    for row, (name, b0, b1, b3, planes, first, sprites) in enumerate(ECS_CASES):
        shres, lores = b0 >> 6 & 1, not (b0 >> 15 & 1) and not (b0 >> 6 & 1)
        for rep in range(2):
            line = [(0x1fe, 0)] * 227
            line[0] = (0x03c, 0)
            line[2] = (0x100, b0); line[3] = (0x102, b1); line[4] = (0x106, b3)
            s = 6
            for n, h, a, b in sprites:
                for reg, v in ((0x140 + 8 * n, 0x2c00 | (h >> 1)), (0x142 + 8 * n, 0x2d00 | (h & 1)),
                               (0x146 + 8 * n, b), (0x144 + 8 * n, a)):
                    line[s] = (reg, v); s += 1
            order = ([2, 1] if planes == 2 else [None, 1]) if shres else [None, None, None, None, None, None, None, 1]
            last = 0xd8 if shres else 0xd0
            for u in range((last - first) // len(order)):
                for j, p in enumerate(order):
                    if p: line[first + u * len(order) + j] = (0x110 + 2 * (p - 1), word(p, u))
            for s, (reg, d) in enumerate(line): sc.put(reg, d, row + 1 if s == 0 and rep == 1 else 0)
    sc.put(0x03c, 0); sc.idle(31)
    sc.write(out)


def build(top):
    """Compile both models once into <top>/_build (netlist vvp, Verilator binary)."""
    b = os.path.abspath(f'{top}/_build'); os.makedirs(b, exist_ok=True)
    subprocess.run(['iverilog', '-g2005', '-I.', '-s', 'tb_replay', '-o', f'{b}/replay.vvp'] + GEN + ['sim/tb_replay.v'],
                   cwd=DECAP, check=True)
    subprocess.run(['verilator', '--binary', '--timing', '-Wno-fatal', *NETLIST, '--top-module', 'replay_tb', '--Mdir', f'{b}/vobj',
                    '-f', 'src/denise.f', 'sim/replay_tb.sv'], cwd=DENISE, check=True,
                   stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    return b


def sim_cmds(out, b, netlist=True):
    out = os.path.abspath(out)
    nslots, nrows = map(int, open(f'{out}/info.txt').read().split())
    cmds = []
    if netlist:
        cmds.append((['vvp', '-n', f'{b}/replay.vvp', f'+sched={out}/sched.hex', f'+marks={out}/marks.hex',
                      f'+mouse={out}/mouse.hex', f'+nslots={nslots}'], DECAP, f'{out}/net.log'))
    cmds.append(([f'{b}/vobj/Vreplay_tb', f'+trace={out}/denise.tsv', f'+height={nrows}', f'+out={out}/denise.ppm',
                  f'+zdout={out}/denise.zd', f'+bstout={out}/denise.bst', '+x2'], DENISE, f'{out}/den.log'))
    return cmds


def run_all(cmds, jobs):
    """Run (argv, cwd, log) commands, at most jobs at once."""
    live = []
    for argv, cwd, log in cmds:
        while len(live) >= jobs:
            live = [p for p in live if p.poll() is None]
            if len(live) >= jobs: time.sleep(0.2)
        live.append(subprocess.Popen(argv, cwd=cwd, stdout=open(log, 'w'), stderr=subprocess.STDOUT))
    for q in live: q.wait()


def run(out, netlist=True, jobs=1):
    b = build(out)
    run_all(sim_cmds(out, b, netlist), jobs)
    return compare(out)


def norm(v):
    return None if v is None or re.search(r'[^0-9a-f]', v) else v


def load(out):
    ev, marks, nrd, bev = [], [], [], []
    for line in open(f'{out}/net.log'):
        m = re.match(r'\s*(\d+)\s+slot\s+\d+\s+BST (\S)', line)
        if m: bev.append((int(m.group(1)) / 1000.0, m.group(2))); continue
        m = re.match(r'\s*(\d+)\s+slot\s+\d+\s+rgb (\S+) (\S) x(\d+)', line)
        if m: ev.append((int(m.group(1)) / 1000.0, norm(m.group(2)), norm(m.group(3)))); continue
        m = re.match(r'\s*(\d+)\s+slot\s+\d+\s+mark row (\d+)', line)
        if m: marks.append((int(m.group(1)) / 1000.0, int(m.group(2)))); continue
        # second value: 125 ns after the slot, just before CCK rises.  The chip drives D only while CCK is
        # low, so the first one (end of the slot) is always z.
        m = re.match(r'\s*(\d+)\s+slot\s+(\d+)\s+RD (\S+) (\S+) (\S+)', line)
        if m: nrd.append((int(m.group(3), 16), m.group(5).lower()))
    st = [t for t, c, z in ev]
    at = lambda t: ev[bisect.bisect_right(st, t) - 1][1:] if ev and t < st[-1] else (None, None)
    raw = open(f'{out}/denise.ppm', 'rb').read(); pix = raw[raw.index(b'255\n') + 4:]
    w = int(raw.split()[1]); px = HPX * W / w          # 716 hires or 1432 SHRES pixels per row
    zrows = open(f'{out}/denise.zd').read().split() if os.path.exists(f'{out}/denise.zd') else None
    brows = open(f'{out}/denise.bst').read().split() if os.path.exists(f'{out}/denise.bst') else None
    bt = [t for t, v in bev]
    bat = lambda t: None if not bev else ('1' if t < bt[0] else bev[bisect.bisect_right(bt, t) - 1][1])
    net, den = {}, {}
    nbst, dbst = {}, {}
    for i, (tL, r) in enumerate(marks):
        net[r] = [at(tL + x * px + px / 2) for x in range(w)]
        # After an X on ZD# the pad shows a leftover level for one C7M half (seen while a latch has not been
        # written since power-up).  Not a value to compare.
        z = [p[1] for p in net[r]]
        for x in range(1, w):
            if z[x] is not None and (z[x - 1] is None or x > 1 and z[x - 2] is None): net[r][x] = (net[r][x][0], None)
        if bev and brows:     # burst active: netlist BST# = 0, denise.sv burst = 1
            nb = [bat(tL + x * px + px / 2) for x in range(w)]
            nbst[r] = [None if v not in '01' else v == '0' for v in nb]
            dbst[r] = [c == '1' for c in brows[i]]
        row = pix[i * w * 3:(i + 1) * w * 3]
        den[r] = [('%x%x%x' % (row[3 * x] >> 4, row[3 * x + 1] >> 4, row[3 * x + 2] >> 4),
                   zrows[i][x] if zrows else None) for x in range(w)]
    drd = []
    for line in open(f'{out}/den.log') if os.path.exists(f'{out}/den.log') else []:
        m = re.match(r'RD (\S+) (\S+)', line)
        if m: drd.append((int(m.group(1), 16), m.group(2).lower()))
    load.bst = (nbst, dbst)
    return [r for t, r in marks], net, den, nrd, drd


def write_edges(out):
    """{row: SHRES pixels around a BPLCON0/BPLCON3 write}.  ZD# follows these registers through open switches,
    in the C7M half in which the write lands.  The netlist has the data on the bus early in the slot, a real Agnus
    only 50 ns before CCK rises and denise.sv takes it there, so ZD# may be up to 2 pixels late."""
    s = [int(l[:3], 16) for l in open(f'{out}/sched.hex')]
    m = [int(l, 16) for l in open(f'{out}/marks.hex')]
    res = {}
    for i0, r in ((i, v - 1) for i, v in enumerate(m) if v):
        res[r] = {8 * (i - i0) + 12 + k for i in range(max(0, i0 - 2), min(len(s), i0 + 180)) if s[i] in (0x100, 0x106)
                  for k in range(-2, 4)}
    return res


def compare(out, quiet=False):
    """A row passes at shift -8k (k SHRES px per hires px) with no RGB or ZD difference wherever the
    netlist is known. Reads (JOYxDAT, CLXDAT, DENISEID) must agree in order."""
    order, net, den, nrd, drd = load(out)
    edges = write_edges(out)
    # a line with STRLONG and no STRHOR before it: Agnus never sends that (STRLONG only follows
    # STRHOR on a long line), so such rows (older fuzz sets) are not compared
    if os.path.exists(f'{out}/cases.json'):
        import json
        bare = {c['row'] for c in json.load(open(f'{out}/cases.json')) if any(w.startswith('00:03e') for w in c.get('writes', []))}
        order = [r for r in order if r not in bare]
    bad = 0
    W = len(next(iter(den.values()))); k = W // 716
    res = {}
    for r in order:
        n, d = net[r], den[r]
        best = None
        for sh in range(-24 * k, 24 * k + 1):
            xs = [x for x in range(W) if n[x][0] is not None and 0 <= x + sh < W]
            agree = sum(1 for x in xs if d[x + sh][0] == n[x][0])
            if best is None or agree > best[1] or (agree == best[1] and sh == int(DEN_OFF * k)): best = (sh, agree, len(xs))
        sh, agree, tot = best
        s0 = int(DEN_OFF * k)
        xs = [x for x in range(W) if 0 <= x + s0 < W]
        miss = [x for x in xs if n[x][0] is not None and d[x + s0][0] != n[x][0]]
        zmiss = [x for x in xs if n[x][1] is not None and d[x + s0][1] is not None and d[x + s0][1] != n[x][1]]
        edge = [x for x in zmiss if x in edges[r]]
        compare.edge += len(edge)
        zmiss = [x for x in zmiss if x not in edges[r]]
        nb, db = load.bst[0].get(r), load.bst[1].get(r)
        bmiss = [x for x in xs if nb and nb[x] is not None and nb[x] != db[x + s0]] if nb else []
        ok = not miss and not zmiss and not bmiss
        res[r] = (ok, miss, zmiss, bmiss)
        bad += not ok
        if not ok or not quiet:
            print(f'row {r:3d}: best shift {sh:+d} {agree}/{tot}; at {s0}: rgb {len(miss)} differ'
                  + (f' from x={miss[:8]}' if miss else '') + f', zd {len(zmiss)} differ' + (f' from x={zmiss[:8]}' if zmiss else '')
                  + (f', burst {len(bmiss)} differ from x={bmiss[:4]}' if bmiss else ''))
    rbad = [(i, a, b) for i, (a, b) in enumerate(zip(nrd, drd))
            if a[0] != b[0] or any(x != y and x not in 'xz' for x, y in zip(a[1], b[1]))]   # netlist X: power-up
    if len(nrd) != len(drd): print(f'reads: netlist {len(nrd)}, denise.sv {len(drd)}')
    for i, a, b in rbad[:20]: print(f'read {i}: netlist {a[0]:03x}={a[1]}  denise.sv {b[0]:03x}={b[1]}')
    print(f'{out}: ' + ('all rows agree' if not bad else f'{bad}/{len(order)} rows differ')
          + f'; reads {len(nrd) - len(rbad)}/{len(nrd)} agree')
    return bad + len(rbad) + (len(nrd) != len(drd)), res


compare.edge = 0      # ZD pixels let through as write edges


def compare_quiet(job):
    """(directory, capture offset) -> (rows, failures, ZD pixels let through, report); for a process pool"""
    import contextlib, io
    global DEN_OFF
    d, DEN_OFF = job
    compare.edge = 0
    with contextlib.redirect_stdout(io.StringIO()) as f: n, res = compare(d, quiet=True)
    return len(res), n, compare.edge, f.getvalue() if n else ''


def compare_all(dirs, jobs):
    from concurrent.futures import ProcessPoolExecutor
    with ProcessPoolExecutor(jobs) as pool: return list(pool.map(compare_quiet, [(d, DEN_OFF) for d in dirs]))


def regress(top, jobs=os.cpu_count()):
    top = os.path.abspath(top)
    dirs = sorted(d for d in (f'{top}/{n}' for n in os.listdir(top)) if os.path.exists(f'{d}/net.log'))
    b = build(top)
    run_all([c for d in dirs for c in sim_cmds(d, b, False)], jobs)
    rows = bad = edge = 0
    for r, n, e, text in compare_all(dirs, jobs):
        rows += r; bad += n; edge += e
        print(text, end='')
    print(f'{rows} rows in {len(dirs)} schedules: ' + ('ALL AGREE' if not bad else f'{bad} failures')
          + f' ({edge} ZD pixels at BPLCON0/3 writes let through)')
    return bad


def pins(top, plls=(8800,), starts=(0,), only=None, jit=0, jobs=os.cpu_count()):
    global DEN_OFF
    import shutil
    top = os.path.abspath(top)
    dirs = [d for d in sorted(os.listdir(top)) if os.path.exists(f'{top}/{d}/net.log') and (not only or d in only)]
    b = f'{top}/_build'; os.makedirs(b, exist_ok=True)
    subprocess.run(['verilator', '--binary', '--timing', '-Wno-fatal', *NETLIST, '--top-module', 'pins_tb', '--Mdir', f'{b}/pobj',
                    '-f', 'src/denise.f', 'src/cck_sync.sv', 'src/pll.sv', 'src/top.sv', 'sim/pins_tb.sv'],
                   cwd=DENISE, check=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    cmds, runs = [], []
    for p in plls:
        for s in starts:
            for d in dirs:
                src, o = f'{top}/{d}', f'{b}/pins/{d}_{p}_{s}'; os.makedirs(o, exist_ok=True)
                for f in ('net.log', 'cases.json', 'sched.hex', 'marks.hex'):
                    if os.path.exists(f'{src}/{f}'): shutil.copy(f'{src}/{f}', o)
                ns, nr = open(f'{src}/info.txt').read().split()
                cmds.append(([f'{b}/pobj/Vpins_tb', f'+sched={src}/sched.hex', f'+marks={src}/marks.hex', f'+mouse={src}/mouse.hex',
                              f'+nslots={ns}', f'+height={nr}', f'+out={o}/denise.ppm', f'+zdout={o}/denise.zd',
                              f'+bstout={o}/denise.bst', f'+pll={p}', f'+start={s}', f'+jit={jit}'], DENISE, f'{o}/den.log'))
                runs.append((p, s, d, o))
    run_all(cmds, jobs)
    old, DEN_OFF = DEN_OFF, 0           # the bench takes the latency off itself
    tot = {}
    for (p, s, d, o), (r, n, e, text) in zip(runs, compare_all([o for p, s, d, o in runs], jobs)):
        t = tot.setdefault((p, s), [0, 0]); t[0] += r; t[1] += n
        print(text, end='')
        shutil.rmtree(o)
    DEN_OFF = old
    for (p, s), (rows, bad) in tot.items():
        print(f'pll {p} ps, start {s}: {rows} rows ' + ('ALL AGREE' if not bad else f'{bad} failures'))
    return sum(b for r, b in tot.values())


if __name__ == '__main__':
    a = sys.argv[1:]
    if not a: sys.exit(__doc__)
    opt = lambda f, d=None: a[a.index(f) + 1] if f in a else d
    if a[0] == 'trace':
        build_trace(a[1], [int(x) for x in a[2].split(',')], a[3], opt('--setup'))
    elif a[0] == 'scroll': build_scroll(a[1])
    elif a[0] == 'ecs': build_ecs(a[1])
    elif a[0] == 'fuzz':
        sys.path.insert(0, HERE); import fuzz
        feat = set(opt('--feat').split(',')) if opt('--feat') else set(fuzz.ALL)
        feat -= set(opt('--no', '').split(','))
        fuzz.main(a[1], int(opt('--seed', 1)), int(opt('--cases', 40)), int(opt('-j', os.cpu_count())), '--no-netlist' not in a,
                  feat)
    elif a[0] == 'run': run(a[1], '--no-netlist' not in a)
    elif a[0] == 'compare': compare(a[1])
    elif a[0] == 'regress': sys.exit(regress(a[1] if len(a) > 1 else f'{HERE}/regress') != 0)
    elif a[0] == 'pins':
        nums = lambda f, d: [int(x) for x in opt(f, d).split(',')]
        only = opt('--only')
        top = a[1] if len(a) > 1 and not a[1].startswith('--') else f'{HERE}/regress'
        sys.exit(pins(top, nums('--pll', '8800'), nums('--start', '0'), only and only.split(','), int(opt('--jit', '0'))) != 0)
    else: sys.exit(__doc__)
