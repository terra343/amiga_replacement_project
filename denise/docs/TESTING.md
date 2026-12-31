# How it is tested

```
   transistor netlist of the 8373R4   <--- decap/, from the 6502.org dissection, corrected
        |                                  with Commodore's own layout (decap/gds/)
        |
        | same register writes, all pins compared            make netlist-test
        v
   denise.sv and top.sv with real pin timing
        |
        | signatures of all pins                             make test
        v
   every later change to the design
        |
        | place and route, clock speed                       make
        v
   denise.bin  ---->  a real Amiga
```

**`make test`** needs only what is in the repository and takes under a minute:

- *lint*: Verilator with all warnings.
- *stress*: `sim/stress_tb.sv` throws half a million pseudo-random transfers at the design and prints
  a signature of all pins for every 100 lines, compared with `sim/stress.golden`. The first line that
  differs says where to look. The signatures were made with the previous implementation, not this one.
- *demo*: draws `build/demo.ppm`, stripes and sprites in three resolutions. The source shows
  what Agnus sends for a picture.

**`make netlist-test`** compares with the netlist of the original chip: 1880 lines in 163 random schedules, RGB, ZD,
burst and register reads. It needs the netlist's stored output in `decap/sim/regress/`, which is not in git;
`decap/sim/replay.py` makes it, slowly. ZD may differ for two pixels next to a write to BPLCON0
or 3, where the result depends on gate delays in the chip.

The second half of it (`sim/pins_tb.sv`) runs the whole `top.sv` with the bus timing of the data sheets
and garbage on the pins outside the guaranteed times.

**`make replay TRACE=file`** plays a trace recorded from vAmiga (`sim/prepare_vamiga_trace.rb`).

**`sim/grab.py`** saves pictures from a USB frame grabber on the real machine.

## When something is to change

1. A clean-up that should change nothing: `make test` must pass as it is.
2. A change in behaviour: `make netlist-test` must pass, then `make golden` stores new signatures.
3. If the netlist and a real Amiga disagree, the Amiga is right. Say so in a comment, as `LOAD_RACE` in
   `src/bitplanes.sv` does.
