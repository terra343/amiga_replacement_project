// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// From bits to pulses on DKWD, with precompensation: two flux changes close to
// each other drift apart on the disk, so a pulse with a neighbour on one side
// only is written closer to that neighbour's side than it should be.
//
//   taps of the 7 MHz delay line | 1   .   3   4   5   6   7   .   9
//   pulse moves by               | -560   -280 -140 0 +140 +280   +560 ns

module disk_write (
    input  logic       clk, half, tick,
    input  logic       shift,                    // next bit
    input  logic       in,
    input  logic [1:0] amount,
    input  logic       mfm,                      // neighbours are 2 bits away, GCR: 1
    output logic       pulse
  );

  logic [4:1] bits = '0;                         // 2 is the one to be written
  logic       next_bit, last_bit, early = 1'b0, late = 1'b0;
  logic       pulse_1 = 1'b0, pulse_2 = 1'b0;
  assign next_bit = mfm ? in : bits[1];
  assign last_bit = mfm ? bits[4] : bits[3];
  always_ff @(posedge clk) if (tick) begin
    if (shift) bits <= {bits[3:1], in};
    pulse_1 <= shift && bits[1];
    pulse_2 <= pulse_1;
    early   <= last_bit && !next_bit && amount != '0;
    late    <= next_bit && !last_bit && amount != '0;
  end

  logic [9:1] tap = '0;
  logic       chosen;
  always_comb case ({amount, early, late})
    4'b01_10: chosen = tap[4];
    4'b01_01: chosen = tap[6];
    4'b10_10: chosen = tap[3];
    4'b10_01: chosen = tap[7];
    4'b11_10: chosen = tap[1];
    4'b11_01: chosen = tap[9];
    4'b00_10, 4'b00_01: chosen = 1'b0;           // the amount was just set to 0
    default:  chosen = tap[5];
  endcase
  always_ff @(posedge clk) if (half) begin
    tap   <= {tap[8:1], pulse_2};
    pulse <= chosen;
  end
  initial pulse = 1'b0;

endmodule
