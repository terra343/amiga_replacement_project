# How it works

## One cycle
The 8520 lives on E, the slow clock of the 68000: 709 kHz on a PAL machine, low for 6 and high for 4 processor clocks. Inside it has two latches per bit, one for each half of E. Together they are a flip-flop that changes when E falls, and that is how it is written here.

```
E            ____________________________##################____________________________####
bus                       address   write data ###########
                                         |                 |
                                         sample            step
                                         ports are read    registers, timers, outputs change
read data                                 ######################
```

- `step`: E has fallen. Everything happens here, with the bus as it was in the last 20 ns before the edge.
- `sample`: E has risen. Port pins and SP are read. An interrupt that came in during a read of ICR comes back.
- Both are one clock long, and the clock is 50 MHz. The pins pass two flip-flops first. Nothing else has a clock of its own.
- Read data comes straight from the registers while E is high, and stays 50 to 80 ns longer.
- CNT, FLAG and TOD have to hold still for 80 ns to count. The chip has Schmitt triggers there.

| | |
|---|---|
| [`cia.sv`](../src/cia.sv) | the cycle, the registers, and what connects the blocks |
| [`port.sv`](../src/port.sv) | 8 pins |
| [`timer.sv`](../src/timer.sv) | timer A and B |
| [`tod.sv`](../src/tod.sv) | 24-bit counter and alarm |
| [`serial.sv`](../src/serial.sv) | SDR, CNT, SP |
| [`interrupts.sv`](../src/interrupts.sv) | ICR |
| [`edge_catcher.sv`](../src/edge_catcher.sv), [`quiet.sv`](../src/quiet.sv) | edges on CNT, FLAG, TOD |
| [`top.sv`](../src/top.sv) | pins, polarity, open drain |

## Registers
| | | | |
|---|---|---|---|
| 0 PRA | 4 TALO | 8 TODLO | 12 SDR |
| 1 PRB | 5 TAHI | 9 TODMID | 13 ICR |
| 2 DDRA | 6 TBLO | 10 TODHI | 14 CRA |
| 3 DDRB | 7 TBHI | 11 reads $FF | 15 CRB |

Always 0: bit 4 of CRA and CRB, bit 7 of CRA (50/60 Hz on the 6526), bits 5 and 6 of ICR.

## Timers
The chart is in [`timer.sv`](../src/timer.sv).

- The period is latch + 1. A timer that counts every cycle shows the latch twice and never 0.
- A write to the latch is ignored by a running timer until it loads. In the cycle of a load it goes straight through.
- The high byte loads a timer that stands still, one cycle later. In one-shot mode it loads and starts it.
- Force load takes one cycle. A write to the same control register in that cycle can take it back.
- PB6 and PB7 in toggle mode: high when the timer starts, then the other way at each underflow.
- Timer B can count timer A, or timer A while CNT is high.

## Interrupts
```
cycle                 0     1     2     3     4
underflow                 ####
flag in ICR                     ####  ####
/IRQ                            low   low
```
Reading ICR clears it. What arrives in that same cycle is not lost: `/IRQ` goes high for the low half of E and comes back, and the flag is there for the next read.

## PC
```
cycle                 0     1     2     3     4
PRB                 access
/PC                                   low
```
For reads and writes. If there was a pulse two cycles before, it is left out.

## TOD
The counter runs at a quarter of E, and the carry from bit 11 to bit 12 takes one of those turns:

```
turn                  0     1     2
value              $000FFF $000000 $001000
```
For four cycles the value is wrong, and both software and the alarm can see that. This is a known bug of the 8520.

- After a reset it stands still until TODLO is written. Writing TODHI stops it.
- Reading TODHI freezes what is read, until TODLO is read. With bit 7 of CRB set it does not freeze.
- The alarm goes off when counter and alarm become equal, not as long as they are.

## Serial port
```
timer A underflow      #   #   #   #   #   #   #
CNT                #######____####____####____####
SP                 -------<bit 7 ><bit 6 ><bit 5 >
```
Output: two underflows per bit, CNT and SP follow two cycles after the underflow. The interrupt comes two cycles after CNT falls for the eighth bit, so it need not be over yet. If SDR has been written by then, the next byte follows without a gap.

Input: SP is taken when E rises, in the cycle after the one that noticed the rise of CNT. A change of direction starts the byte over, and if one was under way, sets its interrupt flag.

## Two accesses in a row
The chip needs more than one cycle for some things, and a second access in the very next cycle finds them half done. All of this is as in the chip:

| First | then at once | |
|---|---|---|
| write TODLO | write TODHI | does not stop the counter |
| read TODLO | read TODHI | does not freeze |
| write SDR | write SDR | the second byte goes out, if the port was idle |
| write ICR | write ICR | the second mask counts half a cycle early |
| write CRx with force load | write CRx without | no load |
