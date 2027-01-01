# What the layout of the 8520R4 showed

Extracted from Commodore's layout. The layout and the netlist are not published; `*.txt` and `*.v` in this folder are ignored by git.

    python3 extract.py <8520r4.gds> cia.txt 30,32     # needs the klayout module
    make -C .. chip-test

NMOS like Denise: 4958 transistors, 1455 of them depletion loads, on 2504 nets. All pads and many nets have names in the layout.

| | |
|---|---|
| [`extract.py`](extract.py) | layout to transistors |
| [`nsim.h`](nsim.h) | simulator for the transistors |
| [`chip.h`](chip.h) | the chip as seen from its pins |
| [`lockstep.cpp`](lockstep.cpp) | chip and FPGA design side by side |

## Pins
- PA and PB drive both ways and have weak pull-ups.
- CNT and SP are open drain with weak pull-ups, FLAG and TOD are inputs with pull-ups. CNT, FLAG and TOD have Schmitt triggers.
- `/IRQ` and `/PC` are open drain without a pull-up.

## Not in the specification
- **TOD**: the carry into bit 12 comes four cycles late. $000FFF is followed by $000000, then $001000. The counter stands still after a reset. Nothing resets its divide-by-4.
- **Timers**: an underflow takes the place of a count and the counter never stands at 0 when it counts every cycle.
- **One-shot**: the write to the high byte that starts a timer also protects it from being stopped by an underflow, until the load is done.
- **ICR**: an interrupt in the cycle of a read is kept. `/IRQ` comes back when E rises.
- **/PC**: in the third cycle after the access, and left out if there was one two cycles before.
- **Serial port**: received bits are inverted inside the shift register. Change the direction in the middle of a byte and what was in there can be read from SDR, inverted or not depending on where it came from.
- **Serial port**: a change of direction sets the serial interrupt flag if a byte was under way.
- Accesses in consecutive cycles, see [DESIGN.md](../docs/DESIGN.md#two-accesses-in-a-row).
