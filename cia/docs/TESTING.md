# How it is tested

```
layout of the 8520R4  ->  transistors  ->  tests.cpp, lockstep.cpp  <-  the FPGA design
               extract.py                        make chip-test
```

There is no model in between. The transistors themselves run in a simulator ([`nsim.h`](../decap/nsim.h)) that knows strong and weak devices, charge on a wire, and roughly how long each wire takes. Both sides are a [`Device`](../sim/device.h) with the pins of the chip, so the same program can test either.

## What the registers do
[`sim/tests.cpp`](../sim/tests.cpp): ports, timers, interrupts, TOD, the serial port, accesses in consecutive cycles. 48 checks, written as pictures of a pin over time or as register values. `make test` runs them on the FPGA design, `make chip-test` on the transistors. Both pass all of them, so the expected values are those of the real chip.

## Random software
[`decap/lockstep.cpp`](../decap/lockstep.cpp) puts both on the same pins. Software with changing habits uses all registers, often in consecutive cycles, while ports, CNT, SP, FLAG and TOD move and a reset comes now and then. All pins are compared twice per cycle, the data bus at every read.

Result: 13 million cycles, no differences. 18 errors put into the design on purpose were all found, the two rarest only in runs of 200 000 cycles.

## The pins
[`sim/top_tb.sv`](../sim/top_tb.sv) puts [`top.sv`](../src/top.sv) on the bus of a 68000, with an oscillator that has nothing to do with E and delays that vary within the data sheet. It looks at the data bus between accesses, the hold time of a read, open drain outputs, and bytes over CNT and SP in both directions. 7999 checks, no errors.

`make test-syn` repeats the register and pin tests with the netlist after synthesis. No errors.

| From | to | ns | limit |
|---|---|---|---|
| address | read data | 18 | 200 |
| E falling | end of read data | 50 to 80 | at least 50 |
| E falling | outputs | 75 | 460 |

The limits are those of the 2 MHz part, and the 1 MHz part for the hold time, in the [specification](../Specifications%20CIA.pdf).

## What this does not cover
- Two things at the same moment: a pin that changes just as E does, an edge on CNT, FLAG or TOD during a reset, a reset while a byte moves into the shift register. The chip itself can go either way there.
- Spikes on CNT, FLAG and TOD. The FPGA ignores what is shorter than 80 ns.
- The divide-by-4 in front of TOD. Nothing resets it, in the chip or here, so the test lines both up first.
- Real hardware: voltage levels, slow edges, the strength of outputs and pull-ups.
