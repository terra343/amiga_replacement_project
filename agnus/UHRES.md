# UHRES in the 8372R3 Agnus

Read from the transistor netlist of Commodore's 8372R3 layout (`denise/decap/gds`), not simulated.
The Alice "ULTRA HIRES CONTROL" sheet agrees. Points marked (inferred) are conclusions, not circuits
that were read directly.

## Control bits

| Function | 8372R3 | Alice |
|---|---|---|
| UHRES enable | BPLCON0 bit 7 | BPLCON0 bit 7 |
| Bitplane slot is a write (BPLHWRM) | BPLCON0 bit 5 | BPLHSTOP bit 15 |
| Sprite slots are writes (SPRHWRM) | BPLCON0 bit 4 | SPRHSTOP bit 15 |

UHRES needs DMAEN (DMACON bit 9) as well. No other DMACON bit gates it.

## Slots

At the start of each line (with DUAL set, at HEND instead) Agnus asks for three slots in this order:

1. sprite, RGA $078
2. bitplane, RGA $07A
3. sprite, RGA $078

Each takes the next slot not used by refresh, disk, audio, sprites or bitplanes. They go ahead of the
copper, the blitter and the CPU. The requests run on every line. The pointers and RGA codes are driven
only inside the vertical windows: SPRHSTRT to SPRHSTOP, and BPLHSTRT to BPLHSTOP.

## Pointers

- **SPRHPT**: both sprite slots read the same pointer and write it back, with no modulo. It advances
  one word per slot (inferred), so a line gets two consecutive words.
- **BPLHPT**: one fetch per line, then BPLHMOD is added, so one word plus the modulo per line.
- Neither is reloaded by hardware. Software or the copper must reset them every frame.

## What it is for (inferred)

- Two sprite words per line fit DATA and DATB: 16 pixels, three colours and transparent.
- The bitplane slot between them gives the sprite pointer time to be written back.
- One bitplane fetch per line is not a picture. It fits a dual-port VRAM row transfer: the address
  loads the serial register, and the VRAM then shifts the line out by itself.
- Denise has no UHRES registers. External hardware must recognise $078 and $07A on the RGA bus, take
  the sprite words from the data bus, and mix the VRAM's serial output with the video.
