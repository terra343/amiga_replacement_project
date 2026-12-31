// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright 2026 Renee Cousins, The Buffee project
//
// Pipeline stage 5: a cell's colours, one after the other, to the pins.
//
//   slot      0    1    2    3    4    5    6    7
//
//   LORES     S........................................
//
//   HIRES     S...................M....................
//
//   SHRES     S.........M.........S.........M..........
//             --------high-------|---------low--------|
//                (two bits per gun, each given twice)

module pixel_output (
    input  logic             clk,
    input  dn_pkg::timing_t  t,
    input  dn_pkg::control_t ctrl,
    input  logic             shres_q,
    input  logic             long_line,
    input  logic             blank,
    input  logic [11:0]      s_rgb,
    input  logic [11:0]      m_rgb,

    output logic [3:0]       red, green, blue,

    output logic             blank_next,     // for the genlock: blank of the next cell
    output logic             blank_now       // and of the one on the pins
  );

  // ---- a last stage, two on long lines. Blanking has its own.
  logic [11:0] s_wait = '0, m_wait = '0, s_out = '0, m_out = '0;
  logic        blank_1 = 1'b0, blank_2 = 1'b0;

  assign blank_next = long_line ? blank_2 : blank_1;
  initial blank_now = 1'b0;

  always_ff @(posedge clk) if (t.last) begin
    s_wait    <= s_rgb;
    m_wait    <= m_rgb;
    s_out     <= long_line ? s_wait : s_rgb;
    m_out     <= long_line ? m_wait : m_rgb;
    blank_1   <= blank;
    blank_2   <= blank_1;
    blank_now <= blank_next;
  end

  // ---- the multiplexer
  logic        first_half, second_quarter;     // of the cell; of the half
  logic [11:0] s_pin, m_pin, sm_pin, shres_pin;
  assign first_half     = ~t.slot[2];
  assign second_quarter =  t.slot[1];

  assign s_pin  = s_out & {12{~blank_now}};
  assign m_pin  = m_out & {12{~blank_now}};
  assign sm_pin = second_quarter ? m_pin : s_pin;

  always_comb begin
    for (int gun = 0; gun < 3; gun++)
      shres_pin[4*gun +: 4] = first_half 
                            ? {2{sm_pin[4*gun+2 +: 2]}} 
                            : {2{sm_pin[4*gun +: 2]}};
  end

  initial {red, green, blue} = '0;
  always_ff @(posedge clk) begin
    if (ctrl.shres)       {red, green, blue} <= shres_pin;
    else if (first_half)  {red, green, blue} <= s_pin;
    else if (ctrl.hires)  {red, green, blue} <= m_pin;
    // the cell in which SHRES is switched off still gets its p2, which then stays
    else if (shres_q && !second_quarter) {red, green, blue} <= shres_pin;
  end

endmodule
