// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2026 Renee Cousins, The Buffee project
`timescale 1ns/100ps

// One random pin at a time changes, both models settle, all outputs must agree. The clocks run
// in their real order, with /CDAC in between.
module model_tb;
  reg [21:0] x = 22'h3fffff;                       // the inputs other than the clocks
  reg [1:0]  ph = 0; reg cdac_n = 1, rst_ext = 1;
  wire c1 = ph == 1 || ph == 2, c3 = ph == 2 || ph == 3;
  wire [16:0] a, b;                                // MSB first: see `names` below
  tri1 ar, br;                                     // the reset line has a pull-up
  tri1 a1, a2, a3, b1, b2, b3;
  assign ar = rst_ext ? 1'bz : 1'b0, br = rst_ext ? 1'bz : 1'b0;

  `define IN .NOVR(x[0]), .C3(c3), .C1(c1), .NCDAC(cdac_n), .OVL(x[1]), .XRDY(x[2]), .NEXP(x[3]), \
    .A17(x[4]), .A18(x[5]), .A19(x[6]), .A20(x[7]), .A21(x[8]), .A22(x[9]), .A23(x[10]), .NSEL0(x[11]), \
    .NDBR(x[12]), .NBGACK(x[13]), .NAS(x[14]), .PRW(x[15]), .NUDS(x[16]), .NLDS(x[17]), .NDKWD(x[18]), \
    .DKWE(x[19]), .NMTR(x[20]), .NKRES(x[21])
  gary_chip   m (`IN, .NRGAE(a[0]), .NBLS(a[1]), .NRAME(a[2]), .NROME(a[3]), .NRTCR(a[4]), .NRTCW(a[5]), .C4(a[6]),
    .NCDW(a[7]), .NCDR(a[8]), .MTRXD(a[9]), .MTROD(a[10]), .DKWDB(a[11]), .DKWEB(a[12]),
    .NVPA(a1), .NDTACK(a2), .NHALT(a3), .NRESET(ar));
  gary_layout l (`IN, .NRGAE(b[0]), .NBLS(b[1]), .NRAME(b[2]), .NROME(b[3]), .NRTCR(b[4]), .NRTCW(b[5]), .C4(b[6]),
    .NCDW(b[7]), .NCDR(b[8]), .MTRXD(b[9]), .MTROD(b[10]), .DKWDB(b[11]), .DKWEB(b[12]),
    .NVPA(b1), .NDTACK(b2), .NHALT(b3), .NRESET(br));
  assign a[16:13] = {a1, a2, a3, ar}, b[16:13] = {b1, b2, b3, br};

  integer seed, steps, i, r, k, bad = 0; integer low[0:16];
  initial begin
    if (!$value$plusargs("seed=%d", seed)) seed = 1;
    if (!$value$plusargs("steps=%d", steps)) steps = 300000;
    for (k = 0; k < 17; k = k + 1) low[k] = 0;
    x[14] = 0; x[21] = 0; #200 x[21] = 1; #200;    // reset both
    x[14] = 1; repeat (8) begin #100 cdac_n = ~cdac_n; if (cdac_n) begin #100 ph = ph + 1; end end
    #200;
    for (i = 0; i < steps; i = i + 1) begin
      r = $urandom(seed) % 32; if (i == 0) seed = seed + 1;
      if (r < 13) begin cdac_n = ~cdac_n; if (cdac_n) begin #60 ph = ph + 1; end end
      else if (r < 16) x[4 + $urandom % 7] = $urandom;
      else if (r < 19) x[14] = ~x[14];
      else begin
        k = $urandom % 23;
        // mostly the state in which something happens
        if (k == 22) rst_ext = $urandom % 8 != 0;
        else if (k == 0 || k == 21) x[k] = $urandom % 8 != 0;
        else if (k == 13 || k == 2) x[k] = $urandom % 4 != 0;
        else if (k < 4 || k > 10) x[k] = $urandom;
      end
      #60;
      for (k = 0; k < 17; k = k + 1) if (!a[k]) low[k] = low[k] + 1;
      if (a !== b) begin
        bad = bad + 1;
        if (bad < 6) $display("step %0d: model %b layout %b differ %b, inputs %b phase %0d cdac_n %b", i, a, b, a ^ b, x, ph, cdac_n);
      end
    end
    $write("%0d steps, %0d differences. Steps with each output low:", steps, bad);
    for (k = 0; k < 17; k = k + 1) $write(" %0d", low[k]);
    $display("");
    $finish;
  end
endmodule
