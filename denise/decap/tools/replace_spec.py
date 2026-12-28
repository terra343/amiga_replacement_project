"""Cheat-sheet regions whose shorthand is replaced by a block extracted from a
fully drawn detail sheet.

9h colour output: on the cheat sheet only bit 0 of each gun is drawn; bits 1-3
are partial copies whose differences (EHB chain via LCN, CNS2/CNS3 for bits
2-3, SHRES cross-row R0A/R0B) are only implied.  Detail sheet 78 ("9h) color
output, second pass") draws red in full; green and blue use the same block
with their own RAM outputs and colour latch clock (9KQ1 / 9JQ1)."""

SHEET_9H = 78
REGION_9H = (-470.0, -240.0, -10.0, 240.0)       # red, bits 0..3, on sheet 78
INTERNAL_9H = {'R0A', 'R0B', 'R0out'}            # cross-row nets inside the block
# The XC/SR select (HAM modify-this-gun, n_9NQ3) is drawn with XC on NC on
# sheet 78 but SR on NC on the cheat sheet (IC11589); only the cheat sheet
# gives the expected HAM behaviour (colour RAM unless modifying), so follow it.
SWAP_9H = {'IC8257', 'IC8284', 'IC8311', 'IC8338'}

L1, L2, R1, R2 = 1363.98, 1694.18, 1734.82, 1823.72
# gun letter, latch clock, (low y, top y of left mux rows, top y of right stage)
GUNS = [('R', 'n_9IQ1', (-386.08, -203.2, -226.06)),
        ('G', 'n_9KQ1', (-581.66, -398.78, -421.64)),
        ('B', 'n_9JQ1', (-777.24, -594.36, -617.22))]
# HAM "modify this gun" select (XC instead of the RAM value).  Only red's is
# drawn connected (n_9NQ3 = decoder y2, B6B5=10); the cheat sheet shares the
# label with all three gun rows.  Green is y3 (B6B5=11, latch IC11572) and
# blue y1 (B6B5=01, latch IC11569), matching each gun's hold-latch clock
# n_9KQ1 / n_9JQ1, which already OR in those terms.
HAM_SEL = {'R': 'n_9NQ3', 'G': 'n_IC11572_G_1_Q', 'B': 'n_IC11569_G_1_Q'}

def replaced_9h(x, y):
    for _, _, (lo, tl, tr) in GUNS:
        if L1 <= x <= L2 and lo <= y <= tl: return True
        if R1 <= x <= R2 and lo <= y <= tr: return True
    return False


# 6x/5a horizontal counter: the cheat sheet draws bit 0 (D0in->H1, XOR+NAND,
# active-low carry) and bit 1 (D1in->H2, XNOR+NOR) and shows bits 2..7 as
# copies of bit 1, with a lookahead AND (IC12585) into bit 4 whose drawn
# inputs miss H2.  Sheet 18 shows the real cells alternate polarity (H5#..H8#
# in the intermediate drawings), which the copies cannot express.  Patch:
# keep every latch / load / clear switch of the copies (timing as drawn) and
# replace only their sum/carry gates and the lookahead with a plain binary
# increment.  To be checked against sheet 18.
HCOUNT_GATES = ('IC12562', 'IC12563')       # sum, carry gate of the bit cell
HCOUNT_LOOKAHEAD = 'IC12585'


# SHRES serializer (sheet 78): gun bits 2/3 (shown on C7M20) and bits 0/1
# (shown on C7M10) each pass through a CDAC1/CDAC2 2:1 stream of port S and
# port M.  As drawn, all four rows use the same polarity (S on CDAC2, M on
# CDAC1), which makes the C7M20 half show M before S: the four SHRES pixels of
# a 7M cycle come out S.hi S.lo M.lo M.hi (Gray order), i.e. pixels p0 p2 p3 p1.
# The sprite-select terms (CNS2/CNS3 = sprite half BTR with pixels Q15/Q14 on
# the hi quarters, CNS0/CNS1 = BTL with Q13/Q12 on the lo quarters) say the
# intended order is S.hi M.hi S.lo M.lo = p0 p1 p2 p3, which needs the hi rows
# to have the opposite CDAC polarity.  The cheat sheet's own ZD output stage
# (IC11528/IC11530) has its two streams in opposite polarity.  So the gates of
# the bit-2 and bit-3 stream switches are swapped here.
STREAM_SWAP_9H = {('IC8303', 'CDAC1'): 'CDAC2', ('IC8304', 'CDAC2'): 'CDAC1',
                  ('IC8330', 'CDAC1'): 'CDAC2', ('IC8331', 'CDAC2'): 'CDAC1'}

# Sprite 0's drawn blocks, emitted as modules and instantiated for sprites 1-7
# (rects in cheat-sheet mm; clones placed by clone_spec included).
#   spr_ctl : 6a SPR0POS compare (SH1..8 vs H1..8) + 6c CTL SH0 vs H0, arm SR
#             latch (DATA write sets, CTL write clears), wired-NOR isSPR0 -> is_SPR0 (CAS2)
#   spr_data: 6d/6e SPR0DATA/DATB parallel->serial, S_HRES k-2 shift
SPRITE_BLOCKS = {
    'spr_ctl':  (-292.0, 555.0, -195.0, 850.0),
    'spr_data': (-262.0, 40.0, 100.0, 347.0),
}

# Joystick/mouse counters (4b/4c).  Only JOY1DAT bits 0-3 (H, y 330..520) and
# 8-11 (V, y 85..275) are drawn; JOY0DAT is a box.  Bits 2+ are an up/down
# ripple counter whose cells alternate polarity: cell A (bit 2 drawn) takes
# active-low inc_n/dec_n and gives active-high Cout_p/Cout_m, cell B (bit 3)
# the reverse.  Bits 4-7 / 12-15 = A,B,A,B chained; JOY0DAT = joy1's drawn
# counter (joy_lo) with M1->M0, JOY1DAT->JOY0DAT plus its own upper cells.
JOY_LO = [(-1612.0, 330.0, -1395.0, 520.0), (-1612.0, 85.0, -1395.0, 275.0)]
JOY_CELL_A = {'IC12622.G$1', 'IC12612.G$1', 'IC12605.G$1', 'IC12594.D', 'IC12596.B', 'IC12611.A',
              'IC12597.A', 'IC12597.C', 'IC12620.A', 'IC12616.C', 'IC12599.C'}
JOY_CELL_B = {'IC12623.G$1', 'IC12613.G$1', 'IC12606.G$1', 'IC12594.B', 'IC12624.A', 'IC12611.B',
              'IC12596.C', 'IC12625.D', 'IC12621.A', 'IC12617.C', 'IC12600.C'}

# CLXDAT (4h/4i): only row 0 (bit 0, MBPA.MBPB) is drawn; rows 1-14 are boxes
# with their two input labels on the left and D<k>out on the right.  Each row:
# AND(CB2, a, b) sets a NOR SR latch cleared by CLX_CLR, read through a 7405,
# CASIN and CLXDAT switches.  CB2 is common to all rows (Lisa collis: one EN).
CLX_CELL = {'IC12683.A', 'IC12663.A', 'IC12663.B', 'IC12664.A', 'IC12665.C', 'IC12666.C'}
CLX_ROWS = {1: ('S10C', 'MBPB'), 2: ('S32C', 'MBPB'), 3: ('S54C', 'MBPB'), 4: ('S76C', 'MBPB'),
            5: ('S10C', 'MBPA'), 6: ('S32C', 'MBPA'), 7: ('S54C', 'MBPA'), 8: ('S76C', 'MBPA'),
            9: ('S10C', 'S32C'), 10: ('S10C', 'S54C'), 11: ('S10C', 'S76C'),
            12: ('S32C', 'S54C'), 13: ('S32C', 'S76C'), 14: ('S54C', 'S76C')}
