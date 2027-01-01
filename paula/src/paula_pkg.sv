// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// The register addresses, and the sources of interrupts. Inside, 1 always means
// "yes"; the polarity of the socket stays in top.sv.

package paula_pkg;

  // RGA 8 to 1. A register is either read or written, so the address says which.
  typedef enum logic [8:1] {
    // read
    DSKDATR = 8'h08 >> 1,
    ADKCONR = 8'h10 >> 1,
    POT0DAT = 8'h12 >> 1,
    POT1DAT = 8'h14 >> 1,
    POTGOR  = 8'h16 >> 1,
    SERDATR = 8'h18 >> 1,
    DSKBYTR = 8'h1A >> 1,
    INTENAR = 8'h1C >> 1,
    INTREQR = 8'h1E >> 1,

    // write
    DSKLEN  = 8'h24 >> 1,
    DSKDAT  = 8'h26 >> 1,
    SERDAT  = 8'h30 >> 1,
    SERPER  = 8'h32 >> 1,
    POTGO   = 8'h34 >> 1,
    STREQU  = 8'h38 >> 1,
    STRVBL  = 8'h3A >> 1,
    STRHOR  = 8'h3C >> 1,
    DSKSYNC = 8'h7E >> 1,
    DMACON  = 8'h96 >> 1,
    INTENA  = 8'h9A >> 1,
    INTREQ  = 8'h9C >> 1,
    ADKCON  = 8'h9E >> 1,
    AUD0LEN = 8'hA4 >> 1,              // PER, VOL and DAT follow, and channel 1 $10 further
    NONE    = 8'hFF                    // $1FE, what Agnus shows when nothing is meant
  } reg_t;

  // ADKCON
  typedef struct packed {
    logic [1:0] precomp;               // 0, 140, 280 or 560 ns
    logic       mfm;                   // which bits need it, MFM or GCR
    logic       uart_break;
    logic       word_sync;             // disk DMA waits for the sync word
    logic       msb_sync;              // a byte starts with a 1, for GCR
    logic       fast;                  // 2 us per bit
    logic [3:0] attach_period;         // of channel 3 to 0: they modulate the next one
    logic [3:0] attach_volume;
  } adkcon_t;

  // INTREQ and INTENA. Bit 14 is the master switch.
  typedef struct packed {
    logic       master;
    logic       external;
    logic       disk_sync;
    logic       serial_in;
    logic [3:0] audio;
    logic       blitter;
    logic       vertical_blank;
    logic       copper;
    logic       ports;
    logic       software;
    logic       disk_block;
    logic       serial_out;
  } interrupts_t;

endpackage
