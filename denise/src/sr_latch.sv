// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright 2026 Renee Cousins, The Buffee project
//
// Set/clear flag whose output reacts in the same clock as its inputs, 
// like the cross-coupled gates of the original chip, 
// but built from a flip-flop: an FPGA has no good latches. Set wins.

module sr_latch (
    input  logic clk,
    input  logic set,
    input  logic clear,
    output logic q
  );

  logic held = 1'b0;

  assign q = set | (held & ~clear);

  always_ff @(posedge clk) held <= q;

endmodule
