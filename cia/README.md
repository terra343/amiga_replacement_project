# CIA
The CIA (MOS 8520) gives the Amiga its ports, timers, clock and serial lines: two of them read the keyboard, the joystick buttons and the disk drives, drive the parallel port, and time most things that are not video.

# Status
Complete, and equal to the 8520R4 in simulation, transistor for transistor. **Not yet run on hardware.**

It is written in SystemVerilog for the iCE40HX8K and uses 11% of it. It is built with free software only: [Yosys](https://github.com/YosysHQ/yosys), [nextpnr](https://github.com/YosysHQ/nextpnr) and [IceStorm](https://github.com/YosysHQ/icestorm), and for the tests [Verilator](https://www.veripool.org/verilator/) and [Icarus Verilog](https://github.com/steveicarus/iverilog). `make` builds the bitstream, `make test` runs the tests.

[`src/cia.sv`](src/cia.sv) is the chip without its pins. It needs one clock of 20 MHz or more, with any phase to E, and runs in any FPGA.

# Board
The pins are those of our 40-pin base design v0.7, option C "CIA". It has a 100 MHz oscillator on ball P7. Drawing and Gerbers are in the git history: `git show 7cbb997:amiga40dip/AmigaDIP40s.pdf`.

- Pins 1 and 20 are ground and 5 V.
- Many free balls of the FPGA are tied to ground on that board. Do not drive a pin that is not in [`cia.pcf`](constraints/cia.pcf).
- Outputs reach 3.3 V, the pull-ups inside the FPGA are weaker than those of the 8520.

# Documentation
- [How it works](docs/DESIGN.md): the cycle, and what the chip does when software is fast
- [How it is tested](docs/TESTING.md)
- [What the layout showed](decap/README.md)
- [Specification](Specifications%20CIA.pdf) by Commodore, and a [schematic](MOS_8520r4_cia_schematic.png) of the 8520R4 from [6502.org](http://forum.6502.org/viewtopic.php?f=4&t=7368)

The older design, by Rodolphe de Saint Léger and based on [cia-verilog](https://github.com/niklasekstrom/cia-verilog) by Niklas Ekström, is in the git history up to commit `09e5159`. Nothing of it is used here. Thanks to both, and to the people at 6502.org.
