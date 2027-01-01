// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// The four pins for pots and light pens, also used for mouse buttons.
//
// A write to POTGO with bit 0 set discharges the capacitors for 8 lines. Then
// they charge through the pots, and every counter stops when its pin is high.
//
// All four show the same counter until then. On the chip it counts lines. RATE
// is there for an FPGA that sees a 1 earlier than NMOS did: 64 is one count per
// line, 128 would be two.

module pots #(parameter logic [7:0] RATE = 8'd64) (
    input  logic        clk, tick, reset,
    input  logic        look,                         // when to take the pins: early in a cycle
    input  logic        line,
    input  logic        write,                        // POTGO
    input  logic [15:0] data,
    input  logic [3:0]  pins,                         // 1Y, 1X, 0Y, 0X

    output logic [3:0]  low, high,                    // drive the pins
    output logic [3:0]  levels,                       // what is on them
    output logic [3:0][7:0] count
  );

  logic [3:0] sync = '0, driven = '0, value = '0;
  always_ff @(posedge clk) if (tick) begin
    levels <= sync;
    if (write) {driven, value} <= {data[15], data[13], data[11], data[9], data[14], data[12], data[10], data[8]};
    if (reset) {driven, value} <= '0;
  end

  logic       go = 1'b0, start, discharge = 1'b0, end_discharge;
  logic [7:0] counter = '0;
  logic [5:0] fraction = '0;
  assign start         = go || reset;
  assign end_discharge = discharge && counter[3];

  // The pins are taken with a new value on them, but before they change direction
  logic       pull = 1'b0;
  logic [3:0] enable = '0;
  always_ff @(posedge clk) if (look) {sync, enable, pull} <= {pins, driven, discharge};

  always_ff @(posedge clk) if (tick) begin
    go        <= write && data[0];
    discharge <= (start || discharge) && !end_discharge;
    if (start || end_discharge) {counter, fraction} <= '0;
    else if (line)              {counter, fraction} <= {counter, fraction} + {6'd0, discharge ? 8'd64 : RATE};
  end

  assign low  = (enable & ~value) | (~enable & {4{pull}});
  assign high = enable & value;

  logic [3:0][7:0] stopped = '0;
  for (genvar i = 0; i < 4; i++) begin : pot
    logic follow = 1'b0;
    assign count[i] = follow ? counter : stopped[i];
    always_ff @(posedge clk) if (tick) begin
      follow     <= discharge || !levels[i];
      stopped[i] <= count[i];
    end
  end

endmodule
