// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright 2026 Renee Cousins, The Buffee project
//
// Pipeline stage 4: from palette colours to the colours of the cell.
//
//   S colour --> HAM ----.
//                         >-- choose --> half-brite --> s_rgb   p0 (and p2)
//   N colour -------------+
//                         >-- choose -----------------> m_rgb   p1 (and p3)
//   M colour ------------'
//
// Hold and modify: planes 5 and 6 say what to do with a pixel.  Either it is one of 16 colours, or it
// is the previous pixel with one gun replaced by planes 1 to 4.  This is how the Amiga shows 4096
// colours with six planes.  It works on S only, so in hires every other pixel is a plain colour.

module colour_mixer (
    input  logic                 clk,
    input  dn_pkg::timing_t      t,
    input  dn_pkg::control_t     ctrl,

    // from colour_select, one stage early: they wait here for the palette
    input  logic [3:0]           s_addr,
    input  dn_pkg::port_select_t from_n,
    input  logic                 half_brite,
    input  logic [1:0]           ham_code,

    input  logic [11:0]          s_colour,
    input  logic [11:0]          m_colour,
    input  logic [11:0]          n_colour,

    output logic [11:0]          s_rgb,        // good at the end of the cell
    output logic [11:0]          m_rgb
  );

  localparam logic [1:0] HAM_LOAD = 2'b00, HAM_BLUE = 2'b01, HAM_RED = 2'b10, HAM_GREEN = 2'b11;

  // the upper two bits of every gun from one colour, the lower two from another
  function automatic logic [11:0] splice(input logic [11:0] high, input logic [11:0] low);
    splice = {high[11:10], low[9:8], high[7:6], low[5:4], high[3:2], low[1:0]};
  endfunction

  logic [3:0]           modify_q = '0;
  logic [1:0]           ham_q    = '0;
  logic                 half_q   = 1'b1;
  dn_pkg::port_select_t from_n_q = '0;

  always_ff @(posedge clk) if (t.last) begin
    modify_q <= s_addr;
    ham_q    <= ham_code;
    half_q   <= half_brite;
    from_n_q <= from_n;
  end

  // ---- HAM
  logic [1:0]  ham_mode = HAM_LOAD;
  logic [11:0] hold     = '0;            // the previous pixel
  logic [11:0] ham_rgb;

  always_comb begin
    ham_rgb = hold;
    case (ham_mode)
      HAM_LOAD:  ham_rgb       = s_colour;
      HAM_RED:   ham_rgb[11:8] = modify_q;
      HAM_GREEN: ham_rgb[7:4]  = modify_q;
      HAM_BLUE:  ham_rgb[3:0]  = modify_q;
    endcase
  end

  always_ff @(posedge clk) begin
    if (t.mid)  ham_mode <= ctrl.ham ? ham_q : HAM_LOAD;
    if (t.last) hold     <= ham_rgb;
  end

  // ---- sprite or playfield, half-brite
  logic [11:0] s_mixed;

  assign s_mixed = splice(from_n_q.s_high ? n_colour : ham_rgb,  from_n_q.s_low ? n_colour : ham_rgb);
  assign m_rgb   = splice(from_n_q.m_high ? n_colour : m_colour, from_n_q.m_low ? n_colour : m_colour);
  assign s_rgb   = half_q ? {1'b0, s_mixed[11:9], 1'b0, s_mixed[7:5], 1'b0, s_mixed[3:1]} : s_mixed;

endmodule
