// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright 2026 Renee Cousins, The Buffee project
//
// Six bitplanes. Agnus writes 16 pixels at a time to BPL1DAT..BPL6DAT, 
// plane 1 last, and each plane is then shifted out to the left.
// Every word goes through three places:
//
//   BPLxDAT --(after BPL1DAT write)--> waiting --(scroll position reached)--> shifter --> pixels
//
// The scroll position is where the low bits of hpos equal
// PF1H (planes 1/3/5) or PF2H (planes 2/4/6).
// As the fetches repeat with the same period, this delays 
// the picture by 0 to 15 pixels.
//
// The chip has six copies of all three. Here there is one shifter, and the 
// three places are block RAMs with one word per plane. Slot 0 of every cell
// handles plane 1, slot 1 plane 2 and so on: read the plane's words, load or
// shift, keep the leftmost bits as this cell's pixels, write back.

module bitplanes (
    input  logic             clk,
    input  dn_pkg::timing_t  t,
    input  dn_pkg::bus_t     regs,
    input  dn_pkg::bus_t     rams,
    input  dn_pkg::control_t ctrl,
    input  logic             shres_q,     // ctrl.shres, taken at the end of the cell
    input  logic [8:0]       hpos,

    // pixels p0..p3 of the cell, straight from the shifters. Good at the end of the cell.
    output logic [3:0][6:1]  plane
  );

  // ---- when to load. Index 0 is playfield 1 (odd planes), index 1 playfield 2 (even planes).
  logic       bpl1_write;
  logic       bpl1_written = 1'b0;       // from the write to the end of its cell
  logic       new_words    = 1'b0;       // the cell after it: BPLxDAT moves to waiting
  logic [1:0] armed   = '0;              // a word waits for its scroll position
  logic [1:0] armed_q = '0;
  logic [1:0] at_scroll;
  logic [1:0] do_load = '0;

  assign bpl1_write = regs.write && regs.addr == dn_pkg::BPL1DAT;

  // The scroll range is one fetch period: 16 lores pixels, 8 in hires, 4 in SHRES. Bits above it
  // are ignored.
  logic [3:0] scroll_mask;
  assign scroll_mask  = {~(ctrl.hires | shres_q), ~shres_q, 2'b11};
  assign at_scroll[0] = armed_q[0] && ((hpos[3:0] ^ ctrl.pf1h) & scroll_mask) == 4'd0;
  assign at_scroll[1] = armed_q[1] && ((hpos[3:0] ^ ctrl.pf2h) & scroll_mask) == 4'd0;

  always_ff @(posedge clk) begin
    if (bpl1_write)  bpl1_written <= 1'b1;
    else if (t.last) bpl1_written <= 1'b0;

    if (t.mid) begin
      armed   <= {2{bpl1_write}} | (armed & ~at_scroll);
      do_load <= at_scroll;
    end
    if (t.last) armed_q <= armed;
  end

  // ---- what to do in the next cell, the same for all planes of a playfield
  logic [1:0] load     = '0;
  logic [2:0] bpu      = '0;
  logic       by_four  = 1'b0;           // pixels per cell
  logic       by_two   = 1'b0;
  logic       by_one   = 1'b0;

  always_ff @(posedge clk) if (t.last) begin
    new_words <= bpl1_written;
    load      <= do_load;
    bpu       <= ctrl.bpu;
    by_four   <= shres_q;
    by_two    <= ctrl.hires;
    by_one    <= ~(ctrl.hires | shres_q);
  end

  // In the transistor netlist a load in the cell where BPLxDAT moves to waiting takes the new word, and
  // the old one is lost. Built that way, this design cropped the picture at one scroll value in an
  // A500+, so here the old word is loaded. The define is for comparing with the netlist
  // (decap/sim/replay.py).
`ifdef NETLIST_LOAD_RACE
  localparam bit LOAD_RACE = 1'b1;
`else
  localparam bit LOAD_RACE = 1'b0;
`endif

  // ---- storage, one word per plane; plane 1 is word 0
  (* no_rw_check, ram_style = "block" *) logic [15:0] bpldat  [8];
  (* no_rw_check, ram_style = "block" *) logic [15:0] waiting [8];
  (* no_rw_check, ram_style = "block" *) logic [15:0] shifter [8];
  initial for (int i = 0; i < 8; i++) begin
    bpldat[i]  = '0;
    waiting[i] = '0;
    shifter[i] = '0;
  end

  // block RAM answers a clock later, so ask for the plane of the next slot
  logic [2:0]  next_slot;
  logic [15:0] dat_word = '0, wait_word = '0, shift_word = '0;
  assign next_slot = t.slot + 3'd1;

  logic        service;                  // slots 0 to 5
  logic [15:0] shifted;
  assign service = t.slot < 3'd6;

  always_ff @(posedge clk) begin
    if (rams.write && rams.addr[8:4] == dn_pkg::BPL_BLOCK) bpldat[rams.addr[3:1]] <= rams.data;
    dat_word <= bpldat[next_slot];
  end
  always_ff @(posedge clk) begin
    if (service && new_words) waiting[t.slot] <= dat_word;
    wait_word <= waiting[next_slot];
  end
  always_ff @(posedge clk) begin
    if (service) shifter[t.slot] <= shifted;
    shift_word <= shifter[next_slot];
  end

  // ---- the shifter. Only planes 1 and 2 are wired for four pixels per cell and only planes 1 to 4
  // for two; the others keep their word in those modes, and its first bit can still be seen by EHB,
  // HAM, the collision logic and the genlock.
  logic four, two;
  assign four = by_four && t.slot < 3'd2;
  assign two  = by_two  && t.slot < 3'd4;

  always_comb begin
    if (load[t.slot[0]]) begin
      if (bpu <= t.slot)               shifted = shift_word;    // plane not in use: keeps still
      else if (LOAD_RACE && new_words) shifted = dat_word;
      else                             shifted = wait_word;
    end
    else if (four && two)
      // one cell long, after a switch from SHRES to hires: both shift paths are on, and in NMOS a 0
      // wins over a 1
      shifted = {shift_word[11:0], 4'd0} & {shift_word[13:0], 2'd0};
    else if (four)   shifted = {shift_word[11:0], 4'd0};
    else if (two)    shifted = {shift_word[13:0], 2'd0};
    else if (by_one) shifted = {shift_word[14:0], 1'd0};
    else             shifted = shift_word;
  end

  initial plane = '0;
  always_ff @(posedge clk) begin
    for (int p = 1; p <= 6; p++) begin
      if (t.slot == 3'(p - 1)) begin
        plane[0][p] <= shifted[15];
        plane[1][p] <= shifted[14];
        plane[2][p] <= shifted[13];
        plane[3][p] <= shifted[12];
      end
    end
  end

endmodule
