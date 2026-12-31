// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright 2026 Renee Cousins, The Buffee project
//
// One axis of one mouse: an 8-bit up/down counter driven by two 
// square waves a quarter period apart. A multiplexer on the mainboard 
// puts both on one pin, the plain phase while CCK is high and the
// quadrature phase while it is low.
//
// The two phases are a Gray code, which decodes directly into the two 
// low bits of the count. Only the upper six bits have to be counted, 
// when the low ones wrap.

module quadrature_counter (
    input  logic            clk,
    input  dn_pkg::timing_t t,
    input  logic            pin,
    input  logic            load,         // JOYTEST write
    input  logic [7:2]      load_value,
    output logic [7:0]      count
  );

  // Twice per CCK the pin goes in at one end, and what comes out at 
  // the other is the plain and the quadrature phase in turn. The 
  // length makes a step on the pin readable three CCKs later, which
  // is what the original does.
  logic [5:0] samples = '0;
  logic       plain   = 1'b0;
  logic       quad    = 1'b0;

  logic [1:0] low;
  assign low = {~quad, quad ^ plain};

  initial count = '0;

  always_ff @(posedge clk) if (t.mid) begin
    samples <= {samples[4:0], pin};
    if (t.second) quad  <= samples[5];
    else          plain <= samples[5];

    count[1:0] <= low;
    if (load)                                   count[7:2] <= load_value;
    else if (count[1:0] == 2'd3 && low == 2'd0) count[7:2] <= count[7:2] + 6'd1;
    else if (count[1:0] == 2'd0 && low == 2'd3) count[7:2] <= count[7:2] - 6'd1;
  end

endmodule
