// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright 2026 Renee Cousins, The Buffee project
//
// Pipeline stage 1: who is in front?
//
// Sprites have a fixed order, 0 in front of 7.
// For the choice between sprites and playfields they
// count in pairs: 0/1, 2/3, 4/5, 6/7. 
//
// PF1P and PF2P say how many pairs are in front of a playfield:
//
//   PFxP = 2:    pair 0   pair 1   | playfield x |   pair 2   pair 3
//
// Values above 4 make no sense, but games have used them. 
// The playfield then never counts as in front, not even where there is no sprite.
// In dual playfield mode such pixels get colour 0, and the
// other playfield does not show through.
//
// In dual playfield mode it is first decided which playfield is in front
// of the other, and only that one is compared with the sprites.

module layer_priority (
    input  logic             clk,
    input  dn_pkg::timing_t  t,
    input  dn_pkg::control_t ctrl,
    input  logic             shres_q,
    input  logic             display,
    input  logic [3:0][6:1]  plane,
    input  logic [7:0][1:0]  lane,
    input  logic [7:0]       attached,
    output dn_pkg::layers_t  layers
  );

  dn_pkg::layers_t decided;

  // ---- pixels each mode has: p1 in hires and SHRES, there from planes 1 to 4 and 1 to 2; p2 and p3
  // in SHRES
  logic [3:0][6:1] pixel;
  assign pixel[0] = plane[0];
  assign pixel[1] = plane[1] & {2'b00, {4{ctrl.hires | shres_q}}};
  assign pixel[2] = plane[2] & {4'b0000, {2{shres_q}}};
  assign pixel[3] = plane[3] & {4'b0000, {2{shres_q}}};

  // ---- sprite against sprite
  logic [7:0] on;                        // the lane has a pixel
  logic [3:0] pair_on;
  logic [2:0] first_pair;                // lowest pair with a pixel, 4 for none

  always_comb begin
    for (int i = 0; i < 8; i++) on[i] = |lane[i];
    for (int i = 0; i < 4; i++) pair_on[i] = on[2*i] | on[2*i+1];
    if      (pair_on[0]) first_pair = 3'd0;
    else if (pair_on[1]) first_pair = 3'd1;
    else if (pair_on[2]) first_pair = 3'd2;
    else if (pair_on[3]) first_pair = 3'd3;
    else                 first_pair = 3'd4;
  end

  always_comb begin
    // Within a pair the even sprite wins, unless the odd one is attached: then both count.
    for (int i = 0; i < 4; i++) begin
      decided.show[2*i]   = display && first_pair == 3'(i) && on[2*i];
      decided.show[2*i+1] = display && first_pair == 3'(i) && on[2*i+1] && (!on[2*i] || attached[2*i+1]);
    end
    // In SHRES lanes 4 to 7 are the second pixels of sprites 0 to 3 and get their own decision:
    // the first lane that has a pixel.
    if (shres_q) decided.show[7:4] = '0;
    decided.show_second[4] = display && on[4];
    decided.show_second[5] = display && on[5] && !on[4];
    decided.show_second[6] = display && on[6] && !pair_on[2];
    decided.show_second[7] = display && on[7] && !on[6] && !pair_on[2];
  end

  // ---- playfield against playfield, for p0 and p1. Single playfields count as number 2.
  logic [1:0] odd_on, even_on;           // playfield 1, playfield 2 has a pixel

  always_comb begin
    for (int i = 0; i < 2; i++) begin
      odd_on[i]  = pixel[i][1] | pixel[i][3] | pixel[i][5];
      even_on[i] = pixel[i][2] | pixel[i][4] | pixel[i][6];
    end
    for (int i = 0; i < 2; i++)
      decided.is_pf2[i] = !ctrl.dpf || !odd_on[i] || (even_on[i] && ctrl.pf2pri);
  end

  // ---- playfield against sprites
  logic [1:0][2:0] pairs_in_front;       // PFxP that applies to p0, p1
  logic            second_wins;          // the same decision for p2 and p3

  assign pairs_in_front[0] = (decided.is_pf2[0] | shres_q) ? ctrl.pf2p : ctrl.pf1p;
  assign pairs_in_front[1] = (decided.is_pf2[1] | shres_q) ? ctrl.pf2p : ctrl.pf1p;

  always_comb begin
    // SHRES only. Lanes 4/5 are sprites 0/1 again and lanes 6/7 sprites 2/3, so this is the same
    // rule for the two pairs there are.
    case (ctrl.pf2p)
      3'd0:    second_wins = 1'b1;
      3'd1:    second_wins = !pair_on[2];
      default: second_wins = !pair_on[2] && !pair_on[3];
    endcase
    decided.front[0] = display && (|pixel[0]) && first_pair >= pairs_in_front[0];
    decided.front[1] = display && (|pixel[1]) && first_pair >= pairs_in_front[1];
    decided.front[2] = display && (|pixel[2]) && second_wins;
    decided.front[3] = display && (|pixel[3]) && second_wins;
  end

  always_comb begin
    decided.plane   = pixel;
    decided.lane    = lane;
    decided.display = display;
    decided.shres   = shres_q;
    decided.lores   = ~(ctrl.hires | shres_q);
  end

  initial layers = '0;
  always_ff @(posedge clk) if (t.last) layers <= decided;

endmodule
