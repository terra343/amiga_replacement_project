# What the layout of the 8364R7 showed

Extracted from Commodore's layout. The layout and the netlist are not published; `*.txt` and `*.v` in this folder are ignored by git.

    python3 extract.py <8364r7.gds> paula.txt 20,30,32,60,63     # needs the klayout module
    make -C .. chip-test

NMOS like Denise: 18089 transistors, 5566 of them depletion loads, on 8730 nets. Only the pads have names.

| | |
|---|---|
| [`extract.py`](extract.py) | layout to transistors |
| [`nsim.h`](nsim.h) | simulator for the transistors |
| [`chip.h`](chip.h) | the chip as seen from its pins |
| [`lockstep.cpp`](lockstep.cpp) | chip and FPGA design side by side |

## Pins
- AUDA (31, left) is channels 0 and 3, AUDB (30, right) is channels 1 and 2. Each channel has current sources of 1, 2, 4 ... 64 to 5 V and the same to ground, and one more of 1 to ground because negative samples go one further. At sample 0 and while the volume has the channel off the pin is open.
- `/IPL0` to `/IPL2` are open drain. DMAL, TXD, `/DKWD` and DKWE drive both ways.
- The pot pins drive both ways. Discharging is the same transistor as writing a 0.
- `/INT2`, `/INT3` and `/INT6` have no pull-ups.

## Not in the specification
**Bus**
- In a disk slot DSKDATR goes out without an address, and no other register can be read. Writes work.
- DSKDATR cannot be read while DSKLEN is set for writing.

**Interrupts**
- An event in the cycle in which INTREQ is cleared is kept.
- Bit 14 of INTREQ can be set, and is then an interrupt of level 6.
- The vertical blank interrupt comes with the first STREQU or STRVBL after a STRHOR, and only that one.

**Sound**
- The volume counter starts over with each word, it does not run freely.
- A modulating channel that writes AUDxPER or AUDxVOL in the same cycle as the processor: the register gets the AND of both.

**Disk**
- The data separator adds 146 to an 8-bit accumulator at 7 MHz; 16 carries are a bit of 4 us. A flux change in the wrong place changes that to 255 or 31 for one to four steps. Two in a row in the same direction change the 146 by up to 4 in a go, between 134 and 160.
- At 4 us per bit each correction is made twice.
- Precompensation set to 0 while a pulse is on its way through the delay line: the pulse can get lost.

**Serial port**
- A word written to SERDAT in the last cycle of a reset is sent, without a start bit.
- Break only acts on the pin. The transmitter goes on behind it.

**Pots**
- There is one counter for all four. A pin that goes low again lets its register follow the counter once more.
