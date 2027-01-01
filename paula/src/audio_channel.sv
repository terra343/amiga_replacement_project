// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// One of the four sound channels: a state machine around three counters.
//
//   state    | IDLE  | FIRST       | SECOND      | HIGH      | LOW       | HIGH ...
//   waits for| DMA on| word thrown | first word  | period    | period    |
//   plays    |       |             |             | high byte | low byte  | next word
//
// The first word that DMA brings is not played: Agnus needs that time to load
// its pointer. Without DMA a write to AUDxDAT starts the channel, and the
// interrupt asks for the next word.
//
// A channel can change volume and period of the next one instead of playing
// (ADKCON). If it does both, the words alternate.

module audio_channel (
    input  logic        clk, tick, reset,
    input  logic [15:0] data,
    input  logic        write_length, write_period, write_volume, write_data,

    input  logic        enable,                     // DMA
    input  logic        attach_volume, attach_period,
    input  logic        irq_pending,                // the bit in INTREQ

    input  logic [15:0] mod_data,                   // from the channel before this one
    input  logic        mod_volume, mod_period,
    output logic [15:0] mod_data_out,               // to the next
    output logic        mod_volume_out, mod_period_out,

    output logic        dma, dma_restart,           // for DMAL
    output logic        irq,
    output logic [7:0]  sample                      // two's complement, 0 while the volume has it off
  );

  typedef enum logic [2:0] {IDLE, FIRST, SECOND, HIGH, LOW, RESET} state_t;
  state_t state = IDLE, next;

  // ---- What to do, decided by the state machine
  logic load_length, count_length, load_period, count_period;
  logic play, steer;                                // the next word goes into the buffer, steer for the period
  logic request, start, irq_now, irq_later;
  logic length_done, period_done, normal;
  assign normal = attach_volume || !attach_period;

  always_comb begin
    next = state;
    {load_length, count_length, load_period, count_period} = '0;
    {play, steer, request, start, irq_now, irq_later} = '0;

    case (state)
      FIRST: begin
        request = enable;
        if (!enable)         next = IDLE;
        else if (write_data) begin next = SECOND; irq_now = 1'b1; count_length = !length_done; end
      end

      SECOND:
        if (!enable)         next = IDLE;
        else if (write_data) begin next = HIGH; play = 1'b1; load_period = 1'b1; request = normal; end

      HIGH, LOW: begin
        load_period  = period_done;
        count_period = !period_done;
        if (enable && write_data) {load_length, irq_later, count_length} = {length_done, length_done, !length_done};

        if (period_done && state == HIGH) begin
          next    = LOW;
          steer   = attach_period;
          request = attach_period && enable;
          irq_now = attach_period && !enable;
        end
        if (period_done && state == LOW) begin
          if (enable || !irq_pending) begin next = HIGH; play = 1'b1; end
          else                        next = IDLE;
          request = normal && enable;
          irq_now = normal && !enable && !irq_pending;
        end
      end

      IDLE: begin
        load_period = 1'b1;
        if (enable) begin next = FIRST; request = 1'b1; start = 1'b1; load_length = 1'b1; end
        else if (write_data && !irq_pending) begin next = HIGH; play = 1'b1; irq_now = 1'b1; end
      end

      default: next = IDLE;                         // RESET: nothing moves
    endcase
    if (reset) next = RESET;
  end

  always_ff @(posedge clk) if (tick) state <= next;

  // ---- Requests. The interrupt at the end of a block waits until its last word is used.
  logic irq_waiting = 1'b0;
  always_ff @(posedge clk) if (tick) begin
    dma         <= request;
    dma_restart <= request && (start || length_done);
    irq_waiting <= (irq_later || irq_waiting) && !request && !reset;
    irq         <= irq_now || (request && (irq_later || irq_waiting));
  end
  initial {dma, dma_restart, irq} = '0;

  // ---- The registers. A write goes straight through to where it is used.
  logic [15:0] length = '0, period = '0, word = '0;
  logic [6:0]  volume = '0;
  logic [15:0] length_now, period_now, word_now;
  logic [6:0]  volume_now;
  assign length_now = write_length ? data : length;
  // Written and modulated at once: a 0 from either of them wins
  assign period_now = !(write_period || mod_period) ? period
                    : (write_period ? data : '1) & (mod_period ? mod_data : '1);
  assign volume_now = reset ? '0 : !(write_volume || mod_volume) ? volume
                    : (write_volume ? data[6:0] : '1) & (mod_volume ? mod_data[6:0] : '1);
  assign word_now   = write_data ? data : word;
  always_ff @(posedge clk) if (tick) begin
    length <= length_now;
    period <= period_now;
    volume <= volume_now;
    word   <= word_now;
  end

  // ---- Both counters stop at 1, so 0 is the longest
  logic [15:0] length_left = '0, period_left = '0;
  assign length_done = length_left == 16'd1;
  assign period_done = period_left == 16'd1;
  always_ff @(posedge clk) if (tick) begin
    if (load_length)       length_left <= length_now;
    else if (count_length) length_left <= length_left - 16'd1;
    if (load_period)       period_left <= period_now;
    else if (count_period) period_left <= period_left - 16'd1;
  end

  // ---- The sample, and the word for the next channel
  logic [15:0] buffer = '0;
  logic        played = 1'b0, played_q = 1'b0, steered = 1'b0, high = 1'b0;
  always_ff @(posedge clk) if (tick) begin
    played  <= play;
    steered <= steer;
    if (played || steered) buffer <= word_now;             // a write in this cycle still counts
    played_q       <= played;
    mod_period_out <= steered;
    high <= state == HIGH;
  end
  assign mod_data_out   = buffer;
  assign mod_volume_out = played_q && attach_volume;

  // ---- The volume: on for so many cycles out of 64, and 64 is always on
  logic [6:0] loud = '0;
  logic [5:0] pwm = '0;
  logic       on = 1'b0;
  always_ff @(posedge clk) if (tick) begin
    if (load_period) loud <= volume_now;
    pwm <= play && state != LOW ? loud[5:0] : pwm - 6'd1;
    on  <= !(attach_volume || attach_period) && (loud[6] || loud[5:0] > pwm);
    sample <= !on ? '0 : high ? buffer[15:8] : buffer[7:0];
  end
  initial sample = '0;

endmodule
