// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// The transmitter: SERDAT, a shift register that is empty when only zeros are
// left in it, and the divider that gives the time of a bit. The stop bits are
// part of the word in SERDAT, the start bit is added here.

module uart_tx (
    input  logic        clk, tick, reset,
    input  logic        write,
    input  logic [15:0] data,
    input  logic [14:0] period,                       // SERPER, cycles per bit less 1
    input  logic        send_break,

    output logic        buffer_free,                  // TBE
    output logic        idle,                         // TSRE
    output logic        irq,
    output logic        txd
  );

  logic [15:0] buffer = '0, buffer_now, shifter = '0;
  logic        full = 1'b0, line = 1'b1, free_q = 1'b0;
  logic [14:0] divider = '0;
  logic        empty, bit_end, go, load;

  assign buffer_now = write ? data : buffer;
  assign empty      = shifter == '0;
  assign bit_end    = divider == '0;
  assign go         = bit_end && !(empty && !full);
  assign load       = reset || (go && empty);

  always_ff @(posedge clk) if (tick) begin
    buffer <= reset ? '0 : buffer_now;
    full   <= (write || full) && !load;              // a write in the cycle of the load is sent at once

    if (go || reset)   divider <= period;
    else if (!bit_end) divider <= divider - 15'd1;

    if (load)    {shifter, line} <= reset ? {16'd0, 1'b1} : {buffer_now, 1'b0};
    else if (go) {shifter, line} <= {1'b0, shifter};

    free_q <= !full;
  end

  assign buffer_free = !full;
  assign irq         = !full && !free_q;
  assign idle        = empty && !full && bit_end;
  assign txd         = line && !send_break;

endmodule
