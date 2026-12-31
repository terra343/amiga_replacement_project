// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright 2026 Renee Cousins, The Buffee project
//
// JOY0DAT and JOY1DAT: 
// two mice (or joysticks, which software reads from the low bits of the same
// counters). A write to JOYTEST loads the upper bits of all four counters.

module mouse_ports (
    input  logic            clk,
    input  dn_pkg::timing_t t,
    input  dn_pkg::bus_t    regs,
    input  logic            m0h, m0v,     // port 0: horizontal, vertical
    input  logic            m1h, m1v,     // port 1
    output logic [15:0]     joy0dat,      // {vertical, horizontal}
    output logic [15:0]     joy1dat
  );

  logic load;
  assign load = regs.write && regs.addr == dn_pkg::JOYTEST;

  quadrature_counter port0_h (.clk, .t, .pin(m0h), .load, .load_value(regs.data[7:2]),   .count(joy0dat[7:0]));
  quadrature_counter port0_v (.clk, .t, .pin(m0v), .load, .load_value(regs.data[15:10]), .count(joy0dat[15:8]));
  quadrature_counter port1_h (.clk, .t, .pin(m1h), .load, .load_value(regs.data[7:2]),   .count(joy1dat[7:0]));
  quadrature_counter port1_v (.clk, .t, .pin(m1v), .load, .load_value(regs.data[15:10]), .count(joy1dat[15:8]));

endmodule
