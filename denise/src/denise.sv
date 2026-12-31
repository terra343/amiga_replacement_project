// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright 2026 Renee Cousins, The Buffee project
//
// Super Denise (MOS 8373), the display chip of the ECS Amigas, 
// without pads and clock generation.
//
// This file is only wiring. From top to bottom it follows the data: 
// bus, position, pixels, colours, pins. 
// 
// docs/ARCHITECTURE.md has the picture of it 
// docs/TIMING.md says what happens when

module denise (
    input  logic        clk,          // 56 MHz, 16 per CCK
    input  logic [3:0]  step,         // position in the CCK, see docs/TIMING.md

    input  logic [8:1]  rga,          // register address
    input  logic [15:0] db_in,
    output logic [15:0] db_out,
    output logic        db_drive,     // put db_out on the bus while the CCK pin is low

    input  logic        m0h, m0v,     // mouse port 0
    input  logic        m1h, m1v,     // mouse port 1
    input  logic        cbl_n,        // external blank, used when EXTBLKEN is set

    output logic [3:0]  red, green, blue,
    output logic        zd,           // genlock: 1 = transparent
    output logic        burst         // colour burst, active high
  );

  // ================ time
  dn_pkg::timing_t t;
  assign t.slot   = step[2:0];
  assign t.second = step[3];
  assign t.mid    = step[2:0] == 3'd3;
  assign t.last   = step[2:0] == 3'd7;

  // ================ bus and registers
  dn_pkg::bus_t     regs, rams;
  dn_pkg::control_t ctrl;
  logic [15:0]      joy0dat, joy1dat;
  logic [14:0]      clxdat;

  bus_interface bus_interface (
    .clk, .t, .rga, .db_in, .db_out, .db_drive, .regs, .rams, .joy0dat, .joy1dat, .clxdat
  );

  control_registers control_registers (.clk, .regs, .ctrl);

  mouse_ports mouse_ports (.clk, .t, .regs, .m0h, .m0v, .m1h, .m1v, .joy0dat, .joy1dat);

  // A write lands in mid cell, but the video path changes to and from SHRES between two cells.
  // Blocks that use shres_q next to ctrl do so because the chip does, and it shows on screen.
  logic shres_q = 1'b0;
  always_ff @(posedge clk) if (t.last) shres_q <= ctrl.shres;

  // ================ beam position
  logic [8:0] hpos;
  logic       display, display_q, blank, long_line, burst_raw;

  beam beam (
    .clk, .t, .regs, .ctrl, .cbl_n,
    .hpos, .display, .display_q, .blank, .long_line, .burst(burst_raw)
  );

  // ================ stage 0: pixels
  logic [3:0][6:1] plane;
  logic [7:0][1:0] lane, sprite_pixel;
  logic [7:0]      attached;

  bitplanes bitplanes (
    .clk, .t, .regs, .rams, .ctrl, .shres_q, .hpos, .plane
  );

  sprites sprites (
    .clk, .t, .regs, .rams, .shres_q, .hpos, .lane, .pixel(sprite_pixel), .attached
  );

  collisions collisions (
    .clk, .t, .regs, .dpf(ctrl.dpf), .display,
    .plane(plane[0]), .lane(lane[3:0]), .pixel(sprite_pixel[7:4]), .clxdat
  );

  // ================ stage 1: what is in front
  dn_pkg::layers_t layers;

  layer_priority layer_priority (
    .clk, .t, .ctrl, .shres_q, .display, .plane, .lane, .attached, .layers
  );

  // ================ stage 2: its colour numbers
  logic [3:0]           s_addr, m_addr, n_addr;
  dn_pkg::port_select_t from_n;
  logic                 half_brite;
  logic [1:0]           ham_code;
  logic [3:0]           sprite_shown;

  colour_select colour_select (
    .clk, .t, .ctrl, .shres_q, .layers, .attached,
    .s_addr, .m_addr, .n_addr, .from_n, .half_brite, .ham_code, .sprite_shown
  );

  // ================ stage 3: the colours
  dn_pkg::colour_t s_colour, m_colour, n_colour;

  palette palette (
    .clk, .t, .rams, .s_addr, .m_addr, .n_addr, .s_colour, .m_colour, .n_colour
  );

  // ================ stage 4: HAM, half-brite, sprite or playfield
  logic [11:0] s_rgb, m_rgb;

  colour_mixer colour_mixer (
    .clk, .t, .ctrl, .s_addr, .from_n, .half_brite, .ham_code,
    .s_colour(s_colour.rgb), .m_colour(m_colour.rgb), .n_colour(n_colour.rgb), .s_rgb, .m_rgb
  );

  // ================ stage 5: pins
  logic blank_next, blank_now;

  pixel_output pixel_output (
    .clk, .t, .ctrl, .shres_q, .long_line, .blank, .s_rgb, .m_rgb,
    .red, .green, .blue, .blank_next, .blank_now
  );

  genlock genlock (
    .clk, .t, .ctrl, .shres_q, .long_line, .blank_next, .blank_now, .layers, .sprite_shown,
    .s_key(s_colour.key), .s_key_low(s_colour.key_low),
    .m_key(m_colour.key), .m_key_low(m_colour.key_low),
    .n_key(n_colour.key), .n_key_low(n_colour.key_low), .zd
  );

  initial burst = 1'b0;
  always_ff @(posedge clk) burst <= burst_raw & ctrl.color;

endmodule
