// Full-chip bring-up of gen/denise8373_sheet1.v: clocks + register writes.
// The pad the dissectors call CAS# is taken to be the colour clock input.
`timescale 1ns/100ps
module tb_chip;
  reg c7m = 0, cdac = 0, cas = 0;
  reg [8:1] rga = 8'hff;
  reg [15:0] dbo = 16'h0000; reg den = 0;
  wire [15:0] D = den ? dbo : 16'hzzzz;
  wire C7M = ~c7m, CDAC = cdac, CAS_n = cas, CBL_n = 1'b1;
  wire RGA1 = rga[1], RGA2 = rga[2], RGA3 = rga[3], RGA4 = rga[4],
       RGA5 = rga[5], RGA6 = rga[6], RGA7 = rga[7], RGA8 = rga[8];
  wire M0H = 1, M0V = 1, M1H = 1, M1V = 1;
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
    .RGA1(RGA1), .RGA2(RGA2), .RGA3(RGA3), .RGA4(RGA4), .RGA5(RGA5), .RGA6(RGA6), .RGA7(RGA7), .RGA8(RGA8),
    .VBB(VBB), .ZD_n(ZD_n));

  // 7M period 141 ns (7.09 MHz); CDAC lags 7M by 90 degrees; CCK = 7M / 2
  initial begin #20; forever #70.5 c7m = ~c7m; end
  initial begin #55.25; forever #70.5 cdac = ~cdac; end   // c7m leads cdac by 90 deg
  always @(posedge c7m) cas <= ~cas;

  // one bus write: RGA is latched while CAS is high (NOCAS), the data while
  // CAS is low (CASIN) in the following half cycle, when CK1 fires the strobe.
  task wr(input [8:0] addr, input [15:0] val);
    begin
      @(negedge cas); #5 rga = addr[8:1];
      @(posedge cas); #40 dbo = val; den = 1;
      @(negedge cas); #5 rga = 8'hff;
      @(posedge cas); #5 den = 0;
    end
  endtask

  initial begin
    if ($test$plusargs("vcd")) begin $dumpfile("sim/tb_chip.vcd"); $dumpvars(0, tb_chip); end
    repeat (8) @(posedge cas);
    wr(9'h100, 16'h8000 | 16'h4000 | 16'h0800 | 16'h0040);   // BPLCON0 HRES BPU=4 HAM SHRES
    repeat (2) @(posedge cas);
    $display("BPLCON0 #1: HRES=%b BPU=%b%b%b HAM=%b DPF=%b SHRES=%b", u.HRES, u.BPUC2, u.BPUC1, u.BPUC0, u.HAM, u.DPF, u.SHRES);
    wr(9'h100, 16'h3000 | 16'h0400);                       // BPU=3 DPF
    repeat (2) @(posedge cas);
    $display("BPLCON0 #2: HRES=%b BPU=%b%b%b HAM=%b DPF=%b SHRES=%b", u.HRES, u.BPUC2, u.BPUC1, u.BPUC0, u.HAM, u.DPF, u.SHRES);
    wr(9'h104, 16'h0024);                                 // BPLCON2 PF2P=4 PF1P=4
    repeat (2) @(posedge cas);
    // the drawn PFxP nets carry the complement (BPLCON2 latch outputs are inverted, see fixups)
    $display("BPLCON2: PF2P=%b%b%b PF1P=%b%b%b", ~u.PF2P2, ~u.PF2P1, ~u.PF2P0, ~u.PF1P2, ~u.PF1P1, ~u.PF1P0);
    $finish;
  end
  initial begin #20000; $display("TIMEOUT"); $finish; end
endmodule
