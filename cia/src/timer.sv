// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// A 16-bit timer, used twice.
//
//   latch = 2       cycle    0     1     2     3     4     5     6     7
//   write start=1          write
//   start                        ####  ####  ####  ####  ####  ####  ####
//   counting                           ####  ####        ####  ####
//   value                    2     2     2     1     2     2     1     2
//   loading                                         ####              ####
//   underflow                                       ####              ####
//
// A load takes the place of a count, so the period is latch + 1, and a timer
// that counts every cycle never shows its 0. One that counts something else
// can stand at 0 and wait.

module timer (
    input  logic              clk, step, reset,
    input  logic              write_lo, write_hi, write_control,
    input  logic        [7:0] data,
    input  logic              count,           // what it counts, in this cycle

    output logic       [15:0] value,
    output cia_pkg::control_t control,
    output logic              underflow,       // for one cycle
    output logic              pin              // for PB6 or PB7
  );

  cia_pkg::control_t ctl = '0, written;
  assign written = cia_pkg::control_t'(data);

  // ---- The latch goes through to the counter for the whole cycle of a load, a write included
  logic [15:0] latch = '1, counter = '1, latch_now, next;
  logic        loading = 1'b1, counting = 1'b0;

  assign latch_now = {write_hi ? data : latch[15:8], write_lo ? data : latch[7:0]};
  assign next      = (loading ? latch_now : counter) - 16'(counting);
  assign value     = loading ? latch : counter;

  logic tick, zero;
  assign tick = ctl.start && count;
  assign zero = tick && next == 16'd0;

  // ---- Loads. CRx bit 4 and a write to the high byte take one more cycle to get here. What counts
  //      is bit 4 at the end of that cycle: a second write to CRx right after the first changes it.
  logic control_q = 1'b0, strobe = 1'b0, strobe_now, hi_q = 1'b0, load;
  assign strobe_now = write_control ? written.load : strobe;
  assign load = zero || (control_q && strobe_now) || (hi_q && (!ctl.start || ctl.one_shot));

  // ---- One-shot: an underflow stops the timer, a write to the high byte starts it. From that
  //      write until the load that comes with it, no underflow stops the timer. This last part
  //      even goes for a write in the cycle after the one that ended one-shot mode, unless a load
  //      has just been done.
  logic one_shot_q = 1'b0, loaded = 1'b0, restart, arm, armed = 1'b0, stop, start_now;
  assign restart   = write_hi && ctl.one_shot;
  assign arm       = write_hi && (ctl.one_shot || (one_shot_q && !loaded));
  assign stop      = zero && ctl.one_shot && (loading || !(armed || restart));
  assign start_now = ((write_control ? written.start : ctl.start) || restart) && !stop;

  // ---- The pin in toggle mode: high at the start, changes at every underflow
  logic toggle_q = 1'b0, underflow_q = 1'b0;

  always_ff @(posedge clk) begin
    if (step) begin
      if (write_control) ctl <= written;
      ctl.load  <= 1'b0;
      ctl.start <= start_now;

      latch      <= latch_now;
      counter    <= next;
      counting   <= tick && !load;
      loading    <= load;
      control_q  <= write_control;
      strobe     <= strobe_now;
      hi_q       <= write_hi;
      armed      <= (armed || arm) && !loading;
      loaded     <= loading;
      one_shot_q <= ctl.one_shot;

      underflow_q <= zero;
      if (start_now && !ctl.start)   toggle_q <= 1'b1;
      else if (zero && !underflow_q) toggle_q <= !toggle_q;
    end

    if (reset) begin
      ctl      <= '0;
      latch    <= '1;
      loading  <= 1'b1;
      counting <= 1'b0;
      toggle_q <= 1'b0;
      {control_q, strobe, hi_q, one_shot_q, loaded, armed, underflow_q} <= '0;
    end
  end

  assign control   = ctl;
  assign underflow = underflow_q;
  assign pin       = ctl.toggle ? toggle_q : underflow_q;

endmodule
