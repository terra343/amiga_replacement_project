// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// Once per line Paula tells Agnus what to fetch in the next slots: 14 bits on
// the DMAL pin, one per CCK, right after the strobe that starts the line.
//
//   disk         3 pairs: writing, then 1 if a word can be moved
//   audio 0..3   a pair each: 1 to start over at the location register, 1 if a
//                word is needed
//
// A request that comes while the last ones go out waits for the next line.

module dma_request (
    input  logic       clk, tick, reset,
    input  logic       strobe,                   // STREQU, STRVBL or STRHOR
    input  logic       disk_write,
    input  logic [2:0] disk,                     // one per slot
    input  logic [3:0] audio, audio_restart,

    output logic       load,                     // the start of a line, also for the counters of the pots
    output logic       dmal,
    output logic       disk_slot                 // the same one later
  );

  logic        armed = 1'b0;
  logic [7:0]  waiting = '0, wanted;
  logic [14:0] shifter = '0;

  always_comb begin
    for (int i = 0; i < 4; i++) wanted[2*i +: 2] = {audio[i], audio_restart[i]};
    wanted |= waiting;
  end
  assign load = armed && (!strobe || reset);

  always_ff @(posedge clk) if (tick) begin
    armed   <= strobe || reset;
    waiting <= load ? '0 : wanted;
    shifter <= load ? {wanted, disk[2], disk_write, disk[1], disk_write, disk[0], disk_write, 1'b0}
                    : shifter >> 1;
    disk_slot <= shifter[0];
  end
  assign dmal = shifter[0];

endmodule
