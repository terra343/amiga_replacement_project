# 8373R4 dissection → Verilog

Converts sheet 1 ("cheat sheet", the final one) of the 6502.org / ttlworks
8373R4 Super Denise dissection
(`../8373r4_dissection/0/8373r4_0_cheatsheet_first_pass.sch`, the newest save;
`8373r4_dissect.sch` is older and has the H0..7/D0..7 labels of the window
comparators in the wrong order) into a switch-level Verilog netlist.

The dissection is the work of Frank Wolf and ttlworks and is not in this repository. To
regenerate the netlist, get the files from
[their thread](https://6502.org/forum/viewtopic.php?t=8947) and unpack them as
`denise/8373r4_dissection`. The generated `gen/*.v` are included, so the simulations run without them.

    make            # regenerate gen/*.v + gen/report.txt, compile with iverilog
    make sim        # register-write, bitplane shifter and scanline tests

Output is **Icarus-only** (uses `tranif1`, `rtran`, drive strengths). It is a
faithful netlist for simulation and study, not something to synthesise. A
logic-recovery pass (pass-transistor networks → muxes/latches) comes later.

## How the schematic is drawn (what the tools have to undo)

* **Parts are real Eagle parts with standard semantics**; the German (DIN) symbols
  don't matter — the deviceset says what the gate is: `74*04` NOT, `74*00`
  NAND, `74*02/27`, `4002`, `4078` NOR, `74*08/11/21` AND, `74*32`, `4075`,
  `4072` OR, `74*86` XOR, `4077` XNOR, `74*05/07/01` open drain, `74*125`
  tristate with active-low OE, `74*1G373` transparent latch (Q follows D while
  C=1), `74AC11238` 3→8 decoder, `MAX4613 SW_NO` = NMOS pass transistor
  (P$3 is the gate), `SPDT` = 2:1 pass mux (A=0 → NC, A=1 → NO), `R` = load /
  pull-up / series resistor. Diodes and caps are pad protection / bias
  generator and are not modelled.
* **Eagle net names are meaningless.** Every stub drawn off a bus got the bus's
  name (`DIN1`, `B$170` …), so Eagle merges hundreds of unrelated stubs. Each
  Eagle *segment* is treated as its own node.
* **Signal names are plain text** on layer 91 (green), not net labels. Each
  text is attached to a wire by geometry (`netbuild.py`): wires that end in line
  with the text first; otherwise the nearest wire, scored in the text's own frame
  (labels sit on the baseline side; wires crossing past the text's end lose).
* **Some names are local**: reused in duplicated blocks (joystick counters,
  `inc#`, `Cout2+`…) or on both sides of a pad driver (`ZD#`). A name that would
  short two drivers is merged only within a 150 mm cluster.
* **Block pins**: text just inside a drawn box, where the wire ends on the box
  edge, is a pin name of a black-box block (colour RAM, decoders) and does not
  merge with other block pins.
* **Decoder matrices** (circles on row/column crossings) are pull-down
  transistors: column low while row high. All 60 register decode columns check
  out against the register map (BPLCON0=$100, SPR0POS=$140, …), and the four
  horizontal comparators decode $40, $52, $10, $5D. (Three of them are drawn
  with bit 5 on the wrong row, as $72, $30, $7D; corrected from the layout.)
* **Shorthand cells**: one fully drawn template cell, the other bits as empty
  boxes showing only their wires. `clone.py` copies the template's parts into
  each box, pairing boundary crossings per side in order. Only families listed
  in `tools/clone_spec.py` are expanded, and each was checked by looking at the
  resulting net names (e.g. BPLCON0 copies come out as SHRES GAUD COLOR DPF HAM
  BPU0-2 HRES on D6, D8..D15).

## Status

Runs end to end in Icarus. The full-chip tests in `sim/` drive an Agnus-like
bus (RGA latched while CAS is high, data in the following CAS-low half) at
real 7.09 MHz clocks. `make sim` runs:

* `tb_chip`: register writes (BPLCON0/2 decode);
* `tb_bplshift`: the bitplane shifters as a unit (lores/hires/SHRES strobes
  shift by 1/2/4);
* `tb_joy`: mouse counters through a 74LS157 model (Q phase on the pin while
  CAS# is high, pins active low). Checks up/down counts and wraps on all four
  counters, JOYTEST loading bits 15..10/7..2, and the carry into bit 2 (9 checks);
* `sim/check.py`: 61 self-checking scanlines against a reference model, all
  passing (`check.py bpl|spr|clx|b3|zd` runs one group).
  * 18 playfield tests: lores with 1/5 planes (all 32 registers), EHB, HAM6,
    DPF with both priorities, hires with 1/4 planes and DPF, SHRES with 1/2
    planes, and BPLCON1 scrolling of PF1/PF2 in lores, hires and DPF.
  * 15 sprite tests (HRM rules, absolute position checked against the window
    edge): sprite 0 and odd HSTART, all 8 sprites, sprite/sprite priority,
    attached pairs 0/1 and 6/7, clipping at both window edges, single
    playfield PF2P = 0..4, a 5-plane playfield over the N bank, DPF with
    PF1P/PF2P/PF2PRI, hires.
  * 10 collision tests (CLXDAT read after one line, then read again to check
    it clears to $8000). Model: HRM bit layout plus what the vAmigaTS
    Sprites/collision photographs show. Bit 15 reads 1. Nothing is detected
    outside the window. ENSP gates the odd sprites. An empty ENBP set matches
    everywhere. Single-playfield "odd" collisions need the even planes to
    match too (sprcoll8). Covers playfield hit/miss, CLXCON 0, sprite pairs,
    single vs dual playfield, and border sprites (sprcollbrd1/2 analogues).
  * 3 BPLCON3 tests: BRDRBLNK makes the border black only when BPLCON0
    ECSENA is set; colour 0 inside the window is kept.
  * 15 ZD (genlock) tests against Lisa's vdout function, logged with `+zd`.
    Every window sample is checked against the model at the RGB alignment.
    Border and blanking are checked as a whole. Covers lores 1/4 planes,
    hires, SHRES 1/2 planes, GAUD, ZDBPEN with ZDBPSEL 1/2/3 (lores and
    hires), ZDCTEN (colour bit 15), BRDNTRAN, ZDCLKEN (35 ns half periods
    everywhere), and ECSENA gating of BPLCON3.

The display window was checked by hand. DWIN opens at H = DIWSTRT and closes
at H = DIWSTOP ($81/$91, $1C1/$1A1), and display starts at the first BPL1DAT
written inside the window.

**SHRES, as the chip does it.** The four pixels p0..p3 of a 7 MHz cycle
address two read ports of COLOR00-15: S = reg[p2*4+p0] and M = reg[p3*4+p1].
They come out as S.hi, M.hi, S.lo, M.lo, where .hi/.lo is the gun's bits 3:2
or 1:0 shown doubled. A hires-wide sprite pixel covers p0+p1 (the .hi
quarters) or p2+p3 (the .lo quarters), and that is how the CNS sprite selects
are wired. UAE pairs p0/p1 and p2/p3 into one register instead. The two agree
for palettes where reg[b*4+a] holds colour(a) in bits 3:2 and colour(b) in
bits 1:0. They differ otherwise; e.g. a $111 border comes out 0,0,5,5 per
SHRES pixel here.

**Joystick/mouse counters.** Only JOY1DAT bits 0-3 and 8-11 are drawn;
JOY0DAT is a box. Bits 1:0 are the sampled pins: X1 = ~HQ pin, X0 = HQ ^ H,
i.e. HRM's X1 = HQ with active-low pins. Bits 2+ count the 3->0 (EDGA->LOW)
and 0->3 wraps. The counter cells alternate polarity (cell A: active-low
inc/dec in, active-high carries out; cell B the reverse). `gen/blk_joy.v`
holds `joy_cell_a`/`joy_cell_b` (bits 2/3 as drawn), chained A,B,A,B for
bits 4-7 and 12-15, and `joy_lo` (joy1's drawn counter), instantiated for
JOY0DAT with M1->M0. JCW = SR latch IC12658: set by cJOYTEST, cleared by CAS1.

**Collisions.** Only CLXDAT row 0 (bit 0) is drawn. Each row is
AND(CB2, a, b) setting a NOR latch that CLX_CLR (the CLXDAT read delayed by
2x7M) clears, read through a 7405. Rows 1-14 are copies (`gen/blk_clx.v`)
with the inputs written beside each box. CB2 = CBD & C7M2 gates every row, as
in Lisa's collis. MBPA = even-plane match; MBPB = odd-plane match in DPF, but
all-planes match in single-playfield mode, which is the sprcoll8 oddity.
CBD opens on the BPL1DAT write, before the first word is out of the shifter.
So a window that opens on the first fetched pixel matches the zeros there
(`clx_dataedge`, CLXDAT $8001 with planes all ones: netlist behaviour, no
hardware reference).

**BPLCON3.** Four latches, all gated by ECSENA: EXTBLKEN (SPDT IC12238
switches the blank source to the CBL# pad), ZDCLKEN, BRDNTRAN and BRDRBLNK.
There is no BRDSPRT bit, as expected for ECS.

**ZD (genlock key).** Behaves as Lisa's vdout: ZD = ZDCLKEN ? 14 MHz clock :
blank ? GAUD : ZDPIX. In the window ZDPIX = (ZDBPEN & plane[ZDBPSEL]) |
(ZDCTEN ? colour bit 15 : pixel = 0); in the border ZDPIX = ~BRDNTRAN (and
COLOR00 bit 15 under ZDCTEN). ZD high = transparent. Four pixel streams
(8JQ0..3 = p0..p3) are retimed like the RGB serializer and switched onto a
dynamic output node: stream C once per 7M in lores, C and D in hires, all
four in SHRES (9OQ1). ZDCLKEN forces the streams to 0101, which gives the
clock. Pixel ZD lands on the same sample as RGB, and so does the switch to GAUD at
both ends of blank. The colour RAM keeps bits 15/14 as T1/T2. Under ZDCTEN, SHRES
p0/p2 use the S port's T1/T2 and p1/p3 the M port's.

**Sprites.** Only sprite 0 (6a-6f) and sprite 4's data are drawn. Sprite
0's control (6a POS compare, 6c CTL/SH0 compare, arm latch) and data cells
(6d/6e, bits 2..15 cloned) are emitted as modules (`gen/blk_sprite.v`
`spr_ctl`, `spr_data`) and instantiated for sprites 1-7. Sprites 4-7 get
S_HRES = 0 (sprite 4 as drawn has no SHRES switch). The 30 undrawn register
clockogators are generated like R3334. Position: HSTART $80 lands on the first
pixel of the standard $81 window (HSTART = DIWSTRT.h - 1, the usual OCS rule).
In DPF the chip picks the front playfield first (PF2PRI) and compares the
sprite pair only with that playfield's PFxP (the APFP/BPFP selects), which
settles the HRM's cyclic cases. SHRES sprites (seen, not yet tested): 16 hires
pixels wide, C4 = SPRxCTL bit 4 shifts by one SHRES pixel, and sprites 4-7
are replaced by sprite 0-3's second pixel stream. The colour is 16 + 4*b + a
for adjacent hires pixels a, b through the S/M addressing, so a solid value v
shows COLOR(16 + 5v) for every sprite: the pair number drops out. A half whose
own pixel is 0 shows COLOR00's half instead: (1,0) gives hi(N) then lo(COLOR00)
(checked with every mixed pair via sim/replay.py, see PIPELINE.md).

Expanded shorthand: D-bus and RGA pads, BPLCON0/2/3, CLXCON, SPR0POS,
SPR0DATA/B, SPR4DATA/B, the sprite 0-2 SHRES selects, BPL1-6DAT and the
shifters, the horizontal counter, and the DIWSTRT/DIWSTOP comparator rows
(only bit 0 is drawn). Modelled behaviourally:
* the 8 hand-drawn muxes (`lib/primitives.v` mux4/mux8; input 0 = top circle);
* the colour RAM (`lib/colour_ram.v`: N = COLOR16-31, S and M = two read
  ports of COLOR00-15);
* clockogator gate resistors (`bootstrap`).

The 9h colour output is taken from detail sheet 78 (`gen/blk_9h_gun.v`, one
instance per gun), because the cheat sheet draws only part of it.

Corrections to the drawing, all in `tools/fixups.py` / `tools/replace_spec.py`
and tagged "see fixups" in the netlist. Each was forced by a test failure or
a timing contradiction, and each needs a second opinion:

* bitplane slave latches on C7M1 rather than the drawn C7M2 (otherwise the
  shift races through; this matches Lisa's BPBIT);
* the DIWSTRT/STRHOR/DIWSTOP decoder inputs to the clockogators are rotated.
  The stop comparator is the one with H8 legacy rule = 1, DIWHIGH bit 13, and
  it sets the border flag. STRHOR is the strobe ORed with STREQU/STRVBL into
  the H counter reset;
* the SHRES serializer: the gun bit 2/3 CDAC streams need the opposite
  polarity to the bit 0/1 streams (S before M in both 7M halves). As drawn,
  all four rows are alike, which gives the pixel order p0 p2 p3 p1. The cheat
  sheet's ZD stage does have opposite-polarity streams;
* HAM:
  * the XC0..3 latch labels are numbered the other way round from sheet 78's
    gun rows, so as drawn the data is bit-reversed;
  * green and blue need their own "modify" select (decoder y3/y1); only red's
    is labelled;
  * the B6 control path is missing the C7M2 stage that the B5 path has, so it
    runs one pixel early;
* BPLCON2 latch outputs are inverted (one `not` per bit after the latch).
  This one change fixes three things. (a) The PFxP 74238 decoders use only
  Y3..Y7, and IC11973 decodes PF2P = 0/1: both need the complement. As drawn,
  a pair was in front iff pair < 7 - PFxP. (b) PF2PRI reaches the
  PF2-in-front terms through inverter IC11983.A. (c) KILLEHB reaches the EHB
  suppress OR through IC11983.D. (b) and (c) were inverter bypasses before;
  they are as drawn now;
* sprite match latch IC12430 (isSPR0 -> is_SPR0) on C7M2, not the drawn CAS2.
  On a full CCK phase every match loads the cells twice (17-pixel sprite),
  and an odd HSTART never loads. Lisa likewise uses a one-pixel start pulse
  (horiz/sprcmp SS, sprite/spclk ST);
* lores N-bank address: CNA = CNI | sprite index, with CNI = lores & planes
  1-4 and nothing removing it under a sprite (a sprite over colour k showed
  (16+i)|k). CNI is also gated with "playfield in front" (n_8H_Q2, latched with
  the sprite-in-front N-bank select n_8D_Q2). With PFxP <= 4 this equals "no
  sprite in front"; with an invalid PF2P (5-7) nothing is in front, so a lores
  plane-5 pixel reads COLOR16: the OCS/ECS "SWIV" quirk WinUAE emulates
  (drawing.cpp decode_denise_specials). An earlier gate ~n_8D_Q2 missed it;
* HIRES + SHRES (`fixups.HRES_GATED`): as drawn both shift taps drive the
  plane cells (contention). Lisa (horiz/pfscmp) gates every hires term with
  ~shres, so HRES is ANDed with ~SHRES at its latch: SHRES wins;
* label typos joined (`fixups.ALIASES`): Din<k> = D<k>in in the sprite data
  cells; S1E/S3E/S5E/S7E = the CLXCON ENSP1/3/5/7 latches;
* label fixes in the joystick copies (`fixups.LABEL_AT`): the M0V sampler's
  M0VA/M0VB are swapped (they shorted M0VA); M0VEDGA -> M0HEDGA and
  M1HSZEP -> M1HSTEP in the encoder copies;
* missing pull-ups (`fixups.MISSING_PULLUPS`): decoder column JOY1DAT, and
  D15out (the read bus pull-ups R3362..R3428 stop at D14out; CLXDAT bit 15
  reads 1 on real chips);
* the ZD select clockogators' C7M20 rail has a gap below IC11520
  (`fixups.EXTRA_LABELS`). The lower piece floated, and with it every ZD
  source select. By the clockogator pattern it is C7M20;
* the hand-drawn muxes are read top circle first. With the inverted BPLCON2
  latches, ZDBPSEL = 0 then picks BP1, and the 9O ZD source selects give
  Lisa's function as drawn, except 9OQ1 (`fixups.MUX_PERM`). That box is
  drawn as if its S0 were inverted, which would leave the SHRES path on in
  every mode and while blanked;
* the 8I ZD plane-select muxes' selects are labelled ZDPSEL0..2 and had no
  driver (`fixups.ALIASES` -> ZDBPSEL0..2). The report now lists undriven mux
  selects/inputs, which the load-based check missed;
* ZD SHRES serializer: the C7M10 half sends A (p3) before B (p2), because CDAC
  runs the other way round in that half (the RGB serializer has the same
  problem). The 8JQ2/8JQ3 data inputs are swapped (`fixups.PIN_RENAME`), so
  the timing and the ZDCLKEN forcing gates stay as drawn;
* ZDCTEN key bits: p0 took MT1 and p1 took ST1 (IC11946/IC11947). By the S/M
  addressing p0 needs ST1 and p1 MT1. As drawn, a lores/hires pixel's key
  never reached ZD (CMA = 0 outside SHRES).
* sheet 78's XC/SR SPDT is drawn the other way round from the cheat sheet; the
  cheat sheet is followed;
* the H counter carry chain (copies of bit 1 alternate polarity, lookahead
  input missing) is replaced by a binary ripple;
* 8H_Q0..3 are joined across the undrawn blue bus;
* the colour RAM write decoder as drawn cannot reach COLOR16-31 and is not
  used.

Still open:

* ZD not yet tested: sprites (their key comes from the N bank's T bits),
  ZDCTEN in hires/SHRES, and the phase of the ZDCLKEN clock against the
  pixels;
* not yet tested: EXTBLKEN (needs a CBL# pad model), the SHRES
  sprites' C4 shift, DIWHIGH, the STREQU/STRVBL/STRLONG
  strobes (tb_line sends only STRHOR), and
  absolute scroll position (the tests repeat one word, so only the PF1/PF2
  relative delay is checked);
* the `S1C7` = `S7C1` label conflicts (see `gen/report.txt`);
* the only undriven nets left are the D inputs of the three dead latches
  IC13269/70/71 (no loads).

## Files

* `tools/eagle.py` — Eagle XML model, pin coordinates
* `tools/geom.py` — sheet geometry, text boxes
* `tools/netbuild.py` — segment nodes, label attachment, local names, block pins
* `tools/matrix.py` — decoder matrix circles → pull-down transistors
* `tools/rects.py`, `tools/clone.py`, `tools/clone_spec.py` — shorthand cells
* `tools/autoclone.py` — proposes template/copy families (review before adding)
* `tools/emit.py`, `tools/check.py` — Verilog emitter, driver/short checks
* `tools/muxes.py` — hand-drawn muxes; `tools/fixups.py`, `tools/replace_spec.py` — corrections, sheet-78 9h block
* `tools/cone.py` — driver-cone tracer for a generated netlist (`-probe` writes a $display probe)
* `lib/primitives.v` — latch, 3→8 decoder, muxes, bootstrap, charge keepers (Icarus has no `trireg`)
* `lib/colour_ram.v` — behavioural colour RAM banks
* `sim/tb_chip.v`, `sim/tb_bplshift.v`, `sim/tb_line.v` — tests; `tb_line` takes plusargs
  (`+bplcon0..2= +stride= +planes= +fill= +fill2..6= +diwstrt= +diwstop= +c0..c31= +samp=`,
  sprites `+s<n>pos= +s<n>ctl= +s<n>data= +s<n>datb=`, written every line)
* `sim/check.py` — reference colour model + self-checking scanline suite (`python3 -I sim/check.py [-v] [test…]`)
* `sim/replay.py`, `sim/tb_replay.v`, `../sim/replay_tb.v` — lockstep replay of one register
  schedule into this netlist and into `src/denise.sv`, with a per-row pixel comparison. Schedules
  come from a vAmiga trace (`trace`), synthetic horizontal scrolling (`scroll`) or the
  SHRES/blank/BRDRBLNK set (`ecs`); compared at 28 MHz.
  `sim/spralign_setup.txt` restores the setup writes the stored spralign trace lacks.
  `replay.py regress` checks denise.sv against all stored netlist logs, `replay.py pins` checks the
  whole FPGA top at its pins (`../sim/pins_tb.v`).  See PIPELINE.md.
* `PIPELINE.md` — what gates bitplanes and sprites (window, BPL1DAT arm, scroll compare, sprite
  start), measured alignment, and the differences to our design found by replay.
