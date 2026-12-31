// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright 2026 Renee Cousins, The Buffee project
`timescale 1ns/1ps

// Draws a small test picture, +out=<ppm>, and shows what Agnus has to send for one.  Three bands,
// lores, hires and SHRES, of a one-plane striped playfield with all eight sprites in front.  The
// sprites are 32 lores pixels apart.  Their pixels are lores pixels in the first two bands and hires
// pixels in the SHRES band, where only sprites 0 to 3 are left, as on the real chip.

module demo_tb;
  localparam int WIDTH = 1432, BAND = 48, HEIGHT = 3 * BAND;

  logic       clk  = 1'b0;
  logic [3:0] step = 4'd12;
  always #5 clk = ~clk;
  always @(posedge clk) step <= step + 4'd1;

  logic [8:1]  rga = 8'hFF;
  logic [15:0] db_in = '0, db_out;
  logic        db_drive, zd, burst;
  logic [3:0]  red, green, blue;

  denise dut (
    .clk, .step, .rga, .db_in, .db_out, .db_drive,
    .m0h(1'b0), .m0v(1'b0), .m1h(1'b0), .m1v(1'b0), .cbl_n(1'b1),
    .red, .green, .blue, .zd, .burst
  );

  // one bus slot
  task automatic put(input logic [8:0] register = 9'h1FE, input logic [15:0] data = '0);
    while (step != 4'd0) @(negedge clk);
    rga = register[8:1];
    while (step != 4'd8) @(negedge clk);
    db_in = data;
    while (step != 4'd15) @(negedge clk);
  endtask

  logic [11:0] frame [WIDTH * HEIGHT];
  int          x = WIDTH, y = 0;
  always @(posedge clk) if (!step[0] && x < WIDTH) begin
    #1 frame[y * WIDTH + x] = {red, green, blue};
    x = x + 1;
  end

  // ---- colours.  In lores and hires a pixel is a colour register.  In SHRES two pixels share one, bits
  // 3:2 of each gun for the first and 1:0 for the second (see src/colour_select.sv).
  localparam logic [11:0] GREY = 12'h555, WHITE = 12'hFFF;
  localparam logic [3:0][11:0] SPRITE = {12'h00F, 12'h0A0, 12'hF00, 12'h000};     // of DATB, DATA = 3, 2, 1

  function automatic logic [15:0] two(input logic [11:0] first, input logic [11:0] second);
    return {4'h0, (first & 12'hCCC) | (second & 12'h333)};
  endfunction

  task automatic palette(input bit shres);
    for (int i = 0; i < 6; i++)          // COLOR00-05
      if (shres) put(9'(9'h180 + 2 * i), two(i[0] ? WHITE : GREY, i[2] ? WHITE : GREY));
      else       put(9'(9'h180 + 2 * i), {4'h0, i[0] ? WHITE : GREY});
    for (int i = 0; i < 16; i++)         // COLOR16-31
      put(9'(9'h1A0 + 2 * i), shres ? two(SPRITE[i % 4], SPRITE[i / 4]) : {4'h0, SPRITE[i % 4]});
  endtask

  initial begin
    string path;
    int    fd, period;

    put(9'h104, 16'h0024);                               // BPLCON2: sprites in front of the playfield
    put(9'h08E, 16'h2C81);                               // DIWSTRT: display from H = $081
    put(9'h090, 16'h2CC1);                               // DIWSTOP: to $1C1
    for (int i = 0; i < 8; i++) begin
      put(9'(9'h140 + 8 * i), 16'(16'h2C00 + 72 + 16 * i));    // SPRxPOS: H / 2
      put(9'(9'h142 + 8 * i), 16'h0000);                       // SPRxCTL
    end

    for (int line = 0; line < HEIGHT; line++) begin
      if (line % BAND == 0) palette(line / BAND == 2);
      case (line / BAND)                                 // BPLCON0: one plane
        0:       begin put(9'h100, 16'h1201); period = 8; end
        1:       begin put(9'h100, 16'h9201); period = 4; end
        default: begin put(9'h100, 16'h1241); period = 2; end
      endcase
      put(9'h03C);                                       // STRHOR: a visible line starts
      y = line; x = 0;
      for (int slot = 0; slot < 225; slot++) begin
        if (slot >= 4 && slot < 20) begin                // sprite DMA: DATA, DATB
          int i = (slot - 4) / 2;
          put(9'(9'h144 + 8 * i + 2 * (slot % 2)), slot[0] ? 16'hF00F : 16'hFF00);
        end
        else if (slot >= 56 && slot < 216 && slot % period == 0) put(9'h110, 16'hF0F0);   // BPL1DAT
        else put();
      end
    end

    if (!$value$plusargs("out=%s", path)) path = "demo.ppm";
    fd = $fopen(path, "wb");
    if (fd == 0) $fatal(1, "cannot write %0s", path);
    $fwrite(fd, "P6\n%0d %0d\n255\n", WIDTH, HEIGHT * 4);  // a line is four SHRES pixels high
    for (int i = 0; i < HEIGHT * 4; i++)
      for (int k = 0; k < WIDTH; k++)
        $fwrite(fd, "%c%c%c", {2{frame[i / 4 * WIDTH + k][11:8]}}, {2{frame[i / 4 * WIDTH + k][7:4]}},
                              {2{frame[i / 4 * WIDTH + k][3:0]}});
    $fclose(fd);
    $display("wrote %0s", path);
    $finish;
  end
endmodule
