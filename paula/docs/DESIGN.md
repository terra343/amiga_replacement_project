# How it works

## One cycle
Everything in Paula happens once per CCK, the colour clock of 3.55 MHz (PAL). Only the disk has parts that run twice as fast. Here a CCK is 16 steps of one clock of 56.75 MHz:

```
step      0   1   2   3   4   5   6   7   8   9  10  11  12  13  14  15 | 0
CCK       ################################________________________________####
CCKQ      ________________################################____________________
RGA       --------##########################################################--
                      |                       |                       |   |
                      RGA is taken            half                    |   tick
                                                          DB is taken -
DB, read                   ##################################################-
DB, write                                                         ###########-
```

- `tick`: data is taken and every register changes. What a register write does can be seen from step 0 of the next cycle.
- `half`: step 7 and step 15, for the 7 MHz parts: data separator and precompensation.
- The chip has transparent latches. A value that is written passes through to where it is used in the same cycle; here that is a multiplexer in front of the register (`period_now` and the like).
- RES, INT2, INT3, INT6 and RXD pass two latches, one per cycle, before anything looks at them.

[`paula.sv`](../src/paula.sv) is the chip without its pins: no clock generator, no tri-states, and the sound as four numbers.

| | |
|---|---|
| [`paula.sv`](../src/paula.sv) | the cycle, the bus, and what connects the blocks |
| [`set_clear.sv`](../src/set_clear.sv) | DMACON, ADKCON, INTENA |
| [`interrupts.sv`](../src/interrupts.sv) | INTENA, INTREQ and the level |
| [`audio_channel.sv`](../src/audio_channel.sv) | a sound channel, four of them |
| [`dma_request.sv`](../src/dma_request.sv) | DMAL |
| [`disk.sv`](../src/disk.sv) | disk DMA, FIFO, sync word, shift registers |
| [`disk_clock.sv`](../src/disk_clock.sv) | the data separator |
| [`disk_write.sv`](../src/disk_write.sv) | precompensation |
| [`uart_tx.sv`](../src/uart_tx.sv), [`uart_rx.sv`](../src/uart_rx.sv) | serial port |
| [`pots.sv`](../src/pots.sv) | pots and light pens |
| [`pll.sv`](../src/pll.sv), [`cck_sync.sv`](../src/cck_sync.sv) | clock and step, from CCK and CCKQ |
| [`dac.sv`](../src/dac.sv) | sound to pulses |
| [`top.sv`](../src/top.sv) | pins, polarity, open drain |

## Registers
| Read | | Write | | Write | |
|---|---|---|---|---|---|
| $008 | DSKDATR | $024 | DSKLEN | $07E | DSKSYNC |
| $010 | ADKCONR | $026 | DSKDAT | $096 | DMACON |
| $012, $014 | POT0DAT, POT1DAT | $030 | SERDAT | $09A | INTENA |
| $016 | POTGOR | $032 | SERPER | $09C | INTREQ |
| $018 | SERDATR | $034 | POTGO | $09E | ADKCON |
| $01A | DSKBYTR | $038 | STREQU | $0x4 | AUDxLEN |
| $01C | INTENAR | $03A | STRVBL | $0x6 | AUDxPER |
| $01E | INTREQR | $03C | STRHOR | $0x8, $0xA | AUDxVOL, AUDxDAT |

x is A to D for the channels 0 to 3.

## DMAL
The strobe at the start of a line asks Paula what Agnus should fetch. The answer is 14 bits, one per cycle:

```
cycle      0    1    2    3    4    5    6    7    8    9   10   11   12   13   14   15   16
RGA      strobe
DMAL                   [ disk 1 ][ disk 2 ][ disk 3 ][audio 0 ][audio 1 ][audio 2 ][audio 3 ]
disk slots                                         1         2         3
```

- Disk: `writing`, then `a word, please`. The slot follows four cycles later. In it, Paula puts DSKDATR on the bus or takes DSKDAT.
- Audio: `start over at AUDxLC`, then `a word, please`.
- What is asked for too late waits for the next line.

## Sound
The states and what they wait for are in [`audio_channel.sv`](../src/audio_channel.sv).

```
state     HIGH              LOW               HIGH
period    3     2     1     3     2     1     3
word      used                                next one is used
DMA       asked for
```

- The period counts down to 1, and 0 is 65536. The length counts words the same way.
- The first word from DMA is thrown away, and its interrupt says that location and length can be written again.
- Volume: a counter of 64 cycles starts with each word. The channel is on while the counter is below the volume, and always from 64 up.
- After the last word its low byte stays on the pin. Only volume 0 ends it.

### Out of the chip
The chip pulls the pin towards 5 V or ground, as hard as the sample is large, and lets go of it for 0 ([details](../decap/README.md#sound-converters)). An FPGA cannot do that. On our board each sound pin has a buffer that can drive 5 V, drive 0 V or let go:

```
step      0                       8                      | 0
left      channel 0               channel 3              |
right     channel 1               channel 2              |
+64       ############- - - - - - - - - - - -            |
-32       ______- - - - - - - - - - - - - - - - - - - - -|        - is not driven
```

A sample of 128 drives for 8 clocks, 16 per clock. The rest is carried over to the next cycle, so nothing is lost. There are two things switching, one inside the other:

| | rate | who |
|---|---|---|
| volume, on for 0 to 64 cycles | 55 kHz | the chip, and we |
| sample, 0 to 8 clocks in each of these cycles | 3.5 MHz | only we; current in the chip |

At volume 64 the remainder repeats after 16 cycles or sooner, above 220 kHz. Below that it also waits while the volume has the channel off, which brings some of it into the range of hearing. Calculated, against one channel at full scale:

| Added by the FPGA | |
|---|---|
| noise up to 4.4 kHz, where the filter of the A500 starts | -81 dB or less |
| noise up to 20 kHz | -62 dB or less |
| worst single tone, a steady sample at volume 5 | -59 dB at 17 kHz |

The 8 bits of a sample alone are good for -50 dB.

## Disk
```
reading   DKRD   separator   shifter   byte 1  byte 2   FIFO 0  1  2   DSKDATR
writing   DSKDAT   FIFO 0  1  2   shifter   precompensation   DKWD
```

- The separator is a digital PLL of 7 MHz. Its numbers are in [`disk_clock.sv`](../src/disk_clock.sv).
- The FIFO has three words, one per slot of a line.
- The sync word starts the bit counter over, with WORDSYNC set. It is compared with every bit.

## Serial port
SERDAT holds the stop bits, so the transmitter stops when nothing but zeros is left. The receiver starts with ones in its shift register and is done when the start bit falls out. It believes a change of RXD after two equal cycles, and takes the bits in the middle.

## Pots
POTGO bit 0 pulls all pins low until the eighth line. Then all four registers show one line counter, and each stops when its pin is high.

An input of the iCE40 is high from about 1.5 V, one of the chip from about 2.6 V, and the capacitor gets there in half the time. `POT_RATE` in [`top.sv`](../src/top.sv) makes up for it: 128 is two counts per line, the original is 64. Both voltages are estimates. If a paddle or joystick does not reach its full range, this is the number to change.

## The clock
Denise gets 7.09 MHz from the board. Paula gets only CCK, too slow for the PLL of the iCE40, so CCK and CCKQ are combined:

```
CCK            ################________________################________________
CCKQ           ________################________________################________
CCK ^ CCKQ     ########________########________########________########________
```

The PLL makes 16 clocks per CCK out of it. `cck_sync` finds the rise of CCK once and counts from there. All delays below are from the pins to the FPGA's clock, which can be up to one clock later than drawn.

| | |
|---|---|
| RGA is taken | 70 to 90 ns after CCK rises |
| DB of a write is taken | 18 to 35 ns before CCK rises. Agnus holds it from 50 ns before. |
| DB is driven | from CCKQ rising, or up to 18 ns later, until CCK rises |
