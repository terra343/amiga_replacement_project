// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2026 Renee Cousins, The Buffee project
//
// Gary, the 5719: address decoder, DTACK, and the gate between the CPU and
// the chip bus on the Amiga 500 and 2000.
//
// Follows the logic of the 5719R4 as found in its layout. The chip has no
// clock of its own, its latches are gates that hold themselves. Here they are
// flip-flops on one fast clock, about 113 MHz.

module gary (
    input  logic            clk,
    input  gary_pkg::pins_t now,

    output logic            ram, regs, rom, cia,
    output logic            rtc_read, rtc_write,
    output logic            slow_blitter,
    output logic            dtack,
    output logic            to_cpu, to_chips, latch,
    output logic            motor_0, motor_x
  );

  // Two stages against metastability, for all pins alike so they stay in step with each other
  gary_pkg::pins_t caught = '0, seen = '0;
  always_ff @(posedge clk) {seen, caught} <= {caught, now};

  gary_pkg::decode_t now_at, seen_at;
  address_decoder decode_now  (.p(now),  .d(now_at));
  address_decoder decode_seen (.p(seen), .d(seen_at));

  // No timing in these, just the address and the strobes
  logic mine;
  assign mine      = now.as && !now.ovr;
  assign cia       = mine && now_at.cia;
  assign rom       = mine && now_at.rom && now.read;
  assign rtc_read  = mine && now_at.rtc && now.ds && !now.reset &&  now.read;
  assign rtc_write = mine && now_at.rtc && now.ds && !now.reset && !now.read;

  chip_bus chip_bus (.clk, .now, .seen, .now_at, .seen_at,
                     .ram, .regs, .slow_blitter, .dtack, .to_cpu, .to_chips, .latch);

  floppy floppy (.clk, .now, .seen, .motor_0, .motor_x);

endmodule
