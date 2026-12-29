// Mouse/joystick counters of gen/denise8373_sheet1.v (JOY0DAT $00A, JOY1DAT $00C, JOYTEST $036).
// Each M pin carries two quadrature phases through an external 74LS157 selected
// by CCK: the Q phase (HQ/VQ) while CAS# is high, the other (H/V) while it is low.
// HRM (active-high logical phases): X1 = HQ, X0 = HQ ^ H; X7..X2 count the X1:X0 wraps (3->0 up, 0->3 down).
// Prints one "CHK <name> <got> <want>" line per check, then "DONE".
`timescale 1ns/1ps
module tb_joy;
  reg c7m = 0, cdac = 0, cas = 0;
  reg [8:1] rga = 8'hff;
  reg [15:0] dbo = 16'h0000; reg den = 0;
  wire [15:0] D = den ? dbo : 16'hzzzz;
  wire C7M = ~c7m, CDAC = cdac, CAS_n = cas, CBL_n = 1'b1;
  wire [8:1] RGA = rga;
  // quadrature state per counter: [0]=joy0 H, [1]=joy0 V, [2]=joy1 H, [3]=joy1 V; ph = {Q, P}
  reg [1:0] ph [0:3];
  reg sel = 0; always @(cas) sel <= #8 cas;                // '157 select follows CCK
  // pins are active low (switches/opto pull them down; idle high), so X1 = ~pin HQ
  wire M0H = ~(sel ? ph[0][1] : ph[0][0]), M0V = ~(sel ? ph[1][1] : ph[1][0]),
       M1H = ~(sel ? ph[2][1] : ph[2][0]), M1V = ~(sel ? ph[3][1] : ph[3][0]);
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

  initial begin #20; forever #70.5 c7m = ~c7m; end
  initial begin #55.25; forever #70.5 cdac = ~cdac; end
  always @(posedge c7m) cas <= ~cas;

  task wr(input [8:0] addr, input [15:0] val);
    begin
      @(negedge cas); #5 rga = addr[8:1];
      @(posedge cas); #40 dbo = val; den = 1;
      @(negedge cas); #5 rga = 8'hff;
      @(posedge cas); #5 den = 0;
    end
  endtask
  // read: address while CAS# is high, Denise drives D while it is low (OED# = ~(CASIN & RD))
  task rd(input [8:0] addr, output [15:0] val);
    begin
      @(negedge cas); #5 rga = addr[8:1];
      @(posedge cas); @(negedge cas); #5 rga = 8'hff;
      #120 val = D;
      @(posedge cas);
    end
  endtask

  // one quadrature step of counter c: dir +1 = count up
  // (H,HQ) up sequence 00 -> 10 -> 11 -> 01 -> 00 gives X1:X0 = 0,1,2,3,0
  reg [1:0] pos [0:3];
  task step(input integer c, input integer dir);
    begin
      pos[c] = pos[c] + dir;
      case (pos[c]) 2'd0: ph[c] = 2'b00; 2'd1: ph[c] = 2'b01; 2'd2: ph[c] = 2'b11; default: ph[c] = 2'b10; endcase
    end
  endtask
  task steps(input integer c, input integer n, input integer dir);
    integer i;
    begin for (i = 0; i < n; i = i + 1) begin step(c, dir); repeat (4) @(posedge cas); end end
  endtask

  integer fails = 0;
  task chk(input [8*16:1] name, input [15:0] got, input [15:0] want);
    begin
      $display("CHK %0s %04h %04h %0s", name, got, want, got === want ? "ok" : "FAIL");
      if (got !== want) fails = fails + 1;
    end
  endtask

  reg [15:0] v0, v1;
  integer c;
  initial begin
    if ($test$plusargs("vcd")) begin $dumpfile("sim/tb_joy.vcd"); $dumpvars(0, tb_joy); end
    for (c = 0; c < 4; c = c + 1) begin ph[c] = 2'b00; pos[c] = 0; end
    repeat (8) @(posedge cas);
    wr(9'h036, 16'h0000);                     // JOYTEST: X7..2 = Y7..2 = 0 for both ports
    repeat (6) @(posedge cas);
    rd(9'h00a, v0); rd(9'h00c, v1);
    chk("zero0", v0, 16'h0000); chk("zero1", v1, 16'h0000);
    steps(2, 37, 1);                          // joy1 X +37
    steps(3, 5, -1);                          // joy1 Y -5
    steps(0, 300, 1);                         // joy0 X +300 (wraps)
    steps(1, 70, 1);                          // joy0 Y +70
    repeat (6) @(posedge cas);
    rd(9'h00a, v0); rd(9'h00c, v1);
    chk("count0", v0, {8'd70, 8'd44}); chk("count1", v1, {8'd251, 8'd37});
    steps(2, 50, -1);                         // joy1 X -50 -> 243
    steps(1, 71, -1);                         // joy0 Y -71 -> 255
    repeat (6) @(posedge cas);
    rd(9'h00a, v0); rd(9'h00c, v1);
    chk("down0", v0, {8'd255, 8'd44}); chk("down1", v1, {8'd251, 8'd243});
    // JOYTEST loads bits 15..10 and 7..2 of all four counters; bits 1..0 are the inputs
    wr(9'h036, 16'ha4f0);
    repeat (6) @(posedge cas);
    rd(9'h00a, v0); rd(9'h00c, v1);
    chk("test0", v0, {6'b101001, 2'b11, 6'b111100, 2'b00}); chk("test1", v1, {6'b101001, 2'b11, 6'b111100, 2'b11});
    steps(2, 1, 1); steps(3, 1, 1);           // joy1 X 3->0 carry, Y 3->0 carry
    repeat (6) @(posedge cas);
    rd(9'h00c, v1);
    chk("carry1", v1, {6'b101010, 2'b00, 6'b111101, 2'b00});
    $display("DONE fails=%0d", fails);
    $finish;
  end
  initial begin #20000000; $display("TIMEOUT"); $finish; end
endmodule
