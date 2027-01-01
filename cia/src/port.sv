// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// One 8-bit port: output register, direction register, and the pins as they
// were when E rose.

module port (
    input  logic       clk, step, sample, reset,
    input  logic       write_data, write_dir,
    input  logic [7:0] data,
    input  logic [7:0] pins,

    output logic [7:0] pins_q,
    output logic [7:0] out, dir      // dir: 1 is output
  );

  initial {pins_q, out, dir} = '0;

  always_ff @(posedge clk) begin
    if (sample)             pins_q <= pins;
    if (step && write_data) out    <= data;
    if (step && write_dir)  dir    <= data;
    if (reset)              {out, dir} <= '0;
  end

endmodule
