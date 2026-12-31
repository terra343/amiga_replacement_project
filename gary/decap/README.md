# What the layout of the 5719R4 showed

Extracted from Commodore's layout. The layout and the netlist are not published; `*.txt` and `*.v` in this folder are ignored by git.

    python3 extract.py <5719r4.gds> gary.txt       # needs the klayout module
    python3 netlist.py gary.txt gary_netlist.v
    ./check_model.sh                               # against ../sim/gary_model.sv

Gary is CMOS with one layer of metal, unlike the NMOS of Denise: 912 transistors, 458 nets. Every gate has a pull-up network that is the exact opposite of its pull-down network, and `netlist.py` insists on that, so an extraction error has little room to hide.

## Different from the published schematic
The [schematic](../CSG_5719r4_gary_schematic.png) is right except for two gates:

1. `ASD`, the qualifier for DMA, is an OR of `/BGACK` and the second flip-flop. The schematic has an AND, with which the CPU would have to wait for the flip-flops too.
2. The write buffer is held while CCK is **low**, from the end of the cycle to the next rise of CCK. The schematic holds it while CCK is high. The PAL equations of the A2000 and the timing table (3.4.11) agree with the layout.

## Different from our specification and old code
- Pin 8 is DKWE and pin 9 is `/DKWD`. The specification had them swapped.
- Pins 6, 17 and 48 are 5 V, pins 1 and 24 ground. Pin 48 has a supply net of its own. The pad of pin 40, ground on the socket, is not connected to anything.
- Only `/VPA`, `/DTACK`, `/RST` and `/HLT` are open drain. The buffer enables and floppy outputs drive both ways.
- `/HLT` follows `/KRES`. If somebody else pulls `/RST`, it stays high. The old code derived it from `/RST`.
- `/ROMEN` needs A20 = A19 under OVL as well.
- $C80000-$D7FFFF are chip registers.
- $A00000-$AFFFFF gets `/VPA` like the rest of the bank.
- The clock gets no wait states from Gary, only from XRDY.
- `/BLISS` is asserted for all of $C00000-$DFFFFF and does not depend on `/BLIT`.
- XRDY does not hold back the first `/DTACK` of a chip bus cycle.
