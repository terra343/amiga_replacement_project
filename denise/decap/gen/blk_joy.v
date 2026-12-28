// Generated from 8373r4_0_cheatsheet_first_pass.sch sheet 1 by decap/tools.  Do not edit.
`timescale 1ns/100ps
`default_nettype none
module joy_lo(
  inout wire CAS1,
  inout wire CAS2,
  inout wire CASIN,
  inout wire Cout2_m,
  inout wire Cout2_m__1,
  inout wire Cout2_p,
  inout wire Cout2_p__1,
  inout wire Cout3_m_n,
  inout wire Cout3_m_n__1,
  inout wire Cout3_p_n,
  inout wire Cout3_p_n__1,
  inout wire D0out,
  inout wire D10in,
  inout wire D10out,
  inout wire D11in,
  inout wire D11out,
  inout wire D1out,
  inout wire D2in,
  inout wire D2out,
  inout wire D3in,
  inout wire D3out,
  inout wire D8out,
  inout wire D9out,
  inout wire JCW,
  inout wire JOY1DAT,
  inout wire M1HA,
  inout wire M1HEDGA,
  inout wire M1HLOW,
  inout wire M1HSTEP,
  inout wire M1VA,
  inout wire M1VEDGA,
  inout wire M1VLOW,
  inout wire M1VSTEP,
  inout wire dec_n,
  inout wire dec_n__1,
  inout wire inc_n,
  inout wire inc_n__1
);
  supply1 vcc;
  supply0 gnd;
  wire n_IC12594_B_I;
  wire n_IC12594_B_O;
  wire n_IC12594_D_I;
  wire n_IC12594_D_O;
  wire n_IC12595_C_P_1;
  wire n_IC12596_A_I0;
  wire n_IC12596_B_O;
  wire n_IC12596_D_I1;
  wire n_IC12598_C_P_1;
  wire n_IC12599_C_P_1;
  wire n_IC12600_C_P_1;
  wire n_IC12601_G_1_D;
  wire n_IC12601_G_1_Q;
  wire n_IC12602_G_1_D;
  wire n_IC12603_G_1_D;
  wire n_IC12603_G_1_Q;
  wire n_IC12604_G_1_D;
  wire n_IC12605_G_1_D;
  wire n_IC12606_G_1_D;
  wire n_IC12611_A_O;
  wire n_IC12611_B_I0;
  wire n_IC12611_B_O;
  wire n_IC12612_G_1_D;
  wire n_IC12613_G_1_D;
  wire n_IC12614_C_P_1;
  wire n_IC12615_C_P_1;
  wire n_IC12616_C_P_1;
  wire n_IC12617_C_P_1;
  wire n_IC12626_B_I;
  wire n_IC12626_B_O;
  wire n_IC12626_D_I;
  wire n_IC12626_D_O;
  wire n_IC12627_C_P_1;
  wire n_IC12628_A_I0;
  wire n_IC12628_B_O;
  wire n_IC12628_D_I1;
  wire n_IC12630_C_P_1;
  wire n_IC12631_C_P_1;
  wire n_IC12632_C_P_1;
  wire n_IC12633_G_1_D;
  wire n_IC12633_G_1_Q;
  wire n_IC12634_G_1_D;
  wire n_IC12635_G_1_D;
  wire n_IC12635_G_1_Q;
  wire n_IC12636_G_1_D;
  wire n_IC12637_G_1_D;
  wire n_IC12638_G_1_D;
  wire n_IC12643_A_O;
  wire n_IC12643_B_I0;
  wire n_IC12643_B_O;
  wire n_IC12644_G_1_D;
  wire n_IC12645_G_1_D;
  wire n_IC12646_C_P_1;
  wire n_IC12647_C_P_1;
  wire n_IC12648_C_P_1;
  wire n_IC12649_C_P_1;
  // alias D10in: D10in Din10
  // alias D11in: D11in Din11
  // alias D2in: D2in Din2
  // alias D3in: D3in Din3
  not #1 IC12594_B(n_IC12594_B_O, n_IC12594_B_I); // IC12594.B @(-1485.9,345.44)
  not #1 IC12594_D(n_IC12594_D_O, n_IC12594_D_I); // IC12594.D @(-1485.9,398.78)
  tranif1 IC12595_C(n_IC12595_C_P_1, D1out, JOY1DAT); // IC12595.C @(-1407.16,492.76)
  nand #1 IC12596_A(inc_n, n_IC12596_A_I0, M1HLOW); // IC12596.A @(-1503.68,441.96)
  nand #1 IC12596_B(n_IC12596_B_O, inc_n, dec_n); // IC12596.B @(-1524,408.94)
  nand #1 IC12596_C(Cout3_p_n, n_IC12594_B_I, Cout2_p); // IC12596.C @(-1501.14,335.28)
  nand #1 IC12596_D(dec_n, M1HEDGA, n_IC12596_D_I1); // IC12596.D @(-1468.12,441.96)
  nor #1 IC12597_A(Cout2_p, n_IC12594_D_O, inc_n); // IC12597.A @(-1501.14,388.62)
  nor #1 IC12597_C(Cout2_m, dec_n, n_IC12594_D_I); // IC12597.C @(-1470.66,388.62)
  tranif1 IC12598_C(n_IC12598_C_P_1, D0out, JOY1DAT); // IC12598.C @(-1407.16,510.54)
  tranif1 IC12599_C(n_IC12599_C_P_1, D2out, JOY1DAT); // IC12599.C @(-1407.16,421.64)
  tranif1 IC12600_C(n_IC12600_C_P_1, D3out, JOY1DAT); // IC12600.C @(-1407.16,368.3)
  latch_d IC12601_G_1(.d(n_IC12601_G_1_D), .c(CAS1), .q(n_IC12601_G_1_Q)); // IC12601.G$1 @(-1562.1,492.76)
  latch_d IC12602_G_1(.d(n_IC12602_G_1_D), .c(CAS1), .q(n_IC12596_D_I1)); // IC12602.G$1 @(-1562.1,444.5)
  latch_d IC12603_G_1(.d(n_IC12603_G_1_D), .c(CAS1), .q(n_IC12603_G_1_Q)); // IC12603.G$1 @(-1562.1,510.54)
  latch_d IC12604_G_1(.d(n_IC12604_G_1_D), .c(CAS1), .q(n_IC12596_A_I0)); // IC12604.G$1 @(-1562.1,467.36)
  latch_d IC12605_G_1(.d(n_IC12605_G_1_D), .c(CAS1), .q(n_IC12594_D_I)); // IC12605.G$1 @(-1562.1,421.64)
  latch_d IC12606_G_1(.d(n_IC12606_G_1_D), .c(CAS1), .q(n_IC12594_B_I)); // IC12606.G$1 @(-1562.1,368.3)
  latch_d IC12607_G_1(.d(M1HA), .c(CAS2), .q(n_IC12601_G_1_D)); // IC12607.G$1 @(-1579.88,492.76)
  latch_d IC12608_G_1(.d(M1HSTEP), .c(CAS2), .q(n_IC12603_G_1_D)); // IC12608.G$1 @(-1579.88,510.54)
  latch_d IC12609_G_1(.d(M1HLOW), .c(CAS2), .q(n_IC12602_G_1_D)); // IC12609.G$1 @(-1579.88,444.5)
  latch_d IC12610_G_1(.d(M1HEDGA), .c(CAS2), .q(n_IC12604_G_1_D)); // IC12610.G$1 @(-1579.88,467.36)
  xor #1 IC12611_A(n_IC12611_A_O, n_IC12596_B_O, n_IC12594_D_I); // IC12611.A @(-1549.4,403.86)
  xor #1 IC12611_B(n_IC12611_B_O, n_IC12611_B_I0, n_IC12594_B_I); // IC12611.B @(-1549.4,350.52)
  latch_d IC12612_G_1(.d(n_IC12612_G_1_D), .c(CAS2), .q(n_IC12605_G_1_D)); // IC12612.G$1 @(-1579.88,421.64)
  latch_d IC12613_G_1(.d(n_IC12613_G_1_D), .c(CAS2), .q(n_IC12606_G_1_D)); // IC12613.G$1 @(-1579.88,368.3)
  tranif1 IC12614_C(n_IC12614_C_P_1, n_IC12598_C_P_1, CASIN); // IC12614.C @(-1430.02,510.54)
  tranif1 IC12615_C(n_IC12615_C_P_1, n_IC12595_C_P_1, CASIN); // IC12615.C @(-1430.02,492.76)
  tranif1 IC12616_C(n_IC12616_C_P_1, n_IC12599_C_P_1, CASIN); // IC12616.C @(-1430.02,421.64)
  tranif1 IC12617_C(n_IC12617_C_P_1, n_IC12600_C_P_1, CASIN); // IC12617.C @(-1430.02,368.3)
  assign #1 n_IC12614_C_P_1 = ~n_IC12603_G_1_Q ? 1'b0 : 1'bz; // IC12618.A @(-1452.88,508) 74*07 open-drain
  assign #1 n_IC12615_C_P_1 = ~n_IC12601_G_1_Q ? 1'b0 : 1'bz; // IC12619.A @(-1452.88,490.22) 74*07 open-drain
  assign #1 n_IC12616_C_P_1 = ~n_IC12594_D_I ? 1'b0 : 1'bz; // IC12620.A @(-1452.88,419.1) 74*07 open-drain
  assign #1 n_IC12617_C_P_1 = ~n_IC12594_B_I ? 1'b0 : 1'bz; // IC12621.A @(-1452.88,365.76) 74*07 open-drain
  tranif0 IC12622_nc(n_IC12612_G_1_D, n_IC12611_A_O, JCW); // IC12622.G$1 @(-1600.2,419.1) SPDT
  tranif1 IC12622_no(n_IC12612_G_1_D, D2in, JCW);
  tranif0 IC12623_nc(n_IC12613_G_1_D, n_IC12611_B_O, JCW); // IC12623.G$1 @(-1600.2,365.76) SPDT
  tranif1 IC12623_no(n_IC12613_G_1_D, D3in, JCW);
  or #1 IC12624_A(n_IC12611_B_I0, Cout2_p, Cout2_m); // IC12624.A @(-1524,355.6)
  nand #1 IC12625_D(Cout3_m_n, Cout2_m, n_IC12594_B_O); // IC12625.D @(-1470.66,335.28)
  not #1 IC12626_B(n_IC12626_B_O, n_IC12626_B_I); // IC12626.B @(-1485.9,101.6)
  not #1 IC12626_D(n_IC12626_D_O, n_IC12626_D_I); // IC12626.D @(-1485.9,154.94)
  tranif1 IC12627_C(n_IC12627_C_P_1, D9out, JOY1DAT); // IC12627.C @(-1407.16,248.92)
  nand #1 IC12628_A(inc_n__1, n_IC12628_A_I0, M1VLOW); // IC12628.A @(-1503.68,198.12)
  nand #1 IC12628_B(n_IC12628_B_O, inc_n__1, dec_n__1); // IC12628.B @(-1524,165.1)
  nand #1 IC12628_C(Cout3_p_n__1, n_IC12626_B_I, Cout2_p__1); // IC12628.C @(-1501.14,91.44)
  nand #1 IC12628_D(dec_n__1, M1VEDGA, n_IC12628_D_I1); // IC12628.D @(-1468.12,198.12)
  nor #1 IC12629_A(Cout2_p__1, n_IC12626_D_O, inc_n__1); // IC12629.A @(-1501.14,144.78)
  nor #1 IC12629_C(Cout2_m__1, dec_n__1, n_IC12626_D_I); // IC12629.C @(-1470.66,144.78)
  tranif1 IC12630_C(n_IC12630_C_P_1, D8out, JOY1DAT); // IC12630.C @(-1407.16,266.7)
  tranif1 IC12631_C(n_IC12631_C_P_1, D10out, JOY1DAT); // IC12631.C @(-1407.16,177.8)
  tranif1 IC12632_C(n_IC12632_C_P_1, D11out, JOY1DAT); // IC12632.C @(-1407.16,124.46)
  latch_d IC12633_G_1(.d(n_IC12633_G_1_D), .c(CAS1), .q(n_IC12633_G_1_Q)); // IC12633.G$1 @(-1562.1,248.92)
  latch_d IC12634_G_1(.d(n_IC12634_G_1_D), .c(CAS1), .q(n_IC12628_D_I1)); // IC12634.G$1 @(-1562.1,200.66)
  latch_d IC12635_G_1(.d(n_IC12635_G_1_D), .c(CAS1), .q(n_IC12635_G_1_Q)); // IC12635.G$1 @(-1562.1,266.7)
  latch_d IC12636_G_1(.d(n_IC12636_G_1_D), .c(CAS1), .q(n_IC12628_A_I0)); // IC12636.G$1 @(-1562.1,223.52)
  latch_d IC12637_G_1(.d(n_IC12637_G_1_D), .c(CAS1), .q(n_IC12626_D_I)); // IC12637.G$1 @(-1562.1,177.8)
  latch_d IC12638_G_1(.d(n_IC12638_G_1_D), .c(CAS1), .q(n_IC12626_B_I)); // IC12638.G$1 @(-1562.1,124.46)
  latch_d IC12639_G_1(.d(M1VA), .c(CAS2), .q(n_IC12633_G_1_D)); // IC12639.G$1 @(-1579.88,248.92)
  latch_d IC12640_G_1(.d(M1VSTEP), .c(CAS2), .q(n_IC12635_G_1_D)); // IC12640.G$1 @(-1579.88,266.7)
  latch_d IC12641_G_1(.d(M1VLOW), .c(CAS2), .q(n_IC12634_G_1_D)); // IC12641.G$1 @(-1579.88,200.66)
  latch_d IC12642_G_1(.d(M1VEDGA), .c(CAS2), .q(n_IC12636_G_1_D)); // IC12642.G$1 @(-1579.88,223.52)
  xor #1 IC12643_A(n_IC12643_A_O, n_IC12628_B_O, n_IC12626_D_I); // IC12643.A @(-1549.4,160.02)
  xor #1 IC12643_B(n_IC12643_B_O, n_IC12643_B_I0, n_IC12626_B_I); // IC12643.B @(-1549.4,106.68)
  latch_d IC12644_G_1(.d(n_IC12644_G_1_D), .c(CAS2), .q(n_IC12637_G_1_D)); // IC12644.G$1 @(-1579.88,177.8)
  latch_d IC12645_G_1(.d(n_IC12645_G_1_D), .c(CAS2), .q(n_IC12638_G_1_D)); // IC12645.G$1 @(-1579.88,124.46)
  tranif1 IC12646_C(n_IC12646_C_P_1, n_IC12630_C_P_1, CASIN); // IC12646.C @(-1430.02,266.7)
  tranif1 IC12647_C(n_IC12647_C_P_1, n_IC12627_C_P_1, CASIN); // IC12647.C @(-1430.02,248.92)
  tranif1 IC12648_C(n_IC12648_C_P_1, n_IC12631_C_P_1, CASIN); // IC12648.C @(-1430.02,177.8)
  tranif1 IC12649_C(n_IC12649_C_P_1, n_IC12632_C_P_1, CASIN); // IC12649.C @(-1430.02,124.46)
  assign #1 n_IC12646_C_P_1 = ~n_IC12635_G_1_Q ? 1'b0 : 1'bz; // IC12650.A @(-1452.88,264.16) 74*07 open-drain
  assign #1 n_IC12647_C_P_1 = ~n_IC12633_G_1_Q ? 1'b0 : 1'bz; // IC12651.A @(-1452.88,246.38) 74*07 open-drain
  assign #1 n_IC12648_C_P_1 = ~n_IC12626_D_I ? 1'b0 : 1'bz; // IC12652.A @(-1452.88,175.26) 74*07 open-drain
  assign #1 n_IC12649_C_P_1 = ~n_IC12626_B_I ? 1'b0 : 1'bz; // IC12653.A @(-1452.88,121.92) 74*07 open-drain
  tranif0 IC12654_nc(n_IC12644_G_1_D, n_IC12643_A_O, JCW); // IC12654.G$1 @(-1600.2,175.26) SPDT
  tranif1 IC12654_no(n_IC12644_G_1_D, D10in, JCW);
  tranif0 IC12655_nc(n_IC12645_G_1_D, n_IC12643_B_O, JCW); // IC12655.G$1 @(-1600.2,121.92) SPDT
  tranif1 IC12655_no(n_IC12645_G_1_D, D11in, JCW);
  or #1 IC12656_A(n_IC12643_B_I0, Cout2_p__1, Cout2_m__1); // IC12656.A @(-1524,111.76)
  nand #1 IC12657_D(Cout3_m_n__1, Cout2_m__1, n_IC12626_B_O); // IC12657.D @(-1470.66,91.44)
  keeper k_D0out(D0out);
  keeper k_D10in(D10in);
  keeper k_D10out(D10out);
  keeper k_D11in(D11in);
  keeper k_D11out(D11out);
  keeper k_D1out(D1out);
  keeper k_D2in(D2in);
  keeper k_D2out(D2out);
  keeper k_D3in(D3in);
  keeper k_D3out(D3out);
  keeper k_D8out(D8out);
  keeper k_D9out(D9out);
  keeper k_n_IC12595_C_P_1(n_IC12595_C_P_1);
  keeper k_n_IC12598_C_P_1(n_IC12598_C_P_1);
  keeper k_n_IC12599_C_P_1(n_IC12599_C_P_1);
  keeper k_n_IC12600_C_P_1(n_IC12600_C_P_1);
  keeper k_n_IC12612_G_1_D(n_IC12612_G_1_D);
  keeper k_n_IC12613_G_1_D(n_IC12613_G_1_D);
  keeper k_n_IC12627_C_P_1(n_IC12627_C_P_1);
  keeper k_n_IC12630_C_P_1(n_IC12630_C_P_1);
  keeper k_n_IC12631_C_P_1(n_IC12631_C_P_1);
  keeper k_n_IC12632_C_P_1(n_IC12632_C_P_1);
  keeper k_n_IC12644_G_1_D(n_IC12644_G_1_D);
  keeper k_n_IC12645_G_1_D(n_IC12645_G_1_D);
endmodule
// Generated from 8373r4_0_cheatsheet_first_pass.sch sheet 1 by decap/tools.  Do not edit.
`timescale 1ns/100ps
`default_nettype none
module joy_cell_a(
  inout wire CAS1,
  inout wire CAS2,
  inout wire CASIN,
  inout wire Cout2_m,
  inout wire Cout2_p,
  inout wire D2in,
  inout wire D2out,
  inout wire JCW,
  inout wire JOY1DAT,
  inout wire dec_n,
  inout wire inc_n
);
  supply1 vcc;
  supply0 gnd;
  wire n_IC12594_D_I;
  wire n_IC12594_D_O;
  wire n_IC12596_B_O;
  wire n_IC12599_C_P_1;
  wire n_IC12605_G_1_D;
  wire n_IC12611_A_O;
  wire n_IC12612_G_1_D;
  wire n_IC12616_C_P_1;
  // alias D2in: D2in Din2
  not #1 IC12594_D(n_IC12594_D_O, n_IC12594_D_I); // IC12594.D @(-1485.9,398.78)
  nand #1 IC12596_B(n_IC12596_B_O, inc_n, dec_n); // IC12596.B @(-1524,408.94)
  nor #1 IC12597_A(Cout2_p, n_IC12594_D_O, inc_n); // IC12597.A @(-1501.14,388.62)
  nor #1 IC12597_C(Cout2_m, dec_n, n_IC12594_D_I); // IC12597.C @(-1470.66,388.62)
  tranif1 IC12599_C(n_IC12599_C_P_1, D2out, JOY1DAT); // IC12599.C @(-1407.16,421.64)
  latch_d IC12605_G_1(.d(n_IC12605_G_1_D), .c(CAS1), .q(n_IC12594_D_I)); // IC12605.G$1 @(-1562.1,421.64)
  xor #1 IC12611_A(n_IC12611_A_O, n_IC12596_B_O, n_IC12594_D_I); // IC12611.A @(-1549.4,403.86)
  latch_d IC12612_G_1(.d(n_IC12612_G_1_D), .c(CAS2), .q(n_IC12605_G_1_D)); // IC12612.G$1 @(-1579.88,421.64)
  tranif1 IC12616_C(n_IC12616_C_P_1, n_IC12599_C_P_1, CASIN); // IC12616.C @(-1430.02,421.64)
  assign #1 n_IC12616_C_P_1 = ~n_IC12594_D_I ? 1'b0 : 1'bz; // IC12620.A @(-1452.88,419.1) 74*07 open-drain
  tranif0 IC12622_nc(n_IC12612_G_1_D, n_IC12611_A_O, JCW); // IC12622.G$1 @(-1600.2,419.1) SPDT
  tranif1 IC12622_no(n_IC12612_G_1_D, D2in, JCW);
  keeper k_D2in(D2in);
  keeper k_D2out(D2out);
  keeper k_n_IC12599_C_P_1(n_IC12599_C_P_1);
  keeper k_n_IC12612_G_1_D(n_IC12612_G_1_D);
endmodule
// Generated from 8373r4_0_cheatsheet_first_pass.sch sheet 1 by decap/tools.  Do not edit.
`timescale 1ns/100ps
`default_nettype none
module joy_cell_b(
  inout wire CAS1,
  inout wire CAS2,
  inout wire CASIN,
  inout wire Cout2_m,
  inout wire Cout2_p,
  inout wire Cout3_m_n,
  inout wire Cout3_p_n,
  inout wire D3in,
  inout wire D3out,
  inout wire JCW,
  inout wire JOY1DAT
);
  supply1 vcc;
  supply0 gnd;
  wire n_IC12594_B_I;
  wire n_IC12594_B_O;
  wire n_IC12600_C_P_1;
  wire n_IC12606_G_1_D;
  wire n_IC12611_B_I0;
  wire n_IC12611_B_O;
  wire n_IC12613_G_1_D;
  wire n_IC12617_C_P_1;
  // alias D3in: D3in Din3
  not #1 IC12594_B(n_IC12594_B_O, n_IC12594_B_I); // IC12594.B @(-1485.9,345.44)
  nand #1 IC12596_C(Cout3_p_n, n_IC12594_B_I, Cout2_p); // IC12596.C @(-1501.14,335.28)
  tranif1 IC12600_C(n_IC12600_C_P_1, D3out, JOY1DAT); // IC12600.C @(-1407.16,368.3)
  latch_d IC12606_G_1(.d(n_IC12606_G_1_D), .c(CAS1), .q(n_IC12594_B_I)); // IC12606.G$1 @(-1562.1,368.3)
  xor #1 IC12611_B(n_IC12611_B_O, n_IC12611_B_I0, n_IC12594_B_I); // IC12611.B @(-1549.4,350.52)
  latch_d IC12613_G_1(.d(n_IC12613_G_1_D), .c(CAS2), .q(n_IC12606_G_1_D)); // IC12613.G$1 @(-1579.88,368.3)
  tranif1 IC12617_C(n_IC12617_C_P_1, n_IC12600_C_P_1, CASIN); // IC12617.C @(-1430.02,368.3)
  assign #1 n_IC12617_C_P_1 = ~n_IC12594_B_I ? 1'b0 : 1'bz; // IC12621.A @(-1452.88,365.76) 74*07 open-drain
  tranif0 IC12623_nc(n_IC12613_G_1_D, n_IC12611_B_O, JCW); // IC12623.G$1 @(-1600.2,365.76) SPDT
  tranif1 IC12623_no(n_IC12613_G_1_D, D3in, JCW);
  or #1 IC12624_A(n_IC12611_B_I0, Cout2_p, Cout2_m); // IC12624.A @(-1524,355.6)
  nand #1 IC12625_D(Cout3_m_n, Cout2_m, n_IC12594_B_O); // IC12625.D @(-1470.66,335.28)
  keeper k_D3in(D3in);
  keeper k_D3out(D3out);
  keeper k_n_IC12600_C_P_1(n_IC12600_C_P_1);
  keeper k_n_IC12613_G_1_D(n_IC12613_G_1_D);
endmodule
