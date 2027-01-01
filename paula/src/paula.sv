// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// Paula, MOS 8364: sound, disk, serial port, pots and the interrupts.
//
// Follows the logic of the 8364R7 as found in its layout. One colour clock is
// 16 steps of the clock here:
//
//   step | 0 . . . 4 . . . 8 . . . 12. . . | 0
//   CCK  |[               ]________________|[
//   CCKQ |________[               ]________|_
//        |        ^ RGA is taken           ^ tick: data is taken, the next state is in
//        |                ^ half a cycle for the 7 MHz part of the disk
//   DB   |          [  what we read out    ]

module paula (
    input  logic        clk,
    input  logic [3:0]  step,

    input  logic [8:1]  rga,
    input  logic [15:0] db_in,
    output logic [15:0] db_out,
    output logic        db_drive,

    input  logic        reset_in,
    input  logic        int2, int3, int6,
    output logic [2:0]  level,                      // interrupt to the processor, 0 is none
    output logic        dmal,

    input  logic        rxd,
    output logic        txd,

    input  logic [3:0]  pot,                        // 1Y, 1X, 0Y, 0X
    output logic [3:0]  pot_low, pot_high,

    input  logic        disk_read_n,
    output logic        disk_write, disk_write_enable,

    output logic [3:0][7:0] sample                  // of the channels, 0 while the volume has it off
  );

  parameter logic [7:0] POT_RATE = 8'd64;

  logic tick, half;
  assign tick = step == 4'd15;
  assign half = step[2:0] == 3'd7;

  // ---- The bus. The address counts until the cycle is over.
  logic [8:1]  address = '1, sel;
  logic        dma_read, strobe, disk_writing;
  logic [15:0] data;
  always_ff @(posedge clk) begin
    if (step == 4'd3) address <= rga;
    if (tick)         address <= '1;
  end
  // In its slots the disk answers, and none of the other registers can be read. DSKDATR does not
  // exist while writing.
  always_comb begin
    sel = address;
    if (address == paula_pkg::DSKDATR && disk_writing) sel = paula_pkg::NONE;
    if (address[8:5] == '0 && dma_read)                sel = paula_pkg::NONE;
  end
  assign data = db_in;
  assign strobe = sel == paula_pkg::STREQU || sel == paula_pkg::STRVBL || sel == paula_pkg::STRHOR;

  // ---- Inputs, two stages each
  logic [3:0] in_1 = '0, in_2 = '0;
  logic       reset, ext_2, ext_3, ext_6;
  always_ff @(posedge clk) if (tick) {in_2, in_1} <= {in_1, reset_in, int6, int3, int2};
  assign {reset, ext_6, ext_3, ext_2} = in_2;

  // ---- Control registers
  logic [9:0]  dmacon;
  paula_pkg::adkcon_t adkcon;
  logic [4:0]  dma_enable;
  set_clear #(.WIDTH(10)) dmacon_reg (.clk, .tick, .reset, .write(sel == paula_pkg::DMACON),
                                      .data(data[9:0]), .set(data[15]), .q(dmacon));
  set_clear #(.WIDTH(15)) adkcon_reg (.clk, .tick, .reset, .write(sel == paula_pkg::ADKCON),
                                      .data(data[14:0]), .set(data[15]), .q(adkcon));
  assign dma_enable = dmacon[4:0] & {5{dmacon[9]}};

  // ---- Interrupts. The vertical blank is the first short strobe after a STRHOR.
  paula_pkg::interrupts_t events, requested, enabled;
  logic [3:0] audio_irq;
  logic       tx_irq, rx_irq, disk_block, disk_sync, in_frame = 1'b0, vertical, blank;
  assign vertical = sel == paula_pkg::STREQU || sel == paula_pkg::STRVBL;
  assign blank    = vertical && in_frame;
  always_ff @(posedge clk) if (tick) in_frame <= !vertical && (sel == paula_pkg::STRHOR || in_frame);

  always_comb begin
    events                = '0;
    events.external       = ext_6;
    events.disk_sync      = disk_sync;
    events.serial_in      = rx_irq;
    events.audio          = audio_irq;
    events.blitter        = ext_3;
    events.vertical_blank = blank;
    events.ports          = ext_2;
    events.disk_block     = disk_block;
    events.serial_out     = tx_irq;
  end
  interrupts interrupts (.clk, .tick, .reset, .rga(sel), .data, .events, .requested, .enabled, .level);

  // ---- Sound. Channel 3 has no next one to modulate.
  logic [3:0]       audio_dma, audio_restart;
  logic [4:0]       mod_volume, mod_period;
  logic [4:0][15:0] mod_data;
  assign {mod_volume[0], mod_period[0], mod_data[0]} = '0;
  for (genvar c = 0; c < 4; c++) begin : audio
    logic mine;
    assign mine = sel[8:4] == 5'(10 + c);                    // $0A0, $0B0, $0C0 and $0D0
    audio_channel channel (
      .clk, .tick, .reset, .data,
      .write_length(mine && sel[3:1] == 3'd2), .write_period(mine && sel[3:1] == 3'd3),
      .write_volume(mine && sel[3:1] == 3'd4), .write_data  (mine && sel[3:1] == 3'd5),
      .enable(dma_enable[c]), .attach_volume(adkcon.attach_volume[c]), .attach_period(adkcon.attach_period[c]),
      .irq_pending(requested.audio[c]),
      .mod_data(mod_data[c]), .mod_volume(mod_volume[c]), .mod_period(mod_period[c]),
      .mod_data_out(mod_data[c+1]), .mod_volume_out(mod_volume[c+1]), .mod_period_out(mod_period[c+1]),
      .dma(audio_dma[c]), .dma_restart(audio_restart[c]), .irq(audio_irq[c]),
      .sample(sample[c])
    );
  end

  // ---- DMA requests
  logic       line, disk_slot;
  logic [2:0] disk_dma;
  dma_request dma_request (.clk, .tick, .reset, .strobe, .disk_write(disk_writing), .disk(disk_dma),
                           .audio(audio_dma), .audio_restart, .load(line), .dmal, .disk_slot);

  // ---- Disk
  logic [15:0] dskdatr, dskbytr;
  disk disk (
    .clk, .tick, .half, .first_half(step == 4'd7), .reset, .rga(sel), .data, .enable(dma_enable[4]), .adkcon,
    .flux_n(disk_read_n), .write_pulse(disk_write), .write_enable(disk_write_enable),
    .line, .slot(disk_slot), .dma(disk_dma), .writing(disk_writing), .drive(dma_read),
    .dskdatr, .dskbytr, .irq_block(disk_block), .irq_sync(disk_sync)
  );

  // ---- Serial port
  logic [14:0] bit_time = '0, bit_time_now;
  logic        nine_bits = 1'b0, nine_bits_now, intreq_write;
  logic        tx_free, tx_idle, rx_full, rx_overrun, rx_level;
  logic [9:0]  rx_value;
  assign {nine_bits_now, bit_time_now} = sel == paula_pkg::SERPER ? data : {nine_bits, bit_time};
  assign intreq_write = sel == paula_pkg::INTREQ && data[11];
  always_ff @(posedge clk) if (tick) {nine_bits, bit_time} <= {nine_bits_now, bit_time_now};

  uart_tx uart_tx (.clk, .tick, .reset, .write(sel == paula_pkg::SERDAT), .data, .period(bit_time_now),
                   .send_break(adkcon.uart_break), .buffer_free(tx_free), .idle(tx_idle), .irq(tx_irq), .txd);
  uart_rx uart_rx (.clk, .tick, .reset, .rxd, .period(bit_time_now), .nine_bits(nine_bits_now),
                   .clear(intreq_write && !data[15]), .write_overrun(intreq_write), .overrun_value(data[15]),
                   .value(rx_value), .full(rx_full), .overrun(rx_overrun), .level(rx_level), .irq(rx_irq));

  // ---- Pots
  logic [3:0]      pot_level;
  logic [3:0][7:0] pot_count;
  pots #(.RATE(POT_RATE)) pots (.clk, .tick, .reset, .look(step == 4'd1), .line, .write(sel == paula_pkg::POTGO), .data, .pins(pot),
                                .low(pot_low), .high(pot_high), .levels(pot_level), .count(pot_count));

  // ---- Reading
  always_comb begin
    db_out   = '0;
    db_drive = 1'b1;
    case (sel)
      paula_pkg::DSKDATR: db_out = dskdatr;
      paula_pkg::ADKCONR: db_out = {1'b0, adkcon};
      paula_pkg::POT0DAT: db_out = {pot_count[1], pot_count[0]};
      paula_pkg::POT1DAT: db_out = {pot_count[3], pot_count[2]};
      paula_pkg::POTGOR:  db_out = {1'b0, pot_level[3], 1'b0, pot_level[2], 1'b0, pot_level[1], 1'b0, pot_level[0], 8'd0};
      paula_pkg::SERDATR: db_out = {rx_overrun, rx_full, tx_free, tx_idle, rx_level, 1'b0, rx_value};
      paula_pkg::DSKBYTR: db_out = dskbytr;
      paula_pkg::INTENAR: db_out = {1'b0, enabled};
      paula_pkg::INTREQR: db_out = {1'b0, requested};
      default:            db_drive = 1'b0;
    endcase
    if (dma_read) {db_drive, db_out} = {1'b1, dskdatr};
  end

endmodule
