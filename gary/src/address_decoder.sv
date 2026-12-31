// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2026 Renee Cousins, The Buffee project
//
// The memory map. A23-A21 pick one of eight banks of 2 MB:
//
//   0     $000000  chip RAM, or ROM while OVL is set
//   1-4   $200000  expansion cards
//   5     $A00000  CIAs, all of it
//   6     $C00000  RAM if /EXRAM is low, else chip registers
//         $C80000  chip registers
//         $D80000  nothing, but gets a DTACK
//         $DC0000  real time clock
//         $DE0000  chip registers
//   7     $E00000  ROM
//         $E80000  nothing (autoconfig), but gets a DTACK
//         $F80000  ROM
//
// ROM needs A20 = A19. That holds under OVL as well, so $080000 to $17FFFF
// select nothing then.

module address_decoder (
    input  gary_pkg::pins_t   p,
    output gary_pkg::decode_t d
  );

  logic low, cards, slow, high;          // the banks
  logic half_c0, half_d8;                // halves of bank 6
  logic same;

  assign low     = p.a[23:21] == 3'd0;
  assign cards   = p.a[23:21] >= 3'd1 && p.a[23:21] <= 3'd4;
  assign slow    = p.a[23:21] == 3'd6;
  assign high    = p.a[23:21] == 3'd7;
  assign half_c0 = slow && p.a[20:19] == 2'b00;
  assign half_d8 = slow && p.a[20:19] == 2'b11;
  assign same    = p.a[20] == p.a[19];

  assign d.cia          = p.a[23:21] == 3'd5;
  assign d.rtc          = half_d8 && p.a[18:17] == 2'b10;

  assign d.ram          = (low && !p.ovl) || (half_c0 && p.ext_ram);
  assign d.regs         = (half_c0 && !p.ext_ram) || (slow && !same) || (half_d8 && p.a[18:17] == 2'b11);
  assign d.slow_blitter = (low && !p.ovl) || slow;

  assign d.rom_time     = high || (low && p.ovl);
  assign d.rom          = d.rom_time && same;

  assign d.open_time    = cards || (half_d8 && !p.a[18]) || d.rtc;

endmodule
