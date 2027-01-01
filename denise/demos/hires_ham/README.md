# True colour from half of a HAM mode
256 colours at once from four bitplanes in hires, with nothing added to the chip. An idea of Renee's, for any Denise that does HAM in hires like the 8373R4.

![simulated picture](green.png)

*Out of [`denise.sv`](../../src/denise.sv), simulated. The two hires pixels of each pair are merged and the picture is made twice as bright, as a monitor turned up would show it from a distance.*

## How
In hires, two things about HAM are half broken:

- Planes 5 and 6 do not shift. They keep their word, so every pixel gets the same command.
- Only the first of every two pixels goes through HAM. The other one is a plain colour.

With the command "replace green", and black as COLOR00 to hold red and blue at 0:

```
hires pixel      0        1        2        3
goes through     HAM      palette  HAM      palette
shows            green    R + B    green    R + B
levels           16       4 x 4    16       4 x 4
```

Each pair is one lores pixel of 2:4:2 bits, like the stripes of an LCD. It is half as bright as a normal picture.

Planes 5 and 6 get their word from the Copper, above the picture: BPLCON0 for 6 planes, BPL5DAT, BPL6DAT, BPL1DAT, and BPLCON0 back to 4. After that they keep it. Agnus must not see 6 planes while it fetches.

## Another gun on every line
The 4 bits can go to a different gun on each line, here green, red, green, blue. That needs other colours too, 16 MOVEs in all:

| | MOVEs |
|---|---|
| colours, 4 of the 16 can stay | 12 |
| BPLCON0, BPL5DAT or BPL6DAT, BPL1DAT, BPLCON0 | 4 |

With 4 planes in hires the Copper only runs while nothing is fetched. At 640 pixels that is about 14 MOVEs and a WAIT, at 576 there is room for 18. So this one is 576 wide.

![simulated picture](rotate.png)

Red and blue get a little smoother, but green, which the eye sees best, gets three times as much grain, and lines show. Green on all lines looks better.

## Build
`make hires-ham` in the folder above needs numpy, Pillow and the m68k-elf binutils. `PICTURE=photo.jpg` takes your own picture. In `build/hires_ham` it leaves

- `green_eye.png`, `rotate_eye.png` and the same with `_pins`, the pixels as they are
- `hires_ham.adf`, a floppy for a PAL Amiga with 512 KB. It boots into the first picture, the left mouse button changes to the other.

## How sure is it
- Every pixel of both pictures came out of `denise.sv` as planned.
- Agnus and the Copper are a model in [`make.py`](make.py). It gives the Copper every even cycle outside of the fetch, but not $E0 and $E2.
- The floppy runs on an Amiga with our Denise, 2027-01-01, and the first picture looks as simulated. Not tried with an 8373 yet.
- In that first run a sprite stood in the picture as black lines from top to bottom. The demo uses none: something had armed it after the boot block switched all eight off. Why is not known. Now the Copper switches them off in every frame.
- It needs RGB. Composite video cannot carry stripes this fine as colours.
