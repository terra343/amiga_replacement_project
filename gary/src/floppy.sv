// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2026 Renee Cousins, The Buffee project
//
// The motor of the built-in drive. A drive takes over the motor line when it
// is selected and keeps it until the next time; for drive 0 Gary does that.

module floppy (
    input  logic            clk,
    input  gary_pkg::pins_t now,
    input  gary_pkg::pins_t seen,

    output logic            motor_0,         // drive 0, remembered
    output logic            motor_x          // the line for the other drives
  );

  logic motor_q = 1'b0, sel_last = 1'b1, mtr_last = 1'b0;

  // The value from just before the edge: software often changes both lines in one write
  always_ff @(posedge clk) begin
    sel_last <= seen.sel0;
    mtr_last <= seen.mtr;
    if (seen.sel0 && !sel_last) motor_q <= mtr_last;
    if (seen.reset)             motor_q <= 1'b0;
  end

  assign motor_0 = motor_q;
  assign motor_x = now.mtr && !now.reset;

endmodule
