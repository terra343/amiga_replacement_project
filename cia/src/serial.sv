// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// The serial port: SDR, a shift register, and CNT as its clock.
//
// Output: timer A toggles the clock at every underflow while there is
// something to send, 16 times for a byte. CNT and SP follow two cycles later,
// SP changes when CNT falls.
// Input: SP is taken when E rises in the cycle after the one in which CNT has risen.

module serial (
    input  logic       clk, step, sample, reset,
    input  logic       output_mode,            // CRA bit 6
    input  logic       underflow_a,
    input  logic       cnt_pulse,              // CNT has risen
    input  logic       sp,
    input  logic       write,
    input  logic [7:0] data,

    output logic [7:0] sdr,
    output logic       cnt_low, sp_low,        // open drain
    output logic       irq                     // a byte is through, for one cycle
  );

  // ---- A change of direction starts everything over
  logic mode_q = 1'b0, restart;
  always_ff @(posedge clk) if (step) mode_q <= output_mode;
  assign restart = reset || output_mode != mode_q;

  // ---- What is there to send: SDR waits until the shift register is free
  logic written = 1'b0, waiting = 1'b0, busy = 1'b0;
  logic waiting_now, busy_now, load;
  assign waiting_now = (output_mode && written) || (waiting && !restart);
  assign busy_now    = busy && !restart && (waiting_now || !irq);
  assign load        = waiting_now && (!busy_now || irq);

  // ---- The clock. It runs while busy, and then until it is high again.
  logic clock = 1'b1, toggle, toggle_q = 1'b0;
  logic clock_1 = 1'b1, clock_2 = 1'b1;
  assign toggle = underflow_a && (busy_now || !clock);

  // ---- The shift register. Received bits are inverted in here. It matters: when the direction
  //      changes in the middle of a byte, what is left over shows up in SDR.
  logic [7:0] shifter = '0;
  logic       shift, shifted = 1'b0, out = 1'b0, out_q = 1'b0;
  assign shift = output_mode ? (clock_1 && !clock) : cnt_pulse;

  logic [7:0] received;
  assign received = {shifter[7:1], shifted ? !sp : shifter[0]};

  // ---- Eight shifts are a byte. A restart clears the count, but it misses a shift that is still
  //      on its way through the counter.
  logic [2:0] bits = '0, bits_next;
  logic       shifted_q = 1'b0;
  logic       done_q = 1'b1, done_1 = 1'b1, done;
  always_comb begin
    bits_next = bits;
    if (shifted)      bits_next = restart && shift ? bits : bits + 3'd1;
    else if (restart) bits_next = {2'b00, shifted_q};
  end
  assign done = done_q || restart;
  assign irq  = done && !done_1;

  always_ff @(posedge clk) begin
    if (sample && irq && !output_mode) sdr <= ~received;

    if (sample && !output_mode) shifter <= received;

    if (step) begin
      if (write) sdr <= data;
      written <= write;
      waiting <= waiting_now && !load;
      busy    <= busy_now || load;

      toggle_q <= toggle;
      if (toggle && !toggle_q) clock <= !clock;
      {clock_2, clock_1} <= {clock_1, clock};

      if (load)  shifter <= write ? data : sdr;    // a second write still gets in
      if (shift) {out, shifter} <= {shifter, 1'b0};
      out_q   <= out && output_mode;
      shifted <= shift;

      shifted_q <= shifted;
      bits      <= bits_next;
      done_q    <= (shifted ? bits : bits_next) == 3'd0;
      done_1    <= done;
    end

    if (sample && !output_mode) out <= 1'b0;
    if (restart && !toggle_q)   clock <= 1'b1;            // not if it has just been toggled
    if (reset) begin
      sdr    <= '0;
      bits   <= {2'b00, shifted_q};
      {written, waiting, busy, toggle_q} <= '0;
      done_q <= 1'b1;
    end
  end

  initial sdr = '0;

  assign cnt_low = output_mode && !clock_2;
  assign sp_low  = output_mode && !out_q;

endmodule
