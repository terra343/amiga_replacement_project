// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright 2026 Renee Cousins, The Buffee project
//
// Shared types and register addresses. 
// Read docs/ARCHITECTURE.md first; it defines the words used
// everywhere in this design:
//
//   CCK     one colour clock, 280 ns, 16 clocks. 
//           The bus does one transfer per CCK.
//
//   cell    one 7 MHz cycle, 140 ns, 8 clocks, two per CCK. 
//           One lores pixel, two hires pixels or four SHRES pixels. 
//           Everything in the video path moves once per cell.
//
//   p0..p3  the four quarters of a cell, left to right. 
//           Lores uses p0, hires p0 and p1, SHRES all.
//
//   slot    which of its 8 clocks a cell is in, 0 to 7.

package dn_pkg;

  // Where we are in time. All flip-flops run on the one 56 MHz clock; these say what to do on it.
  typedef struct packed {
    logic [2:0] slot;       // clock within the cell
    logic       second;     // second cell of the CCK
    logic       mid;        // slot 3: the clock edge that ends this slot is the middle of the cell
    logic       last;       // slot 7: the clock edge that ends this slot is the end of the cell
  } timing_t;

  // A register transfer from Agnus or the CPU. addr is the offset from $DFF000.
  typedef struct packed {
    logic [8:0]  addr;
    logic [15:0] data;
    logic        write;     // one clock; data and addr are good. Any address: receivers compare it
  } bus_t;

  // BPLCON0 to BPLCON3. The BPLCON3 bits are already gated by ECSENA.
  typedef struct packed {
    // BPLCON0
    logic       hires;      // two pixels per cell
    logic       shres;      // four pixels per cell (wins over hires)
    logic [2:0] bpu;        // number of bitplanes in use
    logic       ham;        // hold and modify
    logic       dpf;        // dual playfield: planes 1/3/5 and 2/4/6 are separate pictures
    logic       color;      // composite colour burst on
    logic       gaud;       // level on the genlock pin during blanking ("genlock audio")
    // BPLCON1
    logic [3:0] pf1h;       // scroll of planes 1/3/5
    logic [3:0] pf2h;       // scroll of planes 2/4/6
    // BPLCON2
    logic [2:0] zdbpsel;    // genlock: the plane used as key, 0 = plane 1
    logic       zdbpen;     // genlock: key on that plane
    logic       zdcten;     // genlock: key on bit 15 of the colour register
    logic       killehb;    // six planes without extra half-brite
    logic       pf2pri;     // playfield 2 in front of playfield 1
    logic [2:0] pf2p;       // sprite pairs in front of playfield 2, also of a single playfield
    logic [2:0] pf1p;       // sprite pairs in front of playfield 1
    // BPLCON3
    logic       brdrblnk;   // black border
    logic       brdntran;   // opaque border for the genlock
    logic       zdclken;    // genlock pin carries a 14 MHz pixel clock
    logic       extblken;   // blank from the CBL# pin instead of the H counter
  } control_t;

  // One colour register: 12 bits of colour and the two genlock key bits
  typedef struct packed {
    logic        key;       // D15: transparent to the genlock (p0 and p1)
    logic        key_low;   // D14: the same for p2 and p3
    logic [11:0] rgb;
  } colour_t;

  // What layer_priority decided about a cell. Index 0..3 is p0..p3.
  typedef struct packed {
    logic [3:0][6:1]  plane;        // bitplane bits; planes a mode has no pixels for read 0
    logic [7:0][1:0]  lane;         // sprite colour bits, see sprites.sv for what a lane is
    logic [7:0]       show;         // lane drives the sprite colour of the whole cell (SHRES: of p0/p1)
    logic [7:4]       show_second;  // SHRES: lane drives the sprite colour of p2/p3
    logic [3:0]       front;        // a playfield pixel is set and nothing is in front of it
    logic [1:0]       is_pf2;       // the playfield looked at for p0 and p1 is number 2
    logic             display;      // inside the display window
    logic             shres;        // resolution the decision was made in
    logic             lores;
  } layers_t;

  // Which palette port every part of a cell takes its colour from (1: the sprite port, "N").
  // In SHRES a pixel gets only two bits per gun, so a colour is chosen in halves.
  typedef struct packed {
    logic       s_high, s_low;      // bits 3:2 and 1:0 of the S colour
    logic       m_high, m_low;      // the same for the M colour
  } port_select_t;

  // ---- register addresses, offsets from $DFF000
  // read
  localparam logic [8:0] JOY0DAT  = 9'h00A, JOY1DAT = 9'h00C, CLXDAT = 9'h00E, DENISEID = 9'h07C;
  // beam position and strobes
  localparam logic [8:0] VHPOSW   = 9'h02C;
  localparam logic [8:0] STREQU   = 9'h038;   // vertical blank line with equalising pulses
  localparam logic [8:0] STRVBL   = 9'h03A;   // other vertical blank line
  localparam logic [8:0] STRHOR   = 9'h03C;   // visible line
  localparam logic [8:0] STRLONG  = 9'h03E;   // this line is 228 CCKs, not 227
  localparam logic [8:0] DIWSTRT  = 9'h08E, DIWSTOP = 9'h090, DIWHIGH = 9'h1E4;
  // control
  localparam logic [8:0] JOYTEST  = 9'h036, CLXCON  = 9'h098;
  localparam logic [8:0] BPLCON0  = 9'h100, BPLCON1 = 9'h102, BPLCON2 = 9'h104, BPLCON3 = 9'h106;
  // blocks of registers: BPLxDAT $110-$11A, SPRxPOS/CTL/DATA/DATB $140-$17E, COLORxx $180-$1BE
  localparam logic [8:0] BPL1DAT  = 9'h110;
  localparam logic [8:4] BPL_BLOCK   = 5'b1_0001;
  localparam logic [8:6] SPR_BLOCK   = 3'b1_01;
  localparam logic [8:6] COLOR_BLOCK = 3'b1_10;

endpackage
