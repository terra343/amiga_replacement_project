// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// A register with bits that are set or cleared, one write for either: a 1 in
// the data picks the bit, bit 15 says what to do with it.

module set_clear #(parameter int WIDTH) (
    input  logic             clk, tick, reset,
    input  logic             write,
    input  logic [WIDTH-1:0] data,
    input  logic             set,                     // bit 15 of the bus
    output logic [WIDTH-1:0] q
  );

  initial q = '0;
  always_ff @(posedge clk) if (tick) begin
    if (write) q <= set ? q | data : q & ~data;
    if (reset) q <= '0;
  end

endmodule
