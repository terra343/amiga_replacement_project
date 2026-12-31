# License
Denise re-implementation is free software; you can redistribute it and/or modify it under the terms of the GNU General Public License as published by the Free Software Foundation; either version 3 of the License, or (at your option) any later version.

Denise re-implementation is distributed in the hope that it will be useful,but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

See the [GNU General Public License](http://www.gnu.org/licenses/) for more details.

(c) Copyright 2011, 2012 Frederic Requin

(c) Copyright 2025, Renee Cousins, The Buffee Project

# Denise
Denise is the display chip of the Amiga. It is known to be stateless and does not require reset. There are three main variations of Denise; OCS Denise, ECS Denise and in the AGA era was expanded to 32-bit and renamed Lisa.

# Status
At this point, Denise is a functionally complete Super Denise.

It is written in SystemVerilog and built with free software only: [Yosys](https://github.com/YosysHQ/yosys), [nextpnr](https://github.com/YosysHQ/nextpnr) and [IceStorm](https://github.com/YosysHQ/icestorm), and [Verilator](https://www.veripool.org/verilator/) for the tests. `make` builds the bitstream, `make test` runs the tests.

# Documentation
- [How it is built](docs/ARCHITECTURE.md): what Denise does, the blocks, why it is not a copy of the chip. Start here.
- [Clocks, bus and pipeline](docs/TIMING.md)
- [From bits to colours](docs/PIXELS.md): bitplanes, sprites, priority, SHRES, HAM, genlock
- [How it is tested](docs/TESTING.md)
- [The netlist of the original chip](decap/README.md) and [what was learned from it](decap/PIPELINE.md)

## Credits
The ECS video path is based on the transistor level dissection of the 8373R4 Super Denise by **Frank Wolf** and **ttlworks**, published on the 6502.org forum: [Amiga 8373R4 Denise dissection](https://6502.org/forum/viewtopic.php?t=8947). Our thanks to both of them; an exact Super Denise would not have been possible without their work.

Their top level schematic is included here as [MOS 8373r4 denise_schematic.png](MOS%208373r4%20denise_schematic.png). It is their work, not ours, and is not covered by this project's license. For the full dissection, please see the thread.

Additional logic verification was performed against the Lisa schematics files where needed and tested pathologically against the [vAmiga Test Suite](https://github.com/dirkwhoffmann/vAmigaTS). Where differences between systems existed, we simply picked what seemed like the most logical. This may mean slight differences in how Super Denise works in ALL systems.

## Denise OCS/ECS "Super Denise"
This is a drop-in replacement for Amiga 1000 and early Amiga 500 and 2000 machines. This supports
- It can interface with a real Amiga OCS/ECS HW
- It uses the 7 MHz clock (C7M) to generate a 56 MHz master clock, the only clock in the design
- The position within a colour clock is counted, in step with the CCK pin
- Data bus (DB) is latched one cycle after address bus (RGA)
- The design does not have (nor needs) a reset input
- The design uses strobe cycles for the vertical blanking and lines lengths
- The design size is currently ~19% of an iCE40 HX8K (and half of its block RAM)
- Supports original chip set modes, including HAM and Enhance Half Bright
- Quadrature (mouse) decoding of both mouse inputs (MxH/MxV)
- 32-colour look up table with dual port memory (CLUT)
- Planar bit plane and sprite output with dual-playfield
- ECS: Super-hires, Custom and Productivity modes
- ECS: Hires sprites and fine sprite positioning
- ECS: New Genlock Modes
