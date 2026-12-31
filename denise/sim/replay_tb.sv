// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright 2026 Renee Cousins, The Buffee project
`timescale 1ns/1ps

// Replays a list of register transfers into denise.sv and saves the picture.
//
//   +trace=<file> +height=<rows>   what to play and how many rows it marks
//   +out=<ppm>                     the picture
//   +zdout=<file> +bstout=<file>   the ZD and BURST pins, a text line of 0 and 1 per row
//   +x2                            28 MHz pixels, 1432 per row, instead of 716 hires pixels
//
// Trace lines are "tick operation address data row", a tick being one clock.  Written by
// decap/sim/replay.py and prepare_vamiga_trace.rb.
//
//   A  RGA gets address (register offset / 2), for one CCK
//   D  the data bus gets data
//   R  like A, for a read; the result is printed as "RD register data row"
//   M  mouse pins get data: bits 7:0 {port 1 V, port 1 H, port 0 V, port 0 H} x {quadrature, plain},
//      active high; bit 8 is external blank
//   L  a row of the picture starts here

module replay_tb;
  localparam int MAX_WIDTH = 1432, MAX_HEIGHT = 400;

  logic       clk  = 1'b0;
  logic [3:0] step = 4'd12;
  int         tick = 0;
  always #8.928 clk = ~clk;
  always @(posedge clk) begin
    step <= step + 4'd1;
    tick = tick + 1;
  end

  // ---- the chip
  logic [8:1]  rga   = 8'hFF;
  logic [15:0] db_in = '0;
  logic [15:0] db_out;
  logic        db_drive;
  logic [8:0]  pins  = '0;
  logic [3:0]  red, green, blue;
  logic        zd, burst;

  // the multiplexer on the mainboard, switched by the CCK pin
  wire cck_pin = step == 4'd15 || step < 4'd7;

  denise dut (
    .clk, .step, .rga, .db_in, .db_out, .db_drive,
    .m0h(~(cck_pin ? pins[0] : pins[1])), .m0v(~(cck_pin ? pins[2] : pins[3])),
    .m1h(~(cck_pin ? pins[4] : pins[5])), .m1v(~(cck_pin ? pins[6] : pins[7])),
    .cbl_n(~pins[8]),
    .red, .green, .blue, .zd, .burst
  );

  // ---- bus: idle again after one CCK, reads sampled where a CPU would
  int idle_at = -1;
  int read_at [2]   = '{-100, -100};
  int read_reg [2]  = '{0, 0};
  int rows = 0;

  always @(posedge clk) begin
    if (tick == idle_at) rga = 8'hFF;
    for (int i = 0; i < 2; i++)
      if (tick == read_at[i] + 17)
        $display("RD %03x %04x %0d", read_reg[i], db_drive ? db_out : 16'hxxxx, rows - 1);
  end

  // ---- capture
  typedef struct packed { logic burst, zd; logic [11:0] rgb; } pixel_t;
  pixel_t frame [MAX_WIDTH * MAX_HEIGHT];
  int     width = 716, height = 285;
  int     x = MAX_WIDTH, y = 0;
  logic   skip = 1'b0;                   // hires: every other 28 MHz pixel

  always @(posedge clk) if (!step[0] && x < width) begin
    skip = ~skip;
    if (skip || width == MAX_WIDTH) begin
      #1 frame[y * width + x] = {burst, zd, red, green, blue};
      x = x + 1;
    end
  end

  // ---- play
  task automatic wait_for(input int target);
    while (tick < target - 1) @(negedge clk);
    #1;
  endtask

  task automatic save_bits(input string path, input bit want_burst);
    int fd = $fopen(path, "w");
    for (int i = 0; i < width * height; i++) begin
      $fwrite(fd, "%0d", want_burst ? frame[i].burst : frame[i].zd);
      if (i % width == width - 1) $fwrite(fd, "\n");
    end
    $fclose(fd);
  endtask

  initial begin
    string path;
    int    fd, at, row;
    logic  [7:0] op, address;
    logic [15:0] data;

    if (!$value$plusargs("trace=%s", path)) $fatal(1, "usage: +trace=<file> +height=<rows> +out=<ppm>");
    void'($value$plusargs("height=%d", height));
    if ($test$plusargs("x2")) width = MAX_WIDTH;
    if (height > MAX_HEIGHT) $fatal(1, "more than %0d rows", MAX_HEIGHT);

    fd = $fopen(path, "r");
    if (fd == 0) $fatal(1, "cannot open %0s", path);
    while ($fscanf(fd, "%d %c %h %h %d\n", at, op, address, data, row) == 5) begin
      wait_for(at);
      case (op)
        "A": begin rga = address; idle_at = at + 16; end
        "D": db_in = data;
        "R": begin
          rga = address; idle_at = at + 16;
          read_at[1] = read_at[0]; read_reg[1] = read_reg[0];
          read_at[0] = at;         read_reg[0] = int'(address) * 2;
        end
        "M": pins = data[8:0];
        "L": begin
          if (rows > 0 && x != width) $fatal(1, "row %0d is short", y);
          y = rows; rows = rows + 1; x = 0; skip = 1'b0;
        end
        default: $fatal(1, "unknown operation %c", op);
      endcase
    end
    $fclose(fd);
    if (rows != height) $fatal(1, "trace has %0d rows, not %0d", rows, height);
    wait (x == width);

    if ($value$plusargs("out=%s", path)) begin
      fd = $fopen(path, "wb");
      $fwrite(fd, "P6\n%0d %0d\n255\n", width, height);
      for (int i = 0; i < width * height; i++)
        $fwrite(fd, "%c%c%c", {2{frame[i].rgb[11:8]}}, {2{frame[i].rgb[7:4]}}, {2{frame[i].rgb[3:0]}});
      $fclose(fd);
    end
    if ($value$plusargs("zdout=%s", path))  save_bits(path, 1'b0);
    if ($value$plusargs("bstout=%s", path)) save_bits(path, 1'b1);
    $finish;
  end
endmodule
