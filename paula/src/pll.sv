// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// 16 clocks per CCK, 56.75 MHz (PAL) or 57.3 MHz (NTSC).
//
// Paula has no faster pin than CCK, 3.55 MHz, and the PLL cannot multiply that
// by enough. But CCKQ is CCK a quarter later, so together they give 7.09 MHz:
//
//   CCK         |[               ]________________|[
//   CCKQ        |________[               ]________|_
//   CCK ^ CCKQ  |[       ]________[       ]________|[
//
// The oscillator inside runs at 128 times that, as on our Denise.

module pll (
    input  logic cck, cckq,
    output logic clk
  );

  SB_PLL40_CORE #(
    .FEEDBACK_PATH("SIMPLE"),
    .DIVR(4'd0),
    .DIVF(7'd127),          // x128
    .DIVQ(3'd4),            // /16
    .FILTER_RANGE(3'd1)
  ) core (
    .REFERENCECLK(cck ^ cckq),
    .PLLOUTGLOBAL(clk),
    .RESETB(1'b1),
    .BYPASS(1'b0)
  );

endmodule
