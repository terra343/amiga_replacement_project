# Clocks, bus and pipeline

[ARCHITECTURE.md](ARCHITECTURE.md) explains the words. All numbers are clocks of 17.6 ns (56.75 MHz,
PAL).

## The step counter

The whole design has one clock and one time base: `step`, 0 to 15, once around per CCK.

```
 step      0   1   2   3   4   5   6   7 | 8   9  10  11  12  13  14  15 | 0
 slot      0   1   2   3   4   5   6   7 | 0   1   2   3   4   5   6   7 | 0
           <------- first cell --------> | <------- second cell -------> |
                       ^               ^               ^               ^
                      mid             last            mid             last

 lores     p0..............................p0..............................
 hires     p0..............p1..............p0..............p1..............
 SHRES     p0......p1......p2......p3......p0......p1......p2......p3......
```

An event "in" a slot happens at the clock edge that ends it. Only two of them matter for most of the
design:

- **mid**: registers written by the bus change (second cell only), hpos moves on;
- **last**: everything the cell worked out is handed to the next stage.

They stand for the two clock phases of the original. Which of the two a signal changes on decides what
happens when software changes a mode while pixels are on their way, so they are not interchangeable.

## Finding step 0

```
   C7M  -->[ PLL x8 ]--> clk, 56 MHz                    16 clock edges per CCK, but which is which?
   CCK  -->[ 3 flip-flops ]--> rise? --> [ counter ]   the rise must be seen in step 15 or 0
```

`cck_sync.sv` sets the counter from the first rise of CCK and then only watches. A pin that moves
close to a clock edge may be seen one clock later, so two steps are accepted. After four wrong rises in
a row the counter is set again.

## The bus

The pins against the step counter. The PLL can put our clock edges anywhere against the pins, and stays there, so every
pin edge below may be up to one clock later than drawn; each arrow has room for that on both sides.

```
 step          13  14  15   0   1   2   3   4   5   6   7   8   9  10  11  12  13  14  15   0   1
                ________________________________                                 __________________
 CCK pin     __/                                \_______________________________/

 RGA pin     -----------[   address of A       ]-----------------------------------[ address of B
                                  ^ taken, end of step 1
 DB, write   -----------------------------------------------------[ data of A ]--------------------
                                                                         ^ taken, end of step 11
 DB, read    ------------------------------------[       our data of A          ]------------------
                                                                                ^ the CPU takes it
```

Agnus holds the data of a write only from 50 ns before CCK rises until it does. So there is one right moment for it, the end of step 11: that is `regs.write`. Block RAMs are written in step 12 from a copy (`rams.write`), a slot in which none of them is being read for real.

The mouse pins carry two signals each, switched on the mainboard by CCK: the plain phase while it is
high, taken in step 3, and the quadrature phase while it is low, taken in step 11.

## From register write to effect

| Write | Takes effect |
|---|---|
| COLORxx | on the pins 13 clocks after the write: the rest of its cell (4), one more cell (8), the output flip-flop (1) |
| STRHOR, STRVBL, STREQU | hpos becomes 2 one CCK after the write |
| VHPOSW | hpos is loaded one CCK after the write |
| BPL1DAT | hands over all six planes in the next cell; can reach a shifter the cell after that |
| SPRxDATA | arms the sprite for the next cell's compare |
| BPLCON0 to 3 | each stage below sees them at its own time |

## The pipeline

What happens to one lores pixel, from "hpos has its position" to the pins. The columns are cells of eight clocks:

```
       cell n          cell n+1        cell n+2        cell n+3        cell n+4                  
   |----mid----last|----mid----last|----mid----last|----mid----last|----mid----last|             
                                                                                                 
    hpos = H                                                                                     
    compare:                                                                                     
     sprite start,                                                                               
     scroll position                                                                             
                    shift registers                                                              
                     load or shift                                                               
                     (slots 0-5)                                                                 
                     priority ----.                                                              
                                  v                                                              
                               [layers]                                                          
                                     colour                                                      
                                     numbers                                                     
                                         v                                                       
                                     [s,m,n_addr]                                                
                                         palette                                                 
                                              v                                                  
                                          [colours]                                              
                                                     HAM, half-brite                             
                                                     sprite or                                   
                                                     playfield                                   
                                                               v                                 
                                                            [s_out, m_out]                       
                                                                      p0  p1  p2  p3             
                                                                      on the pins, from slot 1   
                                                                                                 
   stage 0          stage 0 and 1    stages 2 and 3   stage 4          stage 5                   
   beam, bitplanes, layer_priority   colour_select,   colour_mixer     pixel_output              
   sprites                           palette                                                                                    
```

So a sprite with HSTART = H is on the pins while hpos is H+4. The genlock pin goes
through the same stages. The blank skips some, as its positions in `beam.sv` allow for that, and so does the burst.

The display window opens one cell earlier than that: its compare works on the cell that is being shifted, not the next one. This is why the usual DIWSTRT is $81 when bitplane data starts at $80.

On **long lines** (NTSC has one every other line, marked by STRLONG) the last stage takes one cell more for
colours, blank, burst and genlock. Without this, there's no dot crawl.

## The horizontal line

Positions in hpos. They are fixed in Denise, except for the display window:

```
  strobe                                                                             next strobe
    |                                                                                    |
    v 2    $10            $40     $52  $5D     $81                         $1C1          v
    +------+---------------+-------+----+-------+---------------------------+------------+
    |border|     blank     | burst |    | border|     display window        |   border   |
    +------+---------------+-------+----+-------+---------------------------+------------+
                            blank continues      from DIWSTRT                to DIWSTOP
```

The border is background colour, the blank is black. Agnus makes the sync pulses.

A line shows bitplanes and sprites only after the first BPL1DAT of the line, however wide the window
is. In vertical blank no BPL1DAT comes, and the blank does not end.

## Block RAM schedule

Two things must never happen in the same clock at the same address of a block RAM, as the result of the read
is not defined: a read that counts and a write. The slots keep them apart:

```
  slot                      0    1    2    3    4    5    6    7
  shifters, bitplanes      rw   rw   rw   rw   rw   w              r    r plane k+1, w plane k
  shifters, sprites        rw   rw   rw   w                        r    the same with sprites
  data words, sprites      r    r    r         W                   r    W: bus write
  data words, bitplanes    r    r    r    r    r W                 r    see below
  palette                                      W                   r
```

The read of BPLxDAT in slot 4 can meet a bus write, but only in the second cell of a CCK, and
the words are only used in the first, right after a BPL1DAT write.
