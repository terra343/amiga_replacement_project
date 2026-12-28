// Generated from 8373r4_0_cheatsheet_first_pass.sch sheet 1 by decap/tools.  Do not edit.
`timescale 1ns/100ps
`default_nettype none
module spr_ctl(
  inout wire C7M2,
  inout wire CAS2,
  inout wire D0in,
  inout wire D1in,
  inout wire D2in,
  inout wire D3in,
  inout wire D4in,
  inout wire D5in,
  inout wire D6in,
  inout wire D7in,
  inout wire H0,
  inout wire H1,
  inout wire H2,
  inout wire H3,
  inout wire H4,
  inout wire H5,
  inout wire H6,
  inout wire H7,
  inout wire H8,
  inout wire cSPR0CTL,
  inout wire cSPR0DATA,
  inout wire cSPR0POS,
  inout wire isSPR0,
  inout wire is_SPR0
);
  supply1 vcc;
  supply0 gnd;
  wire n_IC12428_G_1_Q;
  wire n_IC12428__spr0pos_1_G_1_Q;
  wire n_IC12428__spr0pos_2_G_1_Q;
  wire n_IC12428__spr0pos_3_G_1_Q;
  wire n_IC12428__spr0pos_4_G_1_Q;
  wire n_IC12428__spr0pos_5_G_1_Q;
  wire n_IC12428__spr0pos_6_G_1_Q;
  wire n_IC12428__spr0pos_7_G_1_Q;
  wire n_IC12429_C_O;
  wire n_IC12429__spr0pos_1_C_O;
  wire n_IC12429__spr0pos_2_C_O;
  wire n_IC12429__spr0pos_3_C_O;
  wire n_IC12429__spr0pos_4_C_O;
  wire n_IC12429__spr0pos_5_C_O;
  wire n_IC12429__spr0pos_6_C_O;
  wire n_IC12429__spr0pos_7_C_O;
  wire n_IC12431_B_I1;
  wire n_IC12431_B_O;
  wire n_IC12432_G_1_Q;
  wire n_IC12433_A_O;
  // alias D0in: D0in Din0
  // alias D1in: D1in Din1
  // alias D2in: D2in Din2
  // alias D3in: D3in Din3
  // alias D4in: D4in Din4
  // alias D5in: D5in Din5
  // alias D6in: D6in Din6
  // alias D7in: D7in Din7
  latch_d IC12428_G_1(.d(D0in), .c(cSPR0POS), .q(n_IC12428_G_1_Q)); // IC12428.G$1 @(-269.24,810.26)
  xor #1 IC12429_C(n_IC12429_C_O, H1, n_IC12428_G_1_Q); // IC12429.C @(-248.92,815.34)
  latch_d IC12430_G_1(.d(isSPR0), .c(C7M2), .q(is_SPR0)); // IC12430.G$1 @(-220.98,581.66) (clock CAS2 as drawn, see fixups)
  nor #1 IC12431_B(n_IC12431_B_O, cSPR0DATA, n_IC12431_B_I1); // IC12431.B @(-248.92,622.3)
  nor #1 IC12431_C(n_IC12431_B_I1, n_IC12431_B_O, cSPR0CTL); // IC12431.C @(-248.92,596.9)
  latch_d IC12432_G_1(.d(D0in), .c(cSPR0CTL), .q(n_IC12432_G_1_Q)); // IC12432.G$1 @(-269.24,645.16)
  xor #1 IC12433_A(n_IC12433_A_O, H0, n_IC12432_G_1_Q); // IC12433.A @(-248.92,650.24)
  assign #1 isSPR0 = n_IC12429_C_O ? 1'b0 : 1'bz; // IC12498.A @(-228.6,815.34) 74*05 open-drain
  assign #1 isSPR0 = n_IC12433_A_O ? 1'b0 : 1'bz; // IC12499.A @(-228.6,650.24) 74*05 open-drain
  assign #1 isSPR0 = n_IC12431_B_O ? 1'b0 : 1'bz; // IC12500.A @(-228.6,640.08) 74*05 open-drain
  pullup(isSPR0); // R3336.G$1 @(-223.52,835.66) R
  latch_d IC12428__spr0pos_1_G_1(.d(D1in), .c(cSPR0POS), .q(n_IC12428__spr0pos_1_G_1_Q)); // IC12428__spr0pos_1.G$1 @(-269.24,810.26)
  latch_d IC12428__spr0pos_2_G_1(.d(D2in), .c(cSPR0POS), .q(n_IC12428__spr0pos_2_G_1_Q)); // IC12428__spr0pos_2.G$1 @(-269.24,810.26)
  latch_d IC12428__spr0pos_3_G_1(.d(D3in), .c(cSPR0POS), .q(n_IC12428__spr0pos_3_G_1_Q)); // IC12428__spr0pos_3.G$1 @(-269.24,810.26)
  latch_d IC12428__spr0pos_4_G_1(.d(D4in), .c(cSPR0POS), .q(n_IC12428__spr0pos_4_G_1_Q)); // IC12428__spr0pos_4.G$1 @(-269.24,810.26)
  latch_d IC12428__spr0pos_5_G_1(.d(D5in), .c(cSPR0POS), .q(n_IC12428__spr0pos_5_G_1_Q)); // IC12428__spr0pos_5.G$1 @(-269.24,810.26)
  latch_d IC12428__spr0pos_6_G_1(.d(D6in), .c(cSPR0POS), .q(n_IC12428__spr0pos_6_G_1_Q)); // IC12428__spr0pos_6.G$1 @(-269.24,810.26)
  latch_d IC12428__spr0pos_7_G_1(.d(D7in), .c(cSPR0POS), .q(n_IC12428__spr0pos_7_G_1_Q)); // IC12428__spr0pos_7.G$1 @(-269.24,810.26)
  xor #1 IC12429__spr0pos_1_C(n_IC12429__spr0pos_1_C_O, H2, n_IC12428__spr0pos_1_G_1_Q); // IC12429__spr0pos_1.C @(-248.92,815.34)
  xor #1 IC12429__spr0pos_2_C(n_IC12429__spr0pos_2_C_O, H3, n_IC12428__spr0pos_2_G_1_Q); // IC12429__spr0pos_2.C @(-248.92,815.34)
  xor #1 IC12429__spr0pos_3_C(n_IC12429__spr0pos_3_C_O, H4, n_IC12428__spr0pos_3_G_1_Q); // IC12429__spr0pos_3.C @(-248.92,815.34)
  xor #1 IC12429__spr0pos_4_C(n_IC12429__spr0pos_4_C_O, H5, n_IC12428__spr0pos_4_G_1_Q); // IC12429__spr0pos_4.C @(-248.92,815.34)
  xor #1 IC12429__spr0pos_5_C(n_IC12429__spr0pos_5_C_O, H6, n_IC12428__spr0pos_5_G_1_Q); // IC12429__spr0pos_5.C @(-248.92,815.34)
  xor #1 IC12429__spr0pos_6_C(n_IC12429__spr0pos_6_C_O, H7, n_IC12428__spr0pos_6_G_1_Q); // IC12429__spr0pos_6.C @(-248.92,815.34)
  xor #1 IC12429__spr0pos_7_C(n_IC12429__spr0pos_7_C_O, H8, n_IC12428__spr0pos_7_G_1_Q); // IC12429__spr0pos_7.C @(-248.92,815.34)
  assign #1 isSPR0 = n_IC12429__spr0pos_1_C_O ? 1'b0 : 1'bz; // IC12498__spr0pos_1.A @(-228.6,815.34) 74*05 open-drain
  assign #1 isSPR0 = n_IC12429__spr0pos_2_C_O ? 1'b0 : 1'bz; // IC12498__spr0pos_2.A @(-228.6,815.34) 74*05 open-drain
  assign #1 isSPR0 = n_IC12429__spr0pos_3_C_O ? 1'b0 : 1'bz; // IC12498__spr0pos_3.A @(-228.6,815.34) 74*05 open-drain
  assign #1 isSPR0 = n_IC12429__spr0pos_4_C_O ? 1'b0 : 1'bz; // IC12498__spr0pos_4.A @(-228.6,815.34) 74*05 open-drain
  assign #1 isSPR0 = n_IC12429__spr0pos_5_C_O ? 1'b0 : 1'bz; // IC12498__spr0pos_5.A @(-228.6,815.34) 74*05 open-drain
  assign #1 isSPR0 = n_IC12429__spr0pos_6_C_O ? 1'b0 : 1'bz; // IC12498__spr0pos_6.A @(-228.6,815.34) 74*05 open-drain
  assign #1 isSPR0 = n_IC12429__spr0pos_7_C_O ? 1'b0 : 1'bz; // IC12498__spr0pos_7.A @(-228.6,815.34) 74*05 open-drain
endmodule
// Generated from 8373r4_0_cheatsheet_first_pass.sch sheet 1 by decap/tools.  Do not edit.
`timescale 1ns/100ps
`default_nettype none
module spr_data(
  inout wire C7M1,
  inout wire C7M2,
  inout wire D0in,
  inout wire D10in,
  inout wire D11in,
  inout wire D12in,
  inout wire D13in,
  inout wire D14in,
  inout wire D15in,
  inout wire D1in,
  inout wire D2in,
  inout wire D3in,
  inout wire D4in,
  inout wire D5in,
  inout wire D6in,
  inout wire D7in,
  inout wire D8in,
  inout wire D9in,
  inout wire S0_A14,
  inout wire S0_A15,
  inout wire S0_B14,
  inout wire S0_B15,
  inout wire S_HRES,
  inout wire cSPR0DATA,
  inout wire cSPR0DATB,
  inout wire is_SPR0
);
  supply1 vcc;
  supply0 gnd;
  wire n_IC12436_G_1_Q;
  wire n_IC12436__spr0data_e_1_G_1_Q;
  wire n_IC12436__spr0data_e_2_G_1_Q;
  wire n_IC12436__spr0data_e_3_G_1_Q;
  wire n_IC12436__spr0data_e_4_G_1_Q;
  wire n_IC12436__spr0data_e_5_G_1_Q;
  wire n_IC12436__spr0data_e_6_G_1_Q;
  wire n_IC12436__spr0data_e_7_G_1_Q;
  wire n_IC12437_G_1_D;
  wire n_IC12437_G_1_Q;
  wire n_IC12437__spr0data_e_1_G_1_D;
  wire n_IC12437__spr0data_e_1_G_1_Q;
  wire n_IC12437__spr0data_e_2_G_1_D;
  wire n_IC12437__spr0data_e_2_G_1_Q;
  wire n_IC12437__spr0data_e_3_G_1_D;
  wire n_IC12437__spr0data_e_3_G_1_Q;
  wire n_IC12437__spr0data_e_4_G_1_D;
  wire n_IC12437__spr0data_e_4_G_1_Q;
  wire n_IC12437__spr0data_e_5_G_1_D;
  wire n_IC12437__spr0data_e_5_G_1_Q;
  wire n_IC12437__spr0data_e_6_G_1_D;
  wire n_IC12437__spr0data_e_6_G_1_Q;
  wire n_IC12437__spr0data_e_7_G_1_D;
  wire n_IC12437__spr0data_e_7_G_1_Q;
  wire n_IC12438_G_1_Q;
  wire n_IC12438__spr0data_e_1_G_1_Q;
  wire n_IC12438__spr0data_e_2_G_1_Q;
  wire n_IC12438__spr0data_e_3_G_1_Q;
  wire n_IC12438__spr0data_e_4_G_1_Q;
  wire n_IC12438__spr0data_e_5_G_1_Q;
  wire n_IC12438__spr0data_e_6_G_1_Q;
  wire n_IC12439_G_1_Q;
  wire n_IC12439__spr0data_o_1_G_1_Q;
  wire n_IC12439__spr0data_o_2_G_1_Q;
  wire n_IC12439__spr0data_o_3_G_1_Q;
  wire n_IC12439__spr0data_o_4_G_1_Q;
  wire n_IC12439__spr0data_o_5_G_1_Q;
  wire n_IC12439__spr0data_o_6_G_1_Q;
  wire n_IC12439__spr0data_o_7_G_1_Q;
  wire n_IC12440_G_1_D;
  wire n_IC12440_G_1_Q;
  wire n_IC12440__spr0data_o_1_G_1_D;
  wire n_IC12440__spr0data_o_1_G_1_Q;
  wire n_IC12440__spr0data_o_2_G_1_D;
  wire n_IC12440__spr0data_o_2_G_1_Q;
  wire n_IC12440__spr0data_o_3_G_1_D;
  wire n_IC12440__spr0data_o_3_G_1_Q;
  wire n_IC12440__spr0data_o_4_G_1_D;
  wire n_IC12440__spr0data_o_4_G_1_Q;
  wire n_IC12440__spr0data_o_5_G_1_D;
  wire n_IC12440__spr0data_o_5_G_1_Q;
  wire n_IC12440__spr0data_o_6_G_1_D;
  wire n_IC12440__spr0data_o_6_G_1_Q;
  wire n_IC12440__spr0data_o_7_G_1_D;
  wire n_IC12440__spr0data_o_7_G_1_Q;
  wire n_IC12441_G_1_Q;
  wire n_IC12441__spr0data_o_1_G_1_Q;
  wire n_IC12441__spr0data_o_2_G_1_Q;
  wire n_IC12441__spr0data_o_3_G_1_Q;
  wire n_IC12441__spr0data_o_4_G_1_Q;
  wire n_IC12441__spr0data_o_5_G_1_Q;
  wire n_IC12441__spr0data_o_6_G_1_Q;
  wire n_IC12442_G_1_Q;
  wire n_IC12442__spr0datb_e_1_G_1_Q;
  wire n_IC12442__spr0datb_e_2_G_1_Q;
  wire n_IC12442__spr0datb_e_3_G_1_Q;
  wire n_IC12442__spr0datb_e_4_G_1_Q;
  wire n_IC12442__spr0datb_e_5_G_1_Q;
  wire n_IC12442__spr0datb_e_6_G_1_Q;
  wire n_IC12442__spr0datb_e_7_G_1_Q;
  wire n_IC12443_G_1_D;
  wire n_IC12443_G_1_Q;
  wire n_IC12443__spr0datb_e_1_G_1_D;
  wire n_IC12443__spr0datb_e_1_G_1_Q;
  wire n_IC12443__spr0datb_e_2_G_1_D;
  wire n_IC12443__spr0datb_e_2_G_1_Q;
  wire n_IC12443__spr0datb_e_3_G_1_D;
  wire n_IC12443__spr0datb_e_3_G_1_Q;
  wire n_IC12443__spr0datb_e_4_G_1_D;
  wire n_IC12443__spr0datb_e_4_G_1_Q;
  wire n_IC12443__spr0datb_e_5_G_1_D;
  wire n_IC12443__spr0datb_e_5_G_1_Q;
  wire n_IC12443__spr0datb_e_6_G_1_D;
  wire n_IC12443__spr0datb_e_6_G_1_Q;
  wire n_IC12443__spr0datb_e_7_G_1_D;
  wire n_IC12443__spr0datb_e_7_G_1_Q;
  wire n_IC12444_G_1_Q;
  wire n_IC12444__spr0datb_e_1_G_1_Q;
  wire n_IC12444__spr0datb_e_2_G_1_Q;
  wire n_IC12444__spr0datb_e_3_G_1_Q;
  wire n_IC12444__spr0datb_e_4_G_1_Q;
  wire n_IC12444__spr0datb_e_5_G_1_Q;
  wire n_IC12444__spr0datb_e_6_G_1_Q;
  wire n_IC12445_G_1_Q;
  wire n_IC12445__spr0datb_o_1_G_1_Q;
  wire n_IC12445__spr0datb_o_2_G_1_Q;
  wire n_IC12445__spr0datb_o_3_G_1_Q;
  wire n_IC12445__spr0datb_o_4_G_1_Q;
  wire n_IC12445__spr0datb_o_5_G_1_Q;
  wire n_IC12445__spr0datb_o_6_G_1_Q;
  wire n_IC12445__spr0datb_o_7_G_1_Q;
  wire n_IC12446_G_1_D;
  wire n_IC12446_G_1_Q;
  wire n_IC12446__spr0datb_o_1_G_1_D;
  wire n_IC12446__spr0datb_o_1_G_1_Q;
  wire n_IC12446__spr0datb_o_2_G_1_D;
  wire n_IC12446__spr0datb_o_2_G_1_Q;
  wire n_IC12446__spr0datb_o_3_G_1_D;
  wire n_IC12446__spr0datb_o_3_G_1_Q;
  wire n_IC12446__spr0datb_o_4_G_1_D;
  wire n_IC12446__spr0datb_o_4_G_1_Q;
  wire n_IC12446__spr0datb_o_5_G_1_D;
  wire n_IC12446__spr0datb_o_5_G_1_Q;
  wire n_IC12446__spr0datb_o_6_G_1_D;
  wire n_IC12446__spr0datb_o_6_G_1_Q;
  wire n_IC12446__spr0datb_o_7_G_1_D;
  wire n_IC12446__spr0datb_o_7_G_1_Q;
  wire n_IC12447_G_1_Q;
  wire n_IC12447__spr0datb_o_1_G_1_Q;
  wire n_IC12447__spr0datb_o_2_G_1_Q;
  wire n_IC12447__spr0datb_o_3_G_1_Q;
  wire n_IC12447__spr0datb_o_4_G_1_Q;
  wire n_IC12447__spr0datb_o_5_G_1_Q;
  wire n_IC12447__spr0datb_o_6_G_1_Q;
  wire n_IC12448_G_1_Q;
  wire n_IC12448__spr0datb_o_1_G_1_Q;
  wire n_IC12448__spr0datb_o_2_G_1_Q;
  wire n_IC12448__spr0datb_o_3_G_1_Q;
  wire n_IC12448__spr0datb_o_4_G_1_Q;
  wire n_IC12448__spr0datb_o_5_G_1_Q;
  wire n_IC12448__spr0datb_o_6_G_1_Q;
  wire n_IC12448__spr0datb_o_7_G_1_Q;
  wire n_IC12450_G_1_Q;
  wire n_IC12450__spr0datb_e_1_G_1_Q;
  wire n_IC12450__spr0datb_e_2_G_1_Q;
  wire n_IC12450__spr0datb_e_3_G_1_Q;
  wire n_IC12450__spr0datb_e_4_G_1_Q;
  wire n_IC12450__spr0datb_e_5_G_1_Q;
  wire n_IC12450__spr0datb_e_6_G_1_Q;
  wire n_IC12450__spr0datb_e_7_G_1_Q;
  wire n_IC12452_G_1_Q;
  wire n_IC12452__spr0data_o_1_G_1_Q;
  wire n_IC12452__spr0data_o_2_G_1_Q;
  wire n_IC12452__spr0data_o_3_G_1_Q;
  wire n_IC12452__spr0data_o_4_G_1_Q;
  wire n_IC12452__spr0data_o_5_G_1_Q;
  wire n_IC12452__spr0data_o_6_G_1_Q;
  wire n_IC12452__spr0data_o_7_G_1_Q;
  wire n_IC12454_G_1_Q;
  wire n_IC12454__spr0data_e_1_G_1_Q;
  wire n_IC12454__spr0data_e_2_G_1_Q;
  wire n_IC12454__spr0data_e_3_G_1_Q;
  wire n_IC12454__spr0data_e_4_G_1_Q;
  wire n_IC12454__spr0data_e_5_G_1_Q;
  wire n_IC12454__spr0data_e_6_G_1_Q;
  wire n_IC12454__spr0data_e_7_G_1_Q;
  // alias D0in: D0in Din0
  // alias D10in: D10in Din10
  // alias D11in: D11in Din11
  // alias D12in: D12in Din12
  // alias D13in: D13in Din13
  // alias D14in: D14in Din14
  // alias D15in: D15in Din15
  // alias D1in: D1in Din1
  // alias D2in: D2in Din2
  // alias D3in: D3in Din3
  // alias D4in: D4in Din4
  // alias D5in: D5in Din5
  // alias D6in: D6in Din6
  // alias D7in: D7in Din7
  // alias D8in: D8in Din8
  // alias D9in: D9in Din9
  latch_d IC12436_G_1(.d(D0in), .c(cSPR0DATA), .q(n_IC12436_G_1_Q)); // IC12436.G$1 @(-243.84,320.04)
  latch_d IC12437_G_1(.d(n_IC12437_G_1_D), .c(C7M1), .q(n_IC12437_G_1_Q)); // IC12437.G$1 @(-210.82,281.94)
  latch_d IC12438_G_1(.d(n_IC12437_G_1_Q), .c(C7M2), .q(n_IC12438_G_1_Q)); // IC12438.G$1 @(-210.82,264.16)
  latch_d IC12439_G_1(.d(D1in), .c(cSPR0DATA), .q(n_IC12439_G_1_Q)); // IC12439.G$1 @(-147.32,320.04)
  latch_d IC12440_G_1(.d(n_IC12440_G_1_D), .c(C7M1), .q(n_IC12440_G_1_Q)); // IC12440.G$1 @(-114.3,281.94)
  latch_d IC12441_G_1(.d(n_IC12440_G_1_Q), .c(C7M2), .q(n_IC12441_G_1_Q)); // IC12441.G$1 @(-114.3,264.16)
  latch_d IC12442_G_1(.d(D0in), .c(cSPR0DATB), .q(n_IC12442_G_1_Q)); // IC12442.G$1 @(-53.34,320.04)
  latch_d IC12443_G_1(.d(n_IC12443_G_1_D), .c(C7M1), .q(n_IC12443_G_1_Q)); // IC12443.G$1 @(-20.32,281.94)
  latch_d IC12444_G_1(.d(n_IC12443_G_1_Q), .c(C7M2), .q(n_IC12444_G_1_Q)); // IC12444.G$1 @(-20.32,264.16)
  latch_d IC12445_G_1(.d(D1in), .c(cSPR0DATB), .q(n_IC12445_G_1_Q)); // IC12445.G$1 @(43.18,320.04)
  latch_d IC12446_G_1(.d(n_IC12446_G_1_D), .c(C7M1), .q(n_IC12446_G_1_Q)); // IC12446.G$1 @(76.2,281.94)
  latch_d IC12447_G_1(.d(n_IC12446_G_1_Q), .c(C7M2), .q(n_IC12447_G_1_Q)); // IC12447.G$1 @(76.2,264.16)
  tranif0 IC12448_nc(n_IC12448_G_1_Q, n_IC12444_G_1_Q, S_HRES); // IC12448.G$1 @(76.2,327.66) SPDT
  tranif1 IC12448_no(n_IC12448_G_1_Q, gnd, S_HRES);
  tranif0 IC12449_nc(n_IC12446_G_1_D, n_IC12448_G_1_Q, is_SPR0); // IC12449.G$1 @(73.66,304.8) SPDT
  tranif1 IC12449_no(n_IC12446_G_1_D, n_IC12445_G_1_Q, is_SPR0);
  tranif0 IC12450_nc(n_IC12450_G_1_Q, gnd, S_HRES); // IC12450.G$1 @(-20.32,327.66) SPDT
  tranif1 IC12450_no(n_IC12450_G_1_Q, gnd, S_HRES);
  tranif0 IC12451_nc(n_IC12443_G_1_D, n_IC12450_G_1_Q, is_SPR0); // IC12451.G$1 @(-22.86,304.8) SPDT
  tranif1 IC12451_no(n_IC12443_G_1_D, n_IC12442_G_1_Q, is_SPR0);
  tranif0 IC12452_nc(n_IC12452_G_1_Q, n_IC12438_G_1_Q, S_HRES); // IC12452.G$1 @(-114.3,327.66) SPDT
  tranif1 IC12452_no(n_IC12452_G_1_Q, gnd, S_HRES);
  tranif0 IC12453_nc(n_IC12440_G_1_D, n_IC12452_G_1_Q, is_SPR0); // IC12453.G$1 @(-116.84,304.8) SPDT
  tranif1 IC12453_no(n_IC12440_G_1_D, n_IC12439_G_1_Q, is_SPR0);
  tranif0 IC12454_nc(n_IC12454_G_1_Q, gnd, S_HRES); // IC12454.G$1 @(-210.82,327.66) SPDT
  tranif1 IC12454_no(n_IC12454_G_1_Q, gnd, S_HRES);
  tranif0 IC12455_nc(n_IC12437_G_1_D, n_IC12454_G_1_Q, is_SPR0); // IC12455.G$1 @(-213.36,304.8) SPDT
  tranif1 IC12455_no(n_IC12437_G_1_D, n_IC12436_G_1_Q, is_SPR0);
  latch_d IC12436__spr0data_e_1_G_1(.d(D2in), .c(cSPR0DATA), .q(n_IC12436__spr0data_e_1_G_1_Q)); // IC12436__spr0data_e_1.G$1 @(-243.84,320.04)
  latch_d IC12436__spr0data_e_2_G_1(.d(D4in), .c(cSPR0DATA), .q(n_IC12436__spr0data_e_2_G_1_Q)); // IC12436__spr0data_e_2.G$1 @(-243.84,320.04)
  latch_d IC12436__spr0data_e_3_G_1(.d(D6in), .c(cSPR0DATA), .q(n_IC12436__spr0data_e_3_G_1_Q)); // IC12436__spr0data_e_3.G$1 @(-243.84,320.04)
  latch_d IC12436__spr0data_e_4_G_1(.d(D8in), .c(cSPR0DATA), .q(n_IC12436__spr0data_e_4_G_1_Q)); // IC12436__spr0data_e_4.G$1 @(-243.84,320.04)
  latch_d IC12436__spr0data_e_5_G_1(.d(D10in), .c(cSPR0DATA), .q(n_IC12436__spr0data_e_5_G_1_Q)); // IC12436__spr0data_e_5.G$1 @(-243.84,320.04)
  latch_d IC12436__spr0data_e_6_G_1(.d(D12in), .c(cSPR0DATA), .q(n_IC12436__spr0data_e_6_G_1_Q)); // IC12436__spr0data_e_6.G$1 @(-243.84,320.04)
  latch_d IC12436__spr0data_e_7_G_1(.d(D14in), .c(cSPR0DATA), .q(n_IC12436__spr0data_e_7_G_1_Q)); // IC12436__spr0data_e_7.G$1 @(-243.84,320.04)
  latch_d IC12437__spr0data_e_1_G_1(.d(n_IC12437__spr0data_e_1_G_1_D), .c(C7M1), .q(n_IC12437__spr0data_e_1_G_1_Q)); // IC12437__spr0data_e_1.G$1 @(-210.82,281.94)
  latch_d IC12437__spr0data_e_2_G_1(.d(n_IC12437__spr0data_e_2_G_1_D), .c(C7M1), .q(n_IC12437__spr0data_e_2_G_1_Q)); // IC12437__spr0data_e_2.G$1 @(-210.82,281.94)
  latch_d IC12437__spr0data_e_3_G_1(.d(n_IC12437__spr0data_e_3_G_1_D), .c(C7M1), .q(n_IC12437__spr0data_e_3_G_1_Q)); // IC12437__spr0data_e_3.G$1 @(-210.82,281.94)
  latch_d IC12437__spr0data_e_4_G_1(.d(n_IC12437__spr0data_e_4_G_1_D), .c(C7M1), .q(n_IC12437__spr0data_e_4_G_1_Q)); // IC12437__spr0data_e_4.G$1 @(-210.82,281.94)
  latch_d IC12437__spr0data_e_5_G_1(.d(n_IC12437__spr0data_e_5_G_1_D), .c(C7M1), .q(n_IC12437__spr0data_e_5_G_1_Q)); // IC12437__spr0data_e_5.G$1 @(-210.82,281.94)
  latch_d IC12437__spr0data_e_6_G_1(.d(n_IC12437__spr0data_e_6_G_1_D), .c(C7M1), .q(n_IC12437__spr0data_e_6_G_1_Q)); // IC12437__spr0data_e_6.G$1 @(-210.82,281.94)
  latch_d IC12437__spr0data_e_7_G_1(.d(n_IC12437__spr0data_e_7_G_1_D), .c(C7M1), .q(n_IC12437__spr0data_e_7_G_1_Q)); // IC12437__spr0data_e_7.G$1 @(-210.82,281.94)
  latch_d IC12438__spr0data_e_1_G_1(.d(n_IC12437__spr0data_e_1_G_1_Q), .c(C7M2), .q(n_IC12438__spr0data_e_1_G_1_Q)); // IC12438__spr0data_e_1.G$1 @(-210.82,264.16)
  latch_d IC12438__spr0data_e_2_G_1(.d(n_IC12437__spr0data_e_2_G_1_Q), .c(C7M2), .q(n_IC12438__spr0data_e_2_G_1_Q)); // IC12438__spr0data_e_2.G$1 @(-210.82,264.16)
  latch_d IC12438__spr0data_e_3_G_1(.d(n_IC12437__spr0data_e_3_G_1_Q), .c(C7M2), .q(n_IC12438__spr0data_e_3_G_1_Q)); // IC12438__spr0data_e_3.G$1 @(-210.82,264.16)
  latch_d IC12438__spr0data_e_4_G_1(.d(n_IC12437__spr0data_e_4_G_1_Q), .c(C7M2), .q(n_IC12438__spr0data_e_4_G_1_Q)); // IC12438__spr0data_e_4.G$1 @(-210.82,264.16)
  latch_d IC12438__spr0data_e_5_G_1(.d(n_IC12437__spr0data_e_5_G_1_Q), .c(C7M2), .q(n_IC12438__spr0data_e_5_G_1_Q)); // IC12438__spr0data_e_5.G$1 @(-210.82,264.16)
  latch_d IC12438__spr0data_e_6_G_1(.d(n_IC12437__spr0data_e_6_G_1_Q), .c(C7M2), .q(n_IC12438__spr0data_e_6_G_1_Q)); // IC12438__spr0data_e_6.G$1 @(-210.82,264.16)
  latch_d IC12438__spr0data_e_7_G_1(.d(n_IC12437__spr0data_e_7_G_1_Q), .c(C7M2), .q(S0_A14)); // IC12438__spr0data_e_7.G$1 @(-210.82,264.16)
  latch_d IC12439__spr0data_o_1_G_1(.d(D3in), .c(cSPR0DATA), .q(n_IC12439__spr0data_o_1_G_1_Q)); // IC12439__spr0data_o_1.G$1 @(-147.32,320.04)
  latch_d IC12439__spr0data_o_2_G_1(.d(D5in), .c(cSPR0DATA), .q(n_IC12439__spr0data_o_2_G_1_Q)); // IC12439__spr0data_o_2.G$1 @(-147.32,320.04)
  latch_d IC12439__spr0data_o_3_G_1(.d(D7in), .c(cSPR0DATA), .q(n_IC12439__spr0data_o_3_G_1_Q)); // IC12439__spr0data_o_3.G$1 @(-147.32,320.04)
  latch_d IC12439__spr0data_o_4_G_1(.d(D9in), .c(cSPR0DATA), .q(n_IC12439__spr0data_o_4_G_1_Q)); // IC12439__spr0data_o_4.G$1 @(-147.32,320.04)
  latch_d IC12439__spr0data_o_5_G_1(.d(D11in), .c(cSPR0DATA), .q(n_IC12439__spr0data_o_5_G_1_Q)); // IC12439__spr0data_o_5.G$1 @(-147.32,320.04)
  latch_d IC12439__spr0data_o_6_G_1(.d(D13in), .c(cSPR0DATA), .q(n_IC12439__spr0data_o_6_G_1_Q)); // IC12439__spr0data_o_6.G$1 @(-147.32,320.04)
  latch_d IC12439__spr0data_o_7_G_1(.d(D15in), .c(cSPR0DATA), .q(n_IC12439__spr0data_o_7_G_1_Q)); // IC12439__spr0data_o_7.G$1 @(-147.32,320.04)
  latch_d IC12440__spr0data_o_1_G_1(.d(n_IC12440__spr0data_o_1_G_1_D), .c(C7M1), .q(n_IC12440__spr0data_o_1_G_1_Q)); // IC12440__spr0data_o_1.G$1 @(-114.3,281.94)
  latch_d IC12440__spr0data_o_2_G_1(.d(n_IC12440__spr0data_o_2_G_1_D), .c(C7M1), .q(n_IC12440__spr0data_o_2_G_1_Q)); // IC12440__spr0data_o_2.G$1 @(-114.3,281.94)
  latch_d IC12440__spr0data_o_3_G_1(.d(n_IC12440__spr0data_o_3_G_1_D), .c(C7M1), .q(n_IC12440__spr0data_o_3_G_1_Q)); // IC12440__spr0data_o_3.G$1 @(-114.3,281.94)
  latch_d IC12440__spr0data_o_4_G_1(.d(n_IC12440__spr0data_o_4_G_1_D), .c(C7M1), .q(n_IC12440__spr0data_o_4_G_1_Q)); // IC12440__spr0data_o_4.G$1 @(-114.3,281.94)
  latch_d IC12440__spr0data_o_5_G_1(.d(n_IC12440__spr0data_o_5_G_1_D), .c(C7M1), .q(n_IC12440__spr0data_o_5_G_1_Q)); // IC12440__spr0data_o_5.G$1 @(-114.3,281.94)
  latch_d IC12440__spr0data_o_6_G_1(.d(n_IC12440__spr0data_o_6_G_1_D), .c(C7M1), .q(n_IC12440__spr0data_o_6_G_1_Q)); // IC12440__spr0data_o_6.G$1 @(-114.3,281.94)
  latch_d IC12440__spr0data_o_7_G_1(.d(n_IC12440__spr0data_o_7_G_1_D), .c(C7M1), .q(n_IC12440__spr0data_o_7_G_1_Q)); // IC12440__spr0data_o_7.G$1 @(-114.3,281.94)
  latch_d IC12441__spr0data_o_1_G_1(.d(n_IC12440__spr0data_o_1_G_1_Q), .c(C7M2), .q(n_IC12441__spr0data_o_1_G_1_Q)); // IC12441__spr0data_o_1.G$1 @(-114.3,264.16)
  latch_d IC12441__spr0data_o_2_G_1(.d(n_IC12440__spr0data_o_2_G_1_Q), .c(C7M2), .q(n_IC12441__spr0data_o_2_G_1_Q)); // IC12441__spr0data_o_2.G$1 @(-114.3,264.16)
  latch_d IC12441__spr0data_o_3_G_1(.d(n_IC12440__spr0data_o_3_G_1_Q), .c(C7M2), .q(n_IC12441__spr0data_o_3_G_1_Q)); // IC12441__spr0data_o_3.G$1 @(-114.3,264.16)
  latch_d IC12441__spr0data_o_4_G_1(.d(n_IC12440__spr0data_o_4_G_1_Q), .c(C7M2), .q(n_IC12441__spr0data_o_4_G_1_Q)); // IC12441__spr0data_o_4.G$1 @(-114.3,264.16)
  latch_d IC12441__spr0data_o_5_G_1(.d(n_IC12440__spr0data_o_5_G_1_Q), .c(C7M2), .q(n_IC12441__spr0data_o_5_G_1_Q)); // IC12441__spr0data_o_5.G$1 @(-114.3,264.16)
  latch_d IC12441__spr0data_o_6_G_1(.d(n_IC12440__spr0data_o_6_G_1_Q), .c(C7M2), .q(n_IC12441__spr0data_o_6_G_1_Q)); // IC12441__spr0data_o_6.G$1 @(-114.3,264.16)
  latch_d IC12441__spr0data_o_7_G_1(.d(n_IC12440__spr0data_o_7_G_1_Q), .c(C7M2), .q(S0_A15)); // IC12441__spr0data_o_7.G$1 @(-114.3,264.16)
  latch_d IC12442__spr0datb_e_1_G_1(.d(D2in), .c(cSPR0DATB), .q(n_IC12442__spr0datb_e_1_G_1_Q)); // IC12442__spr0datb_e_1.G$1 @(-53.34,320.04)
  latch_d IC12442__spr0datb_e_2_G_1(.d(D4in), .c(cSPR0DATB), .q(n_IC12442__spr0datb_e_2_G_1_Q)); // IC12442__spr0datb_e_2.G$1 @(-53.34,320.04)
  latch_d IC12442__spr0datb_e_3_G_1(.d(D6in), .c(cSPR0DATB), .q(n_IC12442__spr0datb_e_3_G_1_Q)); // IC12442__spr0datb_e_3.G$1 @(-53.34,320.04)
  latch_d IC12442__spr0datb_e_4_G_1(.d(D8in), .c(cSPR0DATB), .q(n_IC12442__spr0datb_e_4_G_1_Q)); // IC12442__spr0datb_e_4.G$1 @(-53.34,320.04)
  latch_d IC12442__spr0datb_e_5_G_1(.d(D10in), .c(cSPR0DATB), .q(n_IC12442__spr0datb_e_5_G_1_Q)); // IC12442__spr0datb_e_5.G$1 @(-53.34,320.04)
  latch_d IC12442__spr0datb_e_6_G_1(.d(D12in), .c(cSPR0DATB), .q(n_IC12442__spr0datb_e_6_G_1_Q)); // IC12442__spr0datb_e_6.G$1 @(-53.34,320.04)
  latch_d IC12442__spr0datb_e_7_G_1(.d(D14in), .c(cSPR0DATB), .q(n_IC12442__spr0datb_e_7_G_1_Q)); // IC12442__spr0datb_e_7.G$1 @(-53.34,320.04)
  latch_d IC12443__spr0datb_e_1_G_1(.d(n_IC12443__spr0datb_e_1_G_1_D), .c(C7M1), .q(n_IC12443__spr0datb_e_1_G_1_Q)); // IC12443__spr0datb_e_1.G$1 @(-20.32,281.94)
  latch_d IC12443__spr0datb_e_2_G_1(.d(n_IC12443__spr0datb_e_2_G_1_D), .c(C7M1), .q(n_IC12443__spr0datb_e_2_G_1_Q)); // IC12443__spr0datb_e_2.G$1 @(-20.32,281.94)
  latch_d IC12443__spr0datb_e_3_G_1(.d(n_IC12443__spr0datb_e_3_G_1_D), .c(C7M1), .q(n_IC12443__spr0datb_e_3_G_1_Q)); // IC12443__spr0datb_e_3.G$1 @(-20.32,281.94)
  latch_d IC12443__spr0datb_e_4_G_1(.d(n_IC12443__spr0datb_e_4_G_1_D), .c(C7M1), .q(n_IC12443__spr0datb_e_4_G_1_Q)); // IC12443__spr0datb_e_4.G$1 @(-20.32,281.94)
  latch_d IC12443__spr0datb_e_5_G_1(.d(n_IC12443__spr0datb_e_5_G_1_D), .c(C7M1), .q(n_IC12443__spr0datb_e_5_G_1_Q)); // IC12443__spr0datb_e_5.G$1 @(-20.32,281.94)
  latch_d IC12443__spr0datb_e_6_G_1(.d(n_IC12443__spr0datb_e_6_G_1_D), .c(C7M1), .q(n_IC12443__spr0datb_e_6_G_1_Q)); // IC12443__spr0datb_e_6.G$1 @(-20.32,281.94)
  latch_d IC12443__spr0datb_e_7_G_1(.d(n_IC12443__spr0datb_e_7_G_1_D), .c(C7M1), .q(n_IC12443__spr0datb_e_7_G_1_Q)); // IC12443__spr0datb_e_7.G$1 @(-20.32,281.94)
  latch_d IC12444__spr0datb_e_1_G_1(.d(n_IC12443__spr0datb_e_1_G_1_Q), .c(C7M2), .q(n_IC12444__spr0datb_e_1_G_1_Q)); // IC12444__spr0datb_e_1.G$1 @(-20.32,264.16)
  latch_d IC12444__spr0datb_e_2_G_1(.d(n_IC12443__spr0datb_e_2_G_1_Q), .c(C7M2), .q(n_IC12444__spr0datb_e_2_G_1_Q)); // IC12444__spr0datb_e_2.G$1 @(-20.32,264.16)
  latch_d IC12444__spr0datb_e_3_G_1(.d(n_IC12443__spr0datb_e_3_G_1_Q), .c(C7M2), .q(n_IC12444__spr0datb_e_3_G_1_Q)); // IC12444__spr0datb_e_3.G$1 @(-20.32,264.16)
  latch_d IC12444__spr0datb_e_4_G_1(.d(n_IC12443__spr0datb_e_4_G_1_Q), .c(C7M2), .q(n_IC12444__spr0datb_e_4_G_1_Q)); // IC12444__spr0datb_e_4.G$1 @(-20.32,264.16)
  latch_d IC12444__spr0datb_e_5_G_1(.d(n_IC12443__spr0datb_e_5_G_1_Q), .c(C7M2), .q(n_IC12444__spr0datb_e_5_G_1_Q)); // IC12444__spr0datb_e_5.G$1 @(-20.32,264.16)
  latch_d IC12444__spr0datb_e_6_G_1(.d(n_IC12443__spr0datb_e_6_G_1_Q), .c(C7M2), .q(n_IC12444__spr0datb_e_6_G_1_Q)); // IC12444__spr0datb_e_6.G$1 @(-20.32,264.16)
  latch_d IC12444__spr0datb_e_7_G_1(.d(n_IC12443__spr0datb_e_7_G_1_Q), .c(C7M2), .q(S0_B14)); // IC12444__spr0datb_e_7.G$1 @(-20.32,264.16)
  latch_d IC12445__spr0datb_o_1_G_1(.d(D3in), .c(cSPR0DATB), .q(n_IC12445__spr0datb_o_1_G_1_Q)); // IC12445__spr0datb_o_1.G$1 @(43.18,320.04)
  latch_d IC12445__spr0datb_o_2_G_1(.d(D5in), .c(cSPR0DATB), .q(n_IC12445__spr0datb_o_2_G_1_Q)); // IC12445__spr0datb_o_2.G$1 @(43.18,320.04)
  latch_d IC12445__spr0datb_o_3_G_1(.d(D7in), .c(cSPR0DATB), .q(n_IC12445__spr0datb_o_3_G_1_Q)); // IC12445__spr0datb_o_3.G$1 @(43.18,320.04)
  latch_d IC12445__spr0datb_o_4_G_1(.d(D9in), .c(cSPR0DATB), .q(n_IC12445__spr0datb_o_4_G_1_Q)); // IC12445__spr0datb_o_4.G$1 @(43.18,320.04)
  latch_d IC12445__spr0datb_o_5_G_1(.d(D11in), .c(cSPR0DATB), .q(n_IC12445__spr0datb_o_5_G_1_Q)); // IC12445__spr0datb_o_5.G$1 @(43.18,320.04)
  latch_d IC12445__spr0datb_o_6_G_1(.d(D13in), .c(cSPR0DATB), .q(n_IC12445__spr0datb_o_6_G_1_Q)); // IC12445__spr0datb_o_6.G$1 @(43.18,320.04)
  latch_d IC12445__spr0datb_o_7_G_1(.d(D15in), .c(cSPR0DATB), .q(n_IC12445__spr0datb_o_7_G_1_Q)); // IC12445__spr0datb_o_7.G$1 @(43.18,320.04)
  latch_d IC12446__spr0datb_o_1_G_1(.d(n_IC12446__spr0datb_o_1_G_1_D), .c(C7M1), .q(n_IC12446__spr0datb_o_1_G_1_Q)); // IC12446__spr0datb_o_1.G$1 @(76.2,281.94)
  latch_d IC12446__spr0datb_o_2_G_1(.d(n_IC12446__spr0datb_o_2_G_1_D), .c(C7M1), .q(n_IC12446__spr0datb_o_2_G_1_Q)); // IC12446__spr0datb_o_2.G$1 @(76.2,281.94)
  latch_d IC12446__spr0datb_o_3_G_1(.d(n_IC12446__spr0datb_o_3_G_1_D), .c(C7M1), .q(n_IC12446__spr0datb_o_3_G_1_Q)); // IC12446__spr0datb_o_3.G$1 @(76.2,281.94)
  latch_d IC12446__spr0datb_o_4_G_1(.d(n_IC12446__spr0datb_o_4_G_1_D), .c(C7M1), .q(n_IC12446__spr0datb_o_4_G_1_Q)); // IC12446__spr0datb_o_4.G$1 @(76.2,281.94)
  latch_d IC12446__spr0datb_o_5_G_1(.d(n_IC12446__spr0datb_o_5_G_1_D), .c(C7M1), .q(n_IC12446__spr0datb_o_5_G_1_Q)); // IC12446__spr0datb_o_5.G$1 @(76.2,281.94)
  latch_d IC12446__spr0datb_o_6_G_1(.d(n_IC12446__spr0datb_o_6_G_1_D), .c(C7M1), .q(n_IC12446__spr0datb_o_6_G_1_Q)); // IC12446__spr0datb_o_6.G$1 @(76.2,281.94)
  latch_d IC12446__spr0datb_o_7_G_1(.d(n_IC12446__spr0datb_o_7_G_1_D), .c(C7M1), .q(n_IC12446__spr0datb_o_7_G_1_Q)); // IC12446__spr0datb_o_7.G$1 @(76.2,281.94)
  latch_d IC12447__spr0datb_o_1_G_1(.d(n_IC12446__spr0datb_o_1_G_1_Q), .c(C7M2), .q(n_IC12447__spr0datb_o_1_G_1_Q)); // IC12447__spr0datb_o_1.G$1 @(76.2,264.16)
  latch_d IC12447__spr0datb_o_2_G_1(.d(n_IC12446__spr0datb_o_2_G_1_Q), .c(C7M2), .q(n_IC12447__spr0datb_o_2_G_1_Q)); // IC12447__spr0datb_o_2.G$1 @(76.2,264.16)
  latch_d IC12447__spr0datb_o_3_G_1(.d(n_IC12446__spr0datb_o_3_G_1_Q), .c(C7M2), .q(n_IC12447__spr0datb_o_3_G_1_Q)); // IC12447__spr0datb_o_3.G$1 @(76.2,264.16)
  latch_d IC12447__spr0datb_o_4_G_1(.d(n_IC12446__spr0datb_o_4_G_1_Q), .c(C7M2), .q(n_IC12447__spr0datb_o_4_G_1_Q)); // IC12447__spr0datb_o_4.G$1 @(76.2,264.16)
  latch_d IC12447__spr0datb_o_5_G_1(.d(n_IC12446__spr0datb_o_5_G_1_Q), .c(C7M2), .q(n_IC12447__spr0datb_o_5_G_1_Q)); // IC12447__spr0datb_o_5.G$1 @(76.2,264.16)
  latch_d IC12447__spr0datb_o_6_G_1(.d(n_IC12446__spr0datb_o_6_G_1_Q), .c(C7M2), .q(n_IC12447__spr0datb_o_6_G_1_Q)); // IC12447__spr0datb_o_6.G$1 @(76.2,264.16)
  latch_d IC12447__spr0datb_o_7_G_1(.d(n_IC12446__spr0datb_o_7_G_1_Q), .c(C7M2), .q(S0_B15)); // IC12447__spr0datb_o_7.G$1 @(76.2,264.16)
  tranif0 IC12448__spr0datb_o_1_nc(n_IC12448__spr0datb_o_1_G_1_Q, n_IC12444__spr0datb_e_1_G_1_Q, S_HRES); // IC12448__spr0datb_o_1.G$1 @(76.2,327.66) SPDT
  tranif1 IC12448__spr0datb_o_1_no(n_IC12448__spr0datb_o_1_G_1_Q, n_IC12447_G_1_Q, S_HRES);
  tranif0 IC12448__spr0datb_o_2_nc(n_IC12448__spr0datb_o_2_G_1_Q, n_IC12444__spr0datb_e_2_G_1_Q, S_HRES); // IC12448__spr0datb_o_2.G$1 @(76.2,327.66) SPDT
  tranif1 IC12448__spr0datb_o_2_no(n_IC12448__spr0datb_o_2_G_1_Q, n_IC12447__spr0datb_o_1_G_1_Q, S_HRES);
  tranif0 IC12448__spr0datb_o_3_nc(n_IC12448__spr0datb_o_3_G_1_Q, n_IC12444__spr0datb_e_3_G_1_Q, S_HRES); // IC12448__spr0datb_o_3.G$1 @(76.2,327.66) SPDT
  tranif1 IC12448__spr0datb_o_3_no(n_IC12448__spr0datb_o_3_G_1_Q, n_IC12447__spr0datb_o_2_G_1_Q, S_HRES);
  tranif0 IC12448__spr0datb_o_4_nc(n_IC12448__spr0datb_o_4_G_1_Q, n_IC12444__spr0datb_e_4_G_1_Q, S_HRES); // IC12448__spr0datb_o_4.G$1 @(76.2,327.66) SPDT
  tranif1 IC12448__spr0datb_o_4_no(n_IC12448__spr0datb_o_4_G_1_Q, n_IC12447__spr0datb_o_3_G_1_Q, S_HRES);
  tranif0 IC12448__spr0datb_o_5_nc(n_IC12448__spr0datb_o_5_G_1_Q, n_IC12444__spr0datb_e_5_G_1_Q, S_HRES); // IC12448__spr0datb_o_5.G$1 @(76.2,327.66) SPDT
  tranif1 IC12448__spr0datb_o_5_no(n_IC12448__spr0datb_o_5_G_1_Q, n_IC12447__spr0datb_o_4_G_1_Q, S_HRES);
  tranif0 IC12448__spr0datb_o_6_nc(n_IC12448__spr0datb_o_6_G_1_Q, n_IC12444__spr0datb_e_6_G_1_Q, S_HRES); // IC12448__spr0datb_o_6.G$1 @(76.2,327.66) SPDT
  tranif1 IC12448__spr0datb_o_6_no(n_IC12448__spr0datb_o_6_G_1_Q, n_IC12447__spr0datb_o_5_G_1_Q, S_HRES);
  tranif0 IC12448__spr0datb_o_7_nc(n_IC12448__spr0datb_o_7_G_1_Q, S0_B14, S_HRES); // IC12448__spr0datb_o_7.G$1 @(76.2,327.66) SPDT
  tranif1 IC12448__spr0datb_o_7_no(n_IC12448__spr0datb_o_7_G_1_Q, n_IC12447__spr0datb_o_6_G_1_Q, S_HRES);
  tranif0 IC12449__spr0datb_o_1_nc(n_IC12446__spr0datb_o_1_G_1_D, n_IC12448__spr0datb_o_1_G_1_Q, is_SPR0); // IC12449__spr0datb_o_1.G$1 @(73.66,304.8) SPDT
  tranif1 IC12449__spr0datb_o_1_no(n_IC12446__spr0datb_o_1_G_1_D, n_IC12445__spr0datb_o_1_G_1_Q, is_SPR0);
  tranif0 IC12449__spr0datb_o_2_nc(n_IC12446__spr0datb_o_2_G_1_D, n_IC12448__spr0datb_o_2_G_1_Q, is_SPR0); // IC12449__spr0datb_o_2.G$1 @(73.66,304.8) SPDT
  tranif1 IC12449__spr0datb_o_2_no(n_IC12446__spr0datb_o_2_G_1_D, n_IC12445__spr0datb_o_2_G_1_Q, is_SPR0);
  tranif0 IC12449__spr0datb_o_3_nc(n_IC12446__spr0datb_o_3_G_1_D, n_IC12448__spr0datb_o_3_G_1_Q, is_SPR0); // IC12449__spr0datb_o_3.G$1 @(73.66,304.8) SPDT
  tranif1 IC12449__spr0datb_o_3_no(n_IC12446__spr0datb_o_3_G_1_D, n_IC12445__spr0datb_o_3_G_1_Q, is_SPR0);
  tranif0 IC12449__spr0datb_o_4_nc(n_IC12446__spr0datb_o_4_G_1_D, n_IC12448__spr0datb_o_4_G_1_Q, is_SPR0); // IC12449__spr0datb_o_4.G$1 @(73.66,304.8) SPDT
  tranif1 IC12449__spr0datb_o_4_no(n_IC12446__spr0datb_o_4_G_1_D, n_IC12445__spr0datb_o_4_G_1_Q, is_SPR0);
  tranif0 IC12449__spr0datb_o_5_nc(n_IC12446__spr0datb_o_5_G_1_D, n_IC12448__spr0datb_o_5_G_1_Q, is_SPR0); // IC12449__spr0datb_o_5.G$1 @(73.66,304.8) SPDT
  tranif1 IC12449__spr0datb_o_5_no(n_IC12446__spr0datb_o_5_G_1_D, n_IC12445__spr0datb_o_5_G_1_Q, is_SPR0);
  tranif0 IC12449__spr0datb_o_6_nc(n_IC12446__spr0datb_o_6_G_1_D, n_IC12448__spr0datb_o_6_G_1_Q, is_SPR0); // IC12449__spr0datb_o_6.G$1 @(73.66,304.8) SPDT
  tranif1 IC12449__spr0datb_o_6_no(n_IC12446__spr0datb_o_6_G_1_D, n_IC12445__spr0datb_o_6_G_1_Q, is_SPR0);
  tranif0 IC12449__spr0datb_o_7_nc(n_IC12446__spr0datb_o_7_G_1_D, n_IC12448__spr0datb_o_7_G_1_Q, is_SPR0); // IC12449__spr0datb_o_7.G$1 @(73.66,304.8) SPDT
  tranif1 IC12449__spr0datb_o_7_no(n_IC12446__spr0datb_o_7_G_1_D, n_IC12445__spr0datb_o_7_G_1_Q, is_SPR0);
  tranif0 IC12450__spr0datb_e_1_nc(n_IC12450__spr0datb_e_1_G_1_Q, n_IC12447_G_1_Q, S_HRES); // IC12450__spr0datb_e_1.G$1 @(-20.32,327.66) SPDT
  tranif1 IC12450__spr0datb_e_1_no(n_IC12450__spr0datb_e_1_G_1_Q, n_IC12444_G_1_Q, S_HRES);
  tranif0 IC12450__spr0datb_e_2_nc(n_IC12450__spr0datb_e_2_G_1_Q, n_IC12447__spr0datb_o_1_G_1_Q, S_HRES); // IC12450__spr0datb_e_2.G$1 @(-20.32,327.66) SPDT
  tranif1 IC12450__spr0datb_e_2_no(n_IC12450__spr0datb_e_2_G_1_Q, n_IC12444__spr0datb_e_1_G_1_Q, S_HRES);
  tranif0 IC12450__spr0datb_e_3_nc(n_IC12450__spr0datb_e_3_G_1_Q, n_IC12447__spr0datb_o_2_G_1_Q, S_HRES); // IC12450__spr0datb_e_3.G$1 @(-20.32,327.66) SPDT
  tranif1 IC12450__spr0datb_e_3_no(n_IC12450__spr0datb_e_3_G_1_Q, n_IC12444__spr0datb_e_2_G_1_Q, S_HRES);
  tranif0 IC12450__spr0datb_e_4_nc(n_IC12450__spr0datb_e_4_G_1_Q, n_IC12447__spr0datb_o_3_G_1_Q, S_HRES); // IC12450__spr0datb_e_4.G$1 @(-20.32,327.66) SPDT
  tranif1 IC12450__spr0datb_e_4_no(n_IC12450__spr0datb_e_4_G_1_Q, n_IC12444__spr0datb_e_3_G_1_Q, S_HRES);
  tranif0 IC12450__spr0datb_e_5_nc(n_IC12450__spr0datb_e_5_G_1_Q, n_IC12447__spr0datb_o_4_G_1_Q, S_HRES); // IC12450__spr0datb_e_5.G$1 @(-20.32,327.66) SPDT
  tranif1 IC12450__spr0datb_e_5_no(n_IC12450__spr0datb_e_5_G_1_Q, n_IC12444__spr0datb_e_4_G_1_Q, S_HRES);
  tranif0 IC12450__spr0datb_e_6_nc(n_IC12450__spr0datb_e_6_G_1_Q, n_IC12447__spr0datb_o_5_G_1_Q, S_HRES); // IC12450__spr0datb_e_6.G$1 @(-20.32,327.66) SPDT
  tranif1 IC12450__spr0datb_e_6_no(n_IC12450__spr0datb_e_6_G_1_Q, n_IC12444__spr0datb_e_5_G_1_Q, S_HRES);
  tranif0 IC12450__spr0datb_e_7_nc(n_IC12450__spr0datb_e_7_G_1_Q, n_IC12447__spr0datb_o_6_G_1_Q, S_HRES); // IC12450__spr0datb_e_7.G$1 @(-20.32,327.66) SPDT
  tranif1 IC12450__spr0datb_e_7_no(n_IC12450__spr0datb_e_7_G_1_Q, n_IC12444__spr0datb_e_6_G_1_Q, S_HRES);
  tranif0 IC12451__spr0datb_e_1_nc(n_IC12443__spr0datb_e_1_G_1_D, n_IC12450__spr0datb_e_1_G_1_Q, is_SPR0); // IC12451__spr0datb_e_1.G$1 @(-22.86,304.8) SPDT
  tranif1 IC12451__spr0datb_e_1_no(n_IC12443__spr0datb_e_1_G_1_D, n_IC12442__spr0datb_e_1_G_1_Q, is_SPR0);
  tranif0 IC12451__spr0datb_e_2_nc(n_IC12443__spr0datb_e_2_G_1_D, n_IC12450__spr0datb_e_2_G_1_Q, is_SPR0); // IC12451__spr0datb_e_2.G$1 @(-22.86,304.8) SPDT
  tranif1 IC12451__spr0datb_e_2_no(n_IC12443__spr0datb_e_2_G_1_D, n_IC12442__spr0datb_e_2_G_1_Q, is_SPR0);
  tranif0 IC12451__spr0datb_e_3_nc(n_IC12443__spr0datb_e_3_G_1_D, n_IC12450__spr0datb_e_3_G_1_Q, is_SPR0); // IC12451__spr0datb_e_3.G$1 @(-22.86,304.8) SPDT
  tranif1 IC12451__spr0datb_e_3_no(n_IC12443__spr0datb_e_3_G_1_D, n_IC12442__spr0datb_e_3_G_1_Q, is_SPR0);
  tranif0 IC12451__spr0datb_e_4_nc(n_IC12443__spr0datb_e_4_G_1_D, n_IC12450__spr0datb_e_4_G_1_Q, is_SPR0); // IC12451__spr0datb_e_4.G$1 @(-22.86,304.8) SPDT
  tranif1 IC12451__spr0datb_e_4_no(n_IC12443__spr0datb_e_4_G_1_D, n_IC12442__spr0datb_e_4_G_1_Q, is_SPR0);
  tranif0 IC12451__spr0datb_e_5_nc(n_IC12443__spr0datb_e_5_G_1_D, n_IC12450__spr0datb_e_5_G_1_Q, is_SPR0); // IC12451__spr0datb_e_5.G$1 @(-22.86,304.8) SPDT
  tranif1 IC12451__spr0datb_e_5_no(n_IC12443__spr0datb_e_5_G_1_D, n_IC12442__spr0datb_e_5_G_1_Q, is_SPR0);
  tranif0 IC12451__spr0datb_e_6_nc(n_IC12443__spr0datb_e_6_G_1_D, n_IC12450__spr0datb_e_6_G_1_Q, is_SPR0); // IC12451__spr0datb_e_6.G$1 @(-22.86,304.8) SPDT
  tranif1 IC12451__spr0datb_e_6_no(n_IC12443__spr0datb_e_6_G_1_D, n_IC12442__spr0datb_e_6_G_1_Q, is_SPR0);
  tranif0 IC12451__spr0datb_e_7_nc(n_IC12443__spr0datb_e_7_G_1_D, n_IC12450__spr0datb_e_7_G_1_Q, is_SPR0); // IC12451__spr0datb_e_7.G$1 @(-22.86,304.8) SPDT
  tranif1 IC12451__spr0datb_e_7_no(n_IC12443__spr0datb_e_7_G_1_D, n_IC12442__spr0datb_e_7_G_1_Q, is_SPR0);
  tranif0 IC12452__spr0data_o_1_nc(n_IC12452__spr0data_o_1_G_1_Q, n_IC12438__spr0data_e_1_G_1_Q, S_HRES); // IC12452__spr0data_o_1.G$1 @(-114.3,327.66) SPDT
  tranif1 IC12452__spr0data_o_1_no(n_IC12452__spr0data_o_1_G_1_Q, n_IC12441_G_1_Q, S_HRES);
  tranif0 IC12452__spr0data_o_2_nc(n_IC12452__spr0data_o_2_G_1_Q, n_IC12438__spr0data_e_2_G_1_Q, S_HRES); // IC12452__spr0data_o_2.G$1 @(-114.3,327.66) SPDT
  tranif1 IC12452__spr0data_o_2_no(n_IC12452__spr0data_o_2_G_1_Q, n_IC12441__spr0data_o_1_G_1_Q, S_HRES);
  tranif0 IC12452__spr0data_o_3_nc(n_IC12452__spr0data_o_3_G_1_Q, n_IC12438__spr0data_e_3_G_1_Q, S_HRES); // IC12452__spr0data_o_3.G$1 @(-114.3,327.66) SPDT
  tranif1 IC12452__spr0data_o_3_no(n_IC12452__spr0data_o_3_G_1_Q, n_IC12441__spr0data_o_2_G_1_Q, S_HRES);
  tranif0 IC12452__spr0data_o_4_nc(n_IC12452__spr0data_o_4_G_1_Q, n_IC12438__spr0data_e_4_G_1_Q, S_HRES); // IC12452__spr0data_o_4.G$1 @(-114.3,327.66) SPDT
  tranif1 IC12452__spr0data_o_4_no(n_IC12452__spr0data_o_4_G_1_Q, n_IC12441__spr0data_o_3_G_1_Q, S_HRES);
  tranif0 IC12452__spr0data_o_5_nc(n_IC12452__spr0data_o_5_G_1_Q, n_IC12438__spr0data_e_5_G_1_Q, S_HRES); // IC12452__spr0data_o_5.G$1 @(-114.3,327.66) SPDT
  tranif1 IC12452__spr0data_o_5_no(n_IC12452__spr0data_o_5_G_1_Q, n_IC12441__spr0data_o_4_G_1_Q, S_HRES);
  tranif0 IC12452__spr0data_o_6_nc(n_IC12452__spr0data_o_6_G_1_Q, n_IC12438__spr0data_e_6_G_1_Q, S_HRES); // IC12452__spr0data_o_6.G$1 @(-114.3,327.66) SPDT
  tranif1 IC12452__spr0data_o_6_no(n_IC12452__spr0data_o_6_G_1_Q, n_IC12441__spr0data_o_5_G_1_Q, S_HRES);
  tranif0 IC12452__spr0data_o_7_nc(n_IC12452__spr0data_o_7_G_1_Q, S0_A14, S_HRES); // IC12452__spr0data_o_7.G$1 @(-114.3,327.66) SPDT
  tranif1 IC12452__spr0data_o_7_no(n_IC12452__spr0data_o_7_G_1_Q, n_IC12441__spr0data_o_6_G_1_Q, S_HRES);
  tranif0 IC12453__spr0data_o_1_nc(n_IC12440__spr0data_o_1_G_1_D, n_IC12452__spr0data_o_1_G_1_Q, is_SPR0); // IC12453__spr0data_o_1.G$1 @(-116.84,304.8) SPDT
  tranif1 IC12453__spr0data_o_1_no(n_IC12440__spr0data_o_1_G_1_D, n_IC12439__spr0data_o_1_G_1_Q, is_SPR0);
  tranif0 IC12453__spr0data_o_2_nc(n_IC12440__spr0data_o_2_G_1_D, n_IC12452__spr0data_o_2_G_1_Q, is_SPR0); // IC12453__spr0data_o_2.G$1 @(-116.84,304.8) SPDT
  tranif1 IC12453__spr0data_o_2_no(n_IC12440__spr0data_o_2_G_1_D, n_IC12439__spr0data_o_2_G_1_Q, is_SPR0);
  tranif0 IC12453__spr0data_o_3_nc(n_IC12440__spr0data_o_3_G_1_D, n_IC12452__spr0data_o_3_G_1_Q, is_SPR0); // IC12453__spr0data_o_3.G$1 @(-116.84,304.8) SPDT
  tranif1 IC12453__spr0data_o_3_no(n_IC12440__spr0data_o_3_G_1_D, n_IC12439__spr0data_o_3_G_1_Q, is_SPR0);
  tranif0 IC12453__spr0data_o_4_nc(n_IC12440__spr0data_o_4_G_1_D, n_IC12452__spr0data_o_4_G_1_Q, is_SPR0); // IC12453__spr0data_o_4.G$1 @(-116.84,304.8) SPDT
  tranif1 IC12453__spr0data_o_4_no(n_IC12440__spr0data_o_4_G_1_D, n_IC12439__spr0data_o_4_G_1_Q, is_SPR0);
  tranif0 IC12453__spr0data_o_5_nc(n_IC12440__spr0data_o_5_G_1_D, n_IC12452__spr0data_o_5_G_1_Q, is_SPR0); // IC12453__spr0data_o_5.G$1 @(-116.84,304.8) SPDT
  tranif1 IC12453__spr0data_o_5_no(n_IC12440__spr0data_o_5_G_1_D, n_IC12439__spr0data_o_5_G_1_Q, is_SPR0);
  tranif0 IC12453__spr0data_o_6_nc(n_IC12440__spr0data_o_6_G_1_D, n_IC12452__spr0data_o_6_G_1_Q, is_SPR0); // IC12453__spr0data_o_6.G$1 @(-116.84,304.8) SPDT
  tranif1 IC12453__spr0data_o_6_no(n_IC12440__spr0data_o_6_G_1_D, n_IC12439__spr0data_o_6_G_1_Q, is_SPR0);
  tranif0 IC12453__spr0data_o_7_nc(n_IC12440__spr0data_o_7_G_1_D, n_IC12452__spr0data_o_7_G_1_Q, is_SPR0); // IC12453__spr0data_o_7.G$1 @(-116.84,304.8) SPDT
  tranif1 IC12453__spr0data_o_7_no(n_IC12440__spr0data_o_7_G_1_D, n_IC12439__spr0data_o_7_G_1_Q, is_SPR0);
  tranif0 IC12454__spr0data_e_1_nc(n_IC12454__spr0data_e_1_G_1_Q, n_IC12441_G_1_Q, S_HRES); // IC12454__spr0data_e_1.G$1 @(-210.82,327.66) SPDT
  tranif1 IC12454__spr0data_e_1_no(n_IC12454__spr0data_e_1_G_1_Q, n_IC12438_G_1_Q, S_HRES);
  tranif0 IC12454__spr0data_e_2_nc(n_IC12454__spr0data_e_2_G_1_Q, n_IC12441__spr0data_o_1_G_1_Q, S_HRES); // IC12454__spr0data_e_2.G$1 @(-210.82,327.66) SPDT
  tranif1 IC12454__spr0data_e_2_no(n_IC12454__spr0data_e_2_G_1_Q, n_IC12438__spr0data_e_1_G_1_Q, S_HRES);
  tranif0 IC12454__spr0data_e_3_nc(n_IC12454__spr0data_e_3_G_1_Q, n_IC12441__spr0data_o_2_G_1_Q, S_HRES); // IC12454__spr0data_e_3.G$1 @(-210.82,327.66) SPDT
  tranif1 IC12454__spr0data_e_3_no(n_IC12454__spr0data_e_3_G_1_Q, n_IC12438__spr0data_e_2_G_1_Q, S_HRES);
  tranif0 IC12454__spr0data_e_4_nc(n_IC12454__spr0data_e_4_G_1_Q, n_IC12441__spr0data_o_3_G_1_Q, S_HRES); // IC12454__spr0data_e_4.G$1 @(-210.82,327.66) SPDT
  tranif1 IC12454__spr0data_e_4_no(n_IC12454__spr0data_e_4_G_1_Q, n_IC12438__spr0data_e_3_G_1_Q, S_HRES);
  tranif0 IC12454__spr0data_e_5_nc(n_IC12454__spr0data_e_5_G_1_Q, n_IC12441__spr0data_o_4_G_1_Q, S_HRES); // IC12454__spr0data_e_5.G$1 @(-210.82,327.66) SPDT
  tranif1 IC12454__spr0data_e_5_no(n_IC12454__spr0data_e_5_G_1_Q, n_IC12438__spr0data_e_4_G_1_Q, S_HRES);
  tranif0 IC12454__spr0data_e_6_nc(n_IC12454__spr0data_e_6_G_1_Q, n_IC12441__spr0data_o_5_G_1_Q, S_HRES); // IC12454__spr0data_e_6.G$1 @(-210.82,327.66) SPDT
  tranif1 IC12454__spr0data_e_6_no(n_IC12454__spr0data_e_6_G_1_Q, n_IC12438__spr0data_e_5_G_1_Q, S_HRES);
  tranif0 IC12454__spr0data_e_7_nc(n_IC12454__spr0data_e_7_G_1_Q, n_IC12441__spr0data_o_6_G_1_Q, S_HRES); // IC12454__spr0data_e_7.G$1 @(-210.82,327.66) SPDT
  tranif1 IC12454__spr0data_e_7_no(n_IC12454__spr0data_e_7_G_1_Q, n_IC12438__spr0data_e_6_G_1_Q, S_HRES);
  tranif0 IC12455__spr0data_e_1_nc(n_IC12437__spr0data_e_1_G_1_D, n_IC12454__spr0data_e_1_G_1_Q, is_SPR0); // IC12455__spr0data_e_1.G$1 @(-213.36,304.8) SPDT
  tranif1 IC12455__spr0data_e_1_no(n_IC12437__spr0data_e_1_G_1_D, n_IC12436__spr0data_e_1_G_1_Q, is_SPR0);
  tranif0 IC12455__spr0data_e_2_nc(n_IC12437__spr0data_e_2_G_1_D, n_IC12454__spr0data_e_2_G_1_Q, is_SPR0); // IC12455__spr0data_e_2.G$1 @(-213.36,304.8) SPDT
  tranif1 IC12455__spr0data_e_2_no(n_IC12437__spr0data_e_2_G_1_D, n_IC12436__spr0data_e_2_G_1_Q, is_SPR0);
  tranif0 IC12455__spr0data_e_3_nc(n_IC12437__spr0data_e_3_G_1_D, n_IC12454__spr0data_e_3_G_1_Q, is_SPR0); // IC12455__spr0data_e_3.G$1 @(-213.36,304.8) SPDT
  tranif1 IC12455__spr0data_e_3_no(n_IC12437__spr0data_e_3_G_1_D, n_IC12436__spr0data_e_3_G_1_Q, is_SPR0);
  tranif0 IC12455__spr0data_e_4_nc(n_IC12437__spr0data_e_4_G_1_D, n_IC12454__spr0data_e_4_G_1_Q, is_SPR0); // IC12455__spr0data_e_4.G$1 @(-213.36,304.8) SPDT
  tranif1 IC12455__spr0data_e_4_no(n_IC12437__spr0data_e_4_G_1_D, n_IC12436__spr0data_e_4_G_1_Q, is_SPR0);
  tranif0 IC12455__spr0data_e_5_nc(n_IC12437__spr0data_e_5_G_1_D, n_IC12454__spr0data_e_5_G_1_Q, is_SPR0); // IC12455__spr0data_e_5.G$1 @(-213.36,304.8) SPDT
  tranif1 IC12455__spr0data_e_5_no(n_IC12437__spr0data_e_5_G_1_D, n_IC12436__spr0data_e_5_G_1_Q, is_SPR0);
  tranif0 IC12455__spr0data_e_6_nc(n_IC12437__spr0data_e_6_G_1_D, n_IC12454__spr0data_e_6_G_1_Q, is_SPR0); // IC12455__spr0data_e_6.G$1 @(-213.36,304.8) SPDT
  tranif1 IC12455__spr0data_e_6_no(n_IC12437__spr0data_e_6_G_1_D, n_IC12436__spr0data_e_6_G_1_Q, is_SPR0);
  tranif0 IC12455__spr0data_e_7_nc(n_IC12437__spr0data_e_7_G_1_D, n_IC12454__spr0data_e_7_G_1_Q, is_SPR0); // IC12455__spr0data_e_7.G$1 @(-213.36,304.8) SPDT
  tranif1 IC12455__spr0data_e_7_no(n_IC12437__spr0data_e_7_G_1_D, n_IC12436__spr0data_e_7_G_1_Q, is_SPR0);
  keeper k_n_IC12437_G_1_D(n_IC12437_G_1_D);
  keeper k_n_IC12437__spr0data_e_1_G_1_D(n_IC12437__spr0data_e_1_G_1_D);
  keeper k_n_IC12437__spr0data_e_2_G_1_D(n_IC12437__spr0data_e_2_G_1_D);
  keeper k_n_IC12437__spr0data_e_3_G_1_D(n_IC12437__spr0data_e_3_G_1_D);
  keeper k_n_IC12437__spr0data_e_4_G_1_D(n_IC12437__spr0data_e_4_G_1_D);
  keeper k_n_IC12437__spr0data_e_5_G_1_D(n_IC12437__spr0data_e_5_G_1_D);
  keeper k_n_IC12437__spr0data_e_6_G_1_D(n_IC12437__spr0data_e_6_G_1_D);
  keeper k_n_IC12437__spr0data_e_7_G_1_D(n_IC12437__spr0data_e_7_G_1_D);
  keeper k_n_IC12440_G_1_D(n_IC12440_G_1_D);
  keeper k_n_IC12440__spr0data_o_1_G_1_D(n_IC12440__spr0data_o_1_G_1_D);
  keeper k_n_IC12440__spr0data_o_2_G_1_D(n_IC12440__spr0data_o_2_G_1_D);
  keeper k_n_IC12440__spr0data_o_3_G_1_D(n_IC12440__spr0data_o_3_G_1_D);
  keeper k_n_IC12440__spr0data_o_4_G_1_D(n_IC12440__spr0data_o_4_G_1_D);
  keeper k_n_IC12440__spr0data_o_5_G_1_D(n_IC12440__spr0data_o_5_G_1_D);
  keeper k_n_IC12440__spr0data_o_6_G_1_D(n_IC12440__spr0data_o_6_G_1_D);
  keeper k_n_IC12440__spr0data_o_7_G_1_D(n_IC12440__spr0data_o_7_G_1_D);
  keeper k_n_IC12443_G_1_D(n_IC12443_G_1_D);
  keeper k_n_IC12443__spr0datb_e_1_G_1_D(n_IC12443__spr0datb_e_1_G_1_D);
  keeper k_n_IC12443__spr0datb_e_2_G_1_D(n_IC12443__spr0datb_e_2_G_1_D);
  keeper k_n_IC12443__spr0datb_e_3_G_1_D(n_IC12443__spr0datb_e_3_G_1_D);
  keeper k_n_IC12443__spr0datb_e_4_G_1_D(n_IC12443__spr0datb_e_4_G_1_D);
  keeper k_n_IC12443__spr0datb_e_5_G_1_D(n_IC12443__spr0datb_e_5_G_1_D);
  keeper k_n_IC12443__spr0datb_e_6_G_1_D(n_IC12443__spr0datb_e_6_G_1_D);
  keeper k_n_IC12443__spr0datb_e_7_G_1_D(n_IC12443__spr0datb_e_7_G_1_D);
  keeper k_n_IC12446_G_1_D(n_IC12446_G_1_D);
  keeper k_n_IC12446__spr0datb_o_1_G_1_D(n_IC12446__spr0datb_o_1_G_1_D);
  keeper k_n_IC12446__spr0datb_o_2_G_1_D(n_IC12446__spr0datb_o_2_G_1_D);
  keeper k_n_IC12446__spr0datb_o_3_G_1_D(n_IC12446__spr0datb_o_3_G_1_D);
  keeper k_n_IC12446__spr0datb_o_4_G_1_D(n_IC12446__spr0datb_o_4_G_1_D);
  keeper k_n_IC12446__spr0datb_o_5_G_1_D(n_IC12446__spr0datb_o_5_G_1_D);
  keeper k_n_IC12446__spr0datb_o_6_G_1_D(n_IC12446__spr0datb_o_6_G_1_D);
  keeper k_n_IC12446__spr0datb_o_7_G_1_D(n_IC12446__spr0datb_o_7_G_1_D);
  keeper k_n_IC12448_G_1_Q(n_IC12448_G_1_Q);
  keeper k_n_IC12448__spr0datb_o_1_G_1_Q(n_IC12448__spr0datb_o_1_G_1_Q);
  keeper k_n_IC12448__spr0datb_o_2_G_1_Q(n_IC12448__spr0datb_o_2_G_1_Q);
  keeper k_n_IC12448__spr0datb_o_3_G_1_Q(n_IC12448__spr0datb_o_3_G_1_Q);
  keeper k_n_IC12448__spr0datb_o_4_G_1_Q(n_IC12448__spr0datb_o_4_G_1_Q);
  keeper k_n_IC12448__spr0datb_o_5_G_1_Q(n_IC12448__spr0datb_o_5_G_1_Q);
  keeper k_n_IC12448__spr0datb_o_6_G_1_Q(n_IC12448__spr0datb_o_6_G_1_Q);
  keeper k_n_IC12448__spr0datb_o_7_G_1_Q(n_IC12448__spr0datb_o_7_G_1_Q);
  keeper k_n_IC12450_G_1_Q(n_IC12450_G_1_Q);
  keeper k_n_IC12450__spr0datb_e_1_G_1_Q(n_IC12450__spr0datb_e_1_G_1_Q);
  keeper k_n_IC12450__spr0datb_e_2_G_1_Q(n_IC12450__spr0datb_e_2_G_1_Q);
  keeper k_n_IC12450__spr0datb_e_3_G_1_Q(n_IC12450__spr0datb_e_3_G_1_Q);
  keeper k_n_IC12450__spr0datb_e_4_G_1_Q(n_IC12450__spr0datb_e_4_G_1_Q);
  keeper k_n_IC12450__spr0datb_e_5_G_1_Q(n_IC12450__spr0datb_e_5_G_1_Q);
  keeper k_n_IC12450__spr0datb_e_6_G_1_Q(n_IC12450__spr0datb_e_6_G_1_Q);
  keeper k_n_IC12450__spr0datb_e_7_G_1_Q(n_IC12450__spr0datb_e_7_G_1_Q);
  keeper k_n_IC12452_G_1_Q(n_IC12452_G_1_Q);
  keeper k_n_IC12452__spr0data_o_1_G_1_Q(n_IC12452__spr0data_o_1_G_1_Q);
  keeper k_n_IC12452__spr0data_o_2_G_1_Q(n_IC12452__spr0data_o_2_G_1_Q);
  keeper k_n_IC12452__spr0data_o_3_G_1_Q(n_IC12452__spr0data_o_3_G_1_Q);
  keeper k_n_IC12452__spr0data_o_4_G_1_Q(n_IC12452__spr0data_o_4_G_1_Q);
  keeper k_n_IC12452__spr0data_o_5_G_1_Q(n_IC12452__spr0data_o_5_G_1_Q);
  keeper k_n_IC12452__spr0data_o_6_G_1_Q(n_IC12452__spr0data_o_6_G_1_Q);
  keeper k_n_IC12452__spr0data_o_7_G_1_Q(n_IC12452__spr0data_o_7_G_1_Q);
  keeper k_n_IC12454_G_1_Q(n_IC12454_G_1_Q);
  keeper k_n_IC12454__spr0data_e_1_G_1_Q(n_IC12454__spr0data_e_1_G_1_Q);
  keeper k_n_IC12454__spr0data_e_2_G_1_Q(n_IC12454__spr0data_e_2_G_1_Q);
  keeper k_n_IC12454__spr0data_e_3_G_1_Q(n_IC12454__spr0data_e_3_G_1_Q);
  keeper k_n_IC12454__spr0data_e_4_G_1_Q(n_IC12454__spr0data_e_4_G_1_Q);
  keeper k_n_IC12454__spr0data_e_5_G_1_Q(n_IC12454__spr0data_e_5_G_1_Q);
  keeper k_n_IC12454__spr0data_e_6_G_1_Q(n_IC12454__spr0data_e_6_G_1_Q);
  keeper k_n_IC12454__spr0data_e_7_G_1_Q(n_IC12454__spr0data_e_7_G_1_Q);
endmodule
