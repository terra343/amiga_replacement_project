`timescale 1ns/1ps

// Replays a register trace (tick op rga data row, as written by prepare_vamiga_trace.rb or
// decap/sim/replay.py) into denise.v and writes one 716-pixel row per "L" event, in order.
// +trace=<tsv> +height=<rows> +out=<ppm> [+x2: 1432 SHRES pixels per row instead of 716 hires]
// [+zdout=<file>: ZD per pixel, one text line per row]. Ops: A/D write, R read, M mouse pins, L row.
module replay_tb;
  integer WIDTH = 716;
  integer X2 = 0;
  localparam MAXH = 400;
  integer HEIGHT = 285;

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

  reg [7:0] rga = 8'hFF;
  // mouse: "M" sets the logical quadrature phases {joy1V, joy1H, joy0V, joy0H} x {Q, P}; each pin
  // carries Q while the CCK pin is high and P while it is low (external 74LS157), active low.  The pin
  // rises at phase 12 and falls at phase 4 (clock.v)
  wire pin_cck = (phase >= 4'd12) || (phase < 4'd4);
  reg [8:0] ms = 9'h000;    // bit 8: external blank (CBL# low)
  wire cbl_n = ~ms[8];
  wire m0h = ~(pin_cck ? ms[0] : ms[1]), m0v = ~(pin_cck ? ms[2] : ms[3]);
  wire m1h = ~(pin_cck ? ms[4] : ms[5]), m1v = ~(pin_cck ? ms[6] : ms[7]);
  // "R": a read slot; D is printed ("RD addr data") just before the CCK pin rises
  // The trace only lists writes; RGA goes back to idle ($1FE) for the next CCK slot unless that
  // slot has a write too (as on the real bus). Otherwise a strobe repeats over the idle slots after it.
  integer idle_at = -1;
  always @(posedge clk)
    if (tick_count == idle_at) rga = 8'hFF;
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
    .m0h(m0h), .m0v(m0v), .m1h(m1h), .m1v(m1v), .cbl_n(cbl_n),
    .rga(rga), .db_in(db_in), .db_out(db_out), .db_oen(db_oen),
    .red(red), .green(green), .blue(blue), .zd(zd), .burst(burst)
  );

  // +dbg0=<tick> +dbg1=<tick>: internal state every 28 MHz tick in that range
  integer dbg0 = -1, dbg1 = -1;
  initial begin if (!$value$plusargs("dbg0=%d", dbg0)) dbg0 = -1; if (!$value$plusargs("dbg1=%d", dbg1)) dbg1 = -1; end
  always @(posedge clk) if (c28m && tick_count >= dbg0 && tick_count <= dbg1)
    $display("DBG t=%0d row=%0d x=%0d hpos=%0d.%0d hn=%0d hw_=%b vw=%b bus=%b spr=%h nxt=%h win=%b shf0=%h shf1=%h g2=%b q2=%0d spa=%b spb=%b pair=%b ss=%b bg=%b pfs=%b SK=%b MK=%b NK=%b shr_zd=%b rgb=%h zd=%b zc=%b%b%b zb=%b%b bo=%b b10=%b",
      tick_count, nrow - 1, capture_x, dut.r_hpos, dut.r_rhpos[1:0], dut.r_hnet, dut.r_hwin_ena_, dut.r_vwin_sr[8], dut.w_bpl_bus, dut.w_spr_cbus, dut.w_spr_nxt, dut.r_hwin_ena, dut.r_BPLxSHF[0], dut.r_BPLxSHF[1], dut.r_shr_g2, dut.r_shr_q2, dut.r_shr_spa, dut.r_shr_spb, dut.r_shr_low,
      dut.w_shr_ss, dut.w_shr_bg, dut.w_shr_pfs, dut.r_shr_SK, dut.r_shr_MK, dut.r_shr_NK, dut.r_shr_zd, {red, green, blue}, zd, dut.r_ZDCLKEN, dut.w_zdclken, dut.r_zdclk_on, dut.r_zblank, dut.r_gaud_q, dut.r_blank_o, dut.r_brd10);

  // +prow=<row> +px0= +px1=: pixel-stage state for captured x in [px0, px1] of that row
  integer prow = -1, px0 = 0, px1 = 0;
  initial begin if (!$value$plusargs("prow=%d", prow)) prow = -1; if (!$value$plusargs("px0=%d", px0)) px0 = 0; if (!$value$plusargs("px1=%d", px1)) px1 = 0; end
  always @(posedge clk) if (c28m && capture_active && nrow - 1 == prow && capture_x >= px0 && capture_x <= px1)
    $display("PDBG x=%0d rgb=%h zd=%b bpl=%b raw=%b spr=%h sv=%b pff=%b bq=%b svq=%b zc=%b zcq=%b zbp=%b brd2q=%b",
      capture_x, {red, green, blue}, zd, dut.bpl_clut, dut.r_bpl_raw, dut.w_spr_bus, dut.spr_vis, dut.r_pf_front, dut.r_bpl_q,
      dut.r_spr_vis_q, dut.r_zd_clut, dut.r_zd_clut_q, dut.r_zd_bp_q, dut.r_brd2_q);
  always @(posedge clk) if (c28m && capture_active && nrow - 1 == prow && capture_x >= px0 && capture_x <= px1 && dut.r_SHRES)
    $display("SDBG x=%0d rgb=%h g2=%b q2=%0d pfs=%b ss=%b bg=%b spa=%b spb=%b low=%0d f1=%b f2=%b fh=%b zx=%b shr_rgb=%h",
      capture_x, {red, green, blue}, dut.r_shr_g2, dut.r_shr_q2, dut.w_shr_pfs, dut.w_shr_ss, dut.w_shr_bg, dut.r_shr_spa, dut.r_shr_spb,
      dut.r_shr_low, dut.w_shr_f1, dut.w_shr_f2, dut.w_shr_fh, dut.r_shr_zx2, dut.r_shr_rgb);
  integer ph0 = -1, ph1 = -1;   // +ph0= +ph1=: collision-stage state for r_hpos in [ph0, ph1] of row prow
  initial begin if (!$value$plusargs("ph0=%d", ph0)) ph0 = -1; if (!$value$plusargs("ph1=%d", ph1)) ph1 = -1; end
  always @(posedge clk) if (c28m && nrow - 1 == prow && dut.r_hpos >= ph0 && dut.r_hpos <= ph1)
    $display("HDBG H=%0d.%0d hn=%0d cbus=%h bus0=%b brd10=%b hwin=%b clx=%h CLXDAT=%h s5a=%h", dut.r_hpos, dut.r_rhpos[1:0], dut.r_hnet,
      dut.w_spr_cbus, dut.w_bpl_bus0, dut.r_brd10, dut.r_hwin_ena, dut.w_CLXDAT, dut.r_CLXDAT, dut.r_SPRxSHFA[5]);
  integer ik; reg [31:0] keyv;
  always @(posedge clk) if (c28m && capture_active && nrow - 1 == prow && capture_x == px0) begin
    for (ik = 0; ik < 32; ik = ik + 1) keyv[ik] = dut.r_COLOR_KEY[ik];
    $display("PDBG keys(31..0)=%b", keyv);
  end

  // +ldlog: playfield loads (8373 BPLx_LD) with H
  reg ldlog = 1'b0;
  initial ldlog = $test$plusargs("ldlog");
  always @(posedge clk) if (ldlog && dut.c28m) begin
    if (dut.r_pf1_load && ((dut.r_hpos[3:0] & dut.w_delaymask) == (dut.r_PF1H & dut.w_delaymask))) $display("LD1 H=%0d.%0d row=%0d t=%0d", dut.r_hpos, dut.r_rhpos[1:0], nrow - 1, tick_count);
    if (dut.r_pf2_load && ((dut.r_hpos[3:0] & dut.w_delaymask) == (dut.r_PF2H & dut.w_delaymask))) $display("LD2 H=%0d.%0d row=%0d", dut.r_hpos, dut.r_rhpos[1:0], nrow - 1);
  end
  always @(posedge clk) if (ldlog && dut.cck_e && dut.cck && dut.w_wregs_bpl_en && dut.r_rga_in[3:1] == 0)
    $display("W1 H=%0d.%0d row=%0d t=%0d", dut.r_hpos, dut.r_rhpos[1:0], nrow - 1, tick_count);
  always @(posedge clk) if (ldlog && dut.c28m && dut.r_arm == 1) $display("ARM H=%0d.%0d t=%0d", dut.r_hpos, dut.r_rhpos[1:0], tick_count);
  always @(posedge clk) if (ldlog && dut.c28m && (|dut.w_CLXDAT[14:0]) && !dut.r_brd10 && (dut.r_rhpos[1:0] == dut.CLXW_A || dut.r_rhpos[1:0] == dut.CLXW_B)) $display("CLX H=%0d.%0d row=%0d hold=%0d d=%h clx=%b spr=%h bpl=%b ensp=%b", dut.r_hpos, dut.r_rhpos[1:0], nrow - 1, dut.r_clx_hold, dut.w_CLXDAT, dut.w_spr_clx, dut.r_clx_spr, dut.r_clx_bpl, dut.r_ENSP);
  always @(posedge clk) if (ldlog && dut.cck_e && dut.cck && dut.w_rregs_clx_en) $display("CLXRD H=%0d.%0d c28m=%b row=%0d", dut.r_hpos, dut.r_rhpos[1:0], dut.c28m, nrow - 1);
  always @(posedge clk) if (ldlog && dut.cck_e && dut.cck && dut.w_wregs_ctl_en) $display("WCTL%0d H=%0d.%0d c28m=%b x=%0d t=%0d row=%0d", dut.r_rga_in[2:1], dut.r_hpos, dut.r_rhpos[1:0], dut.c28m, capture_x, tick_count, nrow - 1);
  reg capture_active = 1'b0;
  reg capture_subsample = 1'b0;
  integer capture_skip = 0;
  integer capture_x = 0;
  integer capture_y = 0; integer nrow = 0;
  integer read_at = -100, read_at1 = -100; integer read_addr = 0, read_addr1 = 0;
  always @(posedge clk)
    if (tick_count == read_at + 17) $display("RD %03x %04x %0d", read_addr, db_out ^ (~db_oen & 16'hxxxx), nrow - 1);  // bits not driven read x: the 8373 drives all 16 on every read
    else if (tick_count == read_at1 + 17) $display("RD %03x %04x %0d", read_addr1, db_out ^ (~db_oen & 16'hxxxx), nrow - 1);  // back-to-back reads
  reg [25:0] frame [0:2*716*MAXH-1];   // {BURST, ZD, RGB888}
  integer trace_fd, output_fd, scan_status;
  integer target_tick, address, value, row, index;
  integer white_count, red_count, background_count;
  reg [7:0] operation;
  reg [1023:0] trace_path, out_path;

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
      if (capture_subsample || X2) begin
        if (capture_skip > 0) begin
          capture_skip = capture_skip - 1;
        end else begin
          #1;
          frame[capture_y*WIDTH + capture_x] = {burst, zd, red, red, green, green, blue, blue};
          capture_x = capture_x + 1;
        end
      end
    end
  end

  initial begin
    if (!$value$plusargs("trace=%s", trace_path))
      $fatal(1, "usage: +trace=trace.tsv +height=<rows> +out=<ppm>");
    if (!$value$plusargs("height=%d", HEIGHT)) HEIGHT = 285;
    if ($test$plusargs("x2")) begin X2 = 1; WIDTH = 2*716; end
    if (HEIGHT > MAXH) $fatal(1, "height > %0d", MAXH);
    if (!$value$plusargs("out=%s", out_path)) out_path = "test-output/replay.ppm";

    trace_fd = $fopen(trace_path, "r");
    if (trace_fd == 0) $fatal(1, "could not open trace %0s", trace_path);

    while (!$feof(trace_fd)) begin
      scan_status = $fscanf(trace_fd, "%d %c %h %h %d\n",
                            target_tick, operation, address, value, row);
      if (scan_status == 5) begin
        advance_to(target_tick);
        case (operation)
          "A": begin rga = address[7:0]; idle_at = target_tick + 16; end
          "D": db_in = value[15:0];
          "R": begin rga = address[7:0]; idle_at = target_tick + 16; read_at1 = read_at; read_addr1 = read_addr; read_at = target_tick; read_addr = address << 1; end
          "M": ms = value[8:0];
          "L": begin
            if (capture_active && capture_x != WIDTH)
              $fatal(1, "short line %0d: captured %0d pixels", capture_y, capture_x);
            capture_x = 0;
            capture_subsample = 1'b0;
            capture_skip = 0;
            capture_y = nrow; nrow = nrow + 1;
            capture_active = 1'b1;
          end
          default: $fatal(1, "unknown trace operation %c", operation);
        endcase
      end
    end
    $fclose(trace_fd);

    if (nrow != HEIGHT) $fatal(1, "trace has %0d rows, expected %0d", nrow, HEIGHT);
    wait (capture_x == WIDTH);
    capture_active = 1'b0;
    output_fd = $fopen(out_path, "wb");
    if (output_fd == 0) $fatal(1, "could not open output PPM");
    $fwrite(output_fd, "P6\n%0d %0d\n255\n", WIDTH, HEIGHT);
    for (index = 0; index < WIDTH*HEIGHT; index = index + 1)
      $fwrite(output_fd, "%c%c%c", frame[index][23:16], frame[index][15:8], frame[index][7:0]);
    $fclose(output_fd);
    if ($value$plusargs("zdout=%s", out_path)) begin
      output_fd = $fopen(out_path, "w");
      for (index = 0; index < WIDTH*HEIGHT; index = index + 1) begin
        $fwrite(output_fd, "%0d", frame[index][24]);
        if (index % WIDTH == WIDTH - 1) $fwrite(output_fd, "\n");
      end
      $fclose(output_fd);
    end
    if ($value$plusargs("bstout=%s", out_path)) begin   // BURST (active high) per pixel, one line per row
      output_fd = $fopen(out_path, "w");
      for (index = 0; index < WIDTH*HEIGHT; index = index + 1) begin
        $fwrite(output_fd, "%0d", frame[index][25]);
        if (index % WIDTH == WIDTH - 1) $fwrite(output_fd, "\n");
      end
      $fclose(output_fd);
    end
    $display("Wrote %0s", out_path);
    $finish;
  end
endmodule