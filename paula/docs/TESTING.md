# How it is tested

```
layout of the 8364R7  ->  transistors  ->  tests.cpp, lockstep.cpp  <-  the FPGA design
               extract.py                        make chip-test
```

There is no model in between. The transistors themselves run in a simulator ([`nsim.h`](../decap/nsim.h)) that knows strong and weak devices, charge on a wire, and roughly how long each wire takes. Both sides are a [`Device`](../sim/device.h) with the pins of the chip, so the same program can test either.

## What the registers do
[`sim/tests.cpp`](../sim/tests.cpp): interrupts, serial port, sound with and without DMA, modulation, reading and writing a disk, pots. 46 checks, written as pictures of a pin over time or as register values. `make test` runs them on the FPGA design, `make chip-test` on the transistors. Both pass all of them, so the expected values are those of the real chip.

## Random software
[`decap/lockstep.cpp`](../decap/lockstep.cpp) puts both on the same pins. Software with changing habits uses all registers, often in consecutive cycles, while a disk turns at changing speed, someone talks on RXD, pot and interrupt pins move, and resets come now and then. All pins are compared four times per cycle, the sound as the number the converters get, the data bus whenever Paula has it.

Result: 120 runs of 80 000 cycles, 9.6 million in all and with 3130 resets, no differences.

22 errors put into the design on purpose were all found: 16 in runs of 8000 cycles, 4 in runs of 40 000, and 2 only in runs of 80 000. The last two were real ones, found that way before they were fixed.

## The pins
[`sim/top_tb.sv`](../sim/top_tb.sv) puts [`top.sv`](../src/top.sv) on the chip bus with the times of Agnus, and with the PLL in five places against CCK. It looks at the data bus between accesses, interrupts, pot pins, bytes from TXD to RXD, a sync word from a disk, and the average of each sound pin for samples from -128 to 127. 15294 checks each, no errors.

`make test-syn` repeats the register and pin tests with the netlist after synthesis. No errors. The design may run at 83 MHz and needs 57.

## What this does not cover
- Two things at the same moment: a pin that changes just as a clock does. The chip itself can go either way there.
- An access that Agnus cannot make: a write to AUDxPER or AUDxVOL in a disk slot. On the chip it can disturb the word on the bus.
- Real hardware: the PLL on CCK and CCKQ, voltage levels, the pots, and how it sounds.
