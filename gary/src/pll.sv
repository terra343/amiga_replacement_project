// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2026 Renee Cousins, The Buffee project
//
// /CDAC, 7.09 (PAL) or 7.16 MHz (NTSC), times 16. The oscillator inside runs
// at 128 times the input, as in Denise. The input is below the 10 MHz the
// data sheet asks for; Denise works that way on real hardware.
// Nothing here depends on the phase of the result.

module pll (
    input  logic cdac,
    output logic clk
  );

  SB_PLL40_CORE #(
    .FEEDBACK_PATH("SIMPLE"),
    .DIVR(4'd0),
    .DIVF(7'd127),          // x128
    .DIVQ(3'd3),            // /8
    .FILTER_RANGE(3'd1)
  ) core (
    .REFERENCECLK(cdac),
    .PLLOUTGLOBAL(clk),
    .RESETB(1'b1),
    .BYPASS(1'b0)
  );

endmodule
