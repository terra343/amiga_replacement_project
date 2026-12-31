// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2026 Renee Cousins, The Buffee project
//
// The FPGA in place of a 48-pin Gary. Signal names are those of the socket.

module top (
    input  logic         CCK, CCKQ, CDAC_n,

    input  logic [23:17] A,
    input  logic         AS_n, UDS_n, LDS_n, RW,
    input  logic         BGACK_n,
    input  logic         OVR_n, XRDY,
    output wire          DTACK_n, VPA_n,        // open drain
    input  logic         KRES_n,
    inout  wire          RST_n,                 // open drain
    output wire          HLT_n,

    input  logic         BLIT_n,                // from Agnus, also called DBR
    output logic         BLISS_n,
    output logic         RAMEN_n, REGEN_n,
    output logic         OEL_n, OEB_n, LATCH,

    input  logic         OVL, EXRAM_n,
    output logic         ROMEN_n, CLKRD_n, CLKWR_n,

    input  logic         SEL0_n, MTR_n,
    output logic         MTRON, MTRX,
    input  logic         DKWD_n, DKWE,
    output logic         DKWDB, DKWEB
  );

  logic clk;
  pll pll (.cdac(CDAC_n), .clk);

  gary_pkg::pins_t pins;
  assign pins.cck     = CCK;
  assign pins.cckq    = CCKQ;
  assign pins.cdac    = ~CDAC_n;
  assign pins.as      = ~AS_n;
  assign pins.ds      = ~(UDS_n & LDS_n);
  assign pins.read    = RW;
  assign pins.dma     = ~BGACK_n;
  assign pins.ovr     = ~OVR_n;
  assign pins.xrdy    = XRDY;
  assign pins.busy    = ~BLIT_n;
  assign pins.ovl     = OVL;
  assign pins.ext_ram = ~EXRAM_n;
  assign pins.a       = A;
  assign pins.reset   = ~RST_n;
  assign pins.sel0    = ~SEL0_n;
  assign pins.mtr     = ~MTR_n;

  logic ram, regs, rom, cia, rtc_read, rtc_write, slow_blitter, dtack, to_cpu, to_chips;

  gary gary (.clk, .now(pins), .ram, .regs, .rom, .cia, .rtc_read, .rtc_write, .slow_blitter,
             .dtack, .to_cpu, .to_chips, .latch(LATCH), .motor_0(MTRON), .motor_x(MTRX));

  assign {RAMEN_n, REGEN_n, BLISS_n} = ~{ram, regs, slow_blitter};
  assign {OEL_n, OEB_n}              = ~{to_cpu, to_chips};
  assign {ROMEN_n, CLKRD_n, CLKWR_n} = ~{rom, rtc_read, rtc_write};

  assign DTACK_n = dtack ? 1'b0 : 1'bz;
  assign VPA_n   = cia   ? 1'b0 : 1'bz;

  // The keyboard pulls KRES. Both outputs follow it, no matter who else holds the reset line.
  assign RST_n   = KRES_n ? 1'bz : 1'b0;
  assign HLT_n   = KRES_n ? 1'bz : 1'b0;

  // Floppy lines that only pass through. The inverters for the drive cable are outside.
  assign DKWDB = ~DKWD_n;
  assign DKWEB = DKWE & RST_n;

endmodule
