"""Random lockstep cases for replay.py: every line of every case is a compared row.

  replay.py fuzz <outdir> [--seed S] [--cases N] [-j J] [--no-netlist]

A case is two lines (a third with STRLONG/vblank sometimes): random BPLCON0-3, CLXCON, DIW,
DDF, palette (key bits too), bitplane words in Agnus fetch order, up to 8 sprites (re-armed
mid-line sometimes), random mid-line writes, mouse pin movement, external blank, and reads of
CLXDAT (every line), JOYxDAT and DENISEID. Cases are split into J shards run in parallel.
The same seed always gives the same schedule.
"""
import json, os, random, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import replay

LINE = 227
# features (replay.py fuzz --feat a,b or --no f,g): all on by default. Random draws do not depend
# on them (features are masked after drawing), so a seed gives the same base case either way.
ALL = ['spr', 'mid', 'cbl', 'strobe', 'zdclk', 'extblk', 'diwhigh', 'ddfodd', 'ham', 'dpf', 'badbpu', 'joy', 'invprio', 'hs']
# hs: HIRES+SHRES from mid-line BPLCON0 writes (SHRES wins, fixups.HRES_GATED)
# not in ALL: 'barelong' (STRLONG without STRHOR); 'shsw' (the mid-line writes are
# BPLCON0 SHRES toggles: lores/hires <-> SHRES, for the per-stage switch timing)
# not in ALL: 'wild' (6-16 mid-line writes per line to any register: BPLCON0 with every bit random,
# sprites, DIWHIGH, VHPOSW, strobes at any slot; nothing Agnus would allow for)
# invprio: PF1P/PF2P >= 5 (the OCS/ECS invalid-priority quirks: SWIV COLOR16, see fixups.CNI_GATE)
FEAT = set(ALL)
FETCH = {'lo': [None, 4, 6, 2, None, 3, 5, 1], 'hi': [4, 2, 3, 1, 4, 2, 3, 1], 'sh': [2, 1] * 4}


def rword(R):
    c = R.random()
    return 0 if c < .1 else 0xffff if c < .2 else R.choice([0xff00, 0x00ff, 0xf0f0, 0xaaaa, 0x5555]) if c < .3 else R.getrandbits(16)


class Case:
    def __init__(self, R, idx, log):
        self.R, self.idx, self.log = R, idx, log
        mode = R.choice(['lo'] * 4 + ['hi'] * 3 + ['sh'] * 3)
        maxp = {'lo': 6, 'hi': 4, 'sh': 2}[mode]
        planes = R.randint(0, maxp) if R.random() < .9 else R.randint(0, 7)
        b0 = R.getrandbits(16) & 0x03bf                      # COLOR GAUD, bits 7, 5..0 random
        b0 |= (planes & 7) << 12
        if mode == 'hi': b0 |= 0x8000
        if mode == 'sh': b0 |= 0x0040
        if R.random() < .5: b0 &= ~0x0c00                    # HAM / DPF only sometimes
        if R.random() < .15 and mode != 'sh': b0 |= 0x0800    # HAM
        if R.random() < .7: b0 |= 1                          # ECSENA
        self.mode, self.planes, self.b0 = mode, planes, b0
        self.b1 = R.getrandbits(16) if R.random() < .7 else 0
        self.b2 = R.getrandbits(16) & 0x7fff if R.random() < .8 else 0x0024
        b3 = R.getrandbits(8) & 0xfa                         # BRDRBLNK BRDNTRAN etc
        if R.random() < .12: b3 |= 1                         # EXTBLKEN
        if R.random() < .1: b3 |= 4                          # ZDCLKEN
        self.b3 = b3
        self.clxcon = R.getrandbits(16)
        hs = R.randint(0x30, 0xb0); he = R.randint(0x80, 0xff) if R.random() < .3 else R.randint(0xa0, 0xe0)
        self.diwstrt, self.diwstop = 0x2c00 | hs, 0x2c00 | he
        self.diwhigh = R.getrandbits(16) if R.random() < .15 else None
        unit = 8
        self.ddf0 = R.randrange(0x18, 0x68, unit) if R.random() < .8 else R.randrange(0x14, 0x80, 2)
        self.ddf1 = R.randrange(self.ddf0 + 8, 0xe0, unit) if R.random() < .85 else R.randrange(self.ddf0 + 2, 0xe2, 2)
        self.pal = [R.getrandbits(16) if R.random() < .3 else R.getrandbits(12) for _ in range(32)]
        self.sprites = []
        for n in R.sample(range(8), R.choice([0, 0, 1, 2, 3, 4, 8])):
            h = R.randint(0x40, 0x1d0)
            ctl = 0x2d00 | (h & 1) | (R.getrandbits(2) << 3) | (0x80 if R.random() < .3 else 0) | (R.getrandbits(3) << 1 & 6)
            self.sprites.append((n, 0x2c00 | (h >> 1), ctl, rword(R), rword(R)))
        self.strobe = R.choice([0x03c] * 8 + [0x03e, 0x038, 0x03a])
        if 'spr' not in FEAT: self.sprites = []
        if 'strobe' not in FEAT: self.strobe = 0x03c
        # a long line as Agnus sends it: STRHOR in the first refresh slot, STRLONG in the second
        # (the 8373 clears H only on STREQU/STRVBL/STRHOR). A bare STRLONG (no STRHOR) only with the
        # 'barelong' feature: Agnus never sends one
        self.long2 = R.random() < .7 or 'barelong' not in FEAT
        if 'zdclk' not in FEAT: self.b3 &= ~4
        if 'extblk' not in FEAT: self.b3 &= ~1
        if 'diwhigh' not in FEAT: self.diwhigh = None
        if 'ddfodd' not in FEAT:
            self.ddf0 &= ~7; self.ddf1 = max(self.ddf0 + 8, self.ddf1 & ~7)
        if 'ham' not in FEAT: self.b0 &= ~0x0800
        if 'invprio' not in FEAT:
            for sh in (0, 3):
                if (self.b2 >> sh) & 7 >= 5: self.b2 &= ~(4 << sh)
        if 'dpf' not in FEAT: self.b0 &= ~0x0400
        if 'badbpu' not in FEAT and planes > maxp:
            self.planes = planes = maxp; self.b0 = (self.b0 & 0x8fff) | planes << 12

    def lines(self, sc, row0):
        """Append this case's lines to sc; returns the number of rows marked."""
        R = self.R
        rows = 0
        if not hasattr(sc, 'lastm'): sc.lastm = [-10] * 4
        nlines = 3 if self.strobe != 0x03c else 2
        for ln in range(nlines):
            strobe = self.strobe if ln == 1 else 0x03c
            n = LINE + (1 if strobe == 0x03e else 0)
            line = [None] * n
            line[0] = (strobe, 0)
            if strobe == 0x03e and self.long2: line[0], line[2] = (0x03c, 0), (0x03e, 0)
            free = lambda lo, hi: [i for i in range(lo, min(hi, n)) if line[i] is None]
            # bitplane words in fetch order
            words = {}
            order = FETCH[self.mode]
            u = self.ddf0
            while u < self.ddf1:
                for j, p in enumerate(order):
                    if p and p <= max(self.planes, 1 if self.mode != 'lo' else 0) and u + j < n:
                        if line[u + j] is None:
                            line[u + j] = (0x110 + 2 * (p - 1), rword(R))
                u += len(order)
            setup = []
            if ln == 0:
                setup += [(0x100, self.b0), (0x102, self.b1), (0x104, self.b2), (0x106, self.b3),
                          (0x098, self.clxcon), (0x08e, self.diwstrt), (0x090, self.diwstop)]
                if self.diwhigh is not None: setup.append((0x1e4, self.diwhigh))
                if R.random() < .2: setup.append((0x036, R.getrandbits(16)))      # JOYTEST
                for n_, pos, ctl, da, db in self.sprites:
                    setup += [(0x140 + 8 * n_, pos), (0x142 + 8 * n_, ctl), (0x146 + 8 * n_, db), (0x144 + 8 * n_, da)]
                early = free(2, 0x18)
                for i, w in zip(early, setup): line[i] = w
                late = setup[len(early):]
                fr = free(0x18, n - 8)
                for w, i in zip(late, sorted(R.sample(fr, min(len(late), len(fr))))): line[i] = w
                pal = [(0x180 + 2 * i, v) for i, v in enumerate(self.pal)]
                R.shuffle(pal)
                fr = free(4, n - 6)   # (a full line keeps the rest of the old palette)
                for w, i in zip(pal, R.sample(fr, min(len(pal), len(fr)))): line[i] = w
            else:
                if strobe in (0x038, 0x03a) and R.random() < .6:
                    i = R.choice(free(4, n - 6)); line[i] = (0x090, self.diwstop)   # end vblank
                # mid-line writes
                for _ in range(R.choice([1, 1, 2]) if 'shsw' in FEAT else R.choice([0, 0, 1, 2, 4]) if 'mid' in FEAT else 0):
                    reg = R.choice([0x100, 0x102, 0x104, 0x106, 0x180 + 2 * R.randrange(32), 0x08e, 0x090, 0x098])
                    v = {0x100: (self.b0 ^ (R.getrandbits(16) & 0xf8c1))}.get(reg, R.getrandbits(16))
                    # HIRES+SHRES: SHRES wins (fixups.HRES_GATED, per Lisa)
                    if reg == 0x100 and v & 0x8040 == 0x8040 and 'hs' not in FEAT: v &= ~(0x8000 if R.random() < .5 else 0x0040)
                    if 'shsw' in FEAT:
                        cur = getattr(self, 'b0_cur', self.b0)
                        reg, v = 0x100, (cur ^ 0x0040) & ~0x8000
                        if not v & 0x0040 and R.random() < .5: v |= 0x8000       # back to hires
                        self.b0_cur = v
                    fl = free(4, n - 6)
                    if fl: line[R.choice(fl)] = (reg, v)
                if 'wild' in FEAT:
                    for _ in range(R.randint(6, 16)):
                        reg = R.choice([0x100] * 5 + [0x102] * 2 + [0x104] * 3 + [0x106] * 2 + [0x098, 0x08e, 0x090, 0x1e4]
                                       + [0x180 + 2 * R.randrange(32)] * 2 + [0x140 + 2 * R.randrange(32)] * 4
                                       + [0x110 + 2 * R.randrange(6)] + ([R.choice([0x02c, 0x038, 0x03a, 0x03c, 0x03e])] if R.random() < .3 else []))
                        v = R.getrandbits(16)
                        if reg == 0x100 and R.random() < .5: v &= 0xf7bf | (R.getrandbits(1) << 6)
                        if reg == 0x106: v &= 0xfe | (R.random() < .2)
                        if 0x140 <= reg < 0x180 and not reg & 6: v = (v & 0xff00) | R.randint(0x20, 0xe0)
                        fl = free(4, n - 6)
                        if fl: line[R.choice(fl)] = (reg, v)
                # sprite re-arm (multiplexing) / disarm
                for n_, pos, ctl, da, db in self.sprites:
                    if R.random() < .4 and 'mid' in FEAT:
                        h = R.randint(0x40, 0x1d0)
                        fr = free(4, n - 8); fl = sorted(R.sample(fr, min(3, len(fr))))
                        if len(fl) == 3:
                            line[fl[0]] = (0x142 + 8 * n_, (ctl & ~0x19) | (h & 1) | (R.getrandbits(2) << 3))
                            line[fl[1]] = (0x140 + 8 * n_, 0x2c00 | (h >> 1))
                            if R.random() < .85: line[fl[2]] = (0x144 + 8 * n_, rword(R))
            # reads: CLXDAT near the end of every line, others at random
            for reg in [0x00e] + [r for r in (0x00a, 0x00c, 0x07c, 0x00e) if R.random() < .2]:
                if reg != 0x00e and 'joy' not in FEAT: continue
                fl = free(n - 6, n) if reg == 0x00e and not any(w and w[0] == 0x00e for w in line) else free(2, n)
                if fl: line[R.choice(fl)] = (reg, 0)
            # mouse pins and external blank, per slot
            pins = []
            p = sc.pin
            cbl = None
            if R.random() < .3:
                a = R.randrange(0, n); cbl = (a, a + R.randrange(4, 60))
            for i in range(n):
                # quadrature steps: valid Gray steps, at least 4 slots apart per counter (a real mouse
                # steps microseconds apart; the CCK slot is 280 ns)
                if R.random() < .08:
                    c = R.randrange(4)
                    if i - sc.lastm[c] >= 4:
                        sc.lastm[c] = i
                        gray = [0, 1, 3, 2]
                        k = gray.index((p >> (2 * c)) & 3)
                        p = (p & ~(3 << (2 * c))) | (gray[(k + R.choice([1, -1])) % 4] << (2 * c))
                pins.append((p & 0xff) | (0x100 if cbl and cbl[0] <= i < cbl[1] else 0))
            mark = ln > 0 or 'mid' in FEAT       # line 0 has the setup writes at random slots
            if mark: self.log.append(dict(row=row0 + rows, case=self.idx, line=ln, mode=self.mode, planes=self.planes,
                                 b0=f'{self.b0:04x}', b1=f'{self.b1:04x}', b2=f'{self.b2:04x}', b3=f'{self.b3:02x}',
                                 clxcon=f'{self.clxcon:04x}', diw=f'{self.diwstrt:04x}/{self.diwstop:04x}',
                                 diwhigh=self.diwhigh, ddf=f'{self.ddf0:02x}-{self.ddf1:02x}', strobe=f'{strobe:03x}',
                                 spr=[f'{n_}:{p_:04x}/{c_:04x}/{a_:04x}/{b_:04x}' for n_, p_, c_, a_, b_ in self.sprites],
                                 pal=[f'{v:04x}' for v in self.pal], bpl=[f'{i:02x}:{w[0]:03x}={w[1]:04x}' for i, w in enumerate(line) if w and 0x110 <= w[0] < 0x120],
                                 writes=[f'{i:02x}:{w[0]:03x}={w[1]:04x}' for i, w in enumerate(line) if w and not 0x110 <= w[0] < 0x120]))
            if 'cbl' not in FEAT: pins = [x & 0xff for x in pins]
            if 'joy' not in FEAT: pins = [x & 0x100 for x in pins]
            for i in range(n):
                sc.pin = pins[i]
                reg, d = line[i] or (0x1fe, 0)
                sc.put(reg, d, row0 + rows + 1 if i == 0 and mark else 0)
            rows += mark
            sc.lastm = [x - n for x in sc.lastm]
        return rows


def make(out, seed, cases):
    R = random.Random(seed)
    sc = replay.Sched(); sc.idle(8)
    for i in range(32): sc.put(0x180 + 2 * i, R.getrandbits(12)); sc.idle()
    for reg, v in [(0x036, 0x0000), (0x08e, 0x2c81), (0x090, 0x2cc1), (0x104, 0x0024), (0x100, 0x0200), (0x102, 0), (0x106, 0), (0x098, 0)]:
        sc.put(reg, v); sc.idle()
    # reset-less NOR latches, unknown until first written: the burst gate (STREQU/STRVBL) and
    # each sprite's armed flag (SPRxCTL/DATA)
    sc.put(0x03a, 0); sc.idle()
    for i in range(8): sc.put(0x142 + 8 * i, 0); sc.idle()
    sc.put(0x03c, 0); sc.idle(LINE - 1)
    rows, log = 0, []
    for c in range(cases): rows += Case(R, c, log).lines(sc, rows)
    sc.pin = 0
    sc.put(0x03c, 0); sc.idle(31)
    sc.write(out)
    json.dump(log, open(f'{out}/cases.json', 'w'), indent=0)


def main(top, seed, cases, jobs, netlist=True, feat=None):
    if feat is not None:
        FEAT.clear(); FEAT.update(feat)
    top = os.path.abspath(top)
    per = max(1, -(-cases // jobs))
    shards = []
    for j in range(jobs):
        n = min(per, cases - j * per)
        if n <= 0: break
        d = f'{top}/s{seed}_{j}'
        if netlist or not os.path.exists(f'{d}/net.log'): make(d, seed * 1000 + j, n)
        shards.append(d)
    b = replay.build(top)
    cmds = [c for d in shards for c in replay.sim_cmds(d, b, netlist)]
    replay.run_all(cmds, jobs)
    tot = 0
    for d in shards:
        bad, _ = replay.compare(d, quiet=True)
        tot += bad
    print(f'fuzz seed {seed}: {cases} cases in {len(shards)} shards, ' + ('ALL AGREE' if not tot else f'{tot} failures'))
    return tot
