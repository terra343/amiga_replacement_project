# How this Denise is built

This is the place to start. It says what the chip does, how the design is divided, and why it is not
a copy of the original's circuits. [TIMING.md](TIMING.md) covers clocks and pipeline,
[PIXELS.md](PIXELS.md) how a pixel gets its colour, [TESTING.md](TESTING.md) how we know it is right.

## What Denise does

An Amiga's picture is made by two chips. **Agnus** knows where the beam is and fetches picture data
from memory. **Denise** gets that data a word at a time, turns it into pixels, and puts 12-bit colours
on its pins.

```
              +---------+   RGA: which register    +----------+
              |         |------------------------->|          |---> RED, GRN, BLU (4 bits each)
              |  Agnus  |                          |  Denise  |---> ZD     genlock
              |         |---.                      |          |---> BURST  colour burst
              +---------+   |                      +----------+
                            v                        ^  ^   ^
   chip RAM  <=========== DB, 16 bits ===============+  |   +--- CCK, C7M  clocks
                                                        |
                                            mice and joysticks
```

Everything reaches Denise as a **register write**: control bits and colours from the CPU or the copper,
bitplane and sprite data from DMA. It cannot tell them apart and does not need to. It has no
frame buffer, no vertical counter and no reset. If Agnus stops sending, it shows the background colour.

A picture is made of

- a **playfield**: up to six *bitplanes*. Pixel *n* of the picture is bit *n* of each plane, taken
  together as a number. In *dual playfield* mode the planes are split into two pictures, one in front
  of the other;
- eight **sprites**: 16 pixels wide, two bits per pixel, placed anywhere;
- a **palette** of 32 colours that turns these numbers into colours;
- the **border** around it all, in the background colour (number 0).

## Words

| Word | Meaning |
|---|---|
| CCK | colour clock, 280 ns. The bus does one transfer per CCK |
| **cell** | half a CCK, 140 ns. The unit everything in the video path moves in |
| lores, hires, SHRES | one, two or four pixels per cell |
| p0, p1, p2, p3 | the quarters of a cell, left to right. Lores has only p0; hires p0 and p1 |
| slot | clock within a cell, 0 to 7 |
| step | clock within a CCK, 0 to 15 |
| hpos | horizontal position, in cells. It goes from 2 to about 455 in a line |

## Blocks

```
 pins                                         denise.sv
 ----       +------------------------------------------------------------------------------+
  RGA ----->| bus_interface --+-- regs: writes to flip-flops ----> all blocks              |
  DB  <====>|       ^         +-- rams: the same, one clock later --> block RAMs           |
            |       | reads                                                                |
  M0,M1 --->| mouse_ports     collisions <-------------------.       control_registers     |
            |                      ^                         |          | BPLCON0-3        |
            |                      | display                 |          v to all of these   |
  CBL ----->| beam ---- hpos ---+--|------> bitplanes --+----+                             |
            |  |                |  |                    |    |                             |
            |  |                +--|------> sprites ----|--+-'                             |
            |  |                   |                    |  |                               |
            |  |                   |                    v  v                               |
            |  +--- display -------+----------------> layer_priority   who is in front     |
            |  |                                        |                                  |
            |  |                                        +---------------.                  |
            |  |                                        v               |                  |
            |  |                                    colour_select       |  which colours   |
            |  |                                        | 3 addresses   |                  |
            |  |                                        v               |                  |
            |  |                                    palette ----------. |                  |
            |  |                                        | 3 colours   | |                  |
            |  |                                        v             | |                  |
            |  |                                    colour_mixer      | |  HAM, half-brite |
            |  |                                        | 2 colours   v v                  |
            |  |                                        v           genlock ---------------|--> ZD
            |  +--- blank, long_line ---------------> pixel_output ------------------------|--> RGB
            |  +--- burst -----------------------------------------------------------------|--> BURST
            +------------------------------------------------------------------------------+
```

`denise.sv` is only wiring, in this order.

| File | Job | Registers it owns |
|---|---|---|
| `top.sv` | the FPGA's pins | |
| `pll.sv`, `cck_sync.sv` | the 56 MHz clock, and counting it in step with CCK | |
| `denise.sv` | the chip | |
| `dn_pkg.sv` | shared types, register addresses | |
| `bus_interface.sv` | register bus | DENISEID |
| `control_registers.sv` | mode bits | BPLCON0 to 3 |
| `mouse_ports.sv`, `quadrature_counter.sv` | four counters | JOY0DAT, JOY1DAT, JOYTEST |
| `beam.sv` | horizontal position; blank, window, burst | STRxxx, VHPOSW, DIWxxx |
| `bitplanes.sv` | words to pixels | BPL1DAT to BPL6DAT |
| `sprites.sv`, `sprite_bank.sv` | the same for sprites | SPRxxxx |
| `collisions.sv` | what touched what | CLXCON, CLXDAT |
| `layer_priority.sv` | what is in front | |
| `colour_select.sv` | colour numbers | |
| `palette.sv` | colours | COLOR00 to 31 |
| `colour_mixer.sv` | HAM, extra half-brite | |
| `pixel_output.sv` | cell to pins | |
| `genlock.sv` | transparency | |
| `sr_latch.sv` | small helper | |

A block that owns a register watches the bus for it. There is no central register file, so all there is
to know about, say, sprites is in the two sprite files.

## What is different from the chip

The goal is the same pins at the same time, not the same circuit. An NMOS chip of 1990 and an FPGA are good
at different things:

| The 8373 | This design |
|---|---|
| Transparent latches on two clock phases | Flip-flops on **one clock**, with enables: `mid` and `last` of the cell |
| Slow logic, all of it copied: 6 plane shifters, 8 sprites, each with its own registers and comparator | The clock is 8 times faster than a cell, so **one shifter does all planes** and two do the sprites, one after the other |
| Registers next to the logic | Data words, shifters and palette in **block RAM**. That saves over 800 flip-flops |
| One palette with three read ports | Three block RAMs with the same contents, as each has one read port |
| C7M, CDAC and CCK as clocks | A PLL makes 56 MHz from C7M; CCK is only used to find step 0 |
| Pins multiplexed with the clock levels | A multiplexer on the step number, then a flip-flop |

The PLL is needed for more than speed: SHRES pixels last 35 ns, two clocks, and RGA and DB are only
stable for short times that have to be hit.

Size on the iCE40HX8K: about 1470 of 7680 logic cells (19%) and 16 of 32 block RAMs. It runs at about
100 MHz and needs 57.

## One shifter for many

This is the main idea of the design, used in `bitplanes.sv` and `sprite_bank.sv`. The state of every plane is a
word in RAM. In each cell every plane gets one clock:

```
   slot              7     0     1     2     3     4     5     6     7
                  -----+-----------------------------------------+-----
   RAM reads plane   1 |   2     3     4     5     6             |  1       ask one clock early
   shift, write back   |   1     2     3     4     5     6       |
   pixels complete     |                                   ^^^^^^|^^^^^    used at the end of slot 7

            +----------------------- write back ----------------+
            v                                                   |
      +-----------+   word   +-------------+   shifted word     |
      | block RAM |--------->| load / << 1 |--------------------+----> leftmost bits = pixels
      | 1 word    |          | << 2 / << 4 |
      | per plane |          +-------------+
      +-----------+                 ^ new word from Agnus
```

Sprites work the same way in slots 0 to 3, with one engine for the even and one for the odd ones.

## Oddities that are meant to be there

The original has behaviour that nobody designed, but software shows it. It is kept, with a
comment at each place. Some examples: with a playfield priority above 4, dual playfield mode shows
background colour where that playfield has pixels; planes that a mode has no pixels for still act on HAM and the genlock; and changing the
resolution in mid-line gives one or two cells that are half old and half new. The last is why some blocks look at both
`ctrl.shres` and `shres_q`, the same bit up to a cell later.

In one place the design departs from the netlist of the chip on purpose: `LOAD_RACE` in `bitplanes.sv`.

There is no AGA support. A first attempt is in the git history, before the rewrite of December 2026.
