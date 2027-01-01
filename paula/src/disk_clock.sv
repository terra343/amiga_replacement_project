// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// The data separator: a digital PLL at 7 MHz that follows the bits from the
// disk. Alone it runs at 2 or 4 us per bit, and writing uses it like that.
//
//   rate      added to an 8-bit accumulator 7 million times a second
//   phase     counts its carries, 8 to a bit. A flux change belongs in the
//             middle, between 3 and 4.
//
//   phase at the flux change | 0   1   2   3 | 4   5   6   7
//   steps of the correction  | 4   3   2   1 | 1   2   3   4
//                            | full speed    | slow
//
// Two early or two late ones in a row also change the rate itself, so that it
// follows the motor.

module disk_clock (
    input  logic clk, half, reset,
    input  logic flux_n,                       // DKRD, as on the pin
    input  logic fast,                         // 2 us
    input  logic writing,                      // no corrections

    output logic bit_end,                      // the phase starts over
    output logic bit_value                     // there was a flux change
  );

  // ---- A flux change
  logic in_1 = 1'b0, in_2 = 1'b0, in_3 = 1'b0, listen = 1'b0, fast_q = 1'b0;
  logic flux;
  always_ff @(posedge clk) if (half) begin
    {in_3, in_2, in_1} <= {in_2, in_1, !flux_n};
    listen <= !reset && !writing;
    fast_q <= fast;
  end
  assign flux = in_2 && !in_3 && listen;

  // ---- Early or late, and how long the correction lasts
  logic [2:0] phase = '0;
  logic       late, late_1 = 1'b1, late_2 = 1'b1;        // this one, the last two
  logic [2:0] longer = '0;
  logic       faster, slower;
  assign late = phase[2];
  always_ff @(posedge clk) if (half) begin
    if (flux) {late_2, late_1} <= {late_1, late};
    longer[2] <= flux && (phase == 3'd0 || phase == 3'd7);
    longer[1] <= longer[2] || (flux && (phase <= 3'd1 || phase >= 3'd6));
    longer[0] <= longer[1] || (flux && phase != 3'd3 && phase != 3'd4);
  end
  assign faster = (flux && !late) || (longer[0] && !late_1);
  assign slower = (flux &&  late) || (longer[0] &&  late_1);

  // At 4 us per bit it is done twice, the second time 4 steps later
  logic [3:0] faster_q = '0, slower_q = '0;
  logic       push = 1'b0, pull = 1'b0;
  always_ff @(posedge clk) if (half) begin
    faster_q <= {faster_q[2:0], faster && !fast};
    slower_q <= {slower_q[2:0], slower && !fast};
    push     <= faster || faster_q[3];
    pull     <= slower || slower_q[3];
  end

  // ---- The rate. 28 x 146 + 8 is exactly 16 carries, 14 x 146 + 4 is 8.
  logic [7:0] rate = 8'h92;
  logic       up = 1'b0, down = 1'b0, both_early, both_late;
  assign both_early = !late_1 && !late_2 && ((flux && !late) || longer[0]);
  assign both_late  =  late_1 &&  late_2 && ((flux &&  late) || longer[0]);
  always_ff @(posedge clk) if (half) begin
    up   <= (both_early && rate < 8'hA0) || rate < 8'h86;
    down <= ((both_late && rate >= 8'h86) || rate >= 8'hA0) && listen;
    if (!listen)          rate <= {4'b1001, bit_end && !fast_q, bit_end && fast_q, 2'b10};
    else if (up != down)  rate <= up ? rate + 8'd1 : rate - 8'd1;
  end

  // ---- Accumulator and phase
  logic [7:0] sum = '0, step;
  logic       carry = 1'b0, odd = 1'b0, advance, last = 1'b0;
  assign step    = pull ? 8'h1F : push ? 8'hFF : rate;
  assign advance = carry && (odd || fast_q);
  always_ff @(posedge clk) if (half) begin
    {carry, sum} <= {1'b0, sum} + {1'b0, step};
    odd          <= odd ^ carry;
    phase        <= phase + {2'd0, advance};
    last         <= phase == 3'd7;
    if (reset) {sum, odd, phase} <= '0;
  end
  assign bit_end = (last && !phase[2]) || reset;

  always_ff @(posedge clk) if (half) bit_value <= flux || (bit_value && !bit_end);
  initial bit_value = 1'b0;

endmodule
