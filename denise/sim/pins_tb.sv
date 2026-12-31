// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright 2026 Renee Cousins, The Buffee project
`timescale 1ns/1ps

// Pin-level replay: drives top.sv the way an Amiga does (Agnus 390544 and Denise 390110 AC tables) from
// the same schedule files as decap/sim/tb_replay.v, and writes the RGB/ZD/burst pins at 28 MHz, one row
// per mark, in the format of replay_tb.sv.  RGA and D are garbage outside their guaranteed windows.
//   +sched= +marks= +mouse= <hex>  +nslots=<n> +height=<rows> +out=<ppm> +zdout= +bstout=
//   +pll=<ps>: 56 MHz clock edge after a C7M edge (0..17624)   +start=<n>: clock starts n edges late
//   +jit=<ps>: random clock jitter, +- this much   +kick=<slot>: knock the step counter off there
//   +lat=<ticks>: pin latency (56 MHz ticks) that is taken off the captured pictures (default -2: with the
//   netlist's clocks right, the pins change within a tick or so of the chip's)
module SB_PLL40_CORE #(parameter FEEDBACK_PATH = "SIMPLE", parameter [3:0] DIVR = 0, parameter [6:0] DIVF = 0,
    parameter [2:0] DIVQ = 0, parameter [2:0] FILTER_RANGE = 0)
   (input REFERENCECLK, output PLLOUTGLOBAL, input RESETB, input BYPASS);
  reg c = 1'b0; assign PLLOUTGLOBAL = c;
  integer off, st, jit, j0, j1;
  initial begin
    if (!$value$plusargs("pll=%d", off)) off = 0;
    if (!$value$plusargs("start=%d", st)) st = 0;
    if (!$value$plusargs("jit=%d", jit)) jit = 0;
    #((off + jit) / 1000.0); repeat (st) #17.625;
    j0 = 0;
    forever begin                        // edges every TK +- jit, no drift
      c = 1'b1; #8.812 c = 1'b0;
      j1 = (jit == 0) ? 0 : $signed($random) % (jit + 1);
      #((8813 + j1 - j0) / 1000.0); j0 = j1;
    end
  end
endmodule

module pins_tb;
  localparam real TK = 17.625;           // 1/8 of a 141 ns C7M cycle
  localparam W = 1432, MAXH = 400, NS = 16384;
  // slot k: CCK falls at 0, rises at 8 TK, falls at 16 TK.  C7M falls with (0-15 ns after) every CCK edge,
  // CDAC* leads it by 35 ns.
  reg cck = 1'b1, c7m = 1'b1, cdac_n = 1'b1;
  reg [8:1] rga = 8'hff; reg [15:0] dbo = 0; reg dbe = 1'b0;
  reg [24:0] sch [0:NS-1]; reg [8:0] mk [0:NS-1], mse [0:NS-1];
  reg [8:0] ms = 0;                      // bits 7:0 {joy1V, joy1H, joy0V, joy0H} x {Q, P}, bit 8 external blank
  reg sel = 1'b1;                        // external 74LS157 on CCK: Q while CCK is low
  integer nslots, k, slot = 0, lat, height, kick;
  wire [15:0] DB; assign DB = dbe ? dbo : 16'hzzzz;
  wire [3:0] R, G, B; wire bst_n, zd;
  reg cbl_n = 1'b1;
  top dut (.M1H(~(sel ? ms[4] : ms[5])), .M0H(~(sel ? ms[0] : ms[1])), .RGA(rga), .RED(R), .GRN(G), .BLU(B),
    .BURST_n(bst_n), .ZD_n(zd), .CSYNC_n(cbl_n), .CDAC_n(cdac_n), .C7M(c7m), .CCK(cck),
    .M0V(~(sel ? ms[2] : ms[3])), .M1V(~(sel ? ms[6] : ms[7])), .DB(DB));

  function isrd(input [8:0] a); isrd = a == 9'h00a || a == 9'h00c || a == 9'h00e || a == 9'h07c; endfunction
  reg [1023:0] fs, fm, fq, fo;
  reg go = 1'b0; reg [24:0] cur = {9'h1fe, 16'h0}, prv = {9'h1fe, 16'h0};
  initial begin
    for (k = 0; k < NS; k = k + 1) begin sch[k] = {9'h1fe, 16'h0}; mk[k] = 0; mse[k] = 0; end
    if (!$value$plusargs("sched=%s", fs) || !$value$plusargs("marks=%s", fm)) $fatal(1, "+sched= +marks=");
    $readmemh(fs, sch); $readmemh(fm, mk);
    if ($value$plusargs("mouse=%s", fq)) $readmemh(fq, mse);
    if (!$value$plusargs("nslots=%d", nslots)) nslots = NS;
    if (!$value$plusargs("height=%d", height)) height = MAXH;
    if (!$value$plusargs("lat=%d", lat)) lat = -2;
    if (!$value$plusargs("kick=%d", kick)) kick = -1;
    #(16 * TK * 64);                     // clocks run for a while first
    go = 1'b1;
  end

  // clocks; slot boundaries are CCK falls
  integer t = 0;                         // tick in the CCK cycle
  always begin
    case (t)
      0:  begin cck = 1'b0; c7m <= #7 1'b0; sel <= #15 1'b0; end
      2:  cdac_n <= #7 1'b1;
      4:  c7m <= #7 1'b1;
      6:  cdac_n <= #7 1'b0;
      8:  begin cck = 1'b1; c7m <= #7 1'b0; sel <= #15 1'b1; end
      10: cdac_n <= #7 1'b1;
      12: c7m <= #7 1'b1;
      14: cdac_n <= #7 1'b0;
      default: ;
    endcase
    // slot k starts here: new RGA by 40 ns after CCK rises (Agnus: CCKQ low + 110), gone 10 ns after it falls
    if (t == 0 && go) begin
      prv = cur; cur = sch[slot];
      if (mk[slot] != 0) row_mark;
      ms <= #5 mse[slot]; cbl_n <= #5 ~mse[slot][8];
      rga <= #10 $random;
      // the previous slot's data: valid 50 ns before CCK rises, gone 5 ns after
      if (!isrd(prv[24:16])) begin
        dbe <= 1'b1; dbo <= $random;
        dbo <= #(8 * TK - 50.0) (prv[24:16] != 9'h1fe) ? prv[15:0] : $random;
        dbo <= #(8 * TK + 5.0) $random;
      end else dbe <= 1'b0;
      if (slot == kick) dut.cck_sync.step = dut.cck_sync.step + 4'd5;
      slot = slot + 1;
      if (slot > nslots) finish;
    end
    if (t == 8 && go) begin
      if (isrd(prv[24:16])) $display("RD %03x %04x %0d", prv[24:16], DB, nrow - 1);   // the system latches D here
      rga <= #40 cur[24:17];
    end
    #TK t = (t + 1) % 16;
  end

  // capture: pixel x of a row is sampled 2.5 ticks (+ lat) into its 2-tick slot after the row mark
  reg [25:0] frame [0:W*MAXH-1]; integer nrow = 0; integer i, fd;
  // (a row is 1432 pixels = 179 slots, rows are 227 slots apart)
  event ev; integer x;
  task row_mark; begin nrow = nrow + 1; -> ev; end endtask
  always begin
    @(ev); #(TK * (2.5 + lat));
    for (x = 0; x < W; x = x + 1) begin
      frame[(nrow-1)*W + x] = {~bst_n, zd, R, R, G, G, B, B}; #(2 * TK);
    end
  end

  // step changes other than +1 after the start
  reg [3:0] st = 0; integer slips = 0;
  always @(negedge dut.clk) begin
    if (go && dut.step != st + 4'd1) begin slips = slips + 1; $display("slip at slot %0d", slot); end
    st <= dut.step;
  end

  task finish; begin
    if ($value$plusargs("out=%s", fo)) begin
      fd = $fopen(fo, "wb"); $fwrite(fd, "P6\n%0d %0d\n255\n", W, height);
      for (i = 0; i < W * height; i = i + 1) $fwrite(fd, "%c%c%c", frame[i][23:16], frame[i][15:8], frame[i][7:0]);
      $fclose(fd); end
    if ($value$plusargs("zdout=%s", fo)) begin fd = $fopen(fo, "w");
      for (i = 0; i < W * height; i = i + 1) begin $fwrite(fd, "%0d", frame[i][24]); if (i % W == W - 1) $fwrite(fd, "\n"); end $fclose(fd); end
    if ($value$plusargs("bstout=%s", fo)) begin fd = $fopen(fo, "w");
      for (i = 0; i < W * height; i = i + 1) begin $fwrite(fd, "%0d", frame[i][25]); if (i % W == W - 1) $fwrite(fd, "\n"); end $fclose(fd); end
    $display("rows %0d step %0d slips %0d", nrow, dut.step, slips); $finish;
  end endtask
endmodule
