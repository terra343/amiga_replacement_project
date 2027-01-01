// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// "Time of day" on the 8520: a 24-bit counter for pulses on TOD, and an alarm.
//
// It runs at a quarter of the clock, here `turn`. The carry from bit 11 to
// bit 12 takes one more turn. In between, $000FFF is $000000 for four cycles,
// and that is long enough to read it, or to set off an alarm.

module tod (
    input  logic        clk, step, reset,
    input  logic        in,
    input  logic        alarm_mode,            // CRB bit 7: writes go to the alarm
    input  logic [2:0]  write, read,           // high, middle, low byte
    input  logic  [7:0] data,

    output logic [23:0] value,                 // as read, which can be frozen
    output logic        irq                    // for one cycle
  );

  logic [1:0] divider = '0;
  logic       turn;
  assign turn = step && divider == 2'd3;
  always_ff @(posedge clk) if (step) divider <= divider + 2'd1;

  // ---- a pulse on the pin, one turn to catch it and one to use it
  logic caught, count = 1'b0;
  edge_catcher catcher (.clk, .step(turn), .in, .pulse(caught));
  always_ff @(posedge clk) if (turn) count <= caught;

  // ---- Writing the high byte stops the counter, writing the low byte starts it again, and that
  //      wins over a write to the high byte in the next cycle
  logic [23:0] counter = '0, alarm = '0;
  logic        running = 1'b0, started = 1'b0, carry = 1'b0;
  logic [2:0]  set;
  logic        up;
  logic [12:0] low;

  assign set = alarm_mode ? 3'b000 : write;
  assign up  = count && running && !set[2] && !set[0];
  assign low = 13'(counter[11:0]) + 13'(up);

  always_ff @(posedge clk) begin
    if (turn) begin
      counter[11:0]  <= low[11:0];
      counter[23:12] <= counter[23:12] + 12'(carry && !set[1]);
      carry          <= low[12];
    end
    if (step) begin
      for (int i = 0; i < 3; i++) begin
        if (set[i])                 counter[8*i +: 8] <= data;
        if (alarm_mode && write[i]) alarm[8*i +: 8]   <= data;
      end
      if (set[1]) carry   <= 1'b0;
      started <= set[0];
      if (set[2])            running <= 1'b0;
      if (set[0] || started) running <= 1'b1;
    end
    if (reset) begin
      {counter, alarm, running, started, carry} <= '0;
    end
  end

  // ---- Reading the high byte freezes what is read, until the low byte is read. The release lasts
  //      one cycle more, and that wins over a read of the high byte.
  logic [23:0] frozen = '0;
  logic        hold = 1'b0, released = 1'b0;

  always_ff @(posedge clk) begin
    if (step) begin
      if (!hold)                  frozen <= counter;
      if (read[2] && !alarm_mode) hold   <= 1'b1;
      if (read[0] || released)    hold   <= 1'b0;
      released <= read[0];
    end
    if (reset) hold <= 1'b0;
  end

  assign value = hold ? frozen : counter;

  // ---- the alarm is the moment the two become equal
  logic match = 1'b0, match_q = 1'b0;

  always_ff @(posedge clk) if (step) begin
    if (turn) match <= counter == alarm;
    match_q <= match;
  end

  assign irq = match && !match_q;

endmodule
