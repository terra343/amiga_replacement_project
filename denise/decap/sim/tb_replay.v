// Lockstep replay: drives gen/denise8373_sheet1.v from a per-CCK register schedule written by
// sim/replay.py (+sched=<hex> one {addr9,data16} per slot, idle = 1fe; +marks=<hex> row+1 on a
// row's first slot; +nslots=<n>; +mouse=<hex> pin states per slot). Logs RGB+ZD# runs
// ("<t> slot <n>  rgb <rgb> <zd> x<n>", reads as "<t> slot <n>  RD <addr> <data>",
// +samp= sample period in ns, default 17.625 = 4 per hires pixel) and "<t> slot <n>  mark row <r>".
`timescale 1ns/1ps
module tb_replay;
  reg c7m = 0, cdac = 0, cas = 0;
  reg [8:1] rga = 8'hff;
  reg [15:0] dbo = 16'h0000; reg den = 0;
  wire [15:0] D = den ? dbo : 16'hzzzz;
  wire C7M = ~c7m, CDAC = cdac, CAS_n = cas;
  wire [8:1] RGA = rga;
  // input pins: +mouse=<hex> one value per slot: bits 7:0 {joy1V, joy1H, joy0V, joy0H} x {Q, P} logical
  // mouse phases, each pin carrying Q while CAS# is high and P while it is low (external 74LS157 on
  // CCK), active low; bit 8 = external blank (CBL# pad low)
  reg [8:0] ms = 9'h000;
  wire CBL_n = ~ms[8];
  reg sel = 0; always @(cas) sel <= #8 cas;
  wire M0H = ~(sel ? ms[1] : ms[0]), M0V = ~(sel ? ms[3] : ms[2]),
       M1H = ~(sel ? ms[5] : ms[4]), M1V = ~(sel ? ms[7] : ms[6]);
  wire VBB, BST_n, ZD_n;
  wire [3:0] R, G, B;
  denise8373_sheet1 u(
    .BLU0(B[0]), .BLU1(B[1]), .BLU2(B[2]), .BLU3(B[3]), .BST_n(BST_n), .C7M(C7M),
    .CAS_n(CAS_n), .CBL_n(CBL_n), .CDAC(CDAC),
    .D0(D[0]), .D1(D[1]), .D2(D[2]), .D3(D[3]), .D4(D[4]), .D5(D[5]), .D6(D[6]), .D7(D[7]),
    .D8(D[8]), .D9(D[9]), .D10(D[10]), .D11(D[11]), .D12(D[12]), .D13(D[13]), .D14(D[14]), .D15(D[15]),
    .GRN0(G[0]), .GRN1(G[1]), .GRN2(G[2]), .GRN3(G[3]),
    .M0H(M0H), .M0V(M0V), .M1H(M1H), .M1V(M1V),
    .RED0(R[0]), .RED1(R[1]), .RED2(R[2]), .RED3(R[3]),
    .RGA1(RGA[1]), .RGA2(RGA[2]), .RGA3(RGA[3]), .RGA4(RGA[4]), .RGA5(RGA[5]), .RGA6(RGA[6]), .RGA7(RGA[7]), .RGA8(RGA[8]),
    .VBB(VBB), .ZD_n(ZD_n));

  // 7M period 141 ns (7.09 MHz); CDAC lags 7M by 90 degrees; CCK = 7M / 2
  // c7m is the inverse of the C7M pin: CCK changes as the pin falls (see PIPELINE.md, Pins and clocks)
  initial begin #20; forever #70.5 c7m = ~c7m; end
  initial begin #55.25; forever #70.5 cdac = ~cdac; end
  always @(posedge c7m) cas <= ~cas;


  // ---- replay schedule: one {addr9, data16} per CCK slot (+sched=file), row markers (+marks=file)
  localparam NS = 16384;
  reg [24:0] sch [0:NS-1]; reg [8:0] mk [0:NS-1]; reg [8:0] mse [0:NS-1]; integer nslots, k;
  reg [1023:0] fs, fm, fq;
  initial begin
    for (k = 0; k < NS; k = k + 1) begin sch[k] = {9'h1fe, 16'h0}; mk[k] = 0; mse[k] = 0; end
    if (!$value$plusargs("sched=%s", fs) || !$value$plusargs("marks=%s", fm)) $fatal(1, "+sched= +marks=");
    $readmemh(fs, sch); $readmemh(fm, mk);
    if ($value$plusargs("mouse=%s", fq)) $readmemh(fq, mse);
    if (!$value$plusargs("nslots=%d", nslots)) nslots = NS;
  end
  reg [12:0] last = 13'h1fff; integer t0 = 0, cnt = 0; real samp;   // last = {ZD#, R, G, B}
  integer slot = 0;
  // reads (JOY0DAT, JOY1DAT, CLXDAT, DENISEID): bus released, D printed as tb_line does
  function isrd(input [8:0] a); isrd = a == 9'h00a || a == 9'h00c || a == 9'h00e || a == 9'h07c; endfunction
  // Two values are printed: D at the end of the read slot (always z, the 8373 drives D only while CCK
  // is low) and D 125 ns into the next slot, just before CCK rises, where the system latches it.
  reg [15:0] d_end;
  always @(negedge cas) begin
    d_end = D;
    #5 rga <= sch[slot][24:17]; ms <= mse[slot];
    if (mk[slot]) begin $display("%8t slot %4d  mark row %0d", $time, slot, mk[slot] - 1); $fflush; end
    if (slot > 0 && isrd(sch[slot - 1][24:16])) begin #120 $display("%8t slot %4d  RD %h %h %h", $time, slot - 1, sch[slot - 1][24:16], d_end, D); end
  end
  // the data stays on the bus until CCK and C7M have both changed again: the chip reopens its data latch there
  // while VHPOSW still loads the H counter, and would load whatever the bus has by then
  reg wr = 0;
  always @(negedge cas) #10 den <= wr;
  always @(posedge cas) begin
    #40 wr = (sch[slot][24:16] != 9'h1fe) && !isrd(sch[slot][24:16]);
    if (wr) begin dbo <= sch[slot][15:0]; den <= 1; end slot <= slot + 1;
    if (slot >= nslots) begin $display("%8t end rgb %h %b x%0d", $time, last[11:0], last[12], cnt); $finish; end
  end

  initial if (!$value$plusargs("samp=%f", samp)) samp = 17.625;
  reg last_bst = 1'b1;
  always #(samp) begin
    if (BST_n !== last_bst) begin $display("%8t slot %4d  BST %b", $time, slot, BST_n); last_bst = BST_n; end
    if ({ZD_n, R, G, B} !== last) begin
      if (cnt) $display("%8t slot %4d  rgb %h %b x%0d", t0, slot, last[11:0], last[12], cnt);
      last = {ZD_n, R, G, B}; t0 = $time; cnt = 0;
    end
    cnt = cnt + 1;
  end
  `define DUT tb_replay.u
  initial begin
    `include "gen/undriven_tie0.vh"
  end
endmodule
