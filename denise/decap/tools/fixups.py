"""Hand-checked corrections to name merging, where a name is reused
locally (see run_sheet1 local names) but some occurrences really are the
same net, joined by a blue bus the schematic does not draw as wires.

BRIDGES: (name, (x, y) of one label occurrence, (x, y) of another).  The
occurrences nearest the two points are joined.
"""

BRIDGES = [
    # 8d (x~1640) drives 8H_Q0..3 onto the bus to the NORs IC11902 at x~632.
    # The 8h block at x~510 builds its own, equivalent, copy for the ANDs at x~706.
    ('8H_Q0', (585.47, -351.79), (1667.51, -31.75)),
    ('8H_Q1', (585.47, -422.91), (1667.51, -1.27)),
    ('8H_Q2', (585.47, -252.73), (1667.51, -105.41)),
    ('8H_Q3', (585.47, -311.15), (1667.51, -69.85)),
]

# LABEL_AT: (name, text x, text y as in the .sch) -> new name (typo), or a
# point on the wire the label belongs to, or None (drop).
LABEL_AT = {
    # 4a M0V sampler: the copies (M0H, M1V, M1H strips) and every encoder take
    # the upper chain (pad sampled while CASIN = 0) as A, the lower as B; the
    # drawn M0V template has the two labels the other way round (as drawn
    # both nets also carried "M0VA" -> the M0VA "short").
    ('M0VB', '-1591.31', '730.25'): 'M0VA',
    ('M0VA', '-1583.69', '732.79'): 'M0VB',
    # 1d encoder copy for M0H: its EDGA output reads "M0VEDGA"
    ('M0VEDGA', '-1515.11', '689.61'): 'M0HEDGA',
    # 1c encoder copy for M1H: "M1HSZEP"
    ('M1HSZEP', '-1515.11', '595.63'): 'M1HSTEP',
}

# ALIASES: (a, b) two spellings of one net, all occurrences joined.
# Sprite data cells (6d/6e, 6i) read the bus as "Din<k>"; every other
# register latch (incl. SPRxPOS/CTL) uses the D<k>in receiver outputs.
ALIASES = [(f'Din{k}', f'D{k}in') for k in range(16)]
# 6j collision pair terms S<2n+1><2n>C = S<2n> | S<n>E & S<2n+1>: S<n>E are
# the CLXCON ENSP<n> latches (8c, which have no other loads).
ALIASES += [(f'S{k}E', f'ENSP{k}') for k in (1, 3, 5, 7)]
# 8I ZD bitplane-select muxes: their selects are labelled ZDPSEL0..2 (no
# driver); the BPLCON2 latches are ZDBPSEL0..2.
ALIASES += [(f'ZDPSEL{k}', f'ZDBPSEL{k}') for k in range(3)]


# Bitplane shifter cells (7f-7h): the shift/load strobes are clockogator
# pulses of C7M2 (cheat sheet and sheet 7e agree), and the cell's slave latch
# is drawn on C7M2 as well, which races through the whole register.  Lisa's
# BPBIT cell has shift-in and output on opposite phases, so the slave is
# taken to be on C7M1.  Rule: a C7M2 latch fed by a C=vcc (dynamic) node in
# the bitplane rows.
BPL_SLAVE_CLOCK = 'C7M1'
BPL_ROWS_Y = -430.0          # bitplane cells lie below this y


# Register strobes: the decoder columns DIWSTRT ($08E), STRHOR ($03C) and
# DIWSTOP ($090) (address decode checked from the matrix circles) are labelled
# onto the clockogators in matrix order, which cannot be right:
#  - the comparator box on net "cDIWSTRT" (5c) matches only with H8=1 in
#    legacy mode, takes its H8 from DIWHIGH bit 13 and *sets* the border flag
#    DWIN, so it is the STOP comparator;
#  - the box on "cSTRHOR" (5d) matches with H8=0, uses DIWHIGH bit 5 and
#    clears DWIN: the START comparator;
#  - "cDIWSTOP" ORs with cSTREQU/cSTRVBL into the H counter reset and clears
#    the vblank flag that STRVBL/STREQU set: that is STRHOR.
# So the three gate resistors' decoder inputs are rotated here.  Net names
# downstream keep the drawn labels.
PIN_RENAME = {('R3355', 'DIWSTRT'): 'DIWSTOP',
              ('R3356', 'STRHOR'):  'DIWSTRT',
              ('R3357', 'DIWSTOP'): 'STRHOR'}

# HAM modify data XC0..3 (8n): the cheat sheet numbers the latch row top-down
# (XC0 = CSA3), sheet 78 numbers the gun rows the other way (XC0 feeds gun
# bit 0).  HAM6 data must be planes 1-4 = gun bits 0-3, so XC0 = CSA0.
# ZD SHRES serializer: streams C/D (8JQ0/8JQ1 = p0/p1) leave in the C7M20 half
# in order, A/B (8JQ3/8JQ2) in the C7M10 half, where CDAC runs the other way
# round, so as drawn (B on CDAC1 like C) the half comes out p3 p2.  Same story as
# the RGB serializer rows (STREAM_SWAP_9H).  Fixed by swapping the two data inputs
# (timing unchanged; the ZDCLKEN forcing gates stay where drawn).
PIN_RENAME.update({('IC11552', 'n_8JQ2'): 'n_8JQ3', ('IC11573', 'n_8JQ3'): 'n_8JQ2'})

# ZDCTEN key bits (colour bit 15 -> T1, bit 14 -> T2).  The SHRES S port reads
# reg[p2*4+p0] and M reg[p3*4+p1], so p0/p2 need S's T1/T2 and p1/p3 M's.  As
# drawn p2 <- ST2 and p3 <- MT2 (IC11948/IC11949), but p0 <- MT1 (IC11946) and
# p1 <- ST1 (IC11947): swapped.  In lores and hires M is not addressed (CMA = 0)
# and the pixel's key never reached ZD.
PIN_RENAME.update({('IC11946', 'MT1'): 'ST1', ('IC11947', 'ST1'): 'MT1'})
# The N-port select of p1 and p2 is crossed as well: 8D_Q3 (sprite in front at p1, latch IC11936)
# goes to p2's mux IC11948 and 8G_Q0 (sprite in front at p2, IC11937) to p1's IC11947.  Layout: not crossed.
PIN_RENAME.update({('IC11947', 'n_IC11937_G_1_Q'): 'n_IC11936_G_1_Q', ('IC11948', 'n_IC11936_G_1_Q'): 'n_IC11937_G_1_Q'})

PIN_RENAME.update({('IC12015', 'XC3'): 'XC0', ('IC12016', 'XC2'): 'XC1',
                   ('IC12017', 'XC1'): 'XC2', ('IC12018', 'XC0'): 'XC3'})

# HAM control (9m): the B5 input of the 74238 goes B5Q15 -> latch C7M2 ->
# latch C7M1 (9MQ1), the B6 input only through one C7M1 latch (IC11568),
# which is transparent in the same phase as B6Q15, so the B6 control is one
# pixel ahead of B5 and of the HAM data (XC: CSA -> C7M1 -> C7M2).  The
# missing C7M2 stage is added in front of IC11568.
HAM_B6_LATCH = 'IC11568'

# BPLCON2 (8b) latch outputs are inverted: every BPLCON2 bit as drawn comes
# out with the wrong sense, and one inversion at the register fixes all of them:
#  - PF1P/PF2P: the 74238 priority decoders (8l) use only Y3..Y7 (Y7 ANDed for
#    PFxP = 0 ... Y3 for 4) and IC11973 decodes PF2P = 0 / 1 on Y3 / Y2: both
#    expect the complement.  As drawn, a sprite pair was in front iff
#    pair < 7 - PFxP (sim, all eight values).
#  - PF2PRI: the PF2-in-front terms (IC12129/IC12131) take it through the
#    inverter IC11983.A: as drawn PF2 was in front when PF2PRI = 0.
#  - KILLEHB: the EHB suppress OR (IC11582) takes it through IC11983.D: as
#    drawn EHB worked only with KILLEHB = 1.
# (Earlier fixups bypassed the two inverters instead; they are as drawn now.)
# The template latch and its 'bplcon2' clones get a Q -> not -> drawn net.
BPLCON2_INVERTED = 'cBPLCON2'

# Sprite start (6c): IC12430 latches the wired-NOR match isSPR0 into is_SPR0,
# the parallel-load select of the 16+16 sprite cells.  Drawn with C = CAS2
# (a full colour-clock phase, one 7M period), is_SPR0 stays high across two
# C7M1 loads (bit 15 shown twice, 17-pixel sprite) and an odd HSTART (SH0=1)
# is never seen at all.  Clocked by C7M2 (H is stable then, the DIW compare
# evaluates in the same phase) every match gives exactly one load.  Lisa does
# the same with a one-pixel start pulse (horiz/sprcmp SS, sprite/spclk ST).
SPR_MATCH_LATCH, SPR_MATCH_CLOCK = 'IC12430', 'C7M2'

# Lores N-bank address (8e/9a): CNA = CNI | sprite index (IC12073 ORs), with
# CNI = HS_RES# & B1..4Q15 (IC12104).  Nothing removes the playfield bits when
# a sprite wins, so a sprite over playfield colour k showed colour (16+idx)|k.
# Gate CNI with "playfield in front" n_8H_Q2 (latched with n_8D_Q2 = sprite in
# front, the N-bank select for the sprite in the same stage).  With PFxP <= 4 this is
# the same as "no sprite in front"; with an invalid PF2P (5-7) nothing is in front,
# CNI = 0 and a plane-5 pixel reads COLOR16: the known OCS/ECS "SWIV" quirk
# (WinUAE drawing.cpp decode_denise_specials: PF2P >= 5, 5+ planes, not HAM/DPF:
# plane 5 set -> colour 16).  The earlier gate ~n_8D_Q2 missed it.
# Hires/SHRES: CNI = 0 anyway.
CNI_GATE, CNI_EN, PF_FRONT = 'IC12104', 'HS_RES_n', 'n_8H_Q2'

# HIRES + SHRES both set (BPLCON0 $8040): the drawing drives the shifter cells from the
# hires and the SHRES taps at once (contention), so the result is undefined as drawn.
# Lisa (horiz/pfscmp) gates every hires term with ~shres: SHRES wins.  Renee's decision
# 2026-12-26: follow Lisa.  HRES (BPLCON0 bit 15) is ANDed with ~SHRES at its latch; the
# 8373 already does this in places (IC11566.C S_HRE3# = S_HRES# & HRES).
HRES_GATED = 'HRES'

# Bitplane shift cells of planes 1/2: a BPLCON0 write that goes from SHRES to hires turns
# the hires strobe on with the write, but S_HRES (the SHRES strobe) goes off only at the next
# CAS1.  For one 7M cycle both strobes are on and each cell is driven from the tap 4 back
# and the tap 2 back.  Two drivers on an NMOS node = wired-AND (Renee's rule): the shift
# switches become one-way drivers with a strong 0 and a weaker 1 from tap to cell.
# (As plain tranif1 the node went to X, and the keeper then restored the old bit: no shift.)
BPL_SHIFT_GATES = r'BPL[1-6]_SH'

# Read decoder column $00C (JOY1DAT, x -454.66) has no pull-up resistor drawn;
# every other decoder column has one (R3575 for JOY0DAT).  The read bus pull-ups
# R3362..R3428 (x 370.84) stop at D14out: D15out's is missing (CLXDAT bit 15,
# unused, reads 1 on real chips).
MISSING_PULLUPS = ['JOY1DAT', 'D15out']

# Labels the drawing lacks: (name, x, y) names the wire nearest the point.
# ZD output select clockogators (9O area): the C7M20 rail at x 1155.7 enters
# IC11520's clock input and resumes below at IC11517's gate with no wire across
# the gap.  Its five switches pass one 7M phase and discharge on the other
# (IC11516/IC11522 pass C7M10 and discharge here, IC11518/IC11524 pass this and
# discharge on C7M10), so the lower piece is C7M20.  Unlabelled it floats and
# ZD# never leaves its power-up level.
EXTRA_LABELS = [('C7M20', 1155.7, -360.0)]

# ZD source select muxes (9O, S1 = CBL4, S0 = ZDCLKEN; input 0 = top circle,
# see muxes.py).  Lisa's vdout (ZD = zdclken ? C14M : blank ? aud : zdpix),
# which the ECS chip should match, needs per {CBL4, ZDCLKEN} = 00 01 10 11:
#   9OQ0 GAUD (C7M20)                      0      0  1  0
#   9OQ1 4-phase SHRES path (both halves)  SHRES  1  0  1   (ZDCLKEN forces
#        the streams to 0101: a 14 MHz clock)
#   9OQ2 stream C (C7M20)                  ~SHRES 0  0  0
#   9OQ3 stream D (C7M10)                  HRES&~SHRES 0 0 0
# 9OQ0/2/3 are drawn so.  9OQ1 is drawn [vcc, SHRES, vcc, gnd]: as if its S0
# were inverted (pairs swapped); as drawn the SHRES path is on in every mode
# and while blanked.  Lores drives the output once per 7M cycle, hires twice,
# SHRES four times; between drives it holds (the dynamic latch noted on the
# sheet).  Value: new input k = drawn input perm[k].
MUX_PERM = {'n_9OQ1': [1, 0, 3, 2]}

# H counter, bit loaded from D0 (H1): drawn with a clear to ground on HC_CLR like the other seven, but
# Lisa's horiz has HCNTS (set) for this one cell and HCNTR (reset) for the rest: the strobe sets H to 2.
# Seen on an A500+ too: with 0, sprites are 2 lores pixels late against copper colour writes.
HC_SET = ('IC12566_C', 'HC_CLR')

# ---------------------------------------------------------------- from the 8373R4 layout (gds/README.md)
#
# Clock generator.  C7M1 (layout F02) is high while the C7M pin is high, C7M2 (F01) while it is low, and
# C7M20 (C7MI, the first half of a pixel at the pads) is in phase with C7M1.  As drawn C7M1/C7M2/CK1/CK2 come
# out inverted against the pin and against C7M10/C7M20: an inverter is missing between the pin and the gates
# IC12739.C, IC12736.F and IC12740.A.  CDAC1 (NCDACI) is high with the CDAC pin; as drawn it is the inverse.
# With the drawn clocks the testbench had to invert C7M, the pads ran half a C7M cycle late against
# everything clocked by C7M1/C7M2 (BST#), and ZD# went to GAUD a lores pixel after RGB went black.
C7M_INV = 'n_C7M_inv'
PIN_RENAME.update({(p, 'n_IC12723_F_I'): C7M_INV for p in ('IC12739', 'IC12736', 'IC12740')})
PIN_RENAME.update({('IC12737', 'n_IC12737_C_I0'): 'n_IC12737_B_I1', ('IC12737', 'n_IC12737_B_I1'): 'n_IC12737_C_I0'})
# The CBL# delay (five stages, 1b) is drawn on C7M10/C7M20; in the layout it runs on F02/F01 like the rest.
for _k in range(12726, 12736):
    PIN_RENAME.update({(f'IC{_k}', 'C7M10'): 'C7M1', (f'IC{_k}', 'C7M20'): 'C7M2'})

# Horizontal comparators HCMP2-4 (5a): bit 5 is drawn on the wrong row.  Drawn $72, $30, $7D; layout: burst
# ends at $52, blank runs from $10 to $5D.  (column, drawn row) -> row
MATRIX_ROW = {(c, 'H5_n'): 'H5' for c in ('HCMP2', 'HCMP3', 'HCMP4')}

# SHRES priority (8l, 8f).  p2/p3 (IC11974) look only at the lanes of the second pixel: SAB6|SAB7 and
# SAB4|SAB5, not at the whole chain IC11967/IC11968, which has the first pixel's lanes 0-3 in it.
P23_LANES = {'n_IC11960_C_O': ('n_P23_none', 'n_IC11966_A_O | n_IC11966_B_O'),
             'n_IC11960_D_O': ('n_P23_no45', 'n_IC11966_B_O')}
P23_GATE = 'IC11974'
# n_8FQ1 (p0 compares with PF2P) is forced in SHRES like n_8FQ0 (p1): layout SHR_PR#1461 is in both gates.
P0_PF2P = ('IC12158', 'n_8FQ1')

# The gate resistors of the five ZD output switches (9O) let an enable through that changes with the clock edge.
# Everywhere else the gate holds while the clock is high (lib/primitives.v bootstrap): the bitplane load strobes
# would load twice otherwise, and the layout does not.
ZD_GATES = r'R3174|R3175|R3188|R3189|R3190'
