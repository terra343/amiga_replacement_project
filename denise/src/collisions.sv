// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright 2026 Renee Cousins, The Buffee project
//
// CLXDAT: which things touched on screen since it was last read. 
// The things are playfield 1 and 2 and the four sprite pairs; 
// each of the 15 ways to pick two of the six has a bit.
//
// CLXCON says when a playfield counts as touched: 
// for every plane whether it matters (ENBP) 
// and what its bit has to be (MVBP); 
// and for every pair whether the odd sprite counts (ENSP).
//
// Checked once per cell, on its first pixel, in whatever mode, 
// and regardless of priority.

module collisions (
    input  logic             clk,
    input  dn_pkg::timing_t  t,
    input  dn_pkg::bus_t     regs,
    input  logic             dpf,
    input  logic             display,
    input  logic [6:1]       plane,          // p0
    input  logic [3:0][1:0]  lane,           // sprites 0 to 3, with the ECS half pixel start
    input  logic [7:4][1:0]  pixel,          // sprites 4 to 7
    output logic [14:0]      clxdat
  );

  logic [15:0] clxcon = '0, clxcon_q = '0;
  always_ff @(posedge clk) begin
    if (regs.write && regs.addr == dn_pkg::CLXCON) clxcon <= regs.data;
    if (t.mid) clxcon_q <= clxcon;
  end

  // ---- playfields
  logic [6:1] mismatch;
  logic       even_match, odd_match;
  assign mismatch   = clxcon_q[11:6] & (clxcon_q[5:0] ^ plane);
  assign even_match = ~(mismatch[2] | mismatch[4] | mismatch[6]);
  assign odd_match  = ~(mismatch[1] | mismatch[3] | mismatch[5]);

  // ---- sprite pairs
  logic [7:0] on;
  logic [3:0] pair;
  always_comb begin
    for (int i = 0; i < 4; i++) on[i]   = |lane[i];
    for (int i = 4; i < 8; i++) on[i]   = |pixel[i];
    for (int i = 0; i < 4; i++) pair[i] = on[2*i] | (on[2*i+1] & clxcon_q[12+i]);
  end

  logic       odd  = 1'b0, even = 1'b0;
  logic [3:0] sp   = '0;
  always_ff @(posedge clk) if (t.last) begin
    even <= even_match;
    odd  <= odd_match & (even_match | dpf);      // a single playfield counts as a whole
    sp   <= pair;
  end

  // ---- collect. A read of CLXDAT clears it, for a whole CCK.
  logic        clear = 1'b0;
  logic [14:0] hit;
  assign hit = {sp[2] & sp[3], sp[1] & sp[3], sp[1] & sp[2],      // 14:12  4-6  2-6  2-4
                sp[0] & sp[3], sp[0] & sp[2], sp[0] & sp[1],      // 11:9   0-6  0-4  0-2
                {4{even}} & sp,                                   //  8:5   even planes with pair 3..0
                {4{odd}}  & sp,                                   //  4:1   odd planes with pair 3..0
                odd & even};                                      //  0     odd with even planes

  initial clxdat = '0;
  always_ff @(posedge clk) begin
    if (regs.write) clear  <= regs.addr == dn_pkg::CLXDAT;
    if (t.mid)      clxdat <= clear ? '0 : clxdat | (display ? hit : '0);
  end

endmodule
