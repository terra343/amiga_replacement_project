// Full-chip scanline test of gen/denise8373_sheet1.v: Agnus-like bus schedule
// (one register slot per CCK, RGA latched while CAS is high, data while CAS
// is low in the following half cycle), RGB sampled every 35.25 ns (4 samples per lores pixel).
`timescale 1ns/1ps
module tb_line;
  reg c7m = 0, cdac = 0, cas = 0;
  reg [8:1] rga = 8'hff;
  reg [15:0] dbo = 16'h0000; reg den = 0;
  wire [15:0] D = den ? dbo : 16'hzzzz;
  wire C7M = ~c7m, CDAC = cdac, CAS_n = cas, CBL_n = 1'b1;
  wire [8:1] RGA = rga;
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
    .RGA1(RGA[1]), .RGA2(RGA[2]), .RGA3(RGA[3]), .RGA4(RGA[4]), .RGA5(RGA[5]), .RGA6(RGA[6]), .RGA7(RGA[7]), .RGA8(RGA[8]),
    .VBB(VBB), .ZD_n(ZD_n));

  // 7M period 141 ns (7.09 MHz); CDAC lags 7M by 90 degrees; CCK = 7M / 2
  initial begin #20; forever #70.5 c7m = ~c7m; end
  initial begin #55.25; forever #70.5 cdac = ~cdac; end
  always @(posedge c7m) cas <= ~cas;

  // ---- bus schedule: NS slots, slot k = one CCK
  localparam NS = 4096;
  reg [8:0] sa [0:NS-1]; reg [15:0] sd [0:NS-1];
  integer k, n, ln, x;
  task put(input [8:0] a, input [15:0] v); begin sa[n] = a; sd[n] = v; n = n + 1; end endtask
  reg srd [0:NS-1];                                      // slot is a read (bus released, D printed)
  task get(input [8:0] a); begin sa[n] = a; sd[n] = 0; srd[n] = 1; n = n + 1; end endtask
  task idle(input integer c); integer j; begin for (j = 0; j < c; j = j + 1) put(9'h1fe, 16'h0); end endtask

  // pixel words (plane 1) and register setup chosen by +mode
  // plusargs: +diwstrt=<hex> +diwstop=<hex> +first=<slot of first BPL1DAT, hex>
  // +words=<n> +fill=<hex word for all words> (default: F0F0 CCCC AAAA FF00...)
  // +bplcon0=<hex> +bplcon1=<hex> +bplcon2=<hex> +stride=<CCKs between fetch groups> +planes=<n> +fill2..6=<hex>
  // +c0..c31=<hex colours> (c0-c3 default 111 F00 0F0 00F) +samp=<sample period ns, real>
  // +s<n>pos= +s<n>ctl= +s<n>data= +s<n>datb= (hex, n=0..7): sprite n written every line right
  // after STRHOR (POS, CTL, DATB, DATA last: arms it), once per line (16 pixels high-res DMA-less)
  // +bplcon3=<hex>  +zd: log lines carry ZD# too ("rgbz <rgb> <zd> x<n>")
  // +clxcon=<hex>: CLXCON written in the setup, CLXDAT read at the start of line 2 (clears it) and
  // twice after it ("RD 00e <value>" lines: the collisions of line 2, then the cleared register)
  reg [15:0] w1 [0:39]; reg [15:0] wp [2:6]; reg [15:0] f2, f3, f4, f5, f6;
  reg [15:0] diwstrt, diwstop, fill, bplcon0, bplcon1, bplcon2, c0, c1, c2, c3; integer first, words, stride, planes, p; reg [8*8:1] cname; reg [15:0] cv;
  reg [15:0] spos [0:7], sctl [0:7], sdata [0:7], sdatb [0:7]; reg [7:0] son; reg [8*10:1] sname; reg [15:0] clxcon; reg clx; reg [15:0] bplcon3;
  initial begin
    if (!$value$plusargs("bplcon0=%h", bplcon0)) bplcon0 = 16'h1200;
    if (!$value$plusargs("bplcon1=%h", bplcon1)) bplcon1 = 16'h0000;
    if (!$value$plusargs("bplcon2=%h", bplcon2)) bplcon2 = 16'h0024;
    if (!$value$plusargs("stride=%d", stride)) stride = 8;
    if (!$value$plusargs("planes=%d", planes)) planes = 1;
    if (!$value$plusargs("c0=%h", c0)) c0 = 16'h0111;
    if (!$value$plusargs("c1=%h", c1)) c1 = 16'h0f00;
    if (!$value$plusargs("c2=%h", c2)) c2 = 16'h00f0;
    if (!$value$plusargs("c3=%h", c3)) c3 = 16'h000f;
    if (!$value$plusargs("fill2=%h", f2)) f2 = 16'h0; wp[2] = f2;
    if (!$value$plusargs("fill3=%h", f3)) f3 = 16'h0; wp[3] = f3;
    if (!$value$plusargs("fill4=%h", f4)) f4 = 16'h0; wp[4] = f4;
    if (!$value$plusargs("fill5=%h", f5)) f5 = 16'h0; wp[5] = f5;
    if (!$value$plusargs("fill6=%h", f6)) f6 = 16'h0; wp[6] = f6;
    if (!$value$plusargs("diwstrt=%h", diwstrt)) diwstrt = 16'h2c81;
    if (!$value$plusargs("diwstop=%h", diwstop)) diwstop = 16'h2cc1;
    if (!$value$plusargs("first=%h", first)) first = 'h38;
    if (!$value$plusargs("words=%d", words)) words = 20;
    for (k = 0; k < 8; k = k + 1) begin
      $sformat(sname, "s%0dpos=%%h", k);  son[k] = $value$plusargs(sname, cv); spos[k] = cv;
      $sformat(sname, "s%0dctl=%%h", k);  if (!$value$plusargs(sname, cv)) cv = 0; sctl[k] = cv;
      $sformat(sname, "s%0ddata=%%h", k); if (!$value$plusargs(sname, cv)) cv = 0; sdata[k] = cv;
      $sformat(sname, "s%0ddatb=%%h", k); if (!$value$plusargs(sname, cv)) cv = 0; sdatb[k] = cv;
    end
    clx = $value$plusargs("clxcon=%h", clxcon);
    if (!$value$plusargs("bplcon3=%h", bplcon3)) bplcon3 = 16'h0000;
    for (k = 0; k < NS; k = k + 1) begin sa[k] = 9'h1fe; sd[k] = 0; srd[k] = 0; end
    for (k = 0; k < 40; k = k + 1) w1[k] = 16'hff00;
    w1[0] = 16'hf0f0; w1[1] = 16'hcccc; w1[2] = 16'haaaa;
    if ($value$plusargs("fill=%h", fill)) for (k = 0; k < 40; k = k + 1) w1[k] = fill;
    n = 0;
    idle(4);
    put(9'h180, c0); put(9'h182, c1); put(9'h184, c2); put(9'h186, c3);
    for (k = 4; k < 32; k = k + 1) begin
      $sformat(cname, "c%0d=%%h", k);
      if ($value$plusargs(cname, cv)) put(9'h180 + 2 * k, cv);
    end
    put(9'h08e, diwstrt);   put(9'h090, diwstop);             // DIWSTRT / DIWSTOP
    put(9'h102, bplcon1); put(9'h104, bplcon2);             // BPLCON1 / BPLCON2
    put(9'h106, bplcon3);                                   // BPLCON3 (ECS; default cleared, as Kickstart does)
    put(9'h100, bplcon0);                                   // BPLCON0 (default 1 plane lores, COLOR)
    if (clx) put(9'h098, clxcon);                           // CLXCON
    idle(8);
    for (ln = 0; ln < 2; ln = ln + 1) begin
      x = n;
      put(9'h03c, 16'h0);                                   // STRHOR
      for (k = 0; k < 8; k = k + 1) if (son[k]) begin
        put(9'h140 + 8 * k, spos[k]); put(9'h142 + 8 * k, sctl[k]);
        put(9'h146 + 8 * k, sdatb[k]); put(9'h144 + 8 * k, sdata[k]);
      end
      if (clx && ln == 1) get(9'h00e);                      // CLXDAT: clear before line 2's window
      while (n < x + first) idle(1);
      for (k = 0; k < words; k = k + 1) begin
        idle(stride - planes);
        for (p = planes; p > 1; p = p - 1) put(9'h110 + 2 * (p - 1), wp[p]);
        put(9'h110, w1[k]);
      end
      while (n < x + 227) idle(1);
    end
    if (clx) begin idle(2); get(9'h00e); idle(2); get(9'h00e); end
  end

  // drive the schedule: address at CAS fall, data from 40 ns after CAS rise to 5 ns after the next rise
  integer slot = 0;
  always @(negedge cas) begin
    #5 rga <= sa[slot][8:1];
    if (slot > 0 && srd[slot - 1]) begin #120 $display("%8t slot %4d RD %h %h", $time, slot - 1, sa[slot - 1], D); end
  end
  always @(posedge cas) begin
    #5 den <= 0;
    #35 dbo <= sd[slot]; den <= (sa[slot] != 9'h1fe) && !srd[slot]; slot <= slot + 1;
  end

  // RGB run-length log
  reg [12:0] last = 13'h1fff; integer t0 = 0, cnt = 0; real samp; reg zdlog;
  initial begin if (!$value$plusargs("samp=%f", samp)) samp = 35.25; zdlog = $test$plusargs("zd"); end
  always #(samp) begin
    if ({zdlog & ZD_n, R, G, B} !== last) begin
      if (cnt && zdlog) $display("%8t slot %4d  rgbz %h %b x%0d", t0, slot, last[11:0], last[12], cnt);
      else if (cnt) $display("%8t slot %4d  rgb %h x%0d", t0, slot, last[11:0], cnt);
      last = {zdlog & ZD_n, R, G, B}; t0 = $time; cnt = 0;
    end
    cnt = cnt + 1;
  end
  `define DUT tb_line.u
  initial begin
    `include "gen/undriven_tie0.vh"
    if ($test$plusargs("vcd")) begin $dumpfile("sim/tb_line.vcd"); $dumpvars(0, tb_line); end
    #(282 * (24 + 3 * 227)); $display("%8t end rgb %h x%0d", $time, last[11:0], cnt); $finish;
  end
endmodule
