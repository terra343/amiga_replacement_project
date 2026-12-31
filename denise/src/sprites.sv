// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright 2026 Renee Cousins, The Buffee project
//
// The eight sprites.  What comes out are eight "lanes" of two bits each:
//
//               lanes 0 to 3               lanes 4 to 7
//   normally    sprites 0 to 3             sprites 4 to 7
//   SHRES       sprites 0 to 3, p0 and p1  sprites 0 to 3, p2 and p3
//
// So in SHRES the sprites have hires pixels, but only four of them can be seen.

module sprites (
    input  logic            clk,
    input  dn_pkg::timing_t t,
    input  dn_pkg::bus_t    regs,
    input  dn_pkg::bus_t    rams,
    input  logic            shres_q,
    input  logic [8:0]      hpos,

    output logic [7:0][1:0] lane,        // {DATB, DATA} bits, good at the end of the cell
    output logic [7:0][1:0] pixel,       // the eight sprites whatever the mode, for collisions
    output logic [7:0]      attached     // SPRxCTL bit 7
  );

  // the shift that is worked out in a cell belongs to the mode of the cell before
  logic by_two = 1'b0;
  always_ff @(posedge clk) if (t.last) by_two <= shres_q;

  logic [3:0][1:0] current_even, following_even, previous_even;
  logic [3:0][1:0] current_odd,  following_odd,  previous_odd;
  logic [3:0]      att_even, att_odd;

  sprite_bank #(.ODD(1'b0)) even_sprites (
    .clk, .t, .regs, .rams, .hpos, .by_two,
    .current(current_even), .following(following_even), .previous(previous_even), .attached(att_even)
  );
  sprite_bank #(.ODD(1'b1)) odd_sprites (
    .clk, .t, .regs, .rams, .hpos, .by_two,
    .current(current_odd), .following(following_odd), .previous(previous_odd), .attached(att_odd)
  );

  // SPRxCTL bit 4 is a finer start position, new in ECS and only there for sprites 0 to 3: half a
  // cell to the right.  All it does is pick the two pixels from one place earlier in the shifter.
  logic [3:0] half_right = '0;
  always_ff @(posedge clk)
    if (regs.write && regs.addr[8:5] == {dn_pkg::SPR_BLOCK, 1'b0} && regs.addr[2:1] == 2'd1)
      half_right[regs.addr[4:3]] <= regs.data[4];

  logic [7:0][1:0] following, previous;

  always_comb begin
    for (int i = 0; i < 4; i++) begin
      {pixel[2*i+1],     pixel[2*i]}     = {current_odd[i],   current_even[i]};
      {following[2*i+1], following[2*i]} = {following_odd[i], following_even[i]};
      {previous[2*i+1],  previous[2*i]}  = {previous_odd[i],  previous_even[i]};
      {attached[2*i+1],  attached[2*i]}  = {att_odd[i],       att_even[i]};
    end
    for (int i = 0; i < 4; i++) begin
      lane[i]   = half_right[i] ? previous[i] : pixel[i];
      lane[i+4] = !shres_q      ? pixel[i+4]
                : half_right[i] ? pixel[i] : following[i];
    end
  end

endmodule
