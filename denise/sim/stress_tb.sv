// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright 2026 Renee Cousins, The Buffee project
`timescale 1ns/1ps

// Self-contained regression test: throws pseudo-random register writes and reads at denise.sv, far
// wilder than software would, and prints a signature of all output pins for every 100 lines.
// "make test" compares them with sim/stress.golden.
//
// The golden signatures were made with the previous implementation, which had been compared pixel for
// pixel with the transistor netlist of the 8373R4.  If a change to the design is meant to be
// invisible, they must not change.  If it is not, check it against the netlist with
// decap/sim/replay.py first, then store the new ones with "make golden".

module stress_tb;
  localparam int LINE = 227, LINES = 100, BLOCKS = 24;

  logic       clk  = 1'b0;
  logic [3:0] step = 4'd12;
  always #5 clk = ~clk;
  always @(posedge clk) step <= step + 4'd1;

  logic [8:1]  rga = 8'hFF;
  logic [15:0] db_in = '0, db_out;
  logic        db_drive, zd, burst;
  logic [3:0]  mouse = '0, red, green, blue;
  logic        cbl_n = 1'b1;

  denise dut (
    .clk, .step, .rga, .db_in, .db_out, .db_drive,
    .m0h(mouse[0]), .m0v(mouse[1]), .m1h(mouse[2]), .m1v(mouse[3]), .cbl_n,
    .red, .green, .blue, .zd, .burst
  );

  // ---- random numbers, the same in every simulator (xorshift32)
  logic [31:0] rng = 32'h8373_0001;
  function automatic int random(input int range);
    rng ^= rng << 13;
    rng ^= rng >> 17;
    rng ^= rng << 5;
    return int'(rng[30:0]) % range;
  endfunction

  // ---- one bus slot: {register, data}
  function automatic logic [24:0] transfer(input int slot, input int line);
    logic [15:0] d = 16'(random(65536));
    int          p = random(100);
    if (slot == 0)             return {9'h03C, d};                                // STRHOR
    if (slot == 1 && line[0])  return {9'h03E, d};                                // STRLONG
    if (p < 25)                return {9'h1FE, d};                                // idle
    if (p < 35)                return {9'h110, d};                                // BPL1DAT
    if (p < 45)                return {9'(9'h110 + 2 * random(8)), d};            // BPLxDAT
    if (p < 53)                return {9'(9'h140 + 8 * random(8)), 8'(d >> 8), 8'(slot + random(12))};  // SPRxPOS, soon
    if (p < 61)                return {9'(9'h142 + 2 * random(31)), d};           // SPRxxxx
    if (p < 70)                return {9'(9'h180 + 2 * random(32)), d};           // COLORxx
    if (p < 75)                return {9'h102, d};                                // BPLCON1
    if (p < 79)                return {9'h104, random(2) == 0 ? d : d & 16'h7E64};
    if (p < 82)                return {9'h106, random(3) == 0 ? d : d & 16'hFFF0};
    if (p < 86)                return {9'h100, d | 16'h0001};                     // BPLCON0, ECSENA
    if (p < 88)                return {9'h098, d};                                // CLXCON
    if (p < 90)                return {9'h00E, d};                                // CLXDAT, a read
    if (p < 91)                return {9'(9'h00A + 2 * random(2)), d};            // JOYxDAT, a read
    if (p < 92)                return {9'h07C, d};                                // DENISEID, a read
    if (p < 94)                return {9'(9'h08E + 2 * random(2)), d};            // DIWSTRT, DIWSTOP
    if (p < 95)                return {9'h1E4, d};                                // DIWHIGH
    if (p < 96)                return {9'h036, d};                                // JOYTEST
    if (random(4) == 0)        return {random(2) == 0 ? 9'h02C : 9'(9'h038 + 2 * random(4)), d};  // VHPOSW, strobes
    return {9'(2 * random(256)), d};
  endfunction

  // ---- signature: a CRC-32 over the pins at every clock
  function automatic logic [31:0] crc(input logic [31:0] c, input logic [31:0] d);
    c ^= d;
    for (int i = 0; i < 32; i++) c = c[31] ? (c << 1) ^ 32'h04C1_1DB7 : c << 1;
    return c;
  endfunction

  logic [24:0] now = {9'h1FE, 16'h0000};
  logic [31:0] signature = '1;

  task automatic one_clock;
    @(negedge clk);
    if (step == 4'd8)  db_in = now[15:0];                // stable around the write in step 11
    if (step == 4'd13) db_in = 16'(random(65536));
    // read data counts where the CPU takes it, just before CCK rises
    signature = crc(signature, {db_drive && step == 4'd14 ? db_out : 16'h0000,
                                db_drive, 1'b0, burst, zd, red, green, blue});
  endtask

  initial begin
    while (step != 4'd0) @(negedge clk);
    for (int block = 0; block < BLOCKS; block++) begin
      for (int line = 0; line < LINES; line++) begin
        for (int slot = 0; slot < LINE; slot++) begin
          now = transfer(slot, line);
          rga = now[24:17];
          if (random(4) == 0) {cbl_n, mouse} = 5'(random(32));
          repeat (16) one_clock;
        end
      end
      $display("lines %0d-%0d %08x", block * LINES, block * LINES + LINES - 1, signature);
    end
    $finish;
  end
endmodule
