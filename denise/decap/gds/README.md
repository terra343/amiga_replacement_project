# 8373R4 / 8372R3 layout check

The layout (Commodore's GDS) is extracted to a transistor netlist, simulated at switch level, and
compared with `src/ecs8373.v` on the same 163 schedules as `decap/sim/replay.py regress`. It is
independent of the 6502.org schematic, whose ZD and output stages needed guesses (`tools/fixups.py`).

`*.txt` is git-ignored, so the netlists (`denise.txt`, `agnus.txt`) are local only.

## Steps

    python3 extract.py <8373r4.gds> denise.txt 29,30      # needs the klayout module; Agnus labels: 13,14,15
    c++ -O3 -std=c++17 -o replay replay.cpp
    python3 simk.py logs                                  # layout simulation, all schedules, ~50 s
    mkdir v; cp -r ../../src ../../sim v/                 # the RTL under test
    bash bld.sh build && python3 den.py logs build        # RTL against the layout logs
    python3 hs2.py build                                  # rows that differ, with their BPLCON0 writes
    ./g.sh DEPTH NET...                                   # gate equations of a Denise net (f.sh: Agnus)

Extraction: a buried contact counts only where poly, diffusion and the contact overlap, and datatypes
0 and 1 are merged.

## Corrections found (applied to `src/ecs8373.v` and, through `tools/fixups.py`, to the schematic netlist)

1. Blank runs from H=$010 to $05D, not $030 to $07D. Burst ends at $052, not $072.
   Schematic: bit 5 of three comparators is drawn on the wrong row.
2. Burst changes half a C7M cycle earlier.
3. ZD changes to GAUD/blank together with RGB, not a lores pixel later.
4. SHRES pixels 3 and 4: priority looks only at the sprite lanes of the second pixel.
5. SHRES: all four pixels compare against PF2P. PF1P is never used, with dual playfield as well.
6. ZDCTEN: the keys of pixels 2 and 3 were crossed.
7. Entering SHRES switches the pads half a C7M cycle earlier.

2, 3 and 7 have one cause. The schematic leaves out an inverter between the C7M pin and the gates that make
C7M1, C7M2, CK1 and CK2, and swaps CDAC1 with its inverse, so those clocks run half a cycle off against
C7M10/C7M20. That is also why the testbenches used to need an inverted C7M. They now drive the pin as it is.

With the clocks right, the netlist and the layout agreed on four more points where the RTL was off:

- COLOR gates burst at the pad, not a stage earlier.
- GAUD written in the first half of a blanked pixel still shows in the second half.
- Leaving hires does not hold the M pixel (`hires_q` removed).
- Leaving SHRES: the fourth pixel of that cycle is not driven, the pin holds the third.

## Result against the layout: 1880 rows, 3095 reads

- RGB: 1833 rows agree. In 30 of the other 47, HIRES and SHRES are both set in the row: two shift
  paths of a shifter cell are then on at once and the bits fight. Not modelled. The other 17 start
  close after a BPLCON0 write (the pipeline delay), or carry on from the row before.
- ZD: 300 rows differ, most by 1 to 4 SHRES pixels at a register write (the register latches are open
  during the write). The long ones are mostly the RGB rows above. Not each one was traced.
- Burst: all rows agree.
- Known and left alone: when GAUD changes during blank, the chip's ZD follows the bus half a C7M cycle before
  the RTL, because its register latch opens before the write edge. The FPGA cannot trust D that early.
- CLXDAT: 277 reads differ. 160 are power-up values. Of the other 117, 104 have extra collision bits
  that fit a hazard: when one object ends on the pixel where another starts, the strobe goes off after
  the lanes have changed and the pair is latched. Adding it to the RTL leaves 16 differences.
  The strobe has a weak pull-up (W/L 4/7) on 3.4 mm of metal, so it is plausible on silicon, but it
  depends on analogue timing. Test on a real 8373: two sprites side by side without overlap, read
  CLXDAT. Not in the RTL.

Already right in the RTL and confirmed here: a strobe sets H to 2, VHPOSW, the "waiting word" bitplane
load, DENISEID $FFFC, the seven-stage CBL# delay, C7M polarity.

Stimulus rule: hold the data bus until CCK and C7M have both fallen. VHPOSW passes the live bus into
the counter, and data that changes between the two edges is loaded instead.
