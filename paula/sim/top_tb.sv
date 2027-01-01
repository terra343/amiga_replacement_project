// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// top.sv, or the netlist after synthesis, on the chip bus with real times. What
// the registers do is the business of tests.cpp; this is about the pins.
//
//   +pll=    phase of the fast clock against CCK, in 100 ps, 0 to 176
//
//   CCK         |[               ]________________|[
//   RGA         |XX[          this cycle          ]|XX
//   DB, write   |                        ----[DATA]|--      50 ns before CCK rises
//   DB, read    |        XX[        ours          ]|        taken 50 ns before CCK rises

`timescale 1ns / 100ps

// 16 clocks in a CCK, with some jitter
`ifdef NETLIST
  `define PLL PLL_MODEL                             // the cell library has one that does nothing
`else
  `define PLL SB_PLL40_CORE
`endif
module `PLL #(parameter FEEDBACK_PATH = "SIMPLE", parameter [3:0] DIVR = 0, parameter [6:0] DIVF = 0,
    parameter [2:0] DIVQ = 0, parameter [2:0] FILTER_RANGE = 0)
   (input REFERENCECLK, output PLLOUTGLOBAL, input RESETB, input BYPASS);
  reg     c = 0;
  integer phase;
  realtime next = 0;
  assign PLLOUTGLOBAL = c;
  initial begin
    if (!$value$plusargs("pll=%d", phase)) phase = 0;
    next = 1056 + phase / 10.0;
    forever begin
      #(next + $urandom_range(0, 10) / 10.0 - $realtime) c = 1;
      #8 c = 0;
      next = next + 281.6 / 16;
    end
  end
  // the input has to be 7.09 MHz
  realtime last = 0;
  always @(posedge REFERENCECLK) begin
    if (last > 0 && ($realtime - last > 141 || $realtime - last < 140.6)) $display("the PLL gets %0.1f ns", $realtime - last);
    last = $realtime;
  end
endmodule

module top_tb;

  logic        cck = 0, cckq = 0, res_n = 0, int2_n = 1, int3_n = 1, int6_n = 1, flux_n = 1;
  logic [8:1]  rga = '1;
  logic [15:0] data = 0;
  logic        drive = 0;
  logic [3:0]  pot_out = 0, pot_oe = 0;
  wire  [15:0] db;
  wire  [3:0]  pot;
  wire  [2:0]  ipl_n;
  wire         dmal, audl, audl_en_n, audr, audr_en_n, txd, dkwd_n, dkwe;

  assign db = drive ? data : 16'hZZZZ;
  for (genvar i = 0; i < 4; i++) assign (pull0, pull1) pot[i] = pot_oe[i] ? pot_out[i] : 1'bz;
  for (genvar i = 0; i < 3; i++) assign (weak0, weak1) ipl_n[i] = 1'b1;

  top dut (.CCK(cck), .CCKQ(cckq), .RES_n(res_n), .RGA(rga), .DB(db), .INT2_n(int2_n), .INT3_n(int3_n),
           .INT6_n(int6_n), .IPL_n(ipl_n), .DMAL(dmal), .AUDL(audl), .AUDL_EN_n(audl_en_n), .AUDR(audr),
           .AUDR_EN_n(audr_en_n), .RXD(txd), .TXD(txd), .POT(pot), .DKRD_n(flux_n), .DKWD_n(dkwd_n), .DKWE(dkwe));

  int errors = 0, checks = 0;
  task automatic expect_eq(input string what, input logic [15:0] got, wanted);
    checks++;
    if (got !== wanted) begin errors++; if (errors < 20) $display("%0t %s: %h, not %h", $time, what, got, wanted); end
  endtask

  // ---- One CCK. It starts and ends with the rise.
  logic [15:0] got;
  logic        reading = 0;
  task automatic bus(input logic [8:0] address, input logic write, input logic [15:0] value);
    fork
      begin cck = 1; #140.8 cck = 0; #140.8; end
      begin #70.4 cckq = 1; #140.8 cckq = 0; end
      begin
        #($urandom_range(0, 5)) drive = 0;
        #($urandom_range(25, 40)) rga = address[8:1];
      end
      begin
        #45 if (!drive) expect_eq("DB while CCK is high and CCKQ low", db, 16'hZZZZ);
        #186.6 got = db;                            // 50 ns before the end
        if (write) begin expect_eq("DB before a write", db, 16'hZZZZ); data = value; drive = 1; end
      end
      begin #30 if (reading) expect_eq("DB after a read", db, 16'hZZZZ); end
    join
    reading = address < 9'h020;
  endtask
  task automatic write(input logic [8:0] r, input logic [15:0] d); bus(r, 1, d); endtask
  task automatic idle(input int n); repeat (n) bus(9'h1FE, 0, 0); endtask
  task automatic check(input string what, input logic [8:0] r, input logic [15:0] wanted);
    bus(r, 0, 0); expect_eq(what, got, wanted);
  endtask

  // ---- What the buffers make of the sound: +1 for 5 V, -1 for ground, 0 when off
  int  left = 0, right = 0;
  always #1 begin
    if (audl_en_n === 1'b0) left  += audl ? 1 : -1;
    if (audr_en_n === 1'b0) right += audr ? 1 : -1;
  end
  // A full sample of one channel is half of the time. Give or take the steps of the last cycle.
  task automatic hear(input string what, input int l, r);
    real gl, gr;
    idle(20); left = 0; right = 0; idle(256);
    gl = left  * 256.0 / (281.6 * 256); gr = right * 256.0 / (281.6 * 256);
    checks++;
    if (gl - l > 0.6 || l - gl > 0.6 || gr - r > 0.6 || r - gr > 0.6) begin
      errors++; $display("%s: left %0.2f right %0.2f, not %0d %0d", what, gl, gr, l, r);
    end
  endtask

  // ---- MFM at 2 us a cell, a pulse for each 1
  task automatic flux(input logic [15:0] word);
    for (int i = 15; i >= 0; i--) begin
      fork idle(7); begin #500 if (word[i]) begin flux_n = 0; #350 flux_n = 1; end end join
    end
  endtask

  string phase_name;
  logic [15:0] d;
  initial begin
    if (!$value$plusargs("pll=%s", phase_name)) phase_name = "0";
    idle(10); res_n = 1; idle(10);

    // Registers that can be read back, with everything else on the bus in between
    for (int i = 0; i < 300; i++) begin
      d = $urandom;
      write(9'h09A, 16'h7FFF); write(9'h09A, {1'b1, d[14:0]});
      check("INTENAR", 9'h01C, {1'b0, d[14:0]});
      write(9'h1F0, $urandom); idle($urandom_range(0, 2));
      write(9'h09E, 16'h7FFF); write(9'h09E, {1'b1, d[14:0] ^ 15'h5A5A});
      check("INTENAR", 9'h01C, {1'b0, d[14:0]});
      check("ADKCONR", 9'h010, {1'b0, d[14:0] ^ 15'h5A5A});
    end
    write(9'h09E, 16'h7FFF); write(9'h09A, 16'h7FFF); write(9'h09C, 16'h7FFF);

    // Interrupts
    write(9'h09A, 16'hE028); idle(4);
    expect_eq("no interrupt", ipl_n, 7);
    int2_n = 0; idle(8);
    expect_eq("INT2", ipl_n, 7 - 2);
    int6_n = 0; idle(8);
    expect_eq("INT6", ipl_n, 7 - 6);
    int2_n = 1; int6_n = 1; idle(4); write(9'h09C, 16'h7FFF); idle(4);
    expect_eq("gone", ipl_n, 7);

    // After a reset the pot pins are pulled down for 8 lines
    repeat (9) begin bus(9'h03C, 1, 0); idle(20); end

    // Pots: driven by us, by someone else, and let go
    write(9'h034, 16'hAA00); idle(4);
    expect_eq("pot pins low", pot, 4'b0000);
    write(9'h034, 16'hEE00); idle(4);
    expect_eq("pot pins 0Y and 1Y high", pot, 4'b1010);
    write(9'h034, 16'h0000); idle(4);
    pot_oe = 4'hF; pot_out = 4'b0110; idle(4);
    check("POTGOR", 9'h016, 16'h1400);

    // Serial port, from TXD to RXD
    write(9'h032, 16'd9);
    for (int i = 0; i < 20; i++) begin
      d = $urandom; d[15:8] = 8'h01;
      write(9'h09C, 16'h0800); write(9'h030, d); idle(140);
      bus(9'h018, 0, 0);
      expect_eq("serial port", {got[14], 6'd0, got[8:0]}, {1'b1, 6'd0, 1'b1, d[7:0]});
    end

    // Sound: constant samples, and the volume
    for (int c = 0; c < 4; c++) begin
      write(9'h0A6 + 16 * c, 16'd400); write(9'h0A8 + 16 * c, 16'd64); write(9'h0AA + 16 * c, 0);
    end
    idle(900); hear("silence", 0, 0);
    for (int c = 0; c < 4; c++) begin
      d = c == 0 ? 16'h7F7F : c == 1 ? 16'hE0E0 : c == 2 ? 16'h1111 : 16'h8080;
      write(9'h09C, 16'h0780);
      write(9'h0AA + 16 * c, d); idle(20);
      case (c)
        0: hear("channel 0", 127, 0);
        1: hear("channel 1", 0, -32);
        2: hear("channel 2", 0, 17);
        3: hear("channel 3", -128, 0);
      endcase
      idle(700);                                   // the last byte stays on the pin
      write(9'h0A8 + 16 * c, 0);
    end

    // A disk: sync word and a byte after it
    write(9'h09E, 16'h7FFF); write(9'h09E, 16'h9500); write(9'h07E, 16'h4489); write(9'h09C, 16'h7FFF);
    repeat (6) flux(16'hAAAA);
    bus(9'h01E, 0, 0); expect_eq("no sync yet", got[12], 0);
    flux(16'h4489); idle(20);
    bus(9'h01E, 0, 0); expect_eq("DSKSYNC", got[12], 1);

    // a reset ends it all
    write(9'h09A, 16'hFFFF);
    res_n = 0; idle(20); res_n = 1; idle(10);
    check("INTENAR after a reset", 9'h01C, 0);

    $display("top, clock %s: %0d checks, %0d errors", phase_name, checks, errors);
    if (errors != 0) $fatal(1, "pin test failed");
    $finish;
  end
endmodule

`ifdef NETLIST
// What Yosys leaves of an open drain, for nextpnr to put into a pad
module \$_TBUF_ (input logic A, E, output wire Y);
  assign Y = E ? A : 1'bz;
endmodule
`endif
