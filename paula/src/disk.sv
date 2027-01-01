// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// The disk controller: DMA, a FIFO of three words, the shift registers and the
// search for the sync word.
//
//   state   | IDLE        | WAIT              | RUN          | DRAIN
//   until   | DSKLEN is   | the sync word, if | DSKLEN words | the FIFO is empty and
//           | written     | WORDSYNC is set   | are through  | the last bit is written
//
//   read:   DKRD - clock - shifter - 2 bytes - FIFO - DSKDATR, in the slots for the disk
//   write:  DSKDAT - FIFO - shifter - precompensation - DKWD

module disk (
    input  logic               clk, tick, half, first_half, reset,
    input  logic [8:1]         rga,
    input  logic [15:0]        data,
    input  logic               enable,                 // DMACON
    input  paula_pkg::adkcon_t adkcon,

    input  logic               flux_n,
    output logic               write_pulse, write_enable,

    input  logic               line, slot,             // from dma_request
    output logic [2:0]         dma,
    output logic               writing,                // DSKLEN bit 14
    output logic               drive,                  // our slot: DSKDATR goes out without an address

    output logic [15:0]        dskdatr, dskbytr,
    output logic               irq_block, irq_sync
  );

  // ---- DSKLEN
  logic        write_length, dma_on = 1'b0, active, count, done;
  logic [13:0] length = '0;
  assign write_length = rga == paula_pkg::DSKLEN;
  assign active       = dma_on && enable;
  assign done         = length == '0;
  always_ff @(posedge clk) if (tick) begin
    if (write_length) {dma_on, writing, length} <= data;
    else if (count)   length <= length - 14'd1;
    if (reset)        {dma_on, writing} <= '0;
  end
  initial writing = 1'b0;

  // ---- State
  typedef enum logic [1:0] {IDLE, WAIT, RUN, DRAIN} state_t;
  state_t state = IDLE, next;
  logic   synced = 1'b0, last_bit, written, clear;
  logic [2:0] full = '0;
  assign written = !writing || last_bit;
  assign clear   = reset || state == WAIT;
  always_comb begin
    next = state;
    case (state)
      IDLE:    if (write_length)        next = WAIT;
      WAIT:    if (synced)              next = RUN;
      RUN:     if (done)                next = DRAIN;
      default: if (!full[2] && written) next = IDLE;
    endcase
    if (reset || !active) next = IDLE;
  end
  logic busy, draining;
  assign draining  = state == DRAIN;
  assign busy      = state == RUN || draining;
  assign irq_block = draining && active && !full[2] && written;
  always_ff @(posedge clk) if (tick) begin
    state        <= next;
    write_enable <= active && !reset && busy && writing && (full[2] || !last_bit);
  end
  initial write_enable = 1'b0;

  // ---- The clock. Two of its steps make a cycle, the end of a bit can be in either.
  logic bit_end, bit_value, first_end = 1'b0, first_value = 1'b0;
  logic bit_clock = 1'b0, bit_in = 1'b0;
  disk_clock disk_clock (.clk, .half, .reset, .flux_n, .fast(adkcon.fast), .writing(busy && writing), .bit_end, .bit_value);
  always_ff @(posedge clk) begin
    if (first_half) {first_end, first_value} <= {bit_end, bit_value};
    if (tick) begin
      bit_clock <= first_end || bit_end;
      bit_in    <= (first_end && first_value) || (bit_end && bit_value);
    end
  end

  // ---- Reading: the last 16 bits, and the word they are compared with
  logic [15:0] shifter = '0, sync_word = '0, sync_word_now;
  logic        match, match_q = 1'b0, found;
  assign sync_word_now = rga == paula_pkg::DSKSYNC ? data : sync_word;
  assign match         = shifter == sync_word_now;
  assign found         = match && !match_q;
  assign irq_sync      = found && !(busy && writing);
  always_ff @(posedge clk) if (tick) begin
    sync_word <= sync_word_now;
    if (bit_clock) shifter <= {shifter[14:0], bit_in};
    match_q <= match;
    synced  <= !adkcon.word_sync || irq_sync;
  end

  // ---- Counting bits, 8 for a byte or 16 for a word to write. The sync word starts both over.
  logic [3:0] bits = '1;
  logic       align, byte_end, load, in_step;
  assign align    = found && adkcon.word_sync && !writing;
  assign last_bit = bits == 4'd0;
  assign load     = writing && bit_clock && last_bit && full[2];
  assign in_step  = !adkcon.msb_sync || shifter[6];
  assign byte_end = reset || load || (!writing && bit_clock && bits[2:0] == 3'd0 && in_step);
  always_ff @(posedge clk) if (tick) begin
    if (byte_end || align)                                            bits <= '1;
    else if (bit_clock && !(writing ? last_bit : bits[2:0] == 3'd0)) bits <= bits - 4'd1;
  end

  logic       byte_1 = 1'b0, byte_ready = 1'b0, align_q = 1'b0, second = 1'b0;
  logic [7:0] byte_read = '0, high = '0, high_now;
  assign high_now = byte_ready && !second ? shifter[7:0] : high;
  always_ff @(posedge clk) if (tick) begin
    {byte_ready, byte_1} <= {byte_1, byte_end};
    align_q <= align;
    second  <= (second ^ byte_ready) && !align_q && !clear;
    if (byte_ready) byte_read <= shifter[7:0];
    high    <= high_now;
  end

  // ---- The FIFO. Words fall through to 2, where they are used.
  logic [15:0] word [3];
  logic [15:0] in;
  logic        push, pop, slot_2 = 1'b0;
  assign push  = writing ? rga == paula_pkg::DSKDAT : byte_ready && second;
  assign pop   = load || rga == paula_pkg::DSKDATR || slot_2;
  assign count = push && state == RUN;
  assign in    = writing ? data : {high_now, shifter[7:0]};
  always_ff @(posedge clk) if (tick) begin
    if (!full[0])            word[0] <= in;
    if (!full[1] && full[0]) word[1] <= word[0];
    word[2] <= dskdatr;
    full[0] <= full[0] ? full[1] : count;
    full[1] <= full[1] ? full[2] : full[0];
    full[2] <= full[2] ? !pop    : full[1];
    if (clear) full <= '0;
  end
  assign dskdatr = !full[2] && full[1] ? word[1] : word[2];

  // ---- DMA. Reading asks for a slot per full place, writing for one per empty place.
  assign dma = {3{busy}} & (full ^ {3{writing}});

  // The slots follow 8, 10 and 12 cycles after the line has started
  logic [3:0] place = '0;
  logic       slot_0 = 1'b0, slot_1 = 1'b0;
  always_ff @(posedge clk) if (tick) begin
    place  <= line ? '0 : place[3] ? place : place + 4'd1;
    slot_0 <= slot && place[0] && place[2:1] != 2'd0 && !writing && !line;
    slot_1 <= slot_0 && !line;
    slot_2 <= slot_1;
  end
  assign drive = slot_2;

  // ---- Writing
  logic [15:0] out = '0;
  always_ff @(posedge clk) if (tick && bit_clock) out <= load ? word[2] : {out[14:0], 1'b0};
  disk_write disk_write (.clk, .half, .tick, .shift(bit_clock), .in(out[15]),
                         .amount(adkcon.precomp), .mfm(adkcon.mfm), .pulse(write_pulse));

  // ---- DSKBYTR. Reading it takes the byte away.
  logic fresh = 1'b0, fresh_now;
  assign fresh_now = fresh || byte_ready;
  always_ff @(posedge clk) if (tick) fresh <= fresh_now && rga != paula_pkg::DSKBYTR;
  assign dskbytr = {fresh_now, active, writing, match, 4'd0, byte_ready ? shifter[7:0] : byte_read};

endmodule
