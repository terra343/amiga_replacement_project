# Gary
Gary (CSG 5719) sits between the 68000 and everything else on the Amiga 500 and 2000: it decodes addresses, ends CPU cycles with /DTACK, lets the CPU onto the chip bus when Agnus does not need it, and handles reset and the motor of the built-in floppy drive.

# Status
Complete, and equal to the logic of the 5719R4 in simulation. **Not yet run on hardware.** Read the note about the Xander board below before you power one.

It is written in SystemVerilog for the iCE40HX8K on the [48-pin base design](../amiga48dip) (board "Xander") and uses 2% of it. It is built with free software only: [Yosys](https://github.com/YosysHQ/yosys), [nextpnr](https://github.com/YosysHQ/nextpnr) and [IceStorm](https://github.com/YosysHQ/icestorm), and for the tests [Icarus Verilog](https://github.com/steveicarus/iverilog) and [Verilator](https://www.veripool.org/verilator/). `make` builds the bitstream, `make test` runs the tests.

# Xander board v0.5: no ground
On the v0.5 Gerbers, no pin of the socket is connected to the ground of the board. Pins 1, 24, 40 and 48 end at their pads, on all four layers. The board needs:

| Pin | On the 5719 | On the board |
|---|---|---|
| 1, 24, 40 | ground | ground |
| 6, 17, 48 | 5 V | 5 V (48 is missing on v0.5) |

**Pin 48 is 5 V, although most pinouts online, and the notes on the board drawing, say ground.** Commodore's A500 Plus service manual (page 2-13) calls it Vcc3 and pin 40 GND3. In the layout pin 48 is a supply pad too, and it alone feeds a part of the chip that pins 6 and 17 do not reach. Tying it to ground shorts the supply. Pin 40 has no connection inside the 5719R4, but is ground on the socket.

# Documentation
- [How it works](docs/DESIGN.md): memory map, bus cycles, how the chip became an FPGA design
- [How it is tested](docs/TESTING.md)
- [What the layout showed](decap/README.md)
- [Specification](gary-specification.txt), corrected against the layout

The older design for a Xilinx XC9572XL is in the git history: `Gary.v` up to commit `9466b06`, schematic and Gerbers up to `bc74c03`.
