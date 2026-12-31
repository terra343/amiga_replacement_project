// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright 2026 Renee Cousins, The Buffee project
//
// The FPGA in place of a 48-pin Denise.  Signal names are those of the socket.

module top (
    input  logic        C7M,          // 7 MHz, the source of our clock
    input  logic        CCK,          // colour clock, 3.5 MHz
    input  logic        CDAC_n,       // not used, the PLL makes what it is for

    input  logic [8:1]  RGA,          // register address from Agnus
    inout  wire  [15:0] DB,           // chip data bus

    input  logic        M0H, M0V,     // mouse ports
    input  logic        M1H, M1V,
    input  logic        CSYNC_n,      // pin 32, CBL# on the 8373: external blank

    output logic [3:0]  RED, GRN, BLU,
    output logic        BURST_n,
    output logic        ZD_n          // genlock.  Pin name of the socket: 1 is transparent
  );

  logic       clk;
  logic [3:0] step;

  pll      pll      (.c7m(C7M), .clk);
  cck_sync cck_sync (.clk, .cck(CCK), .step);

  // The blank pin is taken just before C7M rises, at the start of a cell
  logic cbl_n = 1'b1;
  always_ff @(posedge clk) if (step[2:0] == 3'd0) cbl_n <= CSYNC_n;

  // RGA and D need no synchronisers: the PLL and cck_sync put our clock edges in the middle of the
  // time they are stable (docs/TIMING.md).
  logic [15:0] db_out;
  logic        db_drive, burst;

  assign DB = (db_drive && !CCK) ? db_out : 16'hZZZZ;

  denise denise (
    .clk, .step,
    .rga(RGA), .db_in(DB), .db_out, .db_drive,
    .m0h(M0H), .m0v(M0V), .m1h(M1H), .m1v(M1V), .cbl_n,
    .red(RED), .green(GRN), .blue(BLU), .zd(ZD_n), .burst
  );

  assign BURST_n = ~burst;

endmodule
