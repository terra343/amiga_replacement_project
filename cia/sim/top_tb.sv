// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// top.sv, or the netlist after synthesis, on the bus of a 68000 with real
// times: the oscillator has nothing to do with E, and the processor changes the
// bus as early and as late as its data sheet allows. What the registers do is
// the business of tests.cpp; this is about the pins.

`timescale 1ns / 100ps

module top_tb;

  logic clk = 0;
  always #5.02 clk = ~clk;

  logic       e = 0, cs_n = 1, rw = 1, res_n = 0, flag_n = 1, tod = 1;
  logic [3:0] rs = 0;
  logic [7:0] db_out = 0;
  logic       db_oe = 0, cnt_low = 0, sp_low = 0;
  wire  [7:0] db, pa, pb;
  wire        irq_n, pc_n, cnt, sp;

  assign db = db_oe ? db_out : 8'hZZ;
  assign cnt = cnt_low ? 1'b0 : 1'bz;
  assign sp  = sp_low  ? 1'b0 : 1'bz;

  for (genvar i = 0; i < 8; i++) begin : pull
    assign (weak0, weak1) pa[i] = 1'b1;
    assign (weak0, weak1) pb[i] = 1'b1;
  end
  assign (weak0, weak1) irq_n = 1'b1;
  assign (weak0, weak1) pc_n  = 1'b1;
  assign (weak0, weak1) cnt   = 1'b1;
  assign (weak0, weak1) sp    = 1'b1;

  top dut (.CLK(clk), .PHI2(e), .CS_n(cs_n), .RW(rw), .RES_n(res_n), .RS(rs), .DB(db), .IRQ_n(irq_n),
           .PA(pa), .PB(pb), .PC_n(pc_n), .FLAG_n(flag_n), .TOD(tod), .CNT(cnt), .SP(sp));

  int errors = 0, checks = 0;
  task automatic expect_eq(input string what, input logic [7:0] got, wanted);
    checks++;
    if (got !== wanted) begin errors++; $display("%0t %s: %h, not %h", $time, what, got, wanted); end
  endtask

  // ---- One cycle of E, 1410 ns on a PAL machine: low for 6 clocks of the processor, high for 4
  logic [7:0] got;
  realtime    start = 0;
  logic       was_read = 0;
  task automatic bus(input logic cs, read, input logic [3:0] reg_, input logic [7:0] data);
    e = 0;
    #($urandom_range(10, 60)) cs_n = 1; rw = 1; rs = $urandom; db_oe = 0;      // the last cycle ends
    #($urandom_range(250, 500)) if (cs) begin rs = reg_; rw = read; cs_n = 0; end
    #($urandom_range(20, 150)) if (cs && !read) begin db_out = data; db_oe = 1; end
    wait_for(846);
    if (db !== 8'hZZ && !db_oe) expect_eq("data bus driven while E is low", db, 8'hZZ);
    e = 1;
    #564;
    got = db;
    was_read = cs && read;
    if (!cs) expect_eq("data bus without /CS", db, 8'hZZ);
    start = $realtime;
  endtask
  task automatic wait_for(input int ns); #(start + ns - $realtime); endtask

  // The end of a read. The FPGA itself adds another 11 ns or more to these 40.
  always @(negedge e) if (was_read) begin
    #40 expect_eq("read data held for 40 ns", db, got);
    #50 expect_eq("data bus released after 90 ns", db, 8'hZZ);
  end

  task automatic write(input logic [3:0] r, input logic [7:0] d); bus(1, 0, r, d); endtask
  task automatic read (input logic [3:0] r, output logic [7:0] d); bus(1, 1, r, 0); d = got; endtask
  task automatic check(input string what, input logic [3:0] r, input logic [7:0] wanted);
    logic [7:0] d; read(r, d); expect_eq(what, d, wanted);
  endtask
  task automatic idle(input int n); repeat (n) bus(0, 1, 0, 0); endtask

  // ---- a byte on CNT and SP, as another CIA would send it
  task automatic send(input logic [7:0] b);
    for (int i = 7; i >= 0; i--) begin
      cnt_low = 1; sp_low = !b[i]; idle(3);
      cnt_low = 0; idle(3);
    end
    sp_low = 0;
  endtask

  logic [7:0] d, sent, from_sp;
  int         bits;
  always @(posedge cnt) begin from_sp = {from_sp[6:0], sp}; bits++; end

  initial begin
    idle(10); res_n = 1; idle(10);

    // Every register that can be read back, many times, with new timing each time
    for (int i = 0; i < 300; i++) begin
      d = $urandom;
      write(2, d);  check("DDRA", 2, d);
      write(3, ~d); check("DDRB", 3, ~d);
      write(0, d);  idle(1); expect_eq("PA", pa, 8'hFF);      // ones out, the others are pulled up
      write(0, 0);  idle(1); expect_eq("PA", pa, ~d);
      check("PRA", 0, ~d);
      write(1, 0);  idle(1); expect_eq("PB", pb, d);
      check("register 11", 11, 8'hFF);
    end
    write(2, 0); write(3, 0);

    // the interrupt, and what ends it
    write(13, 8'h90); idle(3);
    expect_eq("no IRQ yet", irq_n, 1);
    flag_n = 0; idle(4);
    expect_eq("IRQ from FLAG", irq_n, 0);
    check("ICR", 13, 8'h90); flag_n = 1; idle(1);
    expect_eq("IRQ gone", irq_n, 1);

    // PC
    write(1, 0);
    bits = 0;
    repeat (6) begin idle(1); if (!pc_n) bits++; end
    expect_eq("one cycle of PC", bits, 1);

    // the serial port, both ways
    repeat (20) begin
      sent = $urandom;
      send(sent); idle(4);
      check("serial in", 12, sent);
    end
    write(4, 2); write(5, 0); write(14, 8'h41); idle(10);
    repeat (20) begin
      sent = $urandom; bits = 0;
      write(12, sent); idle(70);
      expect_eq("bits out", bits, 8);
      expect_eq("serial out", from_sp, sent);
    end

    // a reset ends it all
    res_n = 0; idle(3); res_n = 1; idle(1);
    check("CRA after a reset", 14, 0);
    check("TALO after a reset", 4, 8'hFF);

    $display("top: %0d checks, %0d errors", checks, errors);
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
