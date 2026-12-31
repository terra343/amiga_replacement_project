// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2026 Renee Cousins, The Buffee project
//
// Types shared by the blocks of Gary. Inside, 1 always means "yes"; the
// polarity of the socket stays in top.sv.

package gary_pkg;

  // The input pins
  typedef struct packed {
    logic         cck, cckq;         // colour clock, and the same 70 ns later
    logic         cdac;              // 7 MHz, 35 ns away from the edges of the other two

    logic         as, ds;            // address strobe, either data strobe
    logic         read;
    logic         dma;               // BGACK: someone else than the CPU has the bus
    logic         ovr;               // a card answers this address itself
    logic         xrdy;              // 0: a card wants wait states

    logic         busy;              // Agnus needs the chip bus in this cycle
    logic         ovl;               // ROM at address 0, after a reset
    logic         ext_ram;           // there is RAM at $C00000
    logic [23:17] a;

    logic         reset;
    logic         sel0, mtr;         // floppy
  } pins_t;

  // What is at an address
  typedef struct packed {
    logic ram, regs;                 // on the chip bus
    logic rom;                       // ROM chip select
    logic rom_time;                  // DTACK timed as for ROM
    logic open_time;                 // DTACK at once: expansion space, clock
    logic slow_blitter;              // tell Agnus that the CPU is waiting
    logic cia, rtc;
  } decode_t;

endpackage
