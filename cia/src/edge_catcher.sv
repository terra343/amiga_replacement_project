// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// Turns a rising edge, at any time, into a pulse of one cycle.
// An edge during the pulse is lost, as in the chip.

module edge_catcher (
    input  logic clk,
    input  logic step,               // the cycle ends here
    input  logic in,
    output logic pulse
  );

  logic last = 1'b1, waiting = 1'b0, pulse_q = 1'b0;

  always_ff @(posedge clk) begin
    last <= in;
    if (in && !last) waiting <= 1'b1;
    if (pulse_q)     waiting <= 1'b0;
    if (step)        pulse_q <= waiting;
  end

  assign pulse = pulse_q;

endmodule
