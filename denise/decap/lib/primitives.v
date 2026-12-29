// Primitive models for the switch-level Denise netlist (Icarus Verilog).
`timescale 1ns/100ps
`default_nettype none

// 74x1G373-style transparent latch: q follows d while c is high.
module latch_d(input wire d, input wire c, output reg q);
  initial q = 1'b0;
  always @* if (c === 1'b1) q <= #1 d;
endmodule

// 74x238 3-to-8 decoder, active-high outputs.
module dec3to8(input wire a, b, c, g1, g2a_n, g2b_n,
               output wire y0, y1, y2, y3, y4, y5, y6, y7);
  wire #1 en = g1 & ~g2a_n & ~g2b_n;
  wire [2:0] s = {c, b, a};
  assign y0 = en & (s == 3'd0); assign y1 = en & (s == 3'd1);
  assign y2 = en & (s == 3'd2); assign y3 = en & (s == 3'd3);
  assign y4 = en & (s == 3'd4); assign y5 = en & (s == 3'd5);
  assign y6 = en & (s == 3'd6); assign y7 = en & (s == 3'd7);
endmodule

// Dynamic charge storage: weakly holds the last strong value on a node that
// is only driven through pass transistors.
module keeper(inout wire n);
  reg k = 1'b0;
  always @(n) if (n === 1'b0 || n === 1'b1) k = n;
  // weak through a resistive switch = medium: loses to anything driven,
  // including pull/weak drive that already came through an rtran.
  wire kw;
  assign (weak1, weak0) kw = k;
  rtran r(kw, n);
endmodule

// Keeper for a node with a large capacitance (pad driver inputs): weak, so it
// wins charge sharing against the medium keepers of small internal nodes.
module keeper_big(inout wire n);
  reg k = 1'b0;
  always @(n) if (n === 1'b0 || n === 1'b1) k = n;
  assign (weak1, weak0) n = k;
endmodule

// Bootstrapped gate of a clockogator pass transistor (resistor between the
// enable logic and the gate on the cheat sheet): the gate follows the enable
// while the gated clock is low and is isolated (holds) while it is high.
module bootstrap(input wire d, input wire clk, output reg q);
  initial q = 1'b0;
  always @* if (clk === 1'b0) q <= #1 d;
endmodule

// The same for the five ZD output switches: their enables change with the clock edge and still get through
// (8373R4 layout: ZD# goes to GAUD together with RGB going black).
module bootstrap_t(input wire d, input wire clk, output reg q);
  initial q = 1'b0;
  always @* q <= #1 d;
endmodule

// Hand-drawn multiplexers of the cheat sheet (input 0 = bottom circle).
module mux4(output wire y, input wire s1, s0, input wire i0, i1, i2, i3);
  assign #1 y = s1 ? (s0 ? i3 : i2) : (s0 ? i1 : i0);
endmodule
module mux8(output wire y, input wire s2, s1, s0, input wire i0, i1, i2, i3, i4, i5, i6, i7);
  wire [7:0] i = {i7, i6, i5, i4, i3, i2, i1, i0};
  assign #1 y = i[{s2, s1, s0}];
endmodule
