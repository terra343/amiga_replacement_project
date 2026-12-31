// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright 2026 Renee Cousins, The Buffee project
//
// Pipeline stage 2: from layers to palette addresses.
//
// Three colours are looked up per cell, whatever the resolution:
//
//   port   colours   lores              hires         SHRES
//   S      0 - 15    playfield          playfield p0  playfields p2 and p0 as {p2, p0}
//   M      0 - 15    -                  playfield p1  playfields p3 and p1 as {p3, p1}
//   N      16 - 31   sprite, or         sprite        sprite, two pixels as {second, first}
//                    playfield 16 - 31
//
// In SHRES two pixels share one lookup. Software has to set up the palette
// so that bits 3:2 of each gun are right for the first of them and bits 1:0
// for the second. This limits the number of colours to 64 for the SHRES mode.

module colour_select (
    input  logic                 clk,
    input  dn_pkg::timing_t      t,
    input  dn_pkg::control_t     ctrl,
    input  logic                 shres_q,
    input  dn_pkg::layers_t      layers,
    input  logic [7:0]           attached,

    output logic [3:0]           s_addr,
    output logic [3:0]           m_addr,
    output logic [3:0]           n_addr,
    output dn_pkg::port_select_t from_n,         // parts of the cell that take the N colour
    output logic                 half_brite,     // plane 6 halves the brightness
    output logic [1:0]           ham_code,       // planes 6 and 5

    output logic [3:0]           sprite_shown    // p0..p3 show a sprite. Not registered.
  );

  // ---- playfields
  // Dual playfield: three planes each; playfield 2 uses colours 8 to 15.
  function automatic logic [3:0] dual(input logic front, input logic is_pf2, input logic [6:1] pixel);
    dual = !front ? 4'd0
         : is_pf2 ? {1'b1, pixel[6], pixel[4], pixel[2]}
                  : {1'b0, pixel[5], pixel[3], pixel[1]};
  endfunction

  logic [3:0] s_next, m_next;

  always_comb begin
    if (layers.shres) begin
      s_next = {layers.plane[2][2:1] & {2{layers.front[2]}}, layers.plane[0][2:1] & {2{layers.front[0]}}};
      m_next = {layers.plane[3][2:1] & {2{layers.front[3]}}, layers.plane[1][2:1] & {2{layers.front[1]}}};
    end else if (ctrl.dpf) begin
      s_next = dual(layers.front[0], layers.is_pf2[0], layers.plane[0]);
      m_next = dual(layers.front[1], layers.is_pf2[1], layers.plane[1]);
    end else begin
      // no need to look at priority: where a sprite is in front the N port is shown
      s_next = layers.plane[0][4:1] & {4{layers.display}};
      m_next = layers.plane[1][4:1] & {4{layers.display}};
    end
  end

  // ---- sprites. Pair k has the four colours 16 + 4k + {DATB, DATA}. Attached, the pair is one
  // sprite with all 16 colours: the odd one gives the upper two bits.
  logic [7:0] shown;                     // lanes that go into the colour
  logic [3:0] sprite_colour;

  assign shown = layers.show & {8{~layers.front[0] | ctrl.hires | shres_q}};

  always_comb begin
    sprite_colour = '0;
    if (shres_q) begin
      for (int i = 0; i < 4; i++) begin
        if (shown[i])                sprite_colour[1:0] |= layers.lane[i];
        if (layers.show_second[i+4]) sprite_colour[3:2] |= layers.lane[i+4];
      end
    end else begin
      for (int k = 0; k < 4; k++) begin
        if (shown[2*k])   sprite_colour |= {attached[2*k+1] ? 2'd0 : 2'(k), layers.lane[2*k]};
        if (shown[2*k+1]) sprite_colour |= attached[2*k+1] ? {layers.lane[2*k+1], 2'd0}
                                                           : {2'(k), layers.lane[2*k+1]};
      end
    end
  end

  assign sprite_shown = {(|layers.show_second) & ~layers.front[3],
                         (|layers.show_second) & ~layers.front[2],
                         (|layers.show)        & ~layers.front[1],
                         (|layers.show)        & ~layers.front[0]};

  // ---- plane 5 in a normal picture is colours 16 to 31, so the N port (p0 only)
  logic p0_from_n;
  assign p0_from_n = sprite_shown[0] | (layers.plane[0][5] & layers.display & ~ctrl.ham & ~ctrl.dpf);

  // ---- extra half-brite: six planes, neither HAM nor dual playfield; plane 6 halves the colour
  logic half_next;
  assign half_next = layers.plane[0][6] & layers.display
                     & ~sprite_shown[0] & ~ctrl.ham & ~ctrl.dpf & ~ctrl.killehb;

  initial begin
    s_addr     = '0;
    m_addr     = '0;
    n_addr     = '0;
    from_n     = '0;
    half_brite = 1'b1;
    ham_code   = '0;
  end

  always_ff @(posedge clk) if (t.mid) begin
    s_addr        <= s_next;
    m_addr        <= m_next;
    n_addr        <= sprite_colour | (layers.plane[0][4:1] & {4{layers.lores & layers.front[0]}});
    from_n.s_high <= p0_from_n;
    from_n.s_low  <= shres_q ? sprite_shown[2] : p0_from_n;
    from_n.m_high <= sprite_shown[1];
    from_n.m_low  <= shres_q ? sprite_shown[3] : sprite_shown[1];
    half_brite    <= half_next;
    ham_code      <= layers.plane[0][6:5] & {2{layers.display}};
  end

endmodule
