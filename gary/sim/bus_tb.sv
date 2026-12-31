// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2026 Renee Cousins, The Buffee project
`timescale 1ns/100ps

// The FPGA (top.sv, with pad delays) and the model of the chip on the same
// bus. The CPU follows the DTACK of the model.
//
// Checked: at every point where the 68000 looks at DTACK both say the same;
// no output differs for longer than LIMIT; no output has a pulse of its own.
// Printed: how late the FPGA is, per output.
//
//   +mode=0  68000 in step with the clocks, delays anywhere within its data sheet
//   +mode=1  a card or accelerator: strobes at any time, half of the cycles as DMA
//   +pll=    phase of the fast clock, in 100 ps   +cycles=   +seed=
//
// Nothing changes at the clock edges or within APART ns of something else.
// Closer than that the chip itself can go either way.

module SB_PLL40_CORE #(parameter FEEDBACK_PATH = "SIMPLE", parameter [3:0] DIVR = 0, parameter [6:0] DIVF = 0,
    parameter [2:0] DIVQ = 0, parameter [2:0] FILTER_RANGE = 0)
   (input REFERENCECLK, output PLLOUTGLOBAL, input RESETB, input BYPASS);
  reg c = 0; integer off; assign PLLOUTGLOBAL = c;
  initial begin                                       // 16 clocks in 141 ns, with some jitter
    if (!$value$plusargs("pll=%d", off)) off = 0;
    #(off / 10.0);
    forever begin #4.3 c = 1; #4.4 c = 0; if ($urandom % 9 != 0) #0.1; else #0.4; end
  end
endmodule

module bus_tb;
  localparam real Q = 35.25;                          // a quarter of 141 ns
  localparam real LIMIT = 45, PAD = 4.5;            // nextpnr: 9.6 ns from pin to pin
  localparam real AFTER = 12, BEFORE = 28, APART = 20;

  // ---- clocks
  reg cck = 0, cckq = 0, cdac_n = 0; reg [1:0] ph = 0;
  realtime edge_at = 0;
  always begin                                        // /CDAC rises 35 ns before each CCKQ edge
    #Q cdac_n = 1;
    #Q cckq = cck; edge_at = $realtime;
    #Q cdac_n = 0;
    #Q cck = ~cck; edge_at = $realtime;
  end
  wire c7m = cck ~^ cckq;

  // ---- the bus
  reg [23:1] a = 0; reg as_n = 1, uds_n = 1, lds_n = 1, rw = 1, bgack_n = 1, ovr_n = 1, xrdy = 1;
  reg blit_n = 1, ovl = 1, exram_n = 1, sel_n = 1, mtr_n = 1, dkwd_n = 1, dkwe = 0, kres_n = 0;

  wire [16:0] chip, fpga;
  localparam [17*8*8-1:0] NAMES = {"RST_n   ","HLT_n   ","DTACK_n ","VPA_n   ","DKWEB   ","DKWDB   ","MTRON   ","MTRX    ",
    "OEL_n   ","OEB_n   ","LATCH   ","CLKWR_n ","CLKRD_n ","ROMEN_n ","RAMEN_n ","BLISS_n ","REGEN_n "};

  tri1 [3:0] co, fo;                                  // the four open drain outputs, with pull-ups
  gary_chip model (.NOVR(ovr_n), .C3(cckq), .C1(cck), .NCDAC(cdac_n), .OVL(ovl), .XRDY(xrdy), .NEXP(exram_n),
    .A17(a[17]), .A18(a[18]), .A19(a[19]), .A20(a[20]), .A21(a[21]), .A22(a[22]), .A23(a[23]),
    .NSEL0(sel_n), .NDBR(blit_n), .NBGACK(bgack_n), .NAS(as_n), .PRW(rw), .NUDS(uds_n), .NLDS(lds_n),
    .NDKWD(dkwd_n), .DKWE(dkwe), .NMTR(mtr_n), .NKRES(kres_n),
    .NRGAE(chip[0]), .NBLS(chip[1]), .NRAME(chip[2]), .NROME(chip[3]), .NRTCR(chip[4]), .NRTCW(chip[5]), .C4(chip[6]),
    .NCDW(chip[7]), .NCDR(chip[8]), .MTRXD(chip[9]), .MTROD(chip[10]), .DKWDB(chip[11]), .DKWEB(chip[12]),
    .NVPA(co[0]), .NDTACK(co[1]), .NHALT(co[2]), .NRESET(co[3]));
  assign chip[16:13] = co;

  // Pads and routing of the FPGA: transport delays on both sides
  reg [38:0] in_d; wire [16:0] raw; reg [16:0] out_d;
  wire [38:0] in = {a[23:17], cck, cckq, cdac_n, as_n, uds_n, lds_n, rw, bgack_n, ovr_n, xrdy, blit_n, ovl, exram_n,
                    sel_n, mtr_n, dkwd_n, dkwe, kres_n, 14'd0};
  always @(in)  in_d  <= #PAD in;
  always @(raw) out_d <= #PAD raw;
  assign fpga = out_d;
  top fpga_top (.A(in_d[38:32]), .CCK(in_d[31]), .CCKQ(in_d[30]), .CDAC_n(in_d[29]), .AS_n(in_d[28]), .UDS_n(in_d[27]),
    .LDS_n(in_d[26]), .RW(in_d[25]), .BGACK_n(in_d[24]), .OVR_n(in_d[23]), .XRDY(in_d[22]), .BLIT_n(in_d[21]),
    .OVL(in_d[20]), .EXRAM_n(in_d[19]), .SEL0_n(in_d[18]), .MTR_n(in_d[17]), .DKWD_n(in_d[16]), .DKWE(in_d[15]),
    .KRES_n(in_d[14]),
    .REGEN_n(raw[0]), .BLISS_n(raw[1]), .RAMEN_n(raw[2]), .ROMEN_n(raw[3]), .CLKRD_n(raw[4]), .CLKWR_n(raw[5]),
    .LATCH(raw[6]), .OEB_n(raw[7]), .OEL_n(raw[8]), .MTRX(raw[9]), .MTRON(raw[10]), .DKWDB(raw[11]), .DKWEB(raw[12]),
    .VPA_n(fo[0]), .DTACK_n(fo[1]), .HLT_n(fo[2]), .RST_n(fo[3]));
  assign raw[16:13] = fo;

  // ---- compare
  reg checking = 0;
  integer errors = 0, samples = 0, cycles = 0, seen_low = 0;
  real late_fall[0:16], late_rise[0:16]; integer changes[0:16];
  genvar g;
  generate for (g = 0; g < 17; g = g + 1) begin : pin
    realtime since = 0, last = 0; reg flagged = 0; integer nc = 0, nf = 0;
    initial begin late_fall[g] = 0; late_rise[g] = 0; changes[g] = 0; end
    always @(chip[g]) if (checking) begin changes[g] = changes[g] + 1; nc = nc + 1; last = $realtime; end
    always @(fpga[g]) if (checking) nf = nf + 1;
    always @(chip[g], fpga[g]) begin
      if (chip[g] !== fpga[g]) since = $realtime;
      else if (checking && since > 0) begin
        if (chip[g] && $realtime - since > late_rise[g])  late_rise[g] = $realtime - since;
        if (!chip[g] && $realtime - since > late_fall[g]) late_fall[g] = $realtime - since;
      end
    end
    always #10 begin
      if (checking && chip[g] !== fpga[g] && $realtime - since > LIMIT) begin
        if (!flagged) fail(g, "stays different");
        flagged = 1;
      end else if (chip[g] === fpga[g]) begin
        if (checking && !flagged && $realtime > 4200 && $realtime - last > LIMIT && nf > nc) begin fail(g, "has a pulse of its own"); end
        if ($realtime - last > LIMIT) begin nf = 0; nc = 0; end
        flagged = 0;
      end
    end
  end endgenerate

  task fail(input integer n, input [8*24-1:0] what);
    begin
      errors = errors + 1;
      if (errors < 8) $display("%0t %0s %0s: chip %b fpga %b, cycle %0d a=%h rw=%b as_n=%b cck=%b cckq=%b", $realtime,
        NAMES[n*64 +: 64], what, chip[n], fpga[n], cycles, {a, 1'b0}, rw, as_n, cck, cckq);
    end
  endtask

  // ---- masters
  integer mode, seed, limit, pll;
  function real rnd(input real lo, input real hi); rnd = lo + (hi - lo) * ($urandom % 1000) / 1000.0; endfunction
  // A moment that is not close to a clock edge or another event. Edges of CCK and CCKQ come every 2Q.
  realtime event_at = 0;
  always @(as_n, uds_n, lds_n, ovr_n, xrdy) event_at = $realtime;
  task automatic away;
    realtime e, v; bit ok;
    ok = 0;
    while (!ok) begin
      e = $realtime - edge_at; v = $realtime - event_at;
      if (e < AFTER) #(AFTER - e); else if (e > 2 * Q - BEFORE) #(2 * Q - e + AFTER);
      else if (v < APART) #(APART - v); else begin ok = 1; event_at = $realtime; end
    end
  endtask

  function [23:1] address(input integer r);
    case (r % 12)
      0, 1, 2: address = {4'h0, 19'd0} + ($urandom % (1 << 20));
      3: address = 23'h600000 + ($urandom % (1 << 18));
      4: address = 23'h6f0000 + ($urandom % (1 << 16));
      5: address = 23'h7c0000 + ($urandom % (1 << 18));
      6: address = 23'h5f0000 + ($urandom % (1 << 16));
      7: address = 23'h6e0000 + ($urandom % (1 << 16));
      8: address = 23'h100000 + ($urandom % (1 << 22));
      9: address = 23'h600000 + ($urandom % (1 << 20));
      default: address = $urandom;
    endcase
  endfunction

  integer waits; reg done;
  task sample;                                        // where the 68000 looks: before the fall that ends S4
    begin
      samples = samples + 1;
      if (chip[14] !== fpga[14]) begin errors = errors + 1;
        if (errors < 8) $display("%0t DTACK differs where the CPU samples it, a=%h", $realtime, {a, 1'b0}); end
      if (!chip[14]) seen_low = seen_low + 1;
    end
  endtask

  task cpu_cycle;                                     // starts at S0, C7M high
    reg [1:0] size;
    begin
      @(negedge c7m); #(rnd(5, 60)); a = address($urandom); size = $urandom;
      @(posedge c7m); #(rnd(10, 30)); rw = $urandom; #(rnd(0, 28));                   // S2
      as_n = 0; if (rw) begin uds_n = size == 1; lds_n = size == 2; end
      if (!rw) begin @(posedge c7m); #(rnd(5, 58)); uds_n = size == 1; lds_n = size == 2; end
      else @(posedge c7m);
      done = 0; waits = 0;
      while (!done) begin
        // 10 ns before C7M falls
        if (2 * Q - ($realtime - edge_at) > 10) #(2 * Q - ($realtime - edge_at) - 10);
        sample; done = !chip[14] || !chip[13] || waits > 12 || (!ovr_n && waits > 3); waits = waits + 1;
        @(posedge c7m);
      end
      @(negedge c7m); #(rnd(10, 58));                                                 // S7
      as_n = 1; uds_n = 1; lds_n = 1;
      @(posedge c7m);
    end
  endtask

  task free_cycle;                                    // strobes with no relation to our clocks
    reg [1:0] size; realtime t0;
    begin
      if ($urandom % 2) begin #(rnd(0, 40)); away; bgack_n = $urandom; #30; end
      away; a = address($urandom); rw = $urandom; size = $urandom; #(rnd(30, 200)); away;
      as_n = 0; if ($urandom % 2) #(rnd(0, 100)); away; uds_n = size == 1; lds_n = size == 2;
      t0 = $realtime;
      while (chip[14] && chip[13] && $realtime - t0 < 1500 && (ovr_n || $realtime - t0 < 300)) #10;
      if (chip[14] !== fpga[14]) #LIMIT;
      #(rnd(40, 250)); away;
      uds_n = 1; lds_n = 1; if ($urandom % 2) #(rnd(0, 40)); away;
      as_n = 1; #(rnd(35, 200)); away;
    end
  endtask

  initial begin
    if (!$value$plusargs("mode=%d", mode)) mode = 0;
    if (!$value$plusargs("seed=%d", seed)) seed = 1;
    if (!$value$plusargs("cycles=%d", limit)) limit = 20000;
    if (!$value$plusargs("pll=%d", pll)) pll = 0;
    waits = seed; void'($urandom(waits));
    #2000 kres_n = 1; #2000 checking = 1; #500;
    repeat (3) @(posedge c7m);
    while (cycles < limit) begin
      cycles = cycles + 1;
      if (cycles % 64 == 0) begin ovl = $urandom % 8 == 0; exram_n = $urandom; end
      if (cycles % 1500 == 0) begin #100 away; kres_n = 0; #600 away; kres_n = 1; #300 @(posedge c7m); end
      if (mode == 0) cpu_cycle; else free_cycle;
    end
    $write("mode %0d, clock phase %4.1f ns, seed %0d: %0d cycles, %0d DTACK samples (%0d low), %0d errors\n",
           mode, pll / 10.0, seed, cycles, samples, seen_low, errors);
    if ($test$plusargs("table")) begin
      $display("  output     changes   later than the chip by, at most (ns, falling and rising)");
      for (int n = 0; n < 17; n++) $display("  %0s %9d %7.1f %7.1f", NAMES[n*64 +: 64], changes[n], late_fall[n], late_rise[n]);
    end
    if (errors != 0) $fatal(1, "bus test failed");
    $finish;
  end

  // ---- everybody else on the bus
  always @(posedge cckq) begin #(rnd(2, 60)); blit_n = $urandom % 3 != 0; end           // Agnus
  always @(negedge as_n) begin                                                          // cards
    if ($urandom % 6 == 0) begin #(rnd(5, 60)); away; xrdy = 0; #(rnd(20, 900)); away; xrdy = 1; end
  end
  always @(negedge as_n) if ($urandom % 9 == 0) begin
    #(rnd(3, 30)); away; ovr_n = 0; @(posedge as_n); #(rnd(5, 30)); away; ovr_n = 1; end
  always begin                                                                          // disk
    #(rnd(150, 900)); case ($urandom % 5)
      0: mtr_n = ~mtr_n; 1: sel_n = ~sel_n; 2: dkwd_n = ~dkwd_n; 3: dkwe = ~dkwe;
      4: begin mtr_n = $urandom; sel_n = ~sel_n; end endcase
  end
endmodule
