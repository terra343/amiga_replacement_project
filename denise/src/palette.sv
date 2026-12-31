// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright 2026 Renee Cousins, The Buffee project
//
// Pipeline stage 3: the 32 colour registers. 
// Three of them are read in every cell: 
// two of colours 0 to 15 (S and M) and one of 16 to 31 (N). 
// An iCE40 block RAM has one read port, so there are
// three; all copies of a colour are written at once.

module palette (
    input  logic            clk,
    input  dn_pkg::timing_t t,
    input  dn_pkg::bus_t    rams,

    input  logic [3:0]      s_addr,
    input  logic [3:0]      m_addr,
    input  logic [3:0]      n_addr,

    output dn_pkg::colour_t s_colour,
    output dn_pkg::colour_t m_colour,
    output dn_pkg::colour_t n_colour
  );

  logic       write_low, write_high;
  logic [3:0] index;
  logic [13:0] value;                    // colour_t, as a plain vector for the RAMs
  assign write_low  = rams.write && rams.addr[8:6] == dn_pkg::COLOR_BLOCK && !rams.addr[5];
  assign write_high = rams.write && rams.addr[8:6] == dn_pkg::COLOR_BLOCK &&  rams.addr[5];
  assign index      = rams.addr[4:1];
  assign value      = {rams.data[15:14], rams.data[11:0]};

  // writes are in slot 4, reads in slot 7
  (* no_rw_check, ram_style = "block" *) logic [13:0] s_ram [16];
  (* no_rw_check, ram_style = "block" *) logic [13:0] m_ram [16];
  (* no_rw_check, ram_style = "block" *) logic [13:0] n_ram [16];
  initial for (int i = 0; i < 16; i++) begin
    s_ram[i] = '0;
    m_ram[i] = '0;
    n_ram[i] = '0;
  end

  logic [13:0] s_out = '0, m_out = '0, n_out = '0;

  always_ff @(posedge clk) begin
    if (write_low) s_ram[index] <= value;
    if (t.last)    s_out <= s_ram[s_addr];
  end
  always_ff @(posedge clk) begin
    if (write_low) m_ram[index] <= value;
    if (t.last)    m_out <= m_ram[m_addr];
  end
  always_ff @(posedge clk) begin
    if (write_high) n_ram[index] <= value;
    if (t.last)     n_out <= n_ram[n_addr];
  end

  assign s_colour = s_out;
  assign m_colour = m_out;
  assign n_colour = n_out;

endmodule
