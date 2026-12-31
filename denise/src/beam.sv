// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright 2026 Renee Cousins, The Buffee project
//
// Where the beam is, and what follows from that alone: blanking, the display 
// window, colour burst.
//
// Denise has no vertical counter and never sees a sync pulse. Once per line 
// Agnus writes to one of three strobe registers, which restarts the horizontal
// counter and says if the line is in vertical blank. All horizontal positions
// in the chip are compares with that counter.
//
//   hpos  $010      $040 $052 $05D      DIWSTRT              DIWSTOP
//   ______                     ___________                       ____________
//         |___________________|           |XXXXXXXXXXXXXXXXXXXXX|            
//   border       blank            border         display            border
//                 |burst|

module beam (
    input  logic             clk,
    input  dn_pkg::timing_t  t,
    input  dn_pkg::bus_t     regs,
    input  dn_pkg::control_t ctrl,
    input  logic             cbl_n,       // external blank

    output logic [8:0]       hpos,        // lores pixels; changes in mid cell
    output logic             display,     // show bitplanes and sprites, else border
    output logic             display_q,   // the same, one cell later
    output logic             blank,       // black, including a blanked border
    output logic             long_line,   // output this line one cell later
    output logic             burst        // colour burst, before the COLOR bit
  );

  // ---- strobes
  logic restart;            // any strobe but STRLONG, which comes in the middle of a line
  assign restart = regs.write && (regs.addr == dn_pkg::STREQU || regs.addr == dn_pkg::STRVBL
                                                              || regs.addr == dn_pkg::STRHOR);
  logic vblank   = 1'b0;    // the line is in vertical blank
  logic strlong  = 1'b0;    // the line is long
  logic burst_ok = 1'b0;    // the line has a burst: all but the ones with equalising pulses

  always_ff @(posedge clk) begin
    if (restart) begin
      vblank  <= regs.addr != dn_pkg::STRHOR;
      strlong <= 1'b0;
    end
    if (regs.write) begin
      if (regs.addr == dn_pkg::STRLONG) strlong  <= 1'b1;
      if (regs.addr == dn_pkg::STRVBL)  burst_ok <= 1'b1;
      if (regs.addr == dn_pkg::STREQU)  burst_ok <= 1'b0;
    end
  end

  // ---- H counter. Bits 8:1 count CCKs, bit 0 is the half of the CCK. A strobe or a write to
  // VHPOSW acts one CCK late; a strobe sets the position to 2.
  logic [7:0] cck_count  = '0;
  logic       cck_half   = 1'b0;
  logic       do_restart = 1'b0, do_load = 1'b0;
  logic [7:0] load_value = '0;

  assign hpos = {cck_count, cck_half};

  always_ff @(posedge clk) begin
    if (t.mid) cck_half <= ~t.second;
    if (regs.write) begin
      do_restart <= restart;
      do_load    <= regs.addr == dn_pkg::VHPOSW;
      load_value <= regs.data[7:0];
      cck_count  <= do_load ? load_value : do_restart ? 8'd1 : cck_count + 8'd1;
    end
  end

  // ---- display window registers. Position bit 8 comes from DIWHIGH, which is new in ECS. Old
  // software never writes it, so a write to DIWSTRT or DIWSTOP goes back to the OCS rule: start in
  // the left half of the line, stop in the right half.
  logic [8:0] diw_start = '0, diw_stop = '0;
  logic       ocs_rule  = 1'b0, ocs_rule_q = 1'b0;

  always_ff @(posedge clk) begin
    if (regs.write) begin
      case (regs.addr)
        dn_pkg::DIWSTRT: begin diw_start[7:0] <= regs.data[7:0]; ocs_rule <= 1'b1; end
        dn_pkg::DIWSTOP: begin diw_stop[7:0]  <= regs.data[7:0]; ocs_rule <= 1'b1; end
        dn_pkg::DIWHIGH: begin
          diw_start[8] <= regs.data[5];
          diw_stop[8]  <= regs.data[13];
          ocs_rule     <= 1'b0;
        end
        default: ;
      endcase
    end
    if (t.mid) ocs_rule_q <= ocs_rule;
  end

  // ---- all the position compares, taken once per cell
  logic at_blank_start = 1'b0, at_blank_end = 1'b0;
  logic at_burst_start = 1'b0, at_burst_end = 1'b0;
  logic at_diw_start   = 1'b0, at_diw_stop  = 1'b0;

  always_ff @(posedge clk) if (t.last) begin
    at_blank_start <= hpos == 9'h010;
    at_burst_start <= hpos == 9'h040;
    at_burst_end   <= hpos == 9'h052;
    at_blank_end   <= hpos == 9'h05D;
    at_diw_start   <= hpos == {diw_start[8] & ~ocs_rule_q, diw_start[7:0]};
    at_diw_stop    <= hpos == {diw_stop[8]  |  ocs_rule_q, diw_stop[7:0]};
  end

  // ---- blank: from the counter, not ending in vertical blank, or from the CBL# pin. Programmable
  // scan rates (BEAMCON0 in Agnus) need the pin, as the positions above are fixed.
  logic       counter_blank;
  logic       use_pin   = 1'b0;
  logic [7:1] pin_blank = '0;            // delay line, a cell per bit
  logic       raw_blank;                 // blank without the border

  sr_latch blank_latch (.clk, .set(at_blank_start), .clear(at_blank_end & ~vblank), .q(counter_blank));

  always_ff @(posedge clk) if (t.last) begin
    use_pin   <= ctrl.extblken;
    // a long line comes out a cell later, but not its external blank: skip a stage
    pin_blank <= {pin_blank[6:2], long_line ? ~cbl_n : pin_blank[1], ~cbl_n};
  end

  assign raw_blank = use_pin ? pin_blank[7] : counter_blank;
  assign blank     = raw_blank | (ctrl.brdrblnk & ~display_q);

  // ---- long lines. NTSC lines alternate between 227 and 228 CCKs. Everything on a long line is
  // output one cell later, to keep it in place against sync. The switch happens while blank.
  logic long_line_q = 1'b0;

  assign long_line = blank ? strlong : long_line_q;

  always_ff @(posedge clk) long_line_q <= long_line;

  // ---- display enable: inside the window, and bitplane data has arrived since the line started.
  // The second part keeps the border on lines without bitplane DMA.
  logic bpl1_written = 1'b0;             // from the write to the end of its cell
  logic raw_blank_q  = 1'b0;
  logic window_open, data_seen;

  always_ff @(posedge clk) begin
    if (regs.write && regs.addr == dn_pkg::BPL1DAT) bpl1_written <= 1'b1;
    else if (t.last)                                bpl1_written <= 1'b0;
    if (t.last) begin
      raw_blank_q <= raw_blank;
      display_q   <= display;
    end
  end
  initial display_q = 1'b0;

  sr_latch window_latch (.clk, .set(at_diw_start), .clear(at_diw_stop),              .q(window_open));
  sr_latch data_latch   (.clk, .set(bpl1_written), .clear(raw_blank & ~raw_blank_q), .q(data_seen));

  assign display = window_open & data_seen;

  // ---- burst, delayed to match the pixels
  logic burst_window;
  logic burst_1 = 1'b0, burst_2 = 1'b0;

  sr_latch burst_latch (.clk, .set(at_burst_start), .clear(at_burst_end), .q(burst_window));

  initial burst = 1'b0;
  always_ff @(posedge clk) begin
    if (t.last) begin
      burst_1 <= burst_window & burst_ok;
      burst_2 <= long_line ? burst_1 : burst_window & burst_ok;
    end
    if (t.mid) burst <= burst_2;
  end

endmodule
