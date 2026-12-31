// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2026 Renee Cousins, The Buffee project
`timescale 1ns/100ps

// The 5719 as it is built: gates, loops that hold themselves, and three
// flip-flops clocked by logic. The reference for the tests, not for an FPGA.
// decap/check_model.sh compares it with the transistors.
//
// Pin names are the ones Commodore wrote on the layout.

module gary_chip #(parameter real D = 3.0) (       // delay of one loop or latch, ns
    input  NOVR, C3, C1, NCDAC, OVL, XRDY, NEXP, A17, A18, A19, A20, A21, A22, A23,
    input  NSEL0, NDBR, NBGACK, NAS, PRW, NUDS, NLDS, NDKWD, DKWE, NMTR, NKRES,
    output NRGAE, NBLS, NRAME, NROME, NRTCR, NRTCW, C4, NCDW, NCDR, MTRXD, MTROD, DKWDB, DKWEB,
    inout  NVPA, NDTACK, NHALT, NRESET
  );

  wire [2:0] bank = {A23, A22, A21};
  wire       low  = bank == 0, slow = bank == 6;
  wire       c0   = slow & ~A20 & ~A19;
  wire       d8   = slow &  A20 &  A19;
  wire       same = A20 ~^ A19;
  wire       rtc  = d8 & A18 & ~A17;
  wire       as   = ~NAS, ds = ~(NUDS & NLDS);

  // /AS of a DMA master: past an edge of CCK, then past a rise of CCKQ
  reg s1 = 0, s2 = 0;
  always @(posedge (C1 ^ C3) or posedge NAS) if (NAS) s1 <= #D 0; else s1 <= #D 1;
  always @(posedge C3        or posedge NAS) if (NAS) s2 <= #D 0; else s2 <= #D s1;
  wire go = NBGACK | s2;

  wire ram     = go & ((low & ~OVL) | (c0 & ~NEXP));
  wire regs    = go & slow & (~same | (c0 & NEXP) | (d8 & A18 & A17));
  wire romtime = bank == 7 | (low & OVL);
  wire fast    = (bank >= 1 & bank <= 4) | (d8 & ~A18) | rtc;

  // Held while either clock is high
  wire busy = C1 | C3, start = C1 & ~C3;
  wire ovr_seen, ram_l, regs_l, chip, rom, blit, ack;
  wire qual = as & NOVR & ~ack;
  assign #D ovr_seen = ~NOVR | (busy & ovr_seen);
  assign #D ram_l    = busy ? ram_l  : ram;
  assign #D regs_l   = busy ? regs_l : regs;
  assign #D chip     = (start & qual & NDBR & (ram | regs))         | (busy & chip);
  assign #D rom      = (start & qual & romtime)                     | (busy & rom);
  assign #D blit     = (start & qual & (slow | (low & ~OVL)))       | (busy & blit);
  assign #D ack      = (C3 & chip) | (C3 & rom & XRDY) | (as & XRDY & fast) | (as & XRDY & ack);

  wire cdr, cdw;
  assign #D cdr = NOVR & ((chip &  PRW & ~C1) | (ds  & cdr));
  assign #D cdw = NOVR & ((chip & ~PRW)       | (~C1 & cdw));

  wire c4;
  assign #D c4 = NCDAC ? c4 : C3;

  reg motor = 0;
  wire #D mtr = ~NMTR;                              // slower than the clock, so the old value counts
  always @(negedge NSEL0 or negedge NRESET) if (!NRESET) motor <= #D 0; else motor <= #D mtr;

  assign NRAME  = ~(ram_l  & ~ovr_seen);
  assign NRGAE  = ~(regs_l & ~ovr_seen);
  assign NBLS   = ~blit;
  assign NROME  = ~(as & PRW & NOVR & romtime & same);
  assign NRTCR  = ~(as & NOVR & NRESET & ds & rtc &  PRW);
  assign NRTCW  = ~(as & NOVR & NRESET & ds & rtc & ~PRW);
  assign C4     = c4;
  assign {NCDR, NCDW} = ~{cdr, cdw};
  assign MTRXD  = NRESET & ~NMTR;
  assign MTROD  = motor;
  assign DKWDB  = ~NDKWD;
  assign DKWEB  = NRESET & DKWE;
  assign NVPA   = (as & NOVR & bank == 5) ? 1'b0 : 1'bz;
  assign NDTACK = (ack & NOVR)            ? 1'b0 : 1'bz;
  assign NHALT  = NKRES ? 1'bz : 1'b0;
  assign NRESET = NKRES ? 1'bz : 1'b0;

endmodule
