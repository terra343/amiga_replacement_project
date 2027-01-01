// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// The FPGA in place of a 48-pin Paula. Signal names are those of the socket.

module top (
    input  logic        CCK, CCKQ,             // colour clock, 3.55 MHz, and a quarter later
    input  logic        RES_n,

    input  logic [8:1]  RGA,                   // register address from Agnus
    inout  wire  [15:0] DB,                    // chip data bus

    input  logic        INT2_n, INT3_n, INT6_n,
    output wire  [2:0]  IPL_n,                 // open drain
    output logic        DMAL,

    output logic        AUDL, AUDL_EN_n,       // to the buffer for pin 31, AUDA: channels 0 and 3
    output logic        AUDR, AUDR_EN_n,       // to the buffer for pin 30, AUDB: channels 1 and 2

    input  logic        RXD,
    output logic        TXD,
    inout  wire  [3:0]  POT,                   // 1Y, 1X, 0Y, 0X

    input  logic        DKRD_n,
    output logic        DKWD_n, DKWE
  );

  logic       clk;
  logic [3:0] step;
  pll      pll      (.cck(CCK), .cckq(CCKQ), .clk);
  cck_sync cck_sync (.clk, .cck(CCK), .step);

  // These pins can change at any time
  typedef struct packed {
    logic       reset, int2, int3, int6, rxd, dkrd_n;
    logic [3:0] pot;
  } inputs_t;
  inputs_t meta = '0, in = '0;
  always_ff @(posedge clk) begin
    meta <= {~RES_n, ~INT2_n, ~INT3_n, ~INT6_n, RXD, DKRD_n, POT};
    in   <= meta;
  end

  // RGA and DB need no synchronisers: the PLL and cck_sync put our clock edges where they are stable.
  // Agnus holds the data of a write from 50 ns before CCK rises until it does (docs/DESIGN.md).
  logic [15:0] db_in = '0, db_out;
  logic        db_drive;
  always_ff @(posedge clk) if (step == 4'd13) db_in <= DB;
  assign DB = db_drive && (CCKQ || !CCK) ? db_out : 16'hZZZZ;

  logic [2:0]      level;
  logic [3:0]      pot_low, pot_high;
  logic            disk_write;
  logic [3:0][7:0] sample;

  // An input of the iCE40 is a 1 from about 1.5 V, one of the 8364 from about 2.6 V. A pot gets the
  // capacitor there in half the time, so the counters run twice as fast.
  paula #(.POT_RATE(8'd128)) paula (
    .clk, .step,
    .rga(RGA), .db_in, .db_out, .db_drive,
    .reset_in(in.reset), .int2(in.int2), .int3(in.int3), .int6(in.int6), .level, .dmal(DMAL),
    .rxd(in.rxd), .txd(TXD),
    .pot(in.pot), .pot_low, .pot_high,
    .disk_read_n(in.dkrd_n), .disk_write, .disk_write_enable(DKWE),
    .sample
  );
  assign DKWD_n = ~disk_write;

  for (genvar i = 0; i < 3; i++) assign IPL_n[i] = level[i] ? 1'b0 : 1'bz;
  for (genvar i = 0; i < 4; i++) assign POT[i]   = pot_low[i] || pot_high[i] ? pot_high[i] : 1'bz;

  dac left  (.clk, .step, .first(sample[0]), .second(sample[3]), .level(AUDL), .enable_n(AUDL_EN_n));
  dac right (.clk, .step, .first(sample[1]), .second(sample[2]), .level(AUDR), .enable_n(AUDR_EN_n));

endmodule
