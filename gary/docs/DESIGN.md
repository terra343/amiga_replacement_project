# How it works

## Memory map

| Address | OVL low | /DTACK |
|---|---|---|
| $000000-$1FFFFF | chip RAM (`/RAMEN`) | chip bus |
| same, OVL high | ROM (`/ROMEN`), but only $000000-$07FFFF and $180000-$1FFFFF | ROM |
| $200000-$9FFFFF | expansion cards | at once |
| $A00000-$BFFFFF | CIAs (`/VPA`) | none |
| $C00000-$C7FFFF | RAM if `/EXRAM` is low, else chip registers | chip bus |
| $C80000-$D7FFFF | chip registers (`/REGEN`) | chip bus |
| $D80000-$DBFFFF | nothing | at once |
| $DC0000-$DDFFFF | clock (`/CLKRD`, `/CLKWR`) | at once |
| $DE0000-$DFFFFF | chip registers | chip bus |
| $E00000-$E7FFFF | ROM | ROM |
| $E80000-$F7FFFF | nothing (autoconfig) | ROM |
| $F80000-$FFFFFF | ROM | ROM |

"ROM" timing is that of the chip bus, only without asking Agnus. `/OVR` turns all of it off; the card then has to answer by itself. XRDY low holds back `/DTACK`, except the first one of a chip bus cycle.

## A cycle on the chip bus
One colour clock is 280 ns, four phases of 70 ns. They line up with the states of the 68000.

```
68000 state         S2     S3     S4     S5     S6     S7
phase             idle  start            end   idle  start
CCK                  0      1      1      0      0      1
CCKQ                 0      0      1      1      0      0

/RAMEN /REGEN     follow   held   held   held  follow   held
granted                    ####   ####   ####
/BLISS                     ####   ####   ####
/DTACK                            ####   ####   ####   ####
write buffer               ####   ####   ####   ####
read buffer                              ####   ####   ####
```

| | |
|---|---|
| `/RAMEN`, `/REGEN` | follow the address in `idle`, even without `/AS`, and stand still in the other three phases |
| granted | set in `start` if `/AS` is low, `/BLIT` high and the address is on the chip bus. Else the CPU waits for the next `start`, 280 ns later |
| `/BLISS` | the same without asking `/BLIT`: it tells Agnus that the CPU is waiting. Set for all of $C00000-$DFFFFF |
| `/DTACK` | from CCKQ rising until `/AS` rises |
| write buffer | `/OEB`, until CCK rises |
| read buffer | `/OEL`, until both data strobes are high |
| `LATCH` | CCKQ moved to the falling edge of `/CDAC`, the C4 of the Amiga 1000 |

A card doing DMA (`/BGACK` low) is not in step with these clocks. Its addresses count for the chip bus only after `/AS` has been low at an edge of CCK and then at a rising edge of CCKQ.

## From gates to an FPGA
The 5719 has no clock. It is about 240 gates: decoding, seven loops that hold themselves, three transparent latches, and three flip-flops clocked by logic. Built like that in an FPGA, every bit of noise on an edge and every difference in routing would count.

- [`pll.sv`](../src/pll.sv) makes one clock of 113 MHz from `/CDAC`. Its phase does not matter.
- [`gary.sv`](../src/gary.sv) takes all input pins through the same two flip-flops. This copy, `seen`, is 9 to 18 ns old, clock pins included, so everything in it still happens in the right order.
- [`chip_bus.sv`](../src/chip_bus.sv) and [`floppy.sv`](../src/floppy.sv): whatever the chip remembers is a flip-flop that works on `seen`.
- Outputs that depend on an address or a strobe come straight from the pins, `now`: `/ROMEN`, `/VPA`, the clock selects, `LATCH`, the start and end of `/DTACK` and of the read buffer.
- [`address_decoder.sv`](../src/address_decoder.sv) exists twice, for `now` and for `seen`.
- [`top.sv`](../src/top.sv) has the pins and their polarity. `/DTACK`, `/VPA`, `/RST` and `/HLT` are open drain.

## Timing
Worst case from pin to pin in simulation, with the pad and routing delays nextpnr reports. Limits are from the [specification](../gary-specification.txt), 3.4.

| Output | after | ns | limit |
|---|---|---|---|
| `/DTACK` low | CCKQ rising, or `/AS` | 10 | 45 |
| `/DTACK` off | XRDY, `/OVR` | 10 | 35 |
| `/ROMEN`, `/VPA`, `/CLKRD` | `/AS` | 10 | 50 |
| `LATCH` | `/CDAC` falling | 10 | 25 |
| `/OEL` | CCK falling, data strobes | 10 | 50 |
| `/OEB` | CCK rising | 36 | 50 |
| `/RAMEN`, `/REGEN` | address, CCKQ falling | 36 | 60 |
| `/BLISS` | CCK rising, CCKQ falling | 41 | 50 |
| `MTRON` | `/SEL` | 36 | 50 |
