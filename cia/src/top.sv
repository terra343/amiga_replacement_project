// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// The FPGA in place of an 8520. Signal names are those of the socket, the
// pull-ups are in constraints/cia.pcf.

module top (
    input  logic       CLK,                  // the oscillator on the board, 100 MHz

    input  logic       PHI2,                 // E of the 68000
    input  logic       CS_n, RW, RES_n,
    input  logic [3:0] RS,
    inout  wire  [7:0] DB,
    output wire        IRQ_n,                // open drain

    inout  wire  [7:0] PA, PB,
    output wire        PC_n,                 // open drain
    input  logic       FLAG_n, TOD,
    inout  wire        CNT, SP               // open drain
  );

  // Half of that is enough, one cycle of PHI2 is 70 clocks then
  logic clk = 1'b0;
  always_ff @(posedge CLK) clk <= ~clk;

  cia_pkg::pins_t pins;
  assign pins.e     = PHI2;
  assign pins.cs    = ~CS_n;
  assign pins.read  = RW;
  assign pins.rs    = RS;
  assign pins.data  = DB;
  assign pins.reset = ~RES_n;
  assign pins.pa    = PA;
  assign pins.pb    = PB;
  assign pins.flag  = ~FLAG_n;
  assign pins.tod   = TOD;
  assign pins.cnt   = CNT;
  assign pins.sp    = SP;

  logic [7:0] data, pa, pa_oe, pb, pb_oe;
  logic       data_oe, pc, cnt_low, sp_low, irq;

  cia cia (.clk, .now(pins), .data, .data_oe, .pa, .pa_oe, .pb, .pb_oe, .pc, .cnt_low, .sp_low, .irq);

  assign DB = data_oe ? data : 8'bz;

  for (genvar i = 0; i < 8; i++) begin : ports
    assign PA[i] = pa_oe[i] ? pa[i] : 1'bz;
    assign PB[i] = pb_oe[i] ? pb[i] : 1'bz;
  end

  assign IRQ_n = irq     ? 1'b0 : 1'bz;
  assign PC_n  = pc      ? 1'b0 : 1'bz;
  assign CNT   = cnt_low ? 1'b0 : 1'bz;
  assign SP    = sp_low  ? 1'b0 : 1'bz;

endmodule
