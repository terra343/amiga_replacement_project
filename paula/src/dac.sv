// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// One sound pin, for two channels.
//
// The original pulls the pin to 5 V or to ground, with a current that follows the
// sample, and lets go of it for 0. Here a tri-state buffer on the board does the
// same with time instead of current: each channel has half of a CCK,
// 8 clocks, and drives the pin for a part of it.
//
//   step  |0 . . . . . . . 8 . . . . . . . |0
//   pin   |  first channel | second channel|
//   +64   |[       ]- - - -|
//   -32   |                |[__]- - - - - -|        - is not driven
//
// What does not make a whole clock, 16 to a clock, is carried over to the next
// cycle. Nothing is lost that way, also if the volume has a channel on for
// one cycle in 64. At full volume what is left of the steps lies above 200 kHz,
// for the others see docs/DESIGN.md.

module dac (
    input  logic       clk,
    input  logic [3:0] step,
    input  logic [7:0] first, second,               // two's complement
    output logic       level,
    output logic       enable_n
  );

  logic [1:0][3:0]   rest = '0;                     // 1 is of the channel that comes next
  logic signed [4:0] clocks = '0;                   // to go, and in which direction
  logic signed [8:0] sample, total;
  assign sample = step[3] ? {second[7], second} : {first[7], first};
  assign total  = sample + $signed({5'd0, rest[1]});

  always_ff @(posedge clk) begin
    if (step[2:0] == 3'd0) rest <= {rest[0], total[3:0]};

    if (step[2:0] == 3'd0)   clocks <= total[8:4];
    else if (clocks > 5'sd0) clocks <= clocks - 5'sd1;
    else if (clocks < 5'sd0) clocks <= clocks + 5'sd1;

    enable_n <= clocks == 5'sd0;
    if (clocks != 5'sd0) level <= !clocks[4];
  end
  initial {level, enable_n} = 2'b01;

endmodule
