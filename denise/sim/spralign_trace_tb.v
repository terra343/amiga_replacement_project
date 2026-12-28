`timescale 1ns/1ps

module spralign_trace_tb;
  localparam WIDTH = 716;
  localparam HEIGHT = 285;

  reg clk = 1'b0;
  always #8.928 clk = ~clk;

  reg [3:0] phase = 4'd9;
  always @(posedge clk)
    phase <= phase + 4'd1;

  integer tick_count = 0;
  always @(posedge clk)
    tick_count = tick_count + 1;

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
  integer capture_skip = 0;
  integer capture_x = 0;
  integer capture_y = 0;
  reg [23:0] frame [0:WIDTH*HEIGHT-1];
  integer trace_fd, output_fd, scan_status;
  integer target_tick, address, value, row, index;
  integer white_count, red_count, background_count;
  reg [7:0] operation;
  reg [1023:0] trace_path;

  task advance_to;
    input integer target;
    begin
      while (tick_count < target - 1) @(negedge clk);
      #1;
    end
  endtask

  always @(posedge clk) begin
    if (capture_active && c28m && capture_x < WIDTH) begin
      capture_subsample = ~capture_subsample;
      if (capture_subsample) begin
        if (capture_skip > 0) begin
          capture_skip = capture_skip - 1;
        end else begin
          #1;
          frame[capture_y*WIDTH + capture_x] = {red, red, green, green, blue, blue};
          capture_x = capture_x + 1;
        end
      end
    end
  end

  initial begin
    if (!$value$plusargs("trace=%s", trace_path))
      $fatal(1, "usage: +trace=trace.tsv");

    trace_fd = $fopen(trace_path, "r");
    if (trace_fd == 0) $fatal(1, "could not open trace %0s", trace_path);

    while (!$feof(trace_fd)) begin
      scan_status = $fscanf(trace_fd, "%d %c %h %h %d\n",
                            target_tick, operation, address, value, row);
      if (scan_status == 5) begin
        advance_to(target_tick);
        case (operation)
          "A": rga = address[7:0];
          "D": db_in = value[15:0];
          "L": begin
            if (capture_active && capture_x != WIDTH)
              $fatal(1, "short line %0d: captured %0d pixels", capture_y, capture_x);
            capture_x = 0;
            capture_subsample = 1'b0;
            capture_skip = 0;
            capture_y = row;
            capture_active = 1'b1;
          end
          default: $fatal(1, "unknown trace operation %c", operation);
        endcase
      end
    end
    $fclose(trace_fd);

    if (!capture_active || capture_y != HEIGHT-1)
      $fatal(1, "trace did not cover all image rows");
    wait (capture_x == WIDTH);
    capture_active = 1'b0;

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

    output_fd = $fopen("test-output/rtl_spralign_plus_trace.ppm", "wb");
    if (output_fd == 0) $fatal(1, "could not open output PPM");
    $fwrite(output_fd, "P6\n%0d %0d\n255\n", WIDTH, HEIGHT);
    for (index = 0; index < WIDTH*HEIGHT; index = index + 1)
      $fwrite(output_fd, "%c%c%c", frame[index][23:16], frame[index][15:8], frame[index][7:0]);
    $fclose(output_fd);
    $display("Wrote test-output/rtl_spralign_plus_trace.ppm");
    $finish;
  end
endmodule