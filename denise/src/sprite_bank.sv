// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright 2026 Renee Cousins, The Buffee project
//
// Four sprites: 0, 2, 4, 6 (ODD = 0) or 1, 3, 5, 7 (ODD = 1).
//
// A sprite is 16 pixels wide with two bits per pixel, 
// from the words DATA (low bit) and DATB (high bit). 
//
// Writing DATA arms it, writing CTL disarms it. 
// While it is armed, both words are loaded into
// shifters when hpos equals its start position, 
// and then shifted out to the left.
//
// As in bitplanes.sv there is one comparator and one shifter, 
// and the state is in block RAM. Slots 0 to 3 of every cell 
// handle one sprite each. Bus writes to the RAMs land in 
// slot 4, out of the way.

module sprite_bank #(
    parameter bit ODD = 1'b0
  ) (
    input  logic            clk,
    input  dn_pkg::timing_t t,
    input  dn_pkg::bus_t    regs,
    input  dn_pkg::bus_t    rams,
    input  logic [8:0]      hpos,
    input  logic            by_two,      // SHRES: sprites 0 to 3 move two pixels per cell

    // pixels of this cell as {DATB, DATA}, index = sprite number / 2. Good at the end of the cell.
    output logic [3:0][1:0] current,     // the pixel at the left end of the shifter
    output logic [3:0][1:0] following,   // the one to the right of it
    output logic [3:0][1:0] previous,    // what "following" was in the cell before

    output logic [3:0]      attached     // CTL bit 7
  );

  // ---- bus. Register addresses are 1 01ss srr0: sss sprite, rr = POS, CTL, DATA, DATB
  localparam logic [1:0] POS = 2'd0, CTL = 2'd1, DATA = 2'd2, DATB = 2'd3;

  logic       reg_write, ram_write;
  logic [1:0] bus_sprite;
  logic [1:0] bus_reg;
  assign reg_write  = regs.write && regs.addr[8:6] == dn_pkg::SPR_BLOCK && regs.addr[3] == ODD;
  assign ram_write  = rams.write && rams.addr[8:6] == dn_pkg::SPR_BLOCK && rams.addr[3] == ODD;
  assign bus_sprite = regs.addr[5:4];
  assign bus_reg    = regs.addr[2:1];

  logic [3:0] armed = '0;
  initial attached = '0;

  always_ff @(posedge clk) if (reg_write) begin
    if (bus_reg == DATA) armed[bus_sprite] <= 1'b1;
    if (bus_reg == CTL)  armed[bus_sprite] <= 1'b0;
    if (bus_reg == CTL)  attached[bus_sprite] <= regs.data[7];
  end

  // ---- storage, one word per sprite. start is POS[7:0] and CTL[0]; the rest of POS and CTL is
  // for Agnus, which does the vertical positioning.
  (* no_rw_check, ram_style = "block" *) logic [15:0] start   [4];
  (* no_rw_check, ram_style = "block" *) logic [15:0] data_a  [4];
  (* no_rw_check, ram_style = "block" *) logic [15:0] data_b  [4];
  (* no_rw_check, ram_style = "block" *) logic [15:0] shift_a [4];
  (* no_rw_check, ram_style = "block" *) logic [15:0] shift_b [4];
  initial for (int i = 0; i < 4; i++) begin
    start[i]   = '0;
    data_a[i]  = '0;
    data_b[i]  = '0;
    shift_a[i] = '0;
    shift_b[i] = '0;
  end

  // block RAM answers a clock later, so ask for the sprite of the next slot
  logic [1:0]  sprite, next_sprite;
  logic        service;                  // slots 0 to 3
  assign service     = ~t.slot[2];
  assign sprite      = t.slot[1:0];
  assign next_sprite = t.slot[1:0] + 2'd1;

  logic [15:0] start_word = '0, a_word = '0, b_word = '0, a_old = '0, b_old = '0;
  logic [15:0] a_new, b_new;

  always_ff @(posedge clk) begin
    if (ram_write && bus_reg == POS) start[bus_sprite][15:8] <= rams.data[7:0];
    if (ram_write && bus_reg == CTL) start[bus_sprite][7:0]  <= rams.data[7:0];
    start_word <= start[next_sprite];
  end
  always_ff @(posedge clk) begin
    if (ram_write && bus_reg == DATA) data_a[bus_sprite] <= rams.data;
    a_word <= data_a[next_sprite];
  end
  always_ff @(posedge clk) begin
    if (ram_write && bus_reg == DATB) data_b[bus_sprite] <= rams.data;
    b_word <= data_b[next_sprite];
  end
  always_ff @(posedge clk) begin
    if (service) shift_a[sprite] <= a_new;
    a_old <= shift_a[next_sprite];
  end
  always_ff @(posedge clk) begin
    if (service) shift_b[sprite] <= b_new;
    b_old <= shift_b[next_sprite];
  end

  // ---- the comparator. A match loads the sprite one cell later. start_hit moves on one place per
  // sprite, so the match found for a sprite is at its end when that sprite comes by again.
  logic [3:0] start_hit = '0;
  logic       load;

  always_ff @(posedge clk) if (service)
    start_hit <= {start_hit[2:0], armed[sprite] && hpos == {start_word[15:8], start_word[0]}};
  assign load = start_hit[3];

  // ---- the shifters
  logic two;
  assign two = by_two && sprite < 2'd2;

  always_comb begin
    if (load)     begin a_new = a_word;              b_new = b_word;              end
    else if (two) begin a_new = {a_old[13:0], 2'd0}; b_new = {b_old[13:0], 2'd0}; end
    else          begin a_new = {a_old[14:0], 1'd0}; b_new = {b_old[14:0], 1'd0}; end
  end

  initial begin
    current   = '0;
    following = '0;
    previous  = '0;
  end
  always_ff @(posedge clk) if (service) begin
    current[sprite]   <= {b_new[15], a_new[15]};
    following[sprite] <= {b_new[14], a_new[14]};
    previous[sprite]  <= {b_old[14], a_old[14]};
  end

endmodule
