"""Reviewed shorthand families for sheet 1 ("cheat sheet").

Each entry: (name, template rect (x1,y1,x2,y2) in schematic mm, axis).
axis 'v' = copies stacked in the same column, 'h' = side by side.  The copies
are the empty drawn cells that continue the template's chain (rects.chain).
Only add a family after checking the per-copy net names (famview)."""

FAMILIES = [
    # name        template rect                                   axis  copies -> meaning
    ('dbus',      (-1864.36, -157.48, -1737.36, -121.92), 'v'),   # 15: D1..D15 pad drivers/receivers
    ('rga',       (-1861.82,  142.24, -1793.24,  170.18), 'v'),   #  7: RGA2..RGA8 pad receivers
    ('bplcon0',   (-1363.98, -287.02, -1343.66, -266.7),  'v'),   #  9: SHRES GAUD COLOR DPF HAM BPU0-2 HRES
    ('bplcon3',   (-1363.98, -187.96, -1318.26, -162.56), 'v'),   #  3: ZDCLKEN BRDNTRAN BRDRBLNK
    ('clxcon_h',  (-838.2,   -335.28, -800.1,   -312.42), 'v'),   #  3: ENSP3 ENSP5 ENSP7
    ('clxcon_m',  (-838.2,   -256.54, -800.1,   -233.68), 'v'),   #  5: ENBP2..ENBP6
    ('clxcon_l',  (-838.2,   -139.7,  -779.78,  -111.76), 'v'),   #  5: MVBP2..MVBP6
    ('bplcon2',   (-721.36,  -246.38, -701.04,  -223.52), 'v'),   # 12: PF1P1.. ZDBPSEL2
    ('spr4data',  (-535.94,   205.74, -482.6,    279.4),  'v'),   # 15: SPR4DATA bits 1..15
    ('spr4datb',  (-454.66,   205.74, -401.32,   279.4),  'v'),   # 15: SPR4DATB bits 1..15
    ('spr0pos',   (-284.48,   795.02, -210.82,   830.58), 'v'),   #  7: SPR0POS H2..H8
    ('bpl5dat',   ( 132.08,  -495.3,   223.52,  -436.88), 'v'),   # 15: BPL5DAT bits 1..15
    ('bpl6dat',   ( 259.08,  -495.3,   350.52,  -436.88), 'v'),   # 15: BPL6DAT bits 1..15
    # bitplane parallel->serial cells (7f-7h).  Template = bits drawn in full
    # at the top of each column, copies = thin strips below ('below').
    ('bpl1_c0',   (-1676.4,  -530.86, -1544.32, -459.74), 'below'),  # bits 4 8 12
    ('bpl1_c1',   (-1521.46, -530.86, -1389.38, -459.74), 'below'),  # bits 5 9 13
    ('bpl1_c2',   (-1366.52, -530.86, -1234.44, -459.74), 'below'),  # bits 6 10 14
    ('bpl1_c3',   (-1211.58, -530.86, -1079.5,  -459.74), 'below'),  # bits 7 11 15
    ('bpl2_c0',   (-1051.56, -530.86, -919.48,  -459.74), 'below'),
    ('bpl2_c1',   (-896.62,  -530.86, -764.54,  -459.74), 'below'),
    ('bpl2_c2',   (-741.68,  -530.86, -609.6,   -459.74), 'below'),
    ('bpl2_c3',   (-586.74,  -530.86, -454.66,  -459.74), 'below'),
    ('bpl3_c0',   (-426.72,  -508.0,  -314.96,  -436.88), 'below'),  # even bits 2..14
    ('bpl3_c1',   (-292.1,   -508.0,  -180.34,  -436.88), 'below'),  # odd bits 3..15
    ('bpl4_c0',   (-152.4,   -508.0,  -40.64,   -436.88), 'below'),
    ('bpl4_c1',   (-17.78,   -508.0,   93.98,   -436.88), 'below'),
]

# Shorthand whose copies are given explicitly and may be partly drawn
# ('overlay': parts drawn in a copy are kept, only the missing ones cloned).
# (name, template rect, [copy rects], overlay)
HX1, HX2 = -1313.18, -1176.02    # 6x horizontal position counter, bit cells (D1in -> H2 drawn)
EXPLICIT = [
    ('hcount', (HX1, 327.66, HX2, 391.16),
     [(HX1, a, HX2, b) for a, b in ((317.5, 327.66), (307.34, 317.5), (274.32, 284.48),
                                     (264.16, 274.32), (254.0, 264.16), (243.84, 254.0))], False),
    # 5c/5d horizontal comparators (DIWSTRT, DIWSTOP/"cSTRHOR"): only bit 0 drawn,
    # bits 1..7 are the D<k>in/H<k> row pairs through the boxes.
    *[(nm, (x1, 350.52, x2, 383.54),
       [(x1, 337.82 - 17.78*(k-1) - 2.54, x2, 345.44 - 17.78*(k-1) + 2.54) for k in range(1, 8)], False)
      for nm, x1, x2 in (('hcmp_strt', -1068.5, -990.2), ('hcmp_stop', -944.5, -867.5))],
    # 6d/6e sprite 0 data: bits 0/1 drawn, bits 2..15 are the empty boxes below
    # (left column even bits, right column odd).  Ports: W k-1 (S_HRES NC) and
    # Din<k>, N k-2 (S_HRES NO), S/E this bit's output.
    *[(nm, (x1, 248.92, x2, 345.44),
       [(x1, 220.98 - 27.94*i, x2, 238.76 - 27.94*i) for i in range(7)], False)
      for nm, x1, x2 in (('spr0data_e', -254.0, -185.42), ('spr0data_o', -157.48, -96.52),
                         ('spr0datb_e', -63.5, 5.08), ('spr0datb_o', 33.02, 93.98))],
    # 6k? sprite 0-3 SHRES pixel select (S<n>C4: 35 ns shift): S3 drawn, S0..S2 boxes.
    # W: C4 A14 A15 B14 B15, E: OR(AF,BF) AG AF BG BF.
    # 4a mouse pad sampler (M0V drawn; strips for M0H, M1V, M1H): W pad, E A (upper) / B
    ('joysmp', (-1752.6, 678.18, -1595.12, 723.9),
     [(-1752.6, 660.4, -1595.12, 678.18), (-1752.6, 637.54, -1595.12, 655.32), (-1752.6, 619.76, -1595.12, 637.54)], False),
    # 1c/1d quadrature encoder (M0V drawn): W A, B; E EDGA, A, LOW, STEP
    ('joyenc', (-1577.34, 693.42, -1518.92, 759.46),
     [(-1577.34, 660.4, -1518.92, 693.42), (-1577.34, 622.3, -1518.92, 655.32), (-1577.34, 589.28, -1518.92, 622.3)], False),
    ('sprsel', (177.8, 22.86, 264.16, 127.0),
     [(177.8, 228.6, 264.16, 279.4), (177.8, 177.8, 264.16, 228.6), (177.8, 127.0, 264.16, 177.8)], False),
]

def apply(nl, cloner, M):
    from rects import chain, column_copies, find_rects
    from clone import inside
    R = None
    ixy = [(float(i.get('x')), float(i.get('y'))) for (p, g), i in nl.sh.insts.items()
           if nl.sch.parts[p].get('deviceset') not in ('VCC', 'GND')]
    has = lambda r: any(inside(r, x, y) for x, y in ixy)
    for name, t, ax in FAMILIES:
        if ax == 'below':
            if R is None: R = find_rects(nl.sh.l94)
            cps = [r for r in column_copies(R, t, has) if r[1] > t[1] - 300]
            cloner.expand(name, t, cps)
        else:
            cloner.expand(name, t, chain(M, t, ax))
    for name, t, cps, ov in EXPLICIT:
        cloner.expand(name, t, cps, overlay=ov)
