// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright 2026 Renee Cousins, The Buffee project
//
// 7.09 (PAL) or 7.16 MHz (NTSC) times eight. 
// The oscillator inside runs at 128 times the input, about
// 910 MHz, well within its 533 to 1066 MHz internal range. 
// The input is below the 10 MHz the data sheet asks for,
// but works in practice.

module pll (
    input  logic c7m,
    output logic clk
  );

  SB_PLL40_CORE #(
    .FEEDBACK_PATH("SIMPLE"),
    .DIVR(4'd0),
    .DIVF(7'd127),          // x128
    .DIVQ(3'd4),            // /16
    .FILTER_RANGE(3'd1)
  ) core (
    .REFERENCECLK(c7m),
    .PLLOUTGLOBAL(clk),
    .RESETB(1'b1),
    .BYPASS(1'b0)
  );

endmodule
