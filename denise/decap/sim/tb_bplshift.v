// Unit test of the extracted bitplane shifters (gen/blk_bplshift.v).
// Per 7MHz cycle: shift/load strobe (a C7M2 clockogator pulse), then C7M1 high
// (slave latch, retimed from the drawn C7M2: see tools/fixups.py).
`timescale 1ns/1ps
module tb;
  reg [15:0] rd = 0;
  reg [6:1] rcdat = 0, rld = 0, rsh = 0;
  reg rldat = 0, rc7m2 = 0, rc7m1 = 0;
  wire [15:0] d = rd; wire [6:1] cdat = rcdat, ld = rld, sh = rsh; wire ldat = rldat, c7m2 = rc7m2, c7m1 = rc7m1;
  wire [3:0] p1 = {u.B1_Q15, u.B1_Q14, u.B1_Q13, u.B1_Q12};
  wire [3:0] p2 = {u.B2_Q15, u.B2_Q14, u.B2_Q13, u.B2_Q12};
  wire [1:0] p3 = {u.B3_Q15, u.B3_Q14}, p4 = {u.B4_Q15, u.B4_Q14};
  wire p5 = u.B5_Q15, p6 = u.B6_Q15;
  blk_bplshift u(
    .D0in(d[0]), .D1in(d[1]), .D2in(d[2]), .D3in(d[3]), .D4in(d[4]), .D5in(d[5]), .D6in(d[6]), .D7in(d[7]),
    .D8in(d[8]), .D9in(d[9]), .D10in(d[10]), .D11in(d[11]), .D12in(d[12]), .D13in(d[13]), .D14in(d[14]), .D15in(d[15]),
    .cBPL1DAT(cdat[1]), .cBPL2DAT(cdat[2]), .cBPL3DAT(cdat[3]), .cBPL4DAT(cdat[4]), .cBPL5DAT(cdat[5]), .cBPL6DAT(cdat[6]),
    .BPL1_LD(ld[1]), .BPL2_LD(ld[2]), .BPL3_LD(ld[3]), .BPL4_LD(ld[4]), .BPL5_LD(ld[5]), .BPL6_LD(ld[6]),
    .BPL1_SH(sh[1]), .BPL2_SH(sh[2]), .BPL3_SH(sh[3]), .BPL4_SH(sh[4]), .BPL5_SH(sh[5]), .BPL6_SH(sh[6]),
    .BPL_LDAT(ldat), .C7M1(c7m1), .C7M2(c7m2),
    .B1_Q12(), .B1_Q13(), .B1_Q14(), .B1_Q15(), .B2_Q12(), .B2_Q13(), .B2_Q14(), .B2_Q15(),
    .B3_Q14(), .B3_Q15(), .B4_Q14(), .B4_Q15(), .B5_Q15(), .B6_Q15());
  task cyc(input [6:1] l, input [6:1] s); begin
    rc7m2 = 1; rld = l; rsh = s; #10; rld = 0; rsh = 0; rc7m2 = 0; #10; rc7m1 = 1; #10; rc7m1 = 0; #10;
  end endtask
  task wr(input integer pl, input [15:0] v); begin
    rd = v; #5 rcdat[pl] = 1; #10 rcdat[pl] = 0; #5;
  end endtask
  integer i, m;
  reg [6:1] s;
  initial begin
    for (m = 0; m < 3; m = m + 1) begin
      wr(1, 16'hC5A3); wr(2, 16'h3C96); wr(3, 16'hF00F); wr(4, 16'h1234); wr(5, 16'h8001); wr(6, 16'hAAAA);
      #5 rldat = 1; #10 rldat = 0; #5;
      cyc(6'b111111, 0);
      // m=0: strobe BPL5_SH+BPL6_SH, m=1: BPL3_SH+BPL4_SH, m=2: BPL1_SH+BPL2_SH
      s = m == 0 ? 6'b110000 : m == 1 ? 6'b001100 : 6'b000011;
      $display("strobes %b", s);
      $display("  p1   p2   p3 p4 p5 p6");
      for (i = 0; i < 6; i = i + 1) begin
        $display("  %b %b %b %b %b  %b", p1, p2, p3, p4, p5, p6);
        cyc(0, s);
      end
    end
    $finish;
  end
endmodule
