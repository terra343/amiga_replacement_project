// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// In place of a Schmitt trigger: the output changes only when the input has
// been the same four times in a row.

module quiet #(parameter logic RESET = 1'b0) (
    input  logic clk,
    input  logic in,
    output logic out
  );

  logic [2:0] last = {3{RESET}};
  logic       out_q = RESET;

  always_ff @(posedge clk) begin
    last <= {last[1:0], in};
    if ({last, in} == 4'hF) out_q <= 1'b1;
    if ({last, in} == 4'h0) out_q <= 1'b0;
  end

  assign out = out_q;

endmodule
