// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright 2026 Renee Cousins, The Buffee project
//
// The ZD pin tells a genlock where to show the external picture instead of ours: 
// 1 is transparent. On an OCS Denise that is where nothing covers the background
// colour. ECS adds two more keys, bit 15 of the colour registers (ZDCTEN) and a
// chosen bitplane (ZDBPEN), an opaque border (BRDNTRAN), and a clock on the pin
// instead (ZDCLKEN). During blanking the pin shows the GAUD bit.
//
// The value is worked out per pixel, p0..p3, along the same pipeline stages as
// the colours.

module genlock (
    input  logic             clk,
    input  dn_pkg::timing_t  t,
    input  dn_pkg::control_t ctrl,
    input  logic             shres_q,
    input  logic             long_line,
    input  logic             blank_next,
    input  logic             blank_now,

    input  dn_pkg::layers_t  layers,          // stage 1
    input  logic [3:0]       sprite_shown,    // stage 2, not registered

    input  logic             s_key, s_key_low,    // stage 3: bits 15 and 14 of the palette colours
    input  logic             m_key, m_key_low,
    input  logic             n_key, n_key_low,

    output logic             zd
  );

  // ---- stage 2 and 3, along with the palette address and the palette
  logic [3:0] plane_key,   plane_key_1  = '0, plane_key_2  = '0;   // the selected bitplane
  logic [3:0] background,  background_1 = '0, background_2 = '0;   // nothing there
  logic [3:0] use_n,       use_n_1      = '0, use_n_2      = '0;   // colour comes from the N port
  logic       see_through, see_through_1 = 1'b0, see_through_2 = 1'b0;

  always_comb begin
    plane_key = '0;
    if (ctrl.zdbpsel < 3'd6)             // there are no planes 7 and 8
      for (int i = 0; i < 4; i++) plane_key[i] = layers.plane[i][ctrl.zdbpsel + 3'd1];
  end

  assign background  = ~sprite_shown & ~layers.front;
  assign use_n       = {sprite_shown[3:1], sprite_shown[0] | (layers.plane[0][5] & layers.lores)};
  assign see_through = ~ctrl.brdntran | layers.display;

  always_ff @(posedge clk) begin
    if (t.mid) begin
      plane_key_1   <= plane_key;
      background_1  <= background;
      use_n_1       <= use_n;
      see_through_1 <= see_through;
    end
    if (t.last) begin
      plane_key_2   <= plane_key_1;
      background_2  <= background_1;
      use_n_2       <= use_n_1;
      see_through_2 <= see_through_1;
    end
  end

  // ---- stage 4. p2 and p3 share their palette colour with p0 and p1 and have bit 14 for a key.
  logic [3:0] colour_key, key, value;
  logic [3:0] value_wait = '0, value_out = '0;

  assign colour_key = {use_n_2[3] ? n_key_low : m_key_low,
                       use_n_2[2] ? n_key_low : s_key_low,
                       use_n_2[1] ? n_key     : m_key,
                       use_n_2[0] ? n_key     : s_key};
  assign key   = (ctrl.zdcten ? colour_key : background_2) | (ctrl.zdbpen ? plane_key_2 : 4'd0);
  assign value = ctrl.zdclken ? 4'b1010 : see_through_2 ? key : 4'd0;

  always_ff @(posedge clk) if (t.last) begin
    value_wait <= value;
    value_out  <= long_line ? value_wait : value;
  end

  // ---- stage 5: the pin. In the chip this is a set of switches that are set up half a cell ahead,
  // which only matters in the cell where a register changes: hence the enables from the past.
  typedef enum logic [1:0] { PIXEL, QUARTERS, AUDIO } source_t;

  logic [1:0] first = PIXEL;                           // what drives the first half
  logic       pixel_before = 1'b0, quarters_before = 1'b0;   // the second half, from before mid cell
  logic       pixel_after, quarters_after;                   // and from now

  assign pixel_after    = ~blank_next & ~ctrl.zdclken & ~ctrl.shres & ctrl.hires;
  assign quarters_after = ctrl.zdclken | (~blank_next & ctrl.shres);

  always_ff @(posedge clk) begin
    if (t.last) first <= (ctrl.zdclken || (!blank_next && shres_q)) ? QUARTERS
                       : blank_next                                 ? AUDIO : PIXEL;
    if (t.mid) begin
      pixel_before    <= ~blank_now & ~ctrl.zdclken & ~shres_q & ctrl.hires;
      quarters_before <= ctrl.zdclken | (~blank_now & shres_q);
    end
  end

  initial zd = 1'b0;
  always_ff @(posedge clk) begin
    if (!t.slot[2]) begin
      case (first)
        PIXEL:    zd <= value_out[0];
        QUARTERS: if (!t.slot[1])                   zd <= value_out[0];
                  else if (shres_q || ctrl.zdclken) zd <= value_out[1];
        default:  zd <= ctrl.gaud;
      endcase
    end else begin
      if (quarters_after || (quarters_before && !pixel_after)) zd <= t.slot[1] ? value_out[3] : value_out[2];
      else if (pixel_before || pixel_after)                    zd <= value_out[1];
      else if (first == AUDIO)                                 zd <= ctrl.gaud;
    end
  end

endmodule
