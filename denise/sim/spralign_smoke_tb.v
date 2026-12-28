`timescale 1ns/1ps

module spralign_smoke_tb;
  localparam WIDTH = 716;
  localparam HEIGHT = 285;

  reg clk = 1'b0;
  always #8.928 clk = ~clk;

  reg [3:0] phase = 4'd0;
  always @(posedge clk)
    phase <= phase + 4'd1;

  wire cck = phase[3];
  wire cckq = (phase > 4'h3) && (phase < 4'hC);
  wire c7m = phase[2];
  wire cdac = (phase[2:0] > 3'h1) && (phase[2:0] < 3'h6);
  wire c14m = phase[1];
  wire c28m = phase[0];
  wire cck_e = phase[2:0] == 3'd0;
  wire cckq_e = phase[2:0] == 3'd4;
  wire cdac_e = phase[1:0] == 2'd2;
  wire c7m_e = phase[1:0] == 2'd0;
  wire c14m_e = phase[0] == 1'd0;

  reg [7:0] rga = 8'd0;
  reg [15:0] db_in = 16'd0;
  wire [15:0] db_out;
  wire [15:0] db_oen;
  wire [3:0] red, green, blue;
  wire zd, burst;

  denise #(.cfg_ecs(1'b1), .cfg_aga(1'b0)) dut (
    .clk(clk),
    .cck(cck), .cckq(cckq), .c7m(c7m), .cdac(cdac),
    .c14m(c14m), .c28m(c28m),
    .cck_e(cck_e), .cckq_e(cckq_e), .cdac_e(cdac_e),
    .c7m_e(c7m_e), .c14m_e(c14m_e),
    .m0h(1'b0), .m0v(1'b0), .m1h(1'b0), .m1v(1'b0),  .cbl_n(1'b1),
    .rga(rga), .db_in(db_in), .db_out(db_out), .db_oen(db_oen),
    .red(red), .green(green), .blue(blue), .zd(zd), .burst(burst)
  );

  reg capture_active = 1'b0;
  reg capture_subsample = 1'b0;
  integer capture_x = 0;
  integer capture_y = 0;
  reg [23:0] frame [0:WIDTH*HEIGHT-1];
  integer fd;
  integer y, sprite, chunk, index;
  integer fetch_period;
  integer white_count, red_count, background_count;
  integer hstart;
  reg [15:0] bpl_word, sprite_word;
  reg [15:0] sprite_pos, sprite_ctl;

  task bus_write;
    input [7:0] address;
    input [15:0] value;
    begin
      @(negedge clk);
      while (!(cck_e && cck)) @(negedge clk);
      rga = address;
      db_in = value;
      @(negedge clk);
      while (!(cck_e && !cck)) @(negedge clk);
      @(negedge clk);
    end
  endtask

  always @(posedge clk) begin
    if (capture_active && c28m && capture_x < WIDTH) begin
      if (capture_subsample) begin
        capture_subsample <= 1'b0;
        #1;
        frame[capture_y*WIDTH + capture_x] = {red, red, green, green, blue, blue};
        capture_x = capture_x + 1;
      end else begin
        capture_subsample <= 1'b1;
      end
    end
  end

  initial begin
    $dumpfile("test-output/spralign_smoke.vcd");
    $dumpvars(0, spralign_smoke_tb);

    bus_write(8'h80, 16'h1201); // one lores bitplane, ECS enabled
    bus_write(8'h81, 16'h0000); // no scroll
    bus_write(8'h82, 16'h0024); // playfield behind sprites
    bus_write(8'h83, 16'h0020); // border blank enable
    bus_write(8'h47, 16'h0071); // DIWSTRT
    bus_write(8'h48, 16'h00E0); // DIWSTOP
    bus_write(8'hC0, 16'h0444); // COLOR00
    bus_write(8'hC1, 16'h0FFF); // COLOR01

    for (sprite = 0; sprite < 8; sprite = sprite + 1) begin
      hstart = 'h80 + sprite*'h20;
      sprite_pos = ('h32 << 8) | ((hstart >> 1) & 'hFF);
      sprite_ctl = ('hFC << 8) | (hstart & 1);
      bus_write(8'hA0 + sprite*4, sprite_pos);
      bus_write(8'hA1 + sprite*4, sprite_ctl);
      bus_write(8'hA3 + sprite*4, 16'h0000);
    end

    for (y = 0; y < HEIGHT; y = y + 1) begin
      bus_write(8'h1C, 16'h0000); // horizontal reset / leave vertical blank

      if (y < 95) begin
        fetch_period = 32;
        bpl_word = 16'hF0F0;
        sprite_word = 16'hF0F0;
        if ((y % 95) == 0) bus_write(8'h80, 16'h1201);
      end else if (y < 190) begin
        fetch_period = 16;
        bpl_word = 16'hFF00;
        sprite_word = 16'hF0F0;
        if (y == 95) bus_write(8'h80, 16'h9201);
      end else begin
        fetch_period = 8;
        bpl_word = 16'hFFFF;
        sprite_word = 16'hFF00;
        if (y == 190) bus_write(8'h80, 16'h1241);
      end

      if ((y % 95) == 0 || (y % 95) == 34) begin
        for (sprite = 0; sprite < 4; sprite = sprite + 1) begin
          case (sprite)
            0: bus_write(8'hD1, ((y % 95) == 34) ? 16'h0F00 : 16'h0FFF);
            1: bus_write(8'hD5, ((y % 95) == 34) ? 16'h0F00 : 16'h0FFF);
            2: bus_write(8'hD9, ((y % 95) == 34) ? 16'h0F00 : 16'h0FFF);
            3: bus_write(8'hDD, ((y % 95) == 34) ? 16'h0F00 : 16'h0FFF);
          endcase
        end
      end

      for (sprite = 0; sprite < 8; sprite = sprite + 1)
        bus_write(8'hA2 + sprite*4, sprite_word);

      bus_write(8'h88, (y >= 190) ? 16'h0000 : bpl_word);
      capture_x = 0;
      capture_subsample = 1'b0;
      capture_y = y;
      capture_active = 1'b1;

      fork
        begin
          for (chunk = 1; chunk <= (WIDTH-1)/fetch_period; chunk = chunk + 1) begin
            wait (capture_x >= chunk*fetch_period);
            if (y >= 190)
              bus_write(8'h88, (chunk[0]) ? 16'hFFFF : 16'h0000);
            else
              bus_write(8'h88, bpl_word);
          end
        end
        begin
          wait (capture_x >= WIDTH);
        end
      join

      capture_active = 1'b0;
    end

    fd = $fopen("test-output/rtl_spralign_smoke.ppm", "wb");
    if (fd == 0) $fatal(1, "could not open output PPM");
    white_count = 0;
    red_count = 0;
    background_count = 0;
    for (index = 0; index < WIDTH*HEIGHT; index = index + 1) begin
      if      (frame[index] == 24'hFFFFFF) white_count = white_count + 1;
      else if (frame[index] == 24'hFF0000) red_count = red_count + 1;
      else if (frame[index] == 24'h444444) background_count = background_count + 1;
    end
    if (white_count == 0 || red_count == 0 || background_count == 0)
      $fatal(1, "missing expected colors: white=%0d red=%0d background=%0d",
        white_count, red_count, background_count);
    $fwrite(fd, "P6\n%0d %0d\n255\n", WIDTH, HEIGHT);
    for (index = 0; index < WIDTH*HEIGHT; index = index + 1)
      $fwrite(fd, "%c%c%c", frame[index][23:16], frame[index][15:8], frame[index][7:0]);
    $fclose(fd);
    $display("Wrote test-output/rtl_spralign_smoke.ppm");
    $finish;
  end
endmodule