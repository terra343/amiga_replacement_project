// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// The receiver: 8 or 9 data bits and a stop bit, lowest first.
//
// The shift register starts with ones in it. The start bit is a 0 and has gone
// all the way through when the word is complete, no counter needed. Between
// words the divider stands at half a bit, so that later ones are taken in the
// middle.

module uart_rx (
    input  logic        clk, tick, reset,
    input  logic        rxd,
    input  logic [14:0] period,
    input  logic        nine_bits,                    // LONG
    input  logic        clear, write_overrun,         // INTREQ bit 11 is written: clear or set
    input  logic        overrun_value,

    output logic [9:0]  value,
    output logic        full, overrun,
    output logic        level,                        // the pin itself, for SERDATR
    output logic        irq
  );

  // ---- Four stages, and two equal ones to believe a change
  logic [3:0] pin = '1;
  logic       filtered = 1'b1, line = 1'b1;
  always_ff @(posedge clk) if (tick) begin
    pin      <= {pin[2:0], rxd};
    filtered <= filtered ? pin[3] || pin[2] : pin[3] && pin[2];
    line     <= filtered;
  end
  assign level = pin[1];

  logic [10:0] shifter = '1;                          // stop, 9 data bits, start
  logic [14:0] divider = '0;
  logic        waiting, start, sample, clear_q = 1'b0;
  // Bit 0 does not count: the next start bit can come while the last word is taken out
  assign waiting = &shifter[9:1] && (shifter[10] || !nine_bits);
  assign start   = waiting && line && !filtered;
  assign sample  = divider == '0;
  assign irq     = !shifter[0];

  logic [9:0] held = '1;
  assign value = irq ? shifter[10:1] : held;

  always_ff @(posedge clk) if (tick) begin
    if (reset || start) divider <= period >> 1;
    else if (sample)    divider <= period;
    else                divider <= divider - 15'd1;

    if (reset || irq) shifter <= '1;
    else if (sample)  shifter <= {line, nine_bits ? shifter[10] : line, shifter[9:1]};

    held    <= value;

    clear_q <= clear;
    full    <= !reset && (full ? !clear_q : irq);     // a clear wins when both come
    overrun <= !reset && ((full && irq) || (write_overrun ? overrun_value : overrun));
  end
  initial {full, overrun} = '0;

endmodule
