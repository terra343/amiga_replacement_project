# Paula
Paula (MOS 8364) is the sound of the Amiga, and much else: four sound channels, the floppy disk, the serial port, the pots of joysticks and paddles, and all interrupts go through it.

# Status
Complete, and equal to the 8364R7 in simulation, transistor for transistor. **Not yet run on hardware.**

It is written in SystemVerilog for the iCE40HX8K and uses 31% of it. It is built with free software only: [Yosys](https://github.com/YosysHQ/yosys), [nextpnr](https://github.com/YosysHQ/nextpnr) and [IceStorm](https://github.com/YosysHQ/icestorm), and for the tests [Verilator](https://www.veripool.org/verilator/) and [Icarus Verilog](https://github.com/steveicarus/iverilog). `make` builds the bitstream, `make test` runs the tests.

[`src/paula.sv`](src/paula.sv) is the chip without its pins. It needs 16 clocks per colour clock and runs in any FPGA.

# Board
The pins are those of our [48-pin base design](../amiga48dip), v0.6, with these changes for Paula:

- Pin 27 is 5 V, pins 8 and 34 are ground.
- Sound goes through the buffers U7 (left, pin 31) and U8 (right, pin 30). The traces from these two pins to the FPGA, balls B14 and C12, have to be cut: the buffers put 5 V on them.
- The enables of both buffers should have pull-ups, so that they stay off until the FPGA has started.

What only a board can tell:
- **The clock.** It is made from CCK and CCKQ together, and the result is below the 10 MHz that the PLL of the iCE40 asks for. Our Denise runs on the same frequency, but gets it from one pin.
- **The pots.** They count twice as fast to make up for the lower input voltage of the FPGA. That is an estimate, and one number to change: `POT_RATE` in [`top.sv`](src/top.sv).
- **The sound.** The chip sends a current, the buffers a voltage. Loudness and the best resistor behind the buffers have to be found by ear and scope.

# Documentation
- [How it works](docs/DESIGN.md): the cycle, and each part of the chip
- [How it is tested](docs/TESTING.md)
- [What the layout showed](decap/README.md), with what the specification does not say
- [Specification](PAULA.pdf) by Commodore, and a [schematic](MOS%208364r7%20paula_schematic.png) of the 8364R7 from [6502.org](https://6502.org/forum/viewtopic.php?t=7681)

The older design is in the git history up to commit `7ef0208`. Nothing of it is used here. Thanks to Frederic Requin, on whose Paula it was based, and to Frank Wolf and ttlworks, who took the chip apart at 6502.org.
