# From bits to colours

The path of a pixel through the design, with the details that matter for software. Words are explained
in [ARCHITECTURE.md](ARCHITECTURE.md).

## Bitplanes

A plane is one bit per pixel. Six planes give a number from 0 to 63 for every pixel:

```
   plane 1 word   1 0 1 1 0 ...          first pixel:  plane 6 5 4 3 2 1
   plane 2 word   0 0 1 0 1 ...                              0 0 0 1 0 1  = colour 5
   plane 3 word   1 1 0 0 0 ...
   plane 4-6      0 0 0 0 0 ...
```

How far the shifters move per cell, and which planes can do it:

| | per cell | planes that work | the others |
|---|---|---|---|
| LORES | 1 bit | all | |
| HIRES | 2 bits | 1 to 4 | keep still |
| SHRES | 4 bits | 1 and 2 | keep still |

**Scrolling.** Agnus delivers words at fixed times. Denise lets each word wait until the low bits of hpos equal
the scroll value, so the picture moves right by 0 to 15 cells (0 to 7 in hires, 0 to 3 in SHRES).
Odd and even planes have their own value, for two playfields.

```
   BPL1DAT written        hpos low bits = scroll value
        |                         |
        v                         v
   BPLxDAT ----> waiting ----> shifter ----> pixels
   (any time)    (1 word each, all planes at once)
```

## Sprites

A sprite starts when hpos equals its HSTART and lasts 16 pixels. Colour 0 is transparent.

```
   sprites 0/1   colours 16 + 1..3         An odd sprite with the ATTACH bit joins its even
   sprites 2/3   colours 20 + 1..3         neighbour: four bits, colours 16 + 1..15
   sprites 4/5   colours 24 + 1..3
   sprites 6/7   colours 28 + 1..3
```

In SHRES mode sprites have hires pixels, and sprites 4 to 7 are not shown: their wiring carries the
second pixels of 0 to 3 ("lanes" in `sprites.sv`).

## Who is in front

```
   single    sprites   0/1 | 2/3 | 4/5 | 6/7 |   background
                     ^     ^     ^     ^     ^
             PF2P =  0     1     2     3     4

   dual      first playfield 1 or 2 (PF2PRI)
             then that one alone against the sprites
             with its own PF1P or PF2P
```

Values above 4 are invalid, but games have used them. All sprites are then in front. In dual playfield
mode the pixels of that playfield get colour 0, without the other one showing through; in a single playfield
colours 17 to 31 become colour 16. In SHRES all four pixels use PF2P.

## Colours

Three palette entries are read per cell, called S, M and N as in the chip:

```
                      LORES                HIRES             SHRES
   S  (0 to 15)       playfield            playfield p0      playfield p0 and p2
   M  (0 to 15)       not used             playfield p1      playfield p1 and p3
   N  (16 to 31)      sprite, playfield    sprite            sprite, both its pixels
                      if plane 5 is set
```

**SHRES** was too fast for one lookup per pixel in 1990 NMOS, so two pixels share one. Their bits together
are the colour number, and each takes half of every gun's bits:

```
   palette entry        R3 R2 R1 R0   G3 G2 G1 G0   B3 B2 B1 B0
   first pixel (p0)     R3 R2 R3 R2   G3 G2 G3 G2   B3 B2 B3 B2
   second pixel (p2)    R1 R0 R1 R0   G1 G0 G1 G0   B1 B0 B1 B0

   S address = { p2 plane 2, p2 plane 1, p0 plane 2, p0 plane 1 }
```

So SHRES has 4 colours out of 64, and software fills 16 palette entries with all combinations. `palette()`
in `sim/demo_tb.sv` does it. Sprites work the same way, with their own 16 entries.

**Extra half-brite** (6 planes): plane 6 halves the brightness of colours 0 to 31.

**Hold and modify** (HAM): planes 6 and 5 say what the other four bits are:

| planes 6, 5 | the pixel is |
|---|---|
| 00 | one of 16 palette colours |
| 01 | the last pixel with a new blue |
| 10 | the last pixel with a new red |
| 11 | the last pixel with a new green |

The "last pixel" is what S gave in the cell before. A sprite in front does not change it.

In hires, planes 5 and 6 do not shift and only every other pixel goes through HAM. That is still good for
[true colour](../demos/hires_ham/README.md).

## Genlock

ZD is 1 where the external picture should be seen:

```
   blank          GAUD bit
   border         1, or 0 with BRDNTRAN
   background     1 | with ZDCTEN instead: bit 15 of the colour shown
   anything else  0 | (SHRES p2 and p3: bit 14)
   ZDBPEN         also 1 where plane ZDBPSEL has a 1
   ZDCLKEN        none of this: a 14 MHz clock
```

The border with ZDCTEN or ZDBPEN set follows the key, as it does in the picture.

## Productivity modes

Denise plays no part in the 31 kHz modes beyond doing SHRES. Agnus makes lines half as long, so that twice
as many fit in a frame, and the blank has to come from Agnus too (EXTBLKEN and the CBL# pin), as the positions in
`beam.sv` are for a normal line.
