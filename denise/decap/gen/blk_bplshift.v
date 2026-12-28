// Generated from 8373r4_0_cheatsheet_first_pass.sch sheet 1 by decap/tools.  Do not edit.
`timescale 1ns/100ps
`default_nettype none
module blk_bplshift(
  inout wire B1_Q12,
  inout wire B1_Q13,
  inout wire B1_Q14,
  inout wire B1_Q15,
  inout wire B2_Q12,
  inout wire B2_Q13,
  inout wire B2_Q14,
  inout wire B2_Q15,
  inout wire B3_Q14,
  inout wire B3_Q15,
  inout wire B4_Q14,
  inout wire B4_Q15,
  inout wire B5_Q15,
  inout wire B6_Q15,
  inout wire BPL1_LD,
  inout wire BPL1_SH,
  inout wire BPL2_LD,
  inout wire BPL2_SH,
  inout wire BPL3_LD,
  inout wire BPL3_SH,
  inout wire BPL4_LD,
  inout wire BPL4_SH,
  inout wire BPL5_LD,
  inout wire BPL5_SH,
  inout wire BPL6_LD,
  inout wire BPL6_SH,
  inout wire BPL_LDAT,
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
  inout wire cBPL1DAT,
  inout wire cBPL2DAT,
  inout wire cBPL3DAT,
  inout wire cBPL4DAT,
  inout wire cBPL5DAT,
  inout wire cBPL6DAT
);
  supply1 vcc;
  supply0 gnd;
  wire n_IC12301_G_1_Q;
  wire n_IC12301__bpl5dat_10_G_1_Q;
  wire n_IC12301__bpl5dat_11_G_1_Q;
  wire n_IC12301__bpl5dat_12_G_1_Q;
  wire n_IC12301__bpl5dat_13_G_1_Q;
  wire n_IC12301__bpl5dat_14_G_1_Q;
  wire n_IC12301__bpl5dat_15_G_1_Q;
  wire n_IC12301__bpl5dat_1_G_1_Q;
  wire n_IC12301__bpl5dat_2_G_1_Q;
  wire n_IC12301__bpl5dat_3_G_1_Q;
  wire n_IC12301__bpl5dat_4_G_1_Q;
  wire n_IC12301__bpl5dat_5_G_1_Q;
  wire n_IC12301__bpl5dat_6_G_1_Q;
  wire n_IC12301__bpl5dat_7_G_1_Q;
  wire n_IC12301__bpl5dat_8_G_1_Q;
  wire n_IC12301__bpl5dat_9_G_1_Q;
  wire n_IC12302_G_1_Q;
  wire n_IC12302__bpl5dat_10_G_1_Q;
  wire n_IC12302__bpl5dat_11_G_1_Q;
  wire n_IC12302__bpl5dat_12_G_1_Q;
  wire n_IC12302__bpl5dat_13_G_1_Q;
  wire n_IC12302__bpl5dat_14_G_1_Q;
  wire n_IC12302__bpl5dat_15_G_1_Q;
  wire n_IC12302__bpl5dat_1_G_1_Q;
  wire n_IC12302__bpl5dat_2_G_1_Q;
  wire n_IC12302__bpl5dat_3_G_1_Q;
  wire n_IC12302__bpl5dat_4_G_1_Q;
  wire n_IC12302__bpl5dat_5_G_1_Q;
  wire n_IC12302__bpl5dat_6_G_1_Q;
  wire n_IC12302__bpl5dat_7_G_1_Q;
  wire n_IC12302__bpl5dat_8_G_1_Q;
  wire n_IC12302__bpl5dat_9_G_1_Q;
  wire n_IC12303_C_P_2;
  wire n_IC12303__bpl5dat_10_C_P_2;
  wire n_IC12303__bpl5dat_11_C_P_2;
  wire n_IC12303__bpl5dat_12_C_P_2;
  wire n_IC12303__bpl5dat_13_C_P_2;
  wire n_IC12303__bpl5dat_14_C_P_2;
  wire n_IC12303__bpl5dat_15_C_P_2;
  wire n_IC12303__bpl5dat_1_C_P_2;
  wire n_IC12303__bpl5dat_2_C_P_2;
  wire n_IC12303__bpl5dat_3_C_P_2;
  wire n_IC12303__bpl5dat_4_C_P_2;
  wire n_IC12303__bpl5dat_5_C_P_2;
  wire n_IC12303__bpl5dat_6_C_P_2;
  wire n_IC12303__bpl5dat_7_C_P_2;
  wire n_IC12303__bpl5dat_8_C_P_2;
  wire n_IC12303__bpl5dat_9_C_P_2;
  wire n_IC12304__bpl5dat_10_C_P_2;
  wire n_IC12304__bpl5dat_11_C_P_2;
  wire n_IC12304__bpl5dat_12_C_P_2;
  wire n_IC12304__bpl5dat_13_C_P_2;
  wire n_IC12304__bpl5dat_14_C_P_2;
  wire n_IC12304__bpl5dat_15_C_P_2;
  wire n_IC12304__bpl5dat_1_C_P_2;
  wire n_IC12304__bpl5dat_2_C_P_2;
  wire n_IC12304__bpl5dat_3_C_P_2;
  wire n_IC12304__bpl5dat_4_C_P_2;
  wire n_IC12304__bpl5dat_5_C_P_2;
  wire n_IC12304__bpl5dat_6_C_P_2;
  wire n_IC12304__bpl5dat_7_C_P_2;
  wire n_IC12304__bpl5dat_8_C_P_2;
  wire n_IC12304__bpl5dat_9_C_P_2;
  wire n_IC12305_G_1_Q;
  wire n_IC12305__bpl5dat_10_G_1_Q;
  wire n_IC12305__bpl5dat_11_G_1_Q;
  wire n_IC12305__bpl5dat_12_G_1_Q;
  wire n_IC12305__bpl5dat_13_G_1_Q;
  wire n_IC12305__bpl5dat_14_G_1_Q;
  wire n_IC12305__bpl5dat_15_G_1_Q;
  wire n_IC12305__bpl5dat_1_G_1_Q;
  wire n_IC12305__bpl5dat_2_G_1_Q;
  wire n_IC12305__bpl5dat_3_G_1_Q;
  wire n_IC12305__bpl5dat_4_G_1_Q;
  wire n_IC12305__bpl5dat_5_G_1_Q;
  wire n_IC12305__bpl5dat_6_G_1_Q;
  wire n_IC12305__bpl5dat_7_G_1_Q;
  wire n_IC12305__bpl5dat_8_G_1_Q;
  wire n_IC12305__bpl5dat_9_G_1_Q;
  wire n_IC12307_G_1_Q;
  wire n_IC12307__bpl3_c0_1_G_1_Q;
  wire n_IC12307__bpl3_c0_2_G_1_Q;
  wire n_IC12307__bpl3_c0_3_G_1_Q;
  wire n_IC12307__bpl3_c0_4_G_1_Q;
  wire n_IC12307__bpl3_c0_5_G_1_Q;
  wire n_IC12307__bpl3_c0_6_G_1_Q;
  wire n_IC12307__bpl3_c0_7_G_1_Q;
  wire n_IC12308_G_1_Q;
  wire n_IC12308__bpl3_c0_1_G_1_Q;
  wire n_IC12308__bpl3_c0_2_G_1_Q;
  wire n_IC12308__bpl3_c0_3_G_1_Q;
  wire n_IC12308__bpl3_c0_4_G_1_Q;
  wire n_IC12308__bpl3_c0_5_G_1_Q;
  wire n_IC12308__bpl3_c0_6_G_1_Q;
  wire n_IC12308__bpl3_c0_7_G_1_Q;
  wire n_IC12309_C_P_2;
  wire n_IC12309__bpl3_c0_1_C_P_2;
  wire n_IC12309__bpl3_c0_2_C_P_2;
  wire n_IC12309__bpl3_c0_3_C_P_2;
  wire n_IC12309__bpl3_c0_4_C_P_2;
  wire n_IC12309__bpl3_c0_5_C_P_2;
  wire n_IC12309__bpl3_c0_6_C_P_2;
  wire n_IC12309__bpl3_c0_7_C_P_2;
  wire n_IC12310__bpl3_c0_1_C_P_1;
  wire n_IC12310__bpl3_c0_2_C_P_1;
  wire n_IC12310__bpl3_c0_3_C_P_1;
  wire n_IC12310__bpl3_c0_4_C_P_1;
  wire n_IC12310__bpl3_c0_5_C_P_1;
  wire n_IC12310__bpl3_c0_6_C_P_1;
  wire n_IC12310__bpl3_c0_7_C_P_1;
  wire n_IC12311__bpl3_c0_1_C_P_1;
  wire n_IC12311__bpl3_c0_2_C_P_1;
  wire n_IC12311__bpl3_c0_3_C_P_1;
  wire n_IC12311__bpl3_c0_4_C_P_1;
  wire n_IC12311__bpl3_c0_5_C_P_1;
  wire n_IC12311__bpl3_c0_6_C_P_1;
  wire n_IC12311__bpl3_c0_7_C_P_1;
  wire n_IC12312_G_1_Q;
  wire n_IC12312__bpl3_c0_1_G_1_Q;
  wire n_IC12312__bpl3_c0_2_G_1_Q;
  wire n_IC12312__bpl3_c0_3_G_1_Q;
  wire n_IC12312__bpl3_c0_4_G_1_Q;
  wire n_IC12312__bpl3_c0_5_G_1_Q;
  wire n_IC12312__bpl3_c0_6_G_1_Q;
  wire n_IC12312__bpl3_c0_7_G_1_Q;
  wire n_IC12314_G_1_Q;
  wire n_IC12314__bpl3_c1_1_G_1_Q;
  wire n_IC12314__bpl3_c1_2_G_1_Q;
  wire n_IC12314__bpl3_c1_3_G_1_Q;
  wire n_IC12314__bpl3_c1_4_G_1_Q;
  wire n_IC12314__bpl3_c1_5_G_1_Q;
  wire n_IC12314__bpl3_c1_6_G_1_Q;
  wire n_IC12314__bpl3_c1_7_G_1_Q;
  wire n_IC12315_G_1_Q;
  wire n_IC12315__bpl3_c1_1_G_1_Q;
  wire n_IC12315__bpl3_c1_2_G_1_Q;
  wire n_IC12315__bpl3_c1_3_G_1_Q;
  wire n_IC12315__bpl3_c1_4_G_1_Q;
  wire n_IC12315__bpl3_c1_5_G_1_Q;
  wire n_IC12315__bpl3_c1_6_G_1_Q;
  wire n_IC12315__bpl3_c1_7_G_1_Q;
  wire n_IC12316_C_P_2;
  wire n_IC12316__bpl3_c1_1_C_P_2;
  wire n_IC12316__bpl3_c1_2_C_P_2;
  wire n_IC12316__bpl3_c1_3_C_P_2;
  wire n_IC12316__bpl3_c1_4_C_P_2;
  wire n_IC12316__bpl3_c1_5_C_P_2;
  wire n_IC12316__bpl3_c1_6_C_P_2;
  wire n_IC12316__bpl3_c1_7_C_P_2;
  wire n_IC12319_G_1_Q;
  wire n_IC12319__bpl3_c1_1_G_1_Q;
  wire n_IC12319__bpl3_c1_2_G_1_Q;
  wire n_IC12319__bpl3_c1_3_G_1_Q;
  wire n_IC12319__bpl3_c1_4_G_1_Q;
  wire n_IC12319__bpl3_c1_5_G_1_Q;
  wire n_IC12319__bpl3_c1_6_G_1_Q;
  wire n_IC12319__bpl3_c1_7_G_1_Q;
  wire n_IC12321_G_1_Q;
  wire n_IC12321__bpl2_c0_1_G_1_Q;
  wire n_IC12321__bpl2_c0_2_G_1_Q;
  wire n_IC12321__bpl2_c0_3_G_1_Q;
  wire n_IC12322_G_1_Q;
  wire n_IC12322__bpl2_c0_1_G_1_Q;
  wire n_IC12322__bpl2_c0_2_G_1_Q;
  wire n_IC12322__bpl2_c0_3_G_1_Q;
  wire n_IC12323_C_P_2;
  wire n_IC12323__bpl2_c0_1_C_P_2;
  wire n_IC12323__bpl2_c0_2_C_P_2;
  wire n_IC12323__bpl2_c0_3_C_P_2;
  wire n_IC12324__bpl2_c0_1_C_P_1;
  wire n_IC12324__bpl2_c0_2_C_P_1;
  wire n_IC12324__bpl2_c0_3_C_P_1;
  wire n_IC12325__bpl2_c0_1_C_P_1;
  wire n_IC12325__bpl2_c0_2_C_P_1;
  wire n_IC12325__bpl2_c0_3_C_P_1;
  wire n_IC12326__bpl2_c0_1_C_P_1;
  wire n_IC12326__bpl2_c0_2_C_P_1;
  wire n_IC12326__bpl2_c0_3_C_P_1;
  wire n_IC12327_G_1_Q;
  wire n_IC12327__bpl2_c0_1_G_1_Q;
  wire n_IC12327__bpl2_c0_2_G_1_Q;
  wire n_IC12327__bpl2_c0_3_G_1_Q;
  wire n_IC12329_G_1_Q;
  wire n_IC12329__bpl2_c1_1_G_1_Q;
  wire n_IC12329__bpl2_c1_2_G_1_Q;
  wire n_IC12329__bpl2_c1_3_G_1_Q;
  wire n_IC12330_G_1_Q;
  wire n_IC12330__bpl2_c1_1_G_1_Q;
  wire n_IC12330__bpl2_c1_2_G_1_Q;
  wire n_IC12330__bpl2_c1_3_G_1_Q;
  wire n_IC12331_C_P_2;
  wire n_IC12331__bpl2_c1_1_C_P_2;
  wire n_IC12331__bpl2_c1_2_C_P_2;
  wire n_IC12331__bpl2_c1_3_C_P_2;
  wire n_IC12334__bpl2_c1_1_C_P_1;
  wire n_IC12334__bpl2_c1_2_C_P_1;
  wire n_IC12334__bpl2_c1_3_C_P_1;
  wire n_IC12335_G_1_Q;
  wire n_IC12335__bpl2_c1_1_G_1_Q;
  wire n_IC12335__bpl2_c1_2_G_1_Q;
  wire n_IC12335__bpl2_c1_3_G_1_Q;
  wire n_IC12337_G_1_Q;
  wire n_IC12337__bpl2_c2_1_G_1_Q;
  wire n_IC12337__bpl2_c2_2_G_1_Q;
  wire n_IC12337__bpl2_c2_3_G_1_Q;
  wire n_IC12338_G_1_Q;
  wire n_IC12338__bpl2_c2_1_G_1_Q;
  wire n_IC12338__bpl2_c2_2_G_1_Q;
  wire n_IC12338__bpl2_c2_3_G_1_Q;
  wire n_IC12339_C_P_2;
  wire n_IC12339__bpl2_c2_1_C_P_2;
  wire n_IC12339__bpl2_c2_2_C_P_2;
  wire n_IC12339__bpl2_c2_3_C_P_2;
  wire n_IC12343_G_1_Q;
  wire n_IC12343__bpl2_c2_1_G_1_Q;
  wire n_IC12343__bpl2_c2_2_G_1_Q;
  wire n_IC12343__bpl2_c2_3_G_1_Q;
  wire n_IC12345_G_1_Q;
  wire n_IC12345__bpl2_c3_1_G_1_Q;
  wire n_IC12345__bpl2_c3_2_G_1_Q;
  wire n_IC12345__bpl2_c3_3_G_1_Q;
  wire n_IC12346_G_1_Q;
  wire n_IC12346__bpl2_c3_1_G_1_Q;
  wire n_IC12346__bpl2_c3_2_G_1_Q;
  wire n_IC12346__bpl2_c3_3_G_1_Q;
  wire n_IC12347_C_P_2;
  wire n_IC12347__bpl2_c3_1_C_P_2;
  wire n_IC12347__bpl2_c3_2_C_P_2;
  wire n_IC12347__bpl2_c3_3_C_P_2;
  wire n_IC12351_G_1_Q;
  wire n_IC12351__bpl2_c3_1_G_1_Q;
  wire n_IC12351__bpl2_c3_2_G_1_Q;
  wire n_IC12351__bpl2_c3_3_G_1_Q;
  wire n_IC12366_G_1_Q;
  wire n_IC12366__bpl1_c0_1_G_1_Q;
  wire n_IC12366__bpl1_c0_2_G_1_Q;
  wire n_IC12366__bpl1_c0_3_G_1_Q;
  wire n_IC12367_G_1_Q;
  wire n_IC12367__bpl1_c0_1_G_1_Q;
  wire n_IC12367__bpl1_c0_2_G_1_Q;
  wire n_IC12367__bpl1_c0_3_G_1_Q;
  wire n_IC12368_C_P_2;
  wire n_IC12368__bpl1_c0_1_C_P_2;
  wire n_IC12368__bpl1_c0_2_C_P_2;
  wire n_IC12368__bpl1_c0_3_C_P_2;
  wire n_IC12369__bpl1_c0_1_C_P_1;
  wire n_IC12369__bpl1_c0_2_C_P_1;
  wire n_IC12369__bpl1_c0_3_C_P_1;
  wire n_IC12370__bpl1_c0_1_C_P_1;
  wire n_IC12370__bpl1_c0_2_C_P_1;
  wire n_IC12370__bpl1_c0_3_C_P_1;
  wire n_IC12371__bpl1_c0_1_C_P_1;
  wire n_IC12371__bpl1_c0_2_C_P_1;
  wire n_IC12371__bpl1_c0_3_C_P_1;
  wire n_IC12372_G_1_Q;
  wire n_IC12372__bpl1_c0_1_G_1_Q;
  wire n_IC12372__bpl1_c0_2_G_1_Q;
  wire n_IC12372__bpl1_c0_3_G_1_Q;
  wire n_IC12374_G_1_Q;
  wire n_IC12374__bpl1_c1_1_G_1_Q;
  wire n_IC12374__bpl1_c1_2_G_1_Q;
  wire n_IC12374__bpl1_c1_3_G_1_Q;
  wire n_IC12375_G_1_Q;
  wire n_IC12375__bpl1_c1_1_G_1_Q;
  wire n_IC12375__bpl1_c1_2_G_1_Q;
  wire n_IC12375__bpl1_c1_3_G_1_Q;
  wire n_IC12376_C_P_2;
  wire n_IC12376__bpl1_c1_1_C_P_2;
  wire n_IC12376__bpl1_c1_2_C_P_2;
  wire n_IC12376__bpl1_c1_3_C_P_2;
  wire n_IC12379__bpl1_c1_1_C_P_1;
  wire n_IC12379__bpl1_c1_2_C_P_1;
  wire n_IC12379__bpl1_c1_3_C_P_1;
  wire n_IC12380_G_1_Q;
  wire n_IC12380__bpl1_c1_1_G_1_Q;
  wire n_IC12380__bpl1_c1_2_G_1_Q;
  wire n_IC12380__bpl1_c1_3_G_1_Q;
  wire n_IC12382_G_1_Q;
  wire n_IC12382__bpl1_c2_1_G_1_Q;
  wire n_IC12382__bpl1_c2_2_G_1_Q;
  wire n_IC12382__bpl1_c2_3_G_1_Q;
  wire n_IC12383_G_1_Q;
  wire n_IC12383__bpl1_c2_1_G_1_Q;
  wire n_IC12383__bpl1_c2_2_G_1_Q;
  wire n_IC12383__bpl1_c2_3_G_1_Q;
  wire n_IC12384_C_P_2;
  wire n_IC12384__bpl1_c2_1_C_P_2;
  wire n_IC12384__bpl1_c2_2_C_P_2;
  wire n_IC12384__bpl1_c2_3_C_P_2;
  wire n_IC12388_G_1_Q;
  wire n_IC12388__bpl1_c2_1_G_1_Q;
  wire n_IC12388__bpl1_c2_2_G_1_Q;
  wire n_IC12388__bpl1_c2_3_G_1_Q;
  wire n_IC12390_G_1_Q;
  wire n_IC12390__bpl1_c3_1_G_1_Q;
  wire n_IC12390__bpl1_c3_2_G_1_Q;
  wire n_IC12390__bpl1_c3_3_G_1_Q;
  wire n_IC12391_G_1_Q;
  wire n_IC12391__bpl1_c3_1_G_1_Q;
  wire n_IC12391__bpl1_c3_2_G_1_Q;
  wire n_IC12391__bpl1_c3_3_G_1_Q;
  wire n_IC12392_C_P_2;
  wire n_IC12392__bpl1_c3_1_C_P_2;
  wire n_IC12392__bpl1_c3_2_C_P_2;
  wire n_IC12392__bpl1_c3_3_C_P_2;
  wire n_IC12396_G_1_Q;
  wire n_IC12396__bpl1_c3_1_G_1_Q;
  wire n_IC12396__bpl1_c3_2_G_1_Q;
  wire n_IC12396__bpl1_c3_3_G_1_Q;
  wire n_IC12398_G_1_Q;
  wire n_IC12398__bpl4_c0_1_G_1_Q;
  wire n_IC12398__bpl4_c0_2_G_1_Q;
  wire n_IC12398__bpl4_c0_3_G_1_Q;
  wire n_IC12398__bpl4_c0_4_G_1_Q;
  wire n_IC12398__bpl4_c0_5_G_1_Q;
  wire n_IC12398__bpl4_c0_6_G_1_Q;
  wire n_IC12398__bpl4_c0_7_G_1_Q;
  wire n_IC12399_G_1_Q;
  wire n_IC12399__bpl4_c0_1_G_1_Q;
  wire n_IC12399__bpl4_c0_2_G_1_Q;
  wire n_IC12399__bpl4_c0_3_G_1_Q;
  wire n_IC12399__bpl4_c0_4_G_1_Q;
  wire n_IC12399__bpl4_c0_5_G_1_Q;
  wire n_IC12399__bpl4_c0_6_G_1_Q;
  wire n_IC12399__bpl4_c0_7_G_1_Q;
  wire n_IC12400_C_P_2;
  wire n_IC12400__bpl4_c0_1_C_P_2;
  wire n_IC12400__bpl4_c0_2_C_P_2;
  wire n_IC12400__bpl4_c0_3_C_P_2;
  wire n_IC12400__bpl4_c0_4_C_P_2;
  wire n_IC12400__bpl4_c0_5_C_P_2;
  wire n_IC12400__bpl4_c0_6_C_P_2;
  wire n_IC12400__bpl4_c0_7_C_P_2;
  wire n_IC12401__bpl4_c0_1_C_P_1;
  wire n_IC12401__bpl4_c0_2_C_P_1;
  wire n_IC12401__bpl4_c0_3_C_P_1;
  wire n_IC12401__bpl4_c0_4_C_P_1;
  wire n_IC12401__bpl4_c0_5_C_P_1;
  wire n_IC12401__bpl4_c0_6_C_P_1;
  wire n_IC12401__bpl4_c0_7_C_P_1;
  wire n_IC12402__bpl4_c0_1_C_P_1;
  wire n_IC12402__bpl4_c0_2_C_P_1;
  wire n_IC12402__bpl4_c0_3_C_P_1;
  wire n_IC12402__bpl4_c0_4_C_P_1;
  wire n_IC12402__bpl4_c0_5_C_P_1;
  wire n_IC12402__bpl4_c0_6_C_P_1;
  wire n_IC12402__bpl4_c0_7_C_P_1;
  wire n_IC12403_G_1_Q;
  wire n_IC12403__bpl4_c0_1_G_1_Q;
  wire n_IC12403__bpl4_c0_2_G_1_Q;
  wire n_IC12403__bpl4_c0_3_G_1_Q;
  wire n_IC12403__bpl4_c0_4_G_1_Q;
  wire n_IC12403__bpl4_c0_5_G_1_Q;
  wire n_IC12403__bpl4_c0_6_G_1_Q;
  wire n_IC12403__bpl4_c0_7_G_1_Q;
  wire n_IC12405_G_1_Q;
  wire n_IC12405__bpl4_c1_1_G_1_Q;
  wire n_IC12405__bpl4_c1_2_G_1_Q;
  wire n_IC12405__bpl4_c1_3_G_1_Q;
  wire n_IC12405__bpl4_c1_4_G_1_Q;
  wire n_IC12405__bpl4_c1_5_G_1_Q;
  wire n_IC12405__bpl4_c1_6_G_1_Q;
  wire n_IC12405__bpl4_c1_7_G_1_Q;
  wire n_IC12406_G_1_Q;
  wire n_IC12406__bpl4_c1_1_G_1_Q;
  wire n_IC12406__bpl4_c1_2_G_1_Q;
  wire n_IC12406__bpl4_c1_3_G_1_Q;
  wire n_IC12406__bpl4_c1_4_G_1_Q;
  wire n_IC12406__bpl4_c1_5_G_1_Q;
  wire n_IC12406__bpl4_c1_6_G_1_Q;
  wire n_IC12406__bpl4_c1_7_G_1_Q;
  wire n_IC12407_C_P_2;
  wire n_IC12407__bpl4_c1_1_C_P_2;
  wire n_IC12407__bpl4_c1_2_C_P_2;
  wire n_IC12407__bpl4_c1_3_C_P_2;
  wire n_IC12407__bpl4_c1_4_C_P_2;
  wire n_IC12407__bpl4_c1_5_C_P_2;
  wire n_IC12407__bpl4_c1_6_C_P_2;
  wire n_IC12407__bpl4_c1_7_C_P_2;
  wire n_IC12410_G_1_Q;
  wire n_IC12410__bpl4_c1_1_G_1_Q;
  wire n_IC12410__bpl4_c1_2_G_1_Q;
  wire n_IC12410__bpl4_c1_3_G_1_Q;
  wire n_IC12410__bpl4_c1_4_G_1_Q;
  wire n_IC12410__bpl4_c1_5_G_1_Q;
  wire n_IC12410__bpl4_c1_6_G_1_Q;
  wire n_IC12410__bpl4_c1_7_G_1_Q;
  wire n_IC12412_G_1_Q;
  wire n_IC12412__bpl6dat_10_G_1_Q;
  wire n_IC12412__bpl6dat_11_G_1_Q;
  wire n_IC12412__bpl6dat_12_G_1_Q;
  wire n_IC12412__bpl6dat_13_G_1_Q;
  wire n_IC12412__bpl6dat_14_G_1_Q;
  wire n_IC12412__bpl6dat_15_G_1_Q;
  wire n_IC12412__bpl6dat_1_G_1_Q;
  wire n_IC12412__bpl6dat_2_G_1_Q;
  wire n_IC12412__bpl6dat_3_G_1_Q;
  wire n_IC12412__bpl6dat_4_G_1_Q;
  wire n_IC12412__bpl6dat_5_G_1_Q;
  wire n_IC12412__bpl6dat_6_G_1_Q;
  wire n_IC12412__bpl6dat_7_G_1_Q;
  wire n_IC12412__bpl6dat_8_G_1_Q;
  wire n_IC12412__bpl6dat_9_G_1_Q;
  wire n_IC12413_G_1_Q;
  wire n_IC12413__bpl6dat_10_G_1_Q;
  wire n_IC12413__bpl6dat_11_G_1_Q;
  wire n_IC12413__bpl6dat_12_G_1_Q;
  wire n_IC12413__bpl6dat_13_G_1_Q;
  wire n_IC12413__bpl6dat_14_G_1_Q;
  wire n_IC12413__bpl6dat_15_G_1_Q;
  wire n_IC12413__bpl6dat_1_G_1_Q;
  wire n_IC12413__bpl6dat_2_G_1_Q;
  wire n_IC12413__bpl6dat_3_G_1_Q;
  wire n_IC12413__bpl6dat_4_G_1_Q;
  wire n_IC12413__bpl6dat_5_G_1_Q;
  wire n_IC12413__bpl6dat_6_G_1_Q;
  wire n_IC12413__bpl6dat_7_G_1_Q;
  wire n_IC12413__bpl6dat_8_G_1_Q;
  wire n_IC12413__bpl6dat_9_G_1_Q;
  wire n_IC12414_C_P_2;
  wire n_IC12414__bpl6dat_10_C_P_2;
  wire n_IC12414__bpl6dat_11_C_P_2;
  wire n_IC12414__bpl6dat_12_C_P_2;
  wire n_IC12414__bpl6dat_13_C_P_2;
  wire n_IC12414__bpl6dat_14_C_P_2;
  wire n_IC12414__bpl6dat_15_C_P_2;
  wire n_IC12414__bpl6dat_1_C_P_2;
  wire n_IC12414__bpl6dat_2_C_P_2;
  wire n_IC12414__bpl6dat_3_C_P_2;
  wire n_IC12414__bpl6dat_4_C_P_2;
  wire n_IC12414__bpl6dat_5_C_P_2;
  wire n_IC12414__bpl6dat_6_C_P_2;
  wire n_IC12414__bpl6dat_7_C_P_2;
  wire n_IC12414__bpl6dat_8_C_P_2;
  wire n_IC12414__bpl6dat_9_C_P_2;
  wire n_IC12415__bpl6dat_10_C_P_2;
  wire n_IC12415__bpl6dat_11_C_P_2;
  wire n_IC12415__bpl6dat_12_C_P_2;
  wire n_IC12415__bpl6dat_13_C_P_2;
  wire n_IC12415__bpl6dat_14_C_P_2;
  wire n_IC12415__bpl6dat_15_C_P_2;
  wire n_IC12415__bpl6dat_1_C_P_2;
  wire n_IC12415__bpl6dat_2_C_P_2;
  wire n_IC12415__bpl6dat_3_C_P_2;
  wire n_IC12415__bpl6dat_4_C_P_2;
  wire n_IC12415__bpl6dat_5_C_P_2;
  wire n_IC12415__bpl6dat_6_C_P_2;
  wire n_IC12415__bpl6dat_7_C_P_2;
  wire n_IC12415__bpl6dat_8_C_P_2;
  wire n_IC12415__bpl6dat_9_C_P_2;
  wire n_IC12416_G_1_Q;
  wire n_IC12416__bpl6dat_10_G_1_Q;
  wire n_IC12416__bpl6dat_11_G_1_Q;
  wire n_IC12416__bpl6dat_12_G_1_Q;
  wire n_IC12416__bpl6dat_13_G_1_Q;
  wire n_IC12416__bpl6dat_14_G_1_Q;
  wire n_IC12416__bpl6dat_15_G_1_Q;
  wire n_IC12416__bpl6dat_1_G_1_Q;
  wire n_IC12416__bpl6dat_2_G_1_Q;
  wire n_IC12416__bpl6dat_3_G_1_Q;
  wire n_IC12416__bpl6dat_4_G_1_Q;
  wire n_IC12416__bpl6dat_5_G_1_Q;
  wire n_IC12416__bpl6dat_6_G_1_Q;
  wire n_IC12416__bpl6dat_7_G_1_Q;
  wire n_IC12416__bpl6dat_8_G_1_Q;
  wire n_IC12416__bpl6dat_9_G_1_Q;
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
  latch_d IC12301_G_1(.d(D0in), .c(cBPL5DAT), .q(n_IC12301_G_1_Q)); // IC12301.G$1 @(142.24,-447.04)
  latch_d IC12302_G_1(.d(n_IC12301_G_1_Q), .c(BPL_LDAT), .q(n_IC12302_G_1_Q)); // IC12302.G$1 @(160.02,-447.04)
  tranif1 IC12303_C(n_IC12302_G_1_Q, n_IC12303_C_P_2, BPL5_LD); // IC12303.C @(180.34,-447.04)
  tranif1 IC12304_C(n_IC12303_C_P_2, gnd, BPL5_SH); // IC12304.C @(205.74,-447.04)
  latch_d IC12305_G_1(.d(n_IC12303_C_P_2), .c(vcc), .q(n_IC12305_G_1_Q)); // IC12305.G$1 @(195.58,-462.28)
  latch_d IC12306_G_1(.d(n_IC12305_G_1_Q), .c(C7M1), .q(n_IC12304__bpl5dat_1_C_P_2)); // IC12306.G$1 @(195.58,-480.06) (clock C7M2 as drawn, see fixups)
  latch_d IC12307_G_1(.d(D0in), .c(cBPL3DAT), .q(n_IC12307_G_1_Q)); // IC12307.G$1 @(-416.56,-447.04)
  latch_d IC12308_G_1(.d(n_IC12307_G_1_Q), .c(BPL_LDAT), .q(n_IC12308_G_1_Q)); // IC12308.G$1 @(-398.78,-447.04)
  tranif1 IC12309_C(n_IC12308_G_1_Q, n_IC12309_C_P_2, BPL3_LD); // IC12309.C @(-370.84,-457.2)
  tranif1 IC12310_C(gnd, n_IC12309_C_P_2, BPL5_SH); // IC12310.C @(-350.52,-457.2)
  tranif1 IC12311_C(gnd, n_IC12309_C_P_2, BPL3_SH); // IC12311.C @(-330.2,-457.2)
  latch_d IC12312_G_1(.d(n_IC12309_C_P_2), .c(vcc), .q(n_IC12312_G_1_Q)); // IC12312.G$1 @(-375.92,-480.06)
  latch_d IC12313_G_1(.d(n_IC12312_G_1_Q), .c(C7M1), .q(n_IC12311__bpl3_c0_7_C_P_1)); // IC12313.G$1 @(-375.92,-497.84) (clock C7M2 as drawn, see fixups)
  latch_d IC12314_G_1(.d(D1in), .c(cBPL3DAT), .q(n_IC12314_G_1_Q)); // IC12314.G$1 @(-281.94,-447.04)
  latch_d IC12315_G_1(.d(n_IC12314_G_1_Q), .c(BPL_LDAT), .q(n_IC12315_G_1_Q)); // IC12315.G$1 @(-264.16,-447.04)
  tranif1 IC12316_C(n_IC12315_G_1_Q, n_IC12316_C_P_2, BPL3_LD); // IC12316.C @(-236.22,-457.2)
  tranif1 IC12317_C(n_IC12311__bpl3_c0_7_C_P_1, n_IC12316_C_P_2, BPL5_SH); // IC12317.C @(-215.9,-457.2)
  tranif1 IC12318_C(gnd, n_IC12316_C_P_2, BPL3_SH); // IC12318.C @(-195.58,-457.2)
  latch_d IC12319_G_1(.d(n_IC12316_C_P_2), .c(vcc), .q(n_IC12319_G_1_Q)); // IC12319.G$1 @(-241.3,-480.06)
  latch_d IC12320_G_1(.d(n_IC12319_G_1_Q), .c(C7M1), .q(n_IC12310__bpl3_c0_7_C_P_1)); // IC12320.G$1 @(-241.3,-497.84) (clock C7M2 as drawn, see fixups)
  latch_d IC12321_G_1(.d(D0in), .c(cBPL2DAT), .q(n_IC12321_G_1_Q)); // IC12321.G$1 @(-1041.4,-469.9)
  latch_d IC12322_G_1(.d(n_IC12321_G_1_Q), .c(BPL_LDAT), .q(n_IC12322_G_1_Q)); // IC12322.G$1 @(-1023.62,-469.9)
  tranif1 IC12323_C(n_IC12322_G_1_Q, n_IC12323_C_P_2, BPL2_LD); // IC12323.C @(-995.68,-480.06)
  tranif1 IC12324_C(gnd, n_IC12323_C_P_2, BPL6_SH); // IC12324.C @(-975.36,-480.06)
  tranif1 IC12325_C(gnd, n_IC12323_C_P_2, BPL4_SH); // IC12325.C @(-955.04,-480.06)
  tranif1 IC12326_C(gnd, n_IC12323_C_P_2, BPL2_SH); // IC12326.C @(-934.72,-480.06)
  latch_d IC12327_G_1(.d(n_IC12323_C_P_2), .c(vcc), .q(n_IC12327_G_1_Q)); // IC12327.G$1 @(-1000.76,-502.92)
  latch_d IC12328_G_1(.d(n_IC12327_G_1_Q), .c(C7M1), .q(n_IC12326__bpl2_c0_3_C_P_1)); // IC12328.G$1 @(-1000.76,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12329_G_1(.d(D1in), .c(cBPL2DAT), .q(n_IC12329_G_1_Q)); // IC12329.G$1 @(-886.46,-469.9)
  latch_d IC12330_G_1(.d(n_IC12329_G_1_Q), .c(BPL_LDAT), .q(n_IC12330_G_1_Q)); // IC12330.G$1 @(-868.68,-469.9)
  tranif1 IC12331_C(n_IC12330_G_1_Q, n_IC12331_C_P_2, BPL2_LD); // IC12331.C @(-840.74,-480.06)
  tranif1 IC12332_C(n_IC12326__bpl2_c0_3_C_P_1, n_IC12331_C_P_2, BPL6_SH); // IC12332.C @(-820.42,-480.06)
  tranif1 IC12333_C(gnd, n_IC12331_C_P_2, BPL4_SH); // IC12333.C @(-800.1,-480.06)
  tranif1 IC12334_C(gnd, n_IC12331_C_P_2, BPL2_SH); // IC12334.C @(-779.78,-480.06)
  latch_d IC12335_G_1(.d(n_IC12331_C_P_2), .c(vcc), .q(n_IC12335_G_1_Q)); // IC12335.G$1 @(-845.82,-502.92)
  latch_d IC12336_G_1(.d(n_IC12335_G_1_Q), .c(C7M1), .q(n_IC12334__bpl2_c1_3_C_P_1)); // IC12336.G$1 @(-845.82,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12337_G_1(.d(D2in), .c(cBPL2DAT), .q(n_IC12337_G_1_Q)); // IC12337.G$1 @(-731.52,-469.9)
  latch_d IC12338_G_1(.d(n_IC12337_G_1_Q), .c(BPL_LDAT), .q(n_IC12338_G_1_Q)); // IC12338.G$1 @(-713.74,-469.9)
  tranif1 IC12339_C(n_IC12338_G_1_Q, n_IC12339_C_P_2, BPL2_LD); // IC12339.C @(-685.8,-480.06)
  tranif1 IC12340_C(n_IC12334__bpl2_c1_3_C_P_1, n_IC12339_C_P_2, BPL6_SH); // IC12340.C @(-665.48,-480.06)
  tranif1 IC12341_C(n_IC12326__bpl2_c0_3_C_P_1, n_IC12339_C_P_2, BPL4_SH); // IC12341.C @(-645.16,-480.06)
  tranif1 IC12342_C(gnd, n_IC12339_C_P_2, BPL2_SH); // IC12342.C @(-624.84,-480.06)
  latch_d IC12343_G_1(.d(n_IC12339_C_P_2), .c(vcc), .q(n_IC12343_G_1_Q)); // IC12343.G$1 @(-690.88,-502.92)
  latch_d IC12344_G_1(.d(n_IC12343_G_1_Q), .c(C7M1), .q(n_IC12325__bpl2_c0_3_C_P_1)); // IC12344.G$1 @(-690.88,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12345_G_1(.d(D3in), .c(cBPL2DAT), .q(n_IC12345_G_1_Q)); // IC12345.G$1 @(-576.58,-469.9)
  latch_d IC12346_G_1(.d(n_IC12345_G_1_Q), .c(BPL_LDAT), .q(n_IC12346_G_1_Q)); // IC12346.G$1 @(-558.8,-469.9)
  tranif1 IC12347_C(n_IC12346_G_1_Q, n_IC12347_C_P_2, BPL2_LD); // IC12347.C @(-530.86,-480.06)
  tranif1 IC12348_C(n_IC12325__bpl2_c0_3_C_P_1, n_IC12347_C_P_2, BPL6_SH); // IC12348.C @(-510.54,-480.06)
  tranif1 IC12349_C(n_IC12334__bpl2_c1_3_C_P_1, n_IC12347_C_P_2, BPL4_SH); // IC12349.C @(-490.22,-480.06)
  tranif1 IC12350_C(gnd, n_IC12347_C_P_2, BPL2_SH); // IC12350.C @(-469.9,-480.06)
  latch_d IC12351_G_1(.d(n_IC12347_C_P_2), .c(vcc), .q(n_IC12351_G_1_Q)); // IC12351.G$1 @(-535.94,-502.92)
  latch_d IC12352_G_1(.d(n_IC12351_G_1_Q), .c(C7M1), .q(n_IC12324__bpl2_c0_3_C_P_1)); // IC12352.G$1 @(-535.94,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12366_G_1(.d(D0in), .c(cBPL1DAT), .q(n_IC12366_G_1_Q)); // IC12366.G$1 @(-1666.24,-469.9)
  latch_d IC12367_G_1(.d(n_IC12366_G_1_Q), .c(BPL_LDAT), .q(n_IC12367_G_1_Q)); // IC12367.G$1 @(-1648.46,-469.9)
  tranif1 IC12368_C(n_IC12367_G_1_Q, n_IC12368_C_P_2, BPL1_LD); // IC12368.C @(-1620.52,-480.06)
  tranif1 IC12369_C(gnd, n_IC12368_C_P_2, BPL5_SH); // IC12369.C @(-1600.2,-480.06)
  tranif1 IC12370_C(gnd, n_IC12368_C_P_2, BPL3_SH); // IC12370.C @(-1579.88,-480.06)
  tranif1 IC12371_C(gnd, n_IC12368_C_P_2, BPL1_SH); // IC12371.C @(-1559.56,-480.06)
  latch_d IC12372_G_1(.d(n_IC12368_C_P_2), .c(vcc), .q(n_IC12372_G_1_Q)); // IC12372.G$1 @(-1625.6,-502.92)
  latch_d IC12373_G_1(.d(n_IC12372_G_1_Q), .c(C7M1), .q(n_IC12371__bpl1_c0_3_C_P_1)); // IC12373.G$1 @(-1625.6,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12374_G_1(.d(D1in), .c(cBPL1DAT), .q(n_IC12374_G_1_Q)); // IC12374.G$1 @(-1511.3,-469.9)
  latch_d IC12375_G_1(.d(n_IC12374_G_1_Q), .c(BPL_LDAT), .q(n_IC12375_G_1_Q)); // IC12375.G$1 @(-1493.52,-469.9)
  tranif1 IC12376_C(n_IC12375_G_1_Q, n_IC12376_C_P_2, BPL1_LD); // IC12376.C @(-1465.58,-480.06)
  tranif1 IC12377_C(n_IC12371__bpl1_c0_3_C_P_1, n_IC12376_C_P_2, BPL5_SH); // IC12377.C @(-1445.26,-480.06)
  tranif1 IC12378_C(gnd, n_IC12376_C_P_2, BPL3_SH); // IC12378.C @(-1424.94,-480.06)
  tranif1 IC12379_C(gnd, n_IC12376_C_P_2, BPL1_SH); // IC12379.C @(-1404.62,-480.06)
  latch_d IC12380_G_1(.d(n_IC12376_C_P_2), .c(vcc), .q(n_IC12380_G_1_Q)); // IC12380.G$1 @(-1470.66,-502.92)
  latch_d IC12381_G_1(.d(n_IC12380_G_1_Q), .c(C7M1), .q(n_IC12379__bpl1_c1_3_C_P_1)); // IC12381.G$1 @(-1470.66,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12382_G_1(.d(D2in), .c(cBPL1DAT), .q(n_IC12382_G_1_Q)); // IC12382.G$1 @(-1356.36,-469.9)
  latch_d IC12383_G_1(.d(n_IC12382_G_1_Q), .c(BPL_LDAT), .q(n_IC12383_G_1_Q)); // IC12383.G$1 @(-1338.58,-469.9)
  tranif1 IC12384_C(n_IC12383_G_1_Q, n_IC12384_C_P_2, BPL1_LD); // IC12384.C @(-1310.64,-480.06)
  tranif1 IC12385_C(n_IC12379__bpl1_c1_3_C_P_1, n_IC12384_C_P_2, BPL5_SH); // IC12385.C @(-1290.32,-480.06)
  tranif1 IC12386_C(n_IC12371__bpl1_c0_3_C_P_1, n_IC12384_C_P_2, BPL3_SH); // IC12386.C @(-1270,-480.06)
  tranif1 IC12387_C(gnd, n_IC12384_C_P_2, BPL1_SH); // IC12387.C @(-1249.68,-480.06)
  latch_d IC12388_G_1(.d(n_IC12384_C_P_2), .c(vcc), .q(n_IC12388_G_1_Q)); // IC12388.G$1 @(-1315.72,-502.92)
  latch_d IC12389_G_1(.d(n_IC12388_G_1_Q), .c(C7M1), .q(n_IC12370__bpl1_c0_3_C_P_1)); // IC12389.G$1 @(-1315.72,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12390_G_1(.d(D3in), .c(cBPL1DAT), .q(n_IC12390_G_1_Q)); // IC12390.G$1 @(-1201.42,-469.9)
  latch_d IC12391_G_1(.d(n_IC12390_G_1_Q), .c(BPL_LDAT), .q(n_IC12391_G_1_Q)); // IC12391.G$1 @(-1183.64,-469.9)
  tranif1 IC12392_C(n_IC12391_G_1_Q, n_IC12392_C_P_2, BPL1_LD); // IC12392.C @(-1155.7,-480.06)
  tranif1 IC12393_C(n_IC12370__bpl1_c0_3_C_P_1, n_IC12392_C_P_2, BPL5_SH); // IC12393.C @(-1135.38,-480.06)
  tranif1 IC12394_C(n_IC12379__bpl1_c1_3_C_P_1, n_IC12392_C_P_2, BPL3_SH); // IC12394.C @(-1115.06,-480.06)
  tranif1 IC12395_C(gnd, n_IC12392_C_P_2, BPL1_SH); // IC12395.C @(-1094.74,-480.06)
  latch_d IC12396_G_1(.d(n_IC12392_C_P_2), .c(vcc), .q(n_IC12396_G_1_Q)); // IC12396.G$1 @(-1160.78,-502.92)
  latch_d IC12397_G_1(.d(n_IC12396_G_1_Q), .c(C7M1), .q(n_IC12369__bpl1_c0_3_C_P_1)); // IC12397.G$1 @(-1160.78,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12398_G_1(.d(D0in), .c(cBPL4DAT), .q(n_IC12398_G_1_Q)); // IC12398.G$1 @(-142.24,-447.04)
  latch_d IC12399_G_1(.d(n_IC12398_G_1_Q), .c(BPL_LDAT), .q(n_IC12399_G_1_Q)); // IC12399.G$1 @(-124.46,-447.04)
  tranif1 IC12400_C(n_IC12399_G_1_Q, n_IC12400_C_P_2, BPL4_LD); // IC12400.C @(-96.52,-457.2)
  tranif1 IC12401_C(gnd, n_IC12400_C_P_2, BPL6_SH); // IC12401.C @(-76.2,-457.2)
  tranif1 IC12402_C(gnd, n_IC12400_C_P_2, BPL4_SH); // IC12402.C @(-55.88,-457.2)
  latch_d IC12403_G_1(.d(n_IC12400_C_P_2), .c(vcc), .q(n_IC12403_G_1_Q)); // IC12403.G$1 @(-101.6,-480.06)
  latch_d IC12404_G_1(.d(n_IC12403_G_1_Q), .c(C7M1), .q(n_IC12402__bpl4_c0_7_C_P_1)); // IC12404.G$1 @(-101.6,-497.84) (clock C7M2 as drawn, see fixups)
  latch_d IC12405_G_1(.d(D1in), .c(cBPL4DAT), .q(n_IC12405_G_1_Q)); // IC12405.G$1 @(-7.62,-447.04)
  latch_d IC12406_G_1(.d(n_IC12405_G_1_Q), .c(BPL_LDAT), .q(n_IC12406_G_1_Q)); // IC12406.G$1 @(10.16,-447.04)
  tranif1 IC12407_C(n_IC12406_G_1_Q, n_IC12407_C_P_2, BPL4_LD); // IC12407.C @(38.1,-457.2)
  tranif1 IC12408_C(n_IC12402__bpl4_c0_7_C_P_1, n_IC12407_C_P_2, BPL6_SH); // IC12408.C @(58.42,-457.2)
  tranif1 IC12409_C(gnd, n_IC12407_C_P_2, BPL4_SH); // IC12409.C @(78.74,-457.2)
  latch_d IC12410_G_1(.d(n_IC12407_C_P_2), .c(vcc), .q(n_IC12410_G_1_Q)); // IC12410.G$1 @(33.02,-480.06)
  latch_d IC12411_G_1(.d(n_IC12410_G_1_Q), .c(C7M1), .q(n_IC12401__bpl4_c0_7_C_P_1)); // IC12411.G$1 @(33.02,-497.84) (clock C7M2 as drawn, see fixups)
  latch_d IC12412_G_1(.d(D0in), .c(cBPL6DAT), .q(n_IC12412_G_1_Q)); // IC12412.G$1 @(269.24,-447.04)
  latch_d IC12413_G_1(.d(n_IC12412_G_1_Q), .c(BPL_LDAT), .q(n_IC12413_G_1_Q)); // IC12413.G$1 @(287.02,-447.04)
  tranif1 IC12414_C(n_IC12413_G_1_Q, n_IC12414_C_P_2, BPL6_LD); // IC12414.C @(307.34,-447.04)
  tranif1 IC12415_C(n_IC12414_C_P_2, gnd, BPL6_SH); // IC12415.C @(332.74,-447.04)
  latch_d IC12416_G_1(.d(n_IC12414_C_P_2), .c(vcc), .q(n_IC12416_G_1_Q)); // IC12416.G$1 @(322.58,-462.28)
  latch_d IC12417_G_1(.d(n_IC12416_G_1_Q), .c(C7M1), .q(n_IC12415__bpl6dat_1_C_P_2)); // IC12417.G$1 @(322.58,-480.06) (clock C7M2 as drawn, see fixups)
  latch_d IC12301__bpl5dat_1_G_1(.d(D1in), .c(cBPL5DAT), .q(n_IC12301__bpl5dat_1_G_1_Q)); // IC12301__bpl5dat_1.G$1 @(142.24,-447.04)
  latch_d IC12301__bpl5dat_10_G_1(.d(D10in), .c(cBPL5DAT), .q(n_IC12301__bpl5dat_10_G_1_Q)); // IC12301__bpl5dat_10.G$1 @(142.24,-447.04)
  latch_d IC12301__bpl5dat_11_G_1(.d(D11in), .c(cBPL5DAT), .q(n_IC12301__bpl5dat_11_G_1_Q)); // IC12301__bpl5dat_11.G$1 @(142.24,-447.04)
  latch_d IC12301__bpl5dat_12_G_1(.d(D12in), .c(cBPL5DAT), .q(n_IC12301__bpl5dat_12_G_1_Q)); // IC12301__bpl5dat_12.G$1 @(142.24,-447.04)
  latch_d IC12301__bpl5dat_13_G_1(.d(D13in), .c(cBPL5DAT), .q(n_IC12301__bpl5dat_13_G_1_Q)); // IC12301__bpl5dat_13.G$1 @(142.24,-447.04)
  latch_d IC12301__bpl5dat_14_G_1(.d(D14in), .c(cBPL5DAT), .q(n_IC12301__bpl5dat_14_G_1_Q)); // IC12301__bpl5dat_14.G$1 @(142.24,-447.04)
  latch_d IC12301__bpl5dat_15_G_1(.d(D15in), .c(cBPL5DAT), .q(n_IC12301__bpl5dat_15_G_1_Q)); // IC12301__bpl5dat_15.G$1 @(142.24,-447.04)
  latch_d IC12301__bpl5dat_2_G_1(.d(D2in), .c(cBPL5DAT), .q(n_IC12301__bpl5dat_2_G_1_Q)); // IC12301__bpl5dat_2.G$1 @(142.24,-447.04)
  latch_d IC12301__bpl5dat_3_G_1(.d(D3in), .c(cBPL5DAT), .q(n_IC12301__bpl5dat_3_G_1_Q)); // IC12301__bpl5dat_3.G$1 @(142.24,-447.04)
  latch_d IC12301__bpl5dat_4_G_1(.d(D4in), .c(cBPL5DAT), .q(n_IC12301__bpl5dat_4_G_1_Q)); // IC12301__bpl5dat_4.G$1 @(142.24,-447.04)
  latch_d IC12301__bpl5dat_5_G_1(.d(D5in), .c(cBPL5DAT), .q(n_IC12301__bpl5dat_5_G_1_Q)); // IC12301__bpl5dat_5.G$1 @(142.24,-447.04)
  latch_d IC12301__bpl5dat_6_G_1(.d(D6in), .c(cBPL5DAT), .q(n_IC12301__bpl5dat_6_G_1_Q)); // IC12301__bpl5dat_6.G$1 @(142.24,-447.04)
  latch_d IC12301__bpl5dat_7_G_1(.d(D7in), .c(cBPL5DAT), .q(n_IC12301__bpl5dat_7_G_1_Q)); // IC12301__bpl5dat_7.G$1 @(142.24,-447.04)
  latch_d IC12301__bpl5dat_8_G_1(.d(D8in), .c(cBPL5DAT), .q(n_IC12301__bpl5dat_8_G_1_Q)); // IC12301__bpl5dat_8.G$1 @(142.24,-447.04)
  latch_d IC12301__bpl5dat_9_G_1(.d(D9in), .c(cBPL5DAT), .q(n_IC12301__bpl5dat_9_G_1_Q)); // IC12301__bpl5dat_9.G$1 @(142.24,-447.04)
  latch_d IC12302__bpl5dat_1_G_1(.d(n_IC12301__bpl5dat_1_G_1_Q), .c(BPL_LDAT), .q(n_IC12302__bpl5dat_1_G_1_Q)); // IC12302__bpl5dat_1.G$1 @(160.02,-447.04)
  latch_d IC12302__bpl5dat_10_G_1(.d(n_IC12301__bpl5dat_10_G_1_Q), .c(BPL_LDAT), .q(n_IC12302__bpl5dat_10_G_1_Q)); // IC12302__bpl5dat_10.G$1 @(160.02,-447.04)
  latch_d IC12302__bpl5dat_11_G_1(.d(n_IC12301__bpl5dat_11_G_1_Q), .c(BPL_LDAT), .q(n_IC12302__bpl5dat_11_G_1_Q)); // IC12302__bpl5dat_11.G$1 @(160.02,-447.04)
  latch_d IC12302__bpl5dat_12_G_1(.d(n_IC12301__bpl5dat_12_G_1_Q), .c(BPL_LDAT), .q(n_IC12302__bpl5dat_12_G_1_Q)); // IC12302__bpl5dat_12.G$1 @(160.02,-447.04)
  latch_d IC12302__bpl5dat_13_G_1(.d(n_IC12301__bpl5dat_13_G_1_Q), .c(BPL_LDAT), .q(n_IC12302__bpl5dat_13_G_1_Q)); // IC12302__bpl5dat_13.G$1 @(160.02,-447.04)
  latch_d IC12302__bpl5dat_14_G_1(.d(n_IC12301__bpl5dat_14_G_1_Q), .c(BPL_LDAT), .q(n_IC12302__bpl5dat_14_G_1_Q)); // IC12302__bpl5dat_14.G$1 @(160.02,-447.04)
  latch_d IC12302__bpl5dat_15_G_1(.d(n_IC12301__bpl5dat_15_G_1_Q), .c(BPL_LDAT), .q(n_IC12302__bpl5dat_15_G_1_Q)); // IC12302__bpl5dat_15.G$1 @(160.02,-447.04)
  latch_d IC12302__bpl5dat_2_G_1(.d(n_IC12301__bpl5dat_2_G_1_Q), .c(BPL_LDAT), .q(n_IC12302__bpl5dat_2_G_1_Q)); // IC12302__bpl5dat_2.G$1 @(160.02,-447.04)
  latch_d IC12302__bpl5dat_3_G_1(.d(n_IC12301__bpl5dat_3_G_1_Q), .c(BPL_LDAT), .q(n_IC12302__bpl5dat_3_G_1_Q)); // IC12302__bpl5dat_3.G$1 @(160.02,-447.04)
  latch_d IC12302__bpl5dat_4_G_1(.d(n_IC12301__bpl5dat_4_G_1_Q), .c(BPL_LDAT), .q(n_IC12302__bpl5dat_4_G_1_Q)); // IC12302__bpl5dat_4.G$1 @(160.02,-447.04)
  latch_d IC12302__bpl5dat_5_G_1(.d(n_IC12301__bpl5dat_5_G_1_Q), .c(BPL_LDAT), .q(n_IC12302__bpl5dat_5_G_1_Q)); // IC12302__bpl5dat_5.G$1 @(160.02,-447.04)
  latch_d IC12302__bpl5dat_6_G_1(.d(n_IC12301__bpl5dat_6_G_1_Q), .c(BPL_LDAT), .q(n_IC12302__bpl5dat_6_G_1_Q)); // IC12302__bpl5dat_6.G$1 @(160.02,-447.04)
  latch_d IC12302__bpl5dat_7_G_1(.d(n_IC12301__bpl5dat_7_G_1_Q), .c(BPL_LDAT), .q(n_IC12302__bpl5dat_7_G_1_Q)); // IC12302__bpl5dat_7.G$1 @(160.02,-447.04)
  latch_d IC12302__bpl5dat_8_G_1(.d(n_IC12301__bpl5dat_8_G_1_Q), .c(BPL_LDAT), .q(n_IC12302__bpl5dat_8_G_1_Q)); // IC12302__bpl5dat_8.G$1 @(160.02,-447.04)
  latch_d IC12302__bpl5dat_9_G_1(.d(n_IC12301__bpl5dat_9_G_1_Q), .c(BPL_LDAT), .q(n_IC12302__bpl5dat_9_G_1_Q)); // IC12302__bpl5dat_9.G$1 @(160.02,-447.04)
  tranif1 IC12303__bpl5dat_1_C(n_IC12302__bpl5dat_1_G_1_Q, n_IC12303__bpl5dat_1_C_P_2, BPL5_LD); // IC12303__bpl5dat_1.C @(180.34,-447.04)
  tranif1 IC12303__bpl5dat_10_C(n_IC12302__bpl5dat_10_G_1_Q, n_IC12303__bpl5dat_10_C_P_2, BPL5_LD); // IC12303__bpl5dat_10.C @(180.34,-447.04)
  tranif1 IC12303__bpl5dat_11_C(n_IC12302__bpl5dat_11_G_1_Q, n_IC12303__bpl5dat_11_C_P_2, BPL5_LD); // IC12303__bpl5dat_11.C @(180.34,-447.04)
  tranif1 IC12303__bpl5dat_12_C(n_IC12302__bpl5dat_12_G_1_Q, n_IC12303__bpl5dat_12_C_P_2, BPL5_LD); // IC12303__bpl5dat_12.C @(180.34,-447.04)
  tranif1 IC12303__bpl5dat_13_C(n_IC12302__bpl5dat_13_G_1_Q, n_IC12303__bpl5dat_13_C_P_2, BPL5_LD); // IC12303__bpl5dat_13.C @(180.34,-447.04)
  tranif1 IC12303__bpl5dat_14_C(n_IC12302__bpl5dat_14_G_1_Q, n_IC12303__bpl5dat_14_C_P_2, BPL5_LD); // IC12303__bpl5dat_14.C @(180.34,-447.04)
  tranif1 IC12303__bpl5dat_15_C(n_IC12302__bpl5dat_15_G_1_Q, n_IC12303__bpl5dat_15_C_P_2, BPL5_LD); // IC12303__bpl5dat_15.C @(180.34,-447.04)
  tranif1 IC12303__bpl5dat_2_C(n_IC12302__bpl5dat_2_G_1_Q, n_IC12303__bpl5dat_2_C_P_2, BPL5_LD); // IC12303__bpl5dat_2.C @(180.34,-447.04)
  tranif1 IC12303__bpl5dat_3_C(n_IC12302__bpl5dat_3_G_1_Q, n_IC12303__bpl5dat_3_C_P_2, BPL5_LD); // IC12303__bpl5dat_3.C @(180.34,-447.04)
  tranif1 IC12303__bpl5dat_4_C(n_IC12302__bpl5dat_4_G_1_Q, n_IC12303__bpl5dat_4_C_P_2, BPL5_LD); // IC12303__bpl5dat_4.C @(180.34,-447.04)
  tranif1 IC12303__bpl5dat_5_C(n_IC12302__bpl5dat_5_G_1_Q, n_IC12303__bpl5dat_5_C_P_2, BPL5_LD); // IC12303__bpl5dat_5.C @(180.34,-447.04)
  tranif1 IC12303__bpl5dat_6_C(n_IC12302__bpl5dat_6_G_1_Q, n_IC12303__bpl5dat_6_C_P_2, BPL5_LD); // IC12303__bpl5dat_6.C @(180.34,-447.04)
  tranif1 IC12303__bpl5dat_7_C(n_IC12302__bpl5dat_7_G_1_Q, n_IC12303__bpl5dat_7_C_P_2, BPL5_LD); // IC12303__bpl5dat_7.C @(180.34,-447.04)
  tranif1 IC12303__bpl5dat_8_C(n_IC12302__bpl5dat_8_G_1_Q, n_IC12303__bpl5dat_8_C_P_2, BPL5_LD); // IC12303__bpl5dat_8.C @(180.34,-447.04)
  tranif1 IC12303__bpl5dat_9_C(n_IC12302__bpl5dat_9_G_1_Q, n_IC12303__bpl5dat_9_C_P_2, BPL5_LD); // IC12303__bpl5dat_9.C @(180.34,-447.04)
  tranif1 IC12304__bpl5dat_1_C(n_IC12303__bpl5dat_1_C_P_2, n_IC12304__bpl5dat_1_C_P_2, BPL5_SH); // IC12304__bpl5dat_1.C @(205.74,-447.04)
  tranif1 IC12304__bpl5dat_10_C(n_IC12303__bpl5dat_10_C_P_2, n_IC12304__bpl5dat_10_C_P_2, BPL5_SH); // IC12304__bpl5dat_10.C @(205.74,-447.04)
  tranif1 IC12304__bpl5dat_11_C(n_IC12303__bpl5dat_11_C_P_2, n_IC12304__bpl5dat_11_C_P_2, BPL5_SH); // IC12304__bpl5dat_11.C @(205.74,-447.04)
  tranif1 IC12304__bpl5dat_12_C(n_IC12303__bpl5dat_12_C_P_2, n_IC12304__bpl5dat_12_C_P_2, BPL5_SH); // IC12304__bpl5dat_12.C @(205.74,-447.04)
  tranif1 IC12304__bpl5dat_13_C(n_IC12303__bpl5dat_13_C_P_2, n_IC12304__bpl5dat_13_C_P_2, BPL5_SH); // IC12304__bpl5dat_13.C @(205.74,-447.04)
  tranif1 IC12304__bpl5dat_14_C(n_IC12303__bpl5dat_14_C_P_2, n_IC12304__bpl5dat_14_C_P_2, BPL5_SH); // IC12304__bpl5dat_14.C @(205.74,-447.04)
  tranif1 IC12304__bpl5dat_15_C(n_IC12303__bpl5dat_15_C_P_2, n_IC12304__bpl5dat_15_C_P_2, BPL5_SH); // IC12304__bpl5dat_15.C @(205.74,-447.04)
  tranif1 IC12304__bpl5dat_2_C(n_IC12303__bpl5dat_2_C_P_2, n_IC12304__bpl5dat_2_C_P_2, BPL5_SH); // IC12304__bpl5dat_2.C @(205.74,-447.04)
  tranif1 IC12304__bpl5dat_3_C(n_IC12303__bpl5dat_3_C_P_2, n_IC12304__bpl5dat_3_C_P_2, BPL5_SH); // IC12304__bpl5dat_3.C @(205.74,-447.04)
  tranif1 IC12304__bpl5dat_4_C(n_IC12303__bpl5dat_4_C_P_2, n_IC12304__bpl5dat_4_C_P_2, BPL5_SH); // IC12304__bpl5dat_4.C @(205.74,-447.04)
  tranif1 IC12304__bpl5dat_5_C(n_IC12303__bpl5dat_5_C_P_2, n_IC12304__bpl5dat_5_C_P_2, BPL5_SH); // IC12304__bpl5dat_5.C @(205.74,-447.04)
  tranif1 IC12304__bpl5dat_6_C(n_IC12303__bpl5dat_6_C_P_2, n_IC12304__bpl5dat_6_C_P_2, BPL5_SH); // IC12304__bpl5dat_6.C @(205.74,-447.04)
  tranif1 IC12304__bpl5dat_7_C(n_IC12303__bpl5dat_7_C_P_2, n_IC12304__bpl5dat_7_C_P_2, BPL5_SH); // IC12304__bpl5dat_7.C @(205.74,-447.04)
  tranif1 IC12304__bpl5dat_8_C(n_IC12303__bpl5dat_8_C_P_2, n_IC12304__bpl5dat_8_C_P_2, BPL5_SH); // IC12304__bpl5dat_8.C @(205.74,-447.04)
  tranif1 IC12304__bpl5dat_9_C(n_IC12303__bpl5dat_9_C_P_2, n_IC12304__bpl5dat_9_C_P_2, BPL5_SH); // IC12304__bpl5dat_9.C @(205.74,-447.04)
  latch_d IC12305__bpl5dat_1_G_1(.d(n_IC12303__bpl5dat_1_C_P_2), .c(vcc), .q(n_IC12305__bpl5dat_1_G_1_Q)); // IC12305__bpl5dat_1.G$1 @(195.58,-462.28)
  latch_d IC12305__bpl5dat_10_G_1(.d(n_IC12303__bpl5dat_10_C_P_2), .c(vcc), .q(n_IC12305__bpl5dat_10_G_1_Q)); // IC12305__bpl5dat_10.G$1 @(195.58,-462.28)
  latch_d IC12305__bpl5dat_11_G_1(.d(n_IC12303__bpl5dat_11_C_P_2), .c(vcc), .q(n_IC12305__bpl5dat_11_G_1_Q)); // IC12305__bpl5dat_11.G$1 @(195.58,-462.28)
  latch_d IC12305__bpl5dat_12_G_1(.d(n_IC12303__bpl5dat_12_C_P_2), .c(vcc), .q(n_IC12305__bpl5dat_12_G_1_Q)); // IC12305__bpl5dat_12.G$1 @(195.58,-462.28)
  latch_d IC12305__bpl5dat_13_G_1(.d(n_IC12303__bpl5dat_13_C_P_2), .c(vcc), .q(n_IC12305__bpl5dat_13_G_1_Q)); // IC12305__bpl5dat_13.G$1 @(195.58,-462.28)
  latch_d IC12305__bpl5dat_14_G_1(.d(n_IC12303__bpl5dat_14_C_P_2), .c(vcc), .q(n_IC12305__bpl5dat_14_G_1_Q)); // IC12305__bpl5dat_14.G$1 @(195.58,-462.28)
  latch_d IC12305__bpl5dat_15_G_1(.d(n_IC12303__bpl5dat_15_C_P_2), .c(vcc), .q(n_IC12305__bpl5dat_15_G_1_Q)); // IC12305__bpl5dat_15.G$1 @(195.58,-462.28)
  latch_d IC12305__bpl5dat_2_G_1(.d(n_IC12303__bpl5dat_2_C_P_2), .c(vcc), .q(n_IC12305__bpl5dat_2_G_1_Q)); // IC12305__bpl5dat_2.G$1 @(195.58,-462.28)
  latch_d IC12305__bpl5dat_3_G_1(.d(n_IC12303__bpl5dat_3_C_P_2), .c(vcc), .q(n_IC12305__bpl5dat_3_G_1_Q)); // IC12305__bpl5dat_3.G$1 @(195.58,-462.28)
  latch_d IC12305__bpl5dat_4_G_1(.d(n_IC12303__bpl5dat_4_C_P_2), .c(vcc), .q(n_IC12305__bpl5dat_4_G_1_Q)); // IC12305__bpl5dat_4.G$1 @(195.58,-462.28)
  latch_d IC12305__bpl5dat_5_G_1(.d(n_IC12303__bpl5dat_5_C_P_2), .c(vcc), .q(n_IC12305__bpl5dat_5_G_1_Q)); // IC12305__bpl5dat_5.G$1 @(195.58,-462.28)
  latch_d IC12305__bpl5dat_6_G_1(.d(n_IC12303__bpl5dat_6_C_P_2), .c(vcc), .q(n_IC12305__bpl5dat_6_G_1_Q)); // IC12305__bpl5dat_6.G$1 @(195.58,-462.28)
  latch_d IC12305__bpl5dat_7_G_1(.d(n_IC12303__bpl5dat_7_C_P_2), .c(vcc), .q(n_IC12305__bpl5dat_7_G_1_Q)); // IC12305__bpl5dat_7.G$1 @(195.58,-462.28)
  latch_d IC12305__bpl5dat_8_G_1(.d(n_IC12303__bpl5dat_8_C_P_2), .c(vcc), .q(n_IC12305__bpl5dat_8_G_1_Q)); // IC12305__bpl5dat_8.G$1 @(195.58,-462.28)
  latch_d IC12305__bpl5dat_9_G_1(.d(n_IC12303__bpl5dat_9_C_P_2), .c(vcc), .q(n_IC12305__bpl5dat_9_G_1_Q)); // IC12305__bpl5dat_9.G$1 @(195.58,-462.28)
  latch_d IC12306__bpl5dat_1_G_1(.d(n_IC12305__bpl5dat_1_G_1_Q), .c(C7M1), .q(n_IC12304__bpl5dat_2_C_P_2)); // IC12306__bpl5dat_1.G$1 @(195.58,-480.06) (clock C7M2 as drawn, see fixups)
  latch_d IC12306__bpl5dat_10_G_1(.d(n_IC12305__bpl5dat_10_G_1_Q), .c(C7M1), .q(n_IC12304__bpl5dat_11_C_P_2)); // IC12306__bpl5dat_10.G$1 @(195.58,-480.06) (clock C7M2 as drawn, see fixups)
  latch_d IC12306__bpl5dat_11_G_1(.d(n_IC12305__bpl5dat_11_G_1_Q), .c(C7M1), .q(n_IC12304__bpl5dat_12_C_P_2)); // IC12306__bpl5dat_11.G$1 @(195.58,-480.06) (clock C7M2 as drawn, see fixups)
  latch_d IC12306__bpl5dat_12_G_1(.d(n_IC12305__bpl5dat_12_G_1_Q), .c(C7M1), .q(n_IC12304__bpl5dat_13_C_P_2)); // IC12306__bpl5dat_12.G$1 @(195.58,-480.06) (clock C7M2 as drawn, see fixups)
  latch_d IC12306__bpl5dat_13_G_1(.d(n_IC12305__bpl5dat_13_G_1_Q), .c(C7M1), .q(n_IC12304__bpl5dat_14_C_P_2)); // IC12306__bpl5dat_13.G$1 @(195.58,-480.06) (clock C7M2 as drawn, see fixups)
  latch_d IC12306__bpl5dat_14_G_1(.d(n_IC12305__bpl5dat_14_G_1_Q), .c(C7M1), .q(n_IC12304__bpl5dat_15_C_P_2)); // IC12306__bpl5dat_14.G$1 @(195.58,-480.06) (clock C7M2 as drawn, see fixups)
  latch_d IC12306__bpl5dat_15_G_1(.d(n_IC12305__bpl5dat_15_G_1_Q), .c(C7M1), .q(B5_Q15)); // IC12306__bpl5dat_15.G$1 @(195.58,-480.06) (clock C7M2 as drawn, see fixups)
  latch_d IC12306__bpl5dat_2_G_1(.d(n_IC12305__bpl5dat_2_G_1_Q), .c(C7M1), .q(n_IC12304__bpl5dat_3_C_P_2)); // IC12306__bpl5dat_2.G$1 @(195.58,-480.06) (clock C7M2 as drawn, see fixups)
  latch_d IC12306__bpl5dat_3_G_1(.d(n_IC12305__bpl5dat_3_G_1_Q), .c(C7M1), .q(n_IC12304__bpl5dat_4_C_P_2)); // IC12306__bpl5dat_3.G$1 @(195.58,-480.06) (clock C7M2 as drawn, see fixups)
  latch_d IC12306__bpl5dat_4_G_1(.d(n_IC12305__bpl5dat_4_G_1_Q), .c(C7M1), .q(n_IC12304__bpl5dat_5_C_P_2)); // IC12306__bpl5dat_4.G$1 @(195.58,-480.06) (clock C7M2 as drawn, see fixups)
  latch_d IC12306__bpl5dat_5_G_1(.d(n_IC12305__bpl5dat_5_G_1_Q), .c(C7M1), .q(n_IC12304__bpl5dat_6_C_P_2)); // IC12306__bpl5dat_5.G$1 @(195.58,-480.06) (clock C7M2 as drawn, see fixups)
  latch_d IC12306__bpl5dat_6_G_1(.d(n_IC12305__bpl5dat_6_G_1_Q), .c(C7M1), .q(n_IC12304__bpl5dat_7_C_P_2)); // IC12306__bpl5dat_6.G$1 @(195.58,-480.06) (clock C7M2 as drawn, see fixups)
  latch_d IC12306__bpl5dat_7_G_1(.d(n_IC12305__bpl5dat_7_G_1_Q), .c(C7M1), .q(n_IC12304__bpl5dat_8_C_P_2)); // IC12306__bpl5dat_7.G$1 @(195.58,-480.06) (clock C7M2 as drawn, see fixups)
  latch_d IC12306__bpl5dat_8_G_1(.d(n_IC12305__bpl5dat_8_G_1_Q), .c(C7M1), .q(n_IC12304__bpl5dat_9_C_P_2)); // IC12306__bpl5dat_8.G$1 @(195.58,-480.06) (clock C7M2 as drawn, see fixups)
  latch_d IC12306__bpl5dat_9_G_1(.d(n_IC12305__bpl5dat_9_G_1_Q), .c(C7M1), .q(n_IC12304__bpl5dat_10_C_P_2)); // IC12306__bpl5dat_9.G$1 @(195.58,-480.06) (clock C7M2 as drawn, see fixups)
  latch_d IC12307__bpl3_c0_1_G_1(.d(D14in), .c(cBPL3DAT), .q(n_IC12307__bpl3_c0_1_G_1_Q)); // IC12307__bpl3_c0_1.G$1 @(-416.56,-447.04)
  latch_d IC12307__bpl3_c0_2_G_1(.d(D12in), .c(cBPL3DAT), .q(n_IC12307__bpl3_c0_2_G_1_Q)); // IC12307__bpl3_c0_2.G$1 @(-416.56,-447.04)
  latch_d IC12307__bpl3_c0_3_G_1(.d(D10in), .c(cBPL3DAT), .q(n_IC12307__bpl3_c0_3_G_1_Q)); // IC12307__bpl3_c0_3.G$1 @(-416.56,-447.04)
  latch_d IC12307__bpl3_c0_4_G_1(.d(D8in), .c(cBPL3DAT), .q(n_IC12307__bpl3_c0_4_G_1_Q)); // IC12307__bpl3_c0_4.G$1 @(-416.56,-447.04)
  latch_d IC12307__bpl3_c0_5_G_1(.d(D6in), .c(cBPL3DAT), .q(n_IC12307__bpl3_c0_5_G_1_Q)); // IC12307__bpl3_c0_5.G$1 @(-416.56,-447.04)
  latch_d IC12307__bpl3_c0_6_G_1(.d(D4in), .c(cBPL3DAT), .q(n_IC12307__bpl3_c0_6_G_1_Q)); // IC12307__bpl3_c0_6.G$1 @(-416.56,-447.04)
  latch_d IC12307__bpl3_c0_7_G_1(.d(D2in), .c(cBPL3DAT), .q(n_IC12307__bpl3_c0_7_G_1_Q)); // IC12307__bpl3_c0_7.G$1 @(-416.56,-447.04)
  latch_d IC12308__bpl3_c0_1_G_1(.d(n_IC12307__bpl3_c0_1_G_1_Q), .c(BPL_LDAT), .q(n_IC12308__bpl3_c0_1_G_1_Q)); // IC12308__bpl3_c0_1.G$1 @(-398.78,-447.04)
  latch_d IC12308__bpl3_c0_2_G_1(.d(n_IC12307__bpl3_c0_2_G_1_Q), .c(BPL_LDAT), .q(n_IC12308__bpl3_c0_2_G_1_Q)); // IC12308__bpl3_c0_2.G$1 @(-398.78,-447.04)
  latch_d IC12308__bpl3_c0_3_G_1(.d(n_IC12307__bpl3_c0_3_G_1_Q), .c(BPL_LDAT), .q(n_IC12308__bpl3_c0_3_G_1_Q)); // IC12308__bpl3_c0_3.G$1 @(-398.78,-447.04)
  latch_d IC12308__bpl3_c0_4_G_1(.d(n_IC12307__bpl3_c0_4_G_1_Q), .c(BPL_LDAT), .q(n_IC12308__bpl3_c0_4_G_1_Q)); // IC12308__bpl3_c0_4.G$1 @(-398.78,-447.04)
  latch_d IC12308__bpl3_c0_5_G_1(.d(n_IC12307__bpl3_c0_5_G_1_Q), .c(BPL_LDAT), .q(n_IC12308__bpl3_c0_5_G_1_Q)); // IC12308__bpl3_c0_5.G$1 @(-398.78,-447.04)
  latch_d IC12308__bpl3_c0_6_G_1(.d(n_IC12307__bpl3_c0_6_G_1_Q), .c(BPL_LDAT), .q(n_IC12308__bpl3_c0_6_G_1_Q)); // IC12308__bpl3_c0_6.G$1 @(-398.78,-447.04)
  latch_d IC12308__bpl3_c0_7_G_1(.d(n_IC12307__bpl3_c0_7_G_1_Q), .c(BPL_LDAT), .q(n_IC12308__bpl3_c0_7_G_1_Q)); // IC12308__bpl3_c0_7.G$1 @(-398.78,-447.04)
  tranif1 IC12309__bpl3_c0_1_C(n_IC12308__bpl3_c0_1_G_1_Q, n_IC12309__bpl3_c0_1_C_P_2, BPL3_LD); // IC12309__bpl3_c0_1.C @(-370.84,-457.2)
  tranif1 IC12309__bpl3_c0_2_C(n_IC12308__bpl3_c0_2_G_1_Q, n_IC12309__bpl3_c0_2_C_P_2, BPL3_LD); // IC12309__bpl3_c0_2.C @(-370.84,-457.2)
  tranif1 IC12309__bpl3_c0_3_C(n_IC12308__bpl3_c0_3_G_1_Q, n_IC12309__bpl3_c0_3_C_P_2, BPL3_LD); // IC12309__bpl3_c0_3.C @(-370.84,-457.2)
  tranif1 IC12309__bpl3_c0_4_C(n_IC12308__bpl3_c0_4_G_1_Q, n_IC12309__bpl3_c0_4_C_P_2, BPL3_LD); // IC12309__bpl3_c0_4.C @(-370.84,-457.2)
  tranif1 IC12309__bpl3_c0_5_C(n_IC12308__bpl3_c0_5_G_1_Q, n_IC12309__bpl3_c0_5_C_P_2, BPL3_LD); // IC12309__bpl3_c0_5.C @(-370.84,-457.2)
  tranif1 IC12309__bpl3_c0_6_C(n_IC12308__bpl3_c0_6_G_1_Q, n_IC12309__bpl3_c0_6_C_P_2, BPL3_LD); // IC12309__bpl3_c0_6.C @(-370.84,-457.2)
  tranif1 IC12309__bpl3_c0_7_C(n_IC12308__bpl3_c0_7_G_1_Q, n_IC12309__bpl3_c0_7_C_P_2, BPL3_LD); // IC12309__bpl3_c0_7.C @(-370.84,-457.2)
  tranif1 IC12310__bpl3_c0_1_C(n_IC12310__bpl3_c0_1_C_P_1, n_IC12309__bpl3_c0_1_C_P_2, BPL5_SH); // IC12310__bpl3_c0_1.C @(-350.52,-457.2)
  tranif1 IC12310__bpl3_c0_2_C(n_IC12310__bpl3_c0_2_C_P_1, n_IC12309__bpl3_c0_2_C_P_2, BPL5_SH); // IC12310__bpl3_c0_2.C @(-350.52,-457.2)
  tranif1 IC12310__bpl3_c0_3_C(n_IC12310__bpl3_c0_3_C_P_1, n_IC12309__bpl3_c0_3_C_P_2, BPL5_SH); // IC12310__bpl3_c0_3.C @(-350.52,-457.2)
  tranif1 IC12310__bpl3_c0_4_C(n_IC12310__bpl3_c0_4_C_P_1, n_IC12309__bpl3_c0_4_C_P_2, BPL5_SH); // IC12310__bpl3_c0_4.C @(-350.52,-457.2)
  tranif1 IC12310__bpl3_c0_5_C(n_IC12310__bpl3_c0_5_C_P_1, n_IC12309__bpl3_c0_5_C_P_2, BPL5_SH); // IC12310__bpl3_c0_5.C @(-350.52,-457.2)
  tranif1 IC12310__bpl3_c0_6_C(n_IC12310__bpl3_c0_6_C_P_1, n_IC12309__bpl3_c0_6_C_P_2, BPL5_SH); // IC12310__bpl3_c0_6.C @(-350.52,-457.2)
  tranif1 IC12310__bpl3_c0_7_C(n_IC12310__bpl3_c0_7_C_P_1, n_IC12309__bpl3_c0_7_C_P_2, BPL5_SH); // IC12310__bpl3_c0_7.C @(-350.52,-457.2)
  tranif1 IC12311__bpl3_c0_1_C(n_IC12311__bpl3_c0_1_C_P_1, n_IC12309__bpl3_c0_1_C_P_2, BPL3_SH); // IC12311__bpl3_c0_1.C @(-330.2,-457.2)
  tranif1 IC12311__bpl3_c0_2_C(n_IC12311__bpl3_c0_2_C_P_1, n_IC12309__bpl3_c0_2_C_P_2, BPL3_SH); // IC12311__bpl3_c0_2.C @(-330.2,-457.2)
  tranif1 IC12311__bpl3_c0_3_C(n_IC12311__bpl3_c0_3_C_P_1, n_IC12309__bpl3_c0_3_C_P_2, BPL3_SH); // IC12311__bpl3_c0_3.C @(-330.2,-457.2)
  tranif1 IC12311__bpl3_c0_4_C(n_IC12311__bpl3_c0_4_C_P_1, n_IC12309__bpl3_c0_4_C_P_2, BPL3_SH); // IC12311__bpl3_c0_4.C @(-330.2,-457.2)
  tranif1 IC12311__bpl3_c0_5_C(n_IC12311__bpl3_c0_5_C_P_1, n_IC12309__bpl3_c0_5_C_P_2, BPL3_SH); // IC12311__bpl3_c0_5.C @(-330.2,-457.2)
  tranif1 IC12311__bpl3_c0_6_C(n_IC12311__bpl3_c0_6_C_P_1, n_IC12309__bpl3_c0_6_C_P_2, BPL3_SH); // IC12311__bpl3_c0_6.C @(-330.2,-457.2)
  tranif1 IC12311__bpl3_c0_7_C(n_IC12311__bpl3_c0_7_C_P_1, n_IC12309__bpl3_c0_7_C_P_2, BPL3_SH); // IC12311__bpl3_c0_7.C @(-330.2,-457.2)
  latch_d IC12312__bpl3_c0_1_G_1(.d(n_IC12309__bpl3_c0_1_C_P_2), .c(vcc), .q(n_IC12312__bpl3_c0_1_G_1_Q)); // IC12312__bpl3_c0_1.G$1 @(-375.92,-480.06)
  latch_d IC12312__bpl3_c0_2_G_1(.d(n_IC12309__bpl3_c0_2_C_P_2), .c(vcc), .q(n_IC12312__bpl3_c0_2_G_1_Q)); // IC12312__bpl3_c0_2.G$1 @(-375.92,-480.06)
  latch_d IC12312__bpl3_c0_3_G_1(.d(n_IC12309__bpl3_c0_3_C_P_2), .c(vcc), .q(n_IC12312__bpl3_c0_3_G_1_Q)); // IC12312__bpl3_c0_3.G$1 @(-375.92,-480.06)
  latch_d IC12312__bpl3_c0_4_G_1(.d(n_IC12309__bpl3_c0_4_C_P_2), .c(vcc), .q(n_IC12312__bpl3_c0_4_G_1_Q)); // IC12312__bpl3_c0_4.G$1 @(-375.92,-480.06)
  latch_d IC12312__bpl3_c0_5_G_1(.d(n_IC12309__bpl3_c0_5_C_P_2), .c(vcc), .q(n_IC12312__bpl3_c0_5_G_1_Q)); // IC12312__bpl3_c0_5.G$1 @(-375.92,-480.06)
  latch_d IC12312__bpl3_c0_6_G_1(.d(n_IC12309__bpl3_c0_6_C_P_2), .c(vcc), .q(n_IC12312__bpl3_c0_6_G_1_Q)); // IC12312__bpl3_c0_6.G$1 @(-375.92,-480.06)
  latch_d IC12312__bpl3_c0_7_G_1(.d(n_IC12309__bpl3_c0_7_C_P_2), .c(vcc), .q(n_IC12312__bpl3_c0_7_G_1_Q)); // IC12312__bpl3_c0_7.G$1 @(-375.92,-480.06)
  latch_d IC12313__bpl3_c0_1_G_1(.d(n_IC12312__bpl3_c0_1_G_1_Q), .c(C7M1), .q(B3_Q14)); // IC12313__bpl3_c0_1.G$1 @(-375.92,-497.84) (clock C7M2 as drawn, see fixups)
  latch_d IC12313__bpl3_c0_2_G_1(.d(n_IC12312__bpl3_c0_2_G_1_Q), .c(C7M1), .q(n_IC12311__bpl3_c0_1_C_P_1)); // IC12313__bpl3_c0_2.G$1 @(-375.92,-497.84) (clock C7M2 as drawn, see fixups)
  latch_d IC12313__bpl3_c0_3_G_1(.d(n_IC12312__bpl3_c0_3_G_1_Q), .c(C7M1), .q(n_IC12311__bpl3_c0_2_C_P_1)); // IC12313__bpl3_c0_3.G$1 @(-375.92,-497.84) (clock C7M2 as drawn, see fixups)
  latch_d IC12313__bpl3_c0_4_G_1(.d(n_IC12312__bpl3_c0_4_G_1_Q), .c(C7M1), .q(n_IC12311__bpl3_c0_3_C_P_1)); // IC12313__bpl3_c0_4.G$1 @(-375.92,-497.84) (clock C7M2 as drawn, see fixups)
  latch_d IC12313__bpl3_c0_5_G_1(.d(n_IC12312__bpl3_c0_5_G_1_Q), .c(C7M1), .q(n_IC12311__bpl3_c0_4_C_P_1)); // IC12313__bpl3_c0_5.G$1 @(-375.92,-497.84) (clock C7M2 as drawn, see fixups)
  latch_d IC12313__bpl3_c0_6_G_1(.d(n_IC12312__bpl3_c0_6_G_1_Q), .c(C7M1), .q(n_IC12311__bpl3_c0_5_C_P_1)); // IC12313__bpl3_c0_6.G$1 @(-375.92,-497.84) (clock C7M2 as drawn, see fixups)
  latch_d IC12313__bpl3_c0_7_G_1(.d(n_IC12312__bpl3_c0_7_G_1_Q), .c(C7M1), .q(n_IC12311__bpl3_c0_6_C_P_1)); // IC12313__bpl3_c0_7.G$1 @(-375.92,-497.84) (clock C7M2 as drawn, see fixups)
  latch_d IC12314__bpl3_c1_1_G_1(.d(D15in), .c(cBPL3DAT), .q(n_IC12314__bpl3_c1_1_G_1_Q)); // IC12314__bpl3_c1_1.G$1 @(-281.94,-447.04)
  latch_d IC12314__bpl3_c1_2_G_1(.d(D13in), .c(cBPL3DAT), .q(n_IC12314__bpl3_c1_2_G_1_Q)); // IC12314__bpl3_c1_2.G$1 @(-281.94,-447.04)
  latch_d IC12314__bpl3_c1_3_G_1(.d(D11in), .c(cBPL3DAT), .q(n_IC12314__bpl3_c1_3_G_1_Q)); // IC12314__bpl3_c1_3.G$1 @(-281.94,-447.04)
  latch_d IC12314__bpl3_c1_4_G_1(.d(D9in), .c(cBPL3DAT), .q(n_IC12314__bpl3_c1_4_G_1_Q)); // IC12314__bpl3_c1_4.G$1 @(-281.94,-447.04)
  latch_d IC12314__bpl3_c1_5_G_1(.d(D7in), .c(cBPL3DAT), .q(n_IC12314__bpl3_c1_5_G_1_Q)); // IC12314__bpl3_c1_5.G$1 @(-281.94,-447.04)
  latch_d IC12314__bpl3_c1_6_G_1(.d(D5in), .c(cBPL3DAT), .q(n_IC12314__bpl3_c1_6_G_1_Q)); // IC12314__bpl3_c1_6.G$1 @(-281.94,-447.04)
  latch_d IC12314__bpl3_c1_7_G_1(.d(D3in), .c(cBPL3DAT), .q(n_IC12314__bpl3_c1_7_G_1_Q)); // IC12314__bpl3_c1_7.G$1 @(-281.94,-447.04)
  latch_d IC12315__bpl3_c1_1_G_1(.d(n_IC12314__bpl3_c1_1_G_1_Q), .c(BPL_LDAT), .q(n_IC12315__bpl3_c1_1_G_1_Q)); // IC12315__bpl3_c1_1.G$1 @(-264.16,-447.04)
  latch_d IC12315__bpl3_c1_2_G_1(.d(n_IC12314__bpl3_c1_2_G_1_Q), .c(BPL_LDAT), .q(n_IC12315__bpl3_c1_2_G_1_Q)); // IC12315__bpl3_c1_2.G$1 @(-264.16,-447.04)
  latch_d IC12315__bpl3_c1_3_G_1(.d(n_IC12314__bpl3_c1_3_G_1_Q), .c(BPL_LDAT), .q(n_IC12315__bpl3_c1_3_G_1_Q)); // IC12315__bpl3_c1_3.G$1 @(-264.16,-447.04)
  latch_d IC12315__bpl3_c1_4_G_1(.d(n_IC12314__bpl3_c1_4_G_1_Q), .c(BPL_LDAT), .q(n_IC12315__bpl3_c1_4_G_1_Q)); // IC12315__bpl3_c1_4.G$1 @(-264.16,-447.04)
  latch_d IC12315__bpl3_c1_5_G_1(.d(n_IC12314__bpl3_c1_5_G_1_Q), .c(BPL_LDAT), .q(n_IC12315__bpl3_c1_5_G_1_Q)); // IC12315__bpl3_c1_5.G$1 @(-264.16,-447.04)
  latch_d IC12315__bpl3_c1_6_G_1(.d(n_IC12314__bpl3_c1_6_G_1_Q), .c(BPL_LDAT), .q(n_IC12315__bpl3_c1_6_G_1_Q)); // IC12315__bpl3_c1_6.G$1 @(-264.16,-447.04)
  latch_d IC12315__bpl3_c1_7_G_1(.d(n_IC12314__bpl3_c1_7_G_1_Q), .c(BPL_LDAT), .q(n_IC12315__bpl3_c1_7_G_1_Q)); // IC12315__bpl3_c1_7.G$1 @(-264.16,-447.04)
  tranif1 IC12316__bpl3_c1_1_C(n_IC12315__bpl3_c1_1_G_1_Q, n_IC12316__bpl3_c1_1_C_P_2, BPL3_LD); // IC12316__bpl3_c1_1.C @(-236.22,-457.2)
  tranif1 IC12316__bpl3_c1_2_C(n_IC12315__bpl3_c1_2_G_1_Q, n_IC12316__bpl3_c1_2_C_P_2, BPL3_LD); // IC12316__bpl3_c1_2.C @(-236.22,-457.2)
  tranif1 IC12316__bpl3_c1_3_C(n_IC12315__bpl3_c1_3_G_1_Q, n_IC12316__bpl3_c1_3_C_P_2, BPL3_LD); // IC12316__bpl3_c1_3.C @(-236.22,-457.2)
  tranif1 IC12316__bpl3_c1_4_C(n_IC12315__bpl3_c1_4_G_1_Q, n_IC12316__bpl3_c1_4_C_P_2, BPL3_LD); // IC12316__bpl3_c1_4.C @(-236.22,-457.2)
  tranif1 IC12316__bpl3_c1_5_C(n_IC12315__bpl3_c1_5_G_1_Q, n_IC12316__bpl3_c1_5_C_P_2, BPL3_LD); // IC12316__bpl3_c1_5.C @(-236.22,-457.2)
  tranif1 IC12316__bpl3_c1_6_C(n_IC12315__bpl3_c1_6_G_1_Q, n_IC12316__bpl3_c1_6_C_P_2, BPL3_LD); // IC12316__bpl3_c1_6.C @(-236.22,-457.2)
  tranif1 IC12316__bpl3_c1_7_C(n_IC12315__bpl3_c1_7_G_1_Q, n_IC12316__bpl3_c1_7_C_P_2, BPL3_LD); // IC12316__bpl3_c1_7.C @(-236.22,-457.2)
  tranif1 IC12317__bpl3_c1_1_C(B3_Q14, n_IC12316__bpl3_c1_1_C_P_2, BPL5_SH); // IC12317__bpl3_c1_1.C @(-215.9,-457.2)
  tranif1 IC12317__bpl3_c1_2_C(n_IC12311__bpl3_c0_1_C_P_1, n_IC12316__bpl3_c1_2_C_P_2, BPL5_SH); // IC12317__bpl3_c1_2.C @(-215.9,-457.2)
  tranif1 IC12317__bpl3_c1_3_C(n_IC12311__bpl3_c0_2_C_P_1, n_IC12316__bpl3_c1_3_C_P_2, BPL5_SH); // IC12317__bpl3_c1_3.C @(-215.9,-457.2)
  tranif1 IC12317__bpl3_c1_4_C(n_IC12311__bpl3_c0_3_C_P_1, n_IC12316__bpl3_c1_4_C_P_2, BPL5_SH); // IC12317__bpl3_c1_4.C @(-215.9,-457.2)
  tranif1 IC12317__bpl3_c1_5_C(n_IC12311__bpl3_c0_4_C_P_1, n_IC12316__bpl3_c1_5_C_P_2, BPL5_SH); // IC12317__bpl3_c1_5.C @(-215.9,-457.2)
  tranif1 IC12317__bpl3_c1_6_C(n_IC12311__bpl3_c0_5_C_P_1, n_IC12316__bpl3_c1_6_C_P_2, BPL5_SH); // IC12317__bpl3_c1_6.C @(-215.9,-457.2)
  tranif1 IC12317__bpl3_c1_7_C(n_IC12311__bpl3_c0_6_C_P_1, n_IC12316__bpl3_c1_7_C_P_2, BPL5_SH); // IC12317__bpl3_c1_7.C @(-215.9,-457.2)
  tranif1 IC12318__bpl3_c1_1_C(n_IC12310__bpl3_c0_1_C_P_1, n_IC12316__bpl3_c1_1_C_P_2, BPL3_SH); // IC12318__bpl3_c1_1.C @(-195.58,-457.2)
  tranif1 IC12318__bpl3_c1_2_C(n_IC12310__bpl3_c0_2_C_P_1, n_IC12316__bpl3_c1_2_C_P_2, BPL3_SH); // IC12318__bpl3_c1_2.C @(-195.58,-457.2)
  tranif1 IC12318__bpl3_c1_3_C(n_IC12310__bpl3_c0_3_C_P_1, n_IC12316__bpl3_c1_3_C_P_2, BPL3_SH); // IC12318__bpl3_c1_3.C @(-195.58,-457.2)
  tranif1 IC12318__bpl3_c1_4_C(n_IC12310__bpl3_c0_4_C_P_1, n_IC12316__bpl3_c1_4_C_P_2, BPL3_SH); // IC12318__bpl3_c1_4.C @(-195.58,-457.2)
  tranif1 IC12318__bpl3_c1_5_C(n_IC12310__bpl3_c0_5_C_P_1, n_IC12316__bpl3_c1_5_C_P_2, BPL3_SH); // IC12318__bpl3_c1_5.C @(-195.58,-457.2)
  tranif1 IC12318__bpl3_c1_6_C(n_IC12310__bpl3_c0_6_C_P_1, n_IC12316__bpl3_c1_6_C_P_2, BPL3_SH); // IC12318__bpl3_c1_6.C @(-195.58,-457.2)
  tranif1 IC12318__bpl3_c1_7_C(n_IC12310__bpl3_c0_7_C_P_1, n_IC12316__bpl3_c1_7_C_P_2, BPL3_SH); // IC12318__bpl3_c1_7.C @(-195.58,-457.2)
  latch_d IC12319__bpl3_c1_1_G_1(.d(n_IC12316__bpl3_c1_1_C_P_2), .c(vcc), .q(n_IC12319__bpl3_c1_1_G_1_Q)); // IC12319__bpl3_c1_1.G$1 @(-241.3,-480.06)
  latch_d IC12319__bpl3_c1_2_G_1(.d(n_IC12316__bpl3_c1_2_C_P_2), .c(vcc), .q(n_IC12319__bpl3_c1_2_G_1_Q)); // IC12319__bpl3_c1_2.G$1 @(-241.3,-480.06)
  latch_d IC12319__bpl3_c1_3_G_1(.d(n_IC12316__bpl3_c1_3_C_P_2), .c(vcc), .q(n_IC12319__bpl3_c1_3_G_1_Q)); // IC12319__bpl3_c1_3.G$1 @(-241.3,-480.06)
  latch_d IC12319__bpl3_c1_4_G_1(.d(n_IC12316__bpl3_c1_4_C_P_2), .c(vcc), .q(n_IC12319__bpl3_c1_4_G_1_Q)); // IC12319__bpl3_c1_4.G$1 @(-241.3,-480.06)
  latch_d IC12319__bpl3_c1_5_G_1(.d(n_IC12316__bpl3_c1_5_C_P_2), .c(vcc), .q(n_IC12319__bpl3_c1_5_G_1_Q)); // IC12319__bpl3_c1_5.G$1 @(-241.3,-480.06)
  latch_d IC12319__bpl3_c1_6_G_1(.d(n_IC12316__bpl3_c1_6_C_P_2), .c(vcc), .q(n_IC12319__bpl3_c1_6_G_1_Q)); // IC12319__bpl3_c1_6.G$1 @(-241.3,-480.06)
  latch_d IC12319__bpl3_c1_7_G_1(.d(n_IC12316__bpl3_c1_7_C_P_2), .c(vcc), .q(n_IC12319__bpl3_c1_7_G_1_Q)); // IC12319__bpl3_c1_7.G$1 @(-241.3,-480.06)
  latch_d IC12320__bpl3_c1_1_G_1(.d(n_IC12319__bpl3_c1_1_G_1_Q), .c(C7M1), .q(B3_Q15)); // IC12320__bpl3_c1_1.G$1 @(-241.3,-497.84) (clock C7M2 as drawn, see fixups)
  latch_d IC12320__bpl3_c1_2_G_1(.d(n_IC12319__bpl3_c1_2_G_1_Q), .c(C7M1), .q(n_IC12310__bpl3_c0_1_C_P_1)); // IC12320__bpl3_c1_2.G$1 @(-241.3,-497.84) (clock C7M2 as drawn, see fixups)
  latch_d IC12320__bpl3_c1_3_G_1(.d(n_IC12319__bpl3_c1_3_G_1_Q), .c(C7M1), .q(n_IC12310__bpl3_c0_2_C_P_1)); // IC12320__bpl3_c1_3.G$1 @(-241.3,-497.84) (clock C7M2 as drawn, see fixups)
  latch_d IC12320__bpl3_c1_4_G_1(.d(n_IC12319__bpl3_c1_4_G_1_Q), .c(C7M1), .q(n_IC12310__bpl3_c0_3_C_P_1)); // IC12320__bpl3_c1_4.G$1 @(-241.3,-497.84) (clock C7M2 as drawn, see fixups)
  latch_d IC12320__bpl3_c1_5_G_1(.d(n_IC12319__bpl3_c1_5_G_1_Q), .c(C7M1), .q(n_IC12310__bpl3_c0_4_C_P_1)); // IC12320__bpl3_c1_5.G$1 @(-241.3,-497.84) (clock C7M2 as drawn, see fixups)
  latch_d IC12320__bpl3_c1_6_G_1(.d(n_IC12319__bpl3_c1_6_G_1_Q), .c(C7M1), .q(n_IC12310__bpl3_c0_5_C_P_1)); // IC12320__bpl3_c1_6.G$1 @(-241.3,-497.84) (clock C7M2 as drawn, see fixups)
  latch_d IC12320__bpl3_c1_7_G_1(.d(n_IC12319__bpl3_c1_7_G_1_Q), .c(C7M1), .q(n_IC12310__bpl3_c0_6_C_P_1)); // IC12320__bpl3_c1_7.G$1 @(-241.3,-497.84) (clock C7M2 as drawn, see fixups)
  latch_d IC12321__bpl2_c0_1_G_1(.d(D12in), .c(cBPL2DAT), .q(n_IC12321__bpl2_c0_1_G_1_Q)); // IC12321__bpl2_c0_1.G$1 @(-1041.4,-469.9)
  latch_d IC12321__bpl2_c0_2_G_1(.d(D8in), .c(cBPL2DAT), .q(n_IC12321__bpl2_c0_2_G_1_Q)); // IC12321__bpl2_c0_2.G$1 @(-1041.4,-469.9)
  latch_d IC12321__bpl2_c0_3_G_1(.d(D4in), .c(cBPL2DAT), .q(n_IC12321__bpl2_c0_3_G_1_Q)); // IC12321__bpl2_c0_3.G$1 @(-1041.4,-469.9)
  latch_d IC12322__bpl2_c0_1_G_1(.d(n_IC12321__bpl2_c0_1_G_1_Q), .c(BPL_LDAT), .q(n_IC12322__bpl2_c0_1_G_1_Q)); // IC12322__bpl2_c0_1.G$1 @(-1023.62,-469.9)
  latch_d IC12322__bpl2_c0_2_G_1(.d(n_IC12321__bpl2_c0_2_G_1_Q), .c(BPL_LDAT), .q(n_IC12322__bpl2_c0_2_G_1_Q)); // IC12322__bpl2_c0_2.G$1 @(-1023.62,-469.9)
  latch_d IC12322__bpl2_c0_3_G_1(.d(n_IC12321__bpl2_c0_3_G_1_Q), .c(BPL_LDAT), .q(n_IC12322__bpl2_c0_3_G_1_Q)); // IC12322__bpl2_c0_3.G$1 @(-1023.62,-469.9)
  tranif1 IC12323__bpl2_c0_1_C(n_IC12322__bpl2_c0_1_G_1_Q, n_IC12323__bpl2_c0_1_C_P_2, BPL2_LD); // IC12323__bpl2_c0_1.C @(-995.68,-480.06)
  tranif1 IC12323__bpl2_c0_2_C(n_IC12322__bpl2_c0_2_G_1_Q, n_IC12323__bpl2_c0_2_C_P_2, BPL2_LD); // IC12323__bpl2_c0_2.C @(-995.68,-480.06)
  tranif1 IC12323__bpl2_c0_3_C(n_IC12322__bpl2_c0_3_G_1_Q, n_IC12323__bpl2_c0_3_C_P_2, BPL2_LD); // IC12323__bpl2_c0_3.C @(-995.68,-480.06)
  tranif1 IC12324__bpl2_c0_1_C(n_IC12324__bpl2_c0_1_C_P_1, n_IC12323__bpl2_c0_1_C_P_2, BPL6_SH); // IC12324__bpl2_c0_1.C @(-975.36,-480.06)
  tranif1 IC12324__bpl2_c0_2_C(n_IC12324__bpl2_c0_2_C_P_1, n_IC12323__bpl2_c0_2_C_P_2, BPL6_SH); // IC12324__bpl2_c0_2.C @(-975.36,-480.06)
  tranif1 IC12324__bpl2_c0_3_C(n_IC12324__bpl2_c0_3_C_P_1, n_IC12323__bpl2_c0_3_C_P_2, BPL6_SH); // IC12324__bpl2_c0_3.C @(-975.36,-480.06)
  tranif1 IC12325__bpl2_c0_1_C(n_IC12325__bpl2_c0_1_C_P_1, n_IC12323__bpl2_c0_1_C_P_2, BPL4_SH); // IC12325__bpl2_c0_1.C @(-955.04,-480.06)
  tranif1 IC12325__bpl2_c0_2_C(n_IC12325__bpl2_c0_2_C_P_1, n_IC12323__bpl2_c0_2_C_P_2, BPL4_SH); // IC12325__bpl2_c0_2.C @(-955.04,-480.06)
  tranif1 IC12325__bpl2_c0_3_C(n_IC12325__bpl2_c0_3_C_P_1, n_IC12323__bpl2_c0_3_C_P_2, BPL4_SH); // IC12325__bpl2_c0_3.C @(-955.04,-480.06)
  tranif1 IC12326__bpl2_c0_1_C(n_IC12326__bpl2_c0_1_C_P_1, n_IC12323__bpl2_c0_1_C_P_2, BPL2_SH); // IC12326__bpl2_c0_1.C @(-934.72,-480.06)
  tranif1 IC12326__bpl2_c0_2_C(n_IC12326__bpl2_c0_2_C_P_1, n_IC12323__bpl2_c0_2_C_P_2, BPL2_SH); // IC12326__bpl2_c0_2.C @(-934.72,-480.06)
  tranif1 IC12326__bpl2_c0_3_C(n_IC12326__bpl2_c0_3_C_P_1, n_IC12323__bpl2_c0_3_C_P_2, BPL2_SH); // IC12326__bpl2_c0_3.C @(-934.72,-480.06)
  latch_d IC12327__bpl2_c0_1_G_1(.d(n_IC12323__bpl2_c0_1_C_P_2), .c(vcc), .q(n_IC12327__bpl2_c0_1_G_1_Q)); // IC12327__bpl2_c0_1.G$1 @(-1000.76,-502.92)
  latch_d IC12327__bpl2_c0_2_G_1(.d(n_IC12323__bpl2_c0_2_C_P_2), .c(vcc), .q(n_IC12327__bpl2_c0_2_G_1_Q)); // IC12327__bpl2_c0_2.G$1 @(-1000.76,-502.92)
  latch_d IC12327__bpl2_c0_3_G_1(.d(n_IC12323__bpl2_c0_3_C_P_2), .c(vcc), .q(n_IC12327__bpl2_c0_3_G_1_Q)); // IC12327__bpl2_c0_3.G$1 @(-1000.76,-502.92)
  latch_d IC12328__bpl2_c0_1_G_1(.d(n_IC12327__bpl2_c0_1_G_1_Q), .c(C7M1), .q(B2_Q12)); // IC12328__bpl2_c0_1.G$1 @(-1000.76,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12328__bpl2_c0_2_G_1(.d(n_IC12327__bpl2_c0_2_G_1_Q), .c(C7M1), .q(n_IC12326__bpl2_c0_1_C_P_1)); // IC12328__bpl2_c0_2.G$1 @(-1000.76,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12328__bpl2_c0_3_G_1(.d(n_IC12327__bpl2_c0_3_G_1_Q), .c(C7M1), .q(n_IC12326__bpl2_c0_2_C_P_1)); // IC12328__bpl2_c0_3.G$1 @(-1000.76,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12329__bpl2_c1_1_G_1(.d(D13in), .c(cBPL2DAT), .q(n_IC12329__bpl2_c1_1_G_1_Q)); // IC12329__bpl2_c1_1.G$1 @(-886.46,-469.9)
  latch_d IC12329__bpl2_c1_2_G_1(.d(D9in), .c(cBPL2DAT), .q(n_IC12329__bpl2_c1_2_G_1_Q)); // IC12329__bpl2_c1_2.G$1 @(-886.46,-469.9)
  latch_d IC12329__bpl2_c1_3_G_1(.d(D5in), .c(cBPL2DAT), .q(n_IC12329__bpl2_c1_3_G_1_Q)); // IC12329__bpl2_c1_3.G$1 @(-886.46,-469.9)
  latch_d IC12330__bpl2_c1_1_G_1(.d(n_IC12329__bpl2_c1_1_G_1_Q), .c(BPL_LDAT), .q(n_IC12330__bpl2_c1_1_G_1_Q)); // IC12330__bpl2_c1_1.G$1 @(-868.68,-469.9)
  latch_d IC12330__bpl2_c1_2_G_1(.d(n_IC12329__bpl2_c1_2_G_1_Q), .c(BPL_LDAT), .q(n_IC12330__bpl2_c1_2_G_1_Q)); // IC12330__bpl2_c1_2.G$1 @(-868.68,-469.9)
  latch_d IC12330__bpl2_c1_3_G_1(.d(n_IC12329__bpl2_c1_3_G_1_Q), .c(BPL_LDAT), .q(n_IC12330__bpl2_c1_3_G_1_Q)); // IC12330__bpl2_c1_3.G$1 @(-868.68,-469.9)
  tranif1 IC12331__bpl2_c1_1_C(n_IC12330__bpl2_c1_1_G_1_Q, n_IC12331__bpl2_c1_1_C_P_2, BPL2_LD); // IC12331__bpl2_c1_1.C @(-840.74,-480.06)
  tranif1 IC12331__bpl2_c1_2_C(n_IC12330__bpl2_c1_2_G_1_Q, n_IC12331__bpl2_c1_2_C_P_2, BPL2_LD); // IC12331__bpl2_c1_2.C @(-840.74,-480.06)
  tranif1 IC12331__bpl2_c1_3_C(n_IC12330__bpl2_c1_3_G_1_Q, n_IC12331__bpl2_c1_3_C_P_2, BPL2_LD); // IC12331__bpl2_c1_3.C @(-840.74,-480.06)
  tranif1 IC12332__bpl2_c1_1_C(B2_Q12, n_IC12331__bpl2_c1_1_C_P_2, BPL6_SH); // IC12332__bpl2_c1_1.C @(-820.42,-480.06)
  tranif1 IC12332__bpl2_c1_2_C(n_IC12326__bpl2_c0_1_C_P_1, n_IC12331__bpl2_c1_2_C_P_2, BPL6_SH); // IC12332__bpl2_c1_2.C @(-820.42,-480.06)
  tranif1 IC12332__bpl2_c1_3_C(n_IC12326__bpl2_c0_2_C_P_1, n_IC12331__bpl2_c1_3_C_P_2, BPL6_SH); // IC12332__bpl2_c1_3.C @(-820.42,-480.06)
  tranif1 IC12333__bpl2_c1_1_C(n_IC12324__bpl2_c0_1_C_P_1, n_IC12331__bpl2_c1_1_C_P_2, BPL4_SH); // IC12333__bpl2_c1_1.C @(-800.1,-480.06)
  tranif1 IC12333__bpl2_c1_2_C(n_IC12324__bpl2_c0_2_C_P_1, n_IC12331__bpl2_c1_2_C_P_2, BPL4_SH); // IC12333__bpl2_c1_2.C @(-800.1,-480.06)
  tranif1 IC12333__bpl2_c1_3_C(n_IC12324__bpl2_c0_3_C_P_1, n_IC12331__bpl2_c1_3_C_P_2, BPL4_SH); // IC12333__bpl2_c1_3.C @(-800.1,-480.06)
  tranif1 IC12334__bpl2_c1_1_C(n_IC12334__bpl2_c1_1_C_P_1, n_IC12331__bpl2_c1_1_C_P_2, BPL2_SH); // IC12334__bpl2_c1_1.C @(-779.78,-480.06)
  tranif1 IC12334__bpl2_c1_2_C(n_IC12334__bpl2_c1_2_C_P_1, n_IC12331__bpl2_c1_2_C_P_2, BPL2_SH); // IC12334__bpl2_c1_2.C @(-779.78,-480.06)
  tranif1 IC12334__bpl2_c1_3_C(n_IC12334__bpl2_c1_3_C_P_1, n_IC12331__bpl2_c1_3_C_P_2, BPL2_SH); // IC12334__bpl2_c1_3.C @(-779.78,-480.06)
  latch_d IC12335__bpl2_c1_1_G_1(.d(n_IC12331__bpl2_c1_1_C_P_2), .c(vcc), .q(n_IC12335__bpl2_c1_1_G_1_Q)); // IC12335__bpl2_c1_1.G$1 @(-845.82,-502.92)
  latch_d IC12335__bpl2_c1_2_G_1(.d(n_IC12331__bpl2_c1_2_C_P_2), .c(vcc), .q(n_IC12335__bpl2_c1_2_G_1_Q)); // IC12335__bpl2_c1_2.G$1 @(-845.82,-502.92)
  latch_d IC12335__bpl2_c1_3_G_1(.d(n_IC12331__bpl2_c1_3_C_P_2), .c(vcc), .q(n_IC12335__bpl2_c1_3_G_1_Q)); // IC12335__bpl2_c1_3.G$1 @(-845.82,-502.92)
  latch_d IC12336__bpl2_c1_1_G_1(.d(n_IC12335__bpl2_c1_1_G_1_Q), .c(C7M1), .q(B2_Q13)); // IC12336__bpl2_c1_1.G$1 @(-845.82,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12336__bpl2_c1_2_G_1(.d(n_IC12335__bpl2_c1_2_G_1_Q), .c(C7M1), .q(n_IC12334__bpl2_c1_1_C_P_1)); // IC12336__bpl2_c1_2.G$1 @(-845.82,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12336__bpl2_c1_3_G_1(.d(n_IC12335__bpl2_c1_3_G_1_Q), .c(C7M1), .q(n_IC12334__bpl2_c1_2_C_P_1)); // IC12336__bpl2_c1_3.G$1 @(-845.82,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12337__bpl2_c2_1_G_1(.d(D14in), .c(cBPL2DAT), .q(n_IC12337__bpl2_c2_1_G_1_Q)); // IC12337__bpl2_c2_1.G$1 @(-731.52,-469.9)
  latch_d IC12337__bpl2_c2_2_G_1(.d(D10in), .c(cBPL2DAT), .q(n_IC12337__bpl2_c2_2_G_1_Q)); // IC12337__bpl2_c2_2.G$1 @(-731.52,-469.9)
  latch_d IC12337__bpl2_c2_3_G_1(.d(D6in), .c(cBPL2DAT), .q(n_IC12337__bpl2_c2_3_G_1_Q)); // IC12337__bpl2_c2_3.G$1 @(-731.52,-469.9)
  latch_d IC12338__bpl2_c2_1_G_1(.d(n_IC12337__bpl2_c2_1_G_1_Q), .c(BPL_LDAT), .q(n_IC12338__bpl2_c2_1_G_1_Q)); // IC12338__bpl2_c2_1.G$1 @(-713.74,-469.9)
  latch_d IC12338__bpl2_c2_2_G_1(.d(n_IC12337__bpl2_c2_2_G_1_Q), .c(BPL_LDAT), .q(n_IC12338__bpl2_c2_2_G_1_Q)); // IC12338__bpl2_c2_2.G$1 @(-713.74,-469.9)
  latch_d IC12338__bpl2_c2_3_G_1(.d(n_IC12337__bpl2_c2_3_G_1_Q), .c(BPL_LDAT), .q(n_IC12338__bpl2_c2_3_G_1_Q)); // IC12338__bpl2_c2_3.G$1 @(-713.74,-469.9)
  tranif1 IC12339__bpl2_c2_1_C(n_IC12338__bpl2_c2_1_G_1_Q, n_IC12339__bpl2_c2_1_C_P_2, BPL2_LD); // IC12339__bpl2_c2_1.C @(-685.8,-480.06)
  tranif1 IC12339__bpl2_c2_2_C(n_IC12338__bpl2_c2_2_G_1_Q, n_IC12339__bpl2_c2_2_C_P_2, BPL2_LD); // IC12339__bpl2_c2_2.C @(-685.8,-480.06)
  tranif1 IC12339__bpl2_c2_3_C(n_IC12338__bpl2_c2_3_G_1_Q, n_IC12339__bpl2_c2_3_C_P_2, BPL2_LD); // IC12339__bpl2_c2_3.C @(-685.8,-480.06)
  tranif1 IC12340__bpl2_c2_1_C(B2_Q13, n_IC12339__bpl2_c2_1_C_P_2, BPL6_SH); // IC12340__bpl2_c2_1.C @(-665.48,-480.06)
  tranif1 IC12340__bpl2_c2_2_C(n_IC12334__bpl2_c1_1_C_P_1, n_IC12339__bpl2_c2_2_C_P_2, BPL6_SH); // IC12340__bpl2_c2_2.C @(-665.48,-480.06)
  tranif1 IC12340__bpl2_c2_3_C(n_IC12334__bpl2_c1_2_C_P_1, n_IC12339__bpl2_c2_3_C_P_2, BPL6_SH); // IC12340__bpl2_c2_3.C @(-665.48,-480.06)
  tranif1 IC12341__bpl2_c2_1_C(B2_Q12, n_IC12339__bpl2_c2_1_C_P_2, BPL4_SH); // IC12341__bpl2_c2_1.C @(-645.16,-480.06)
  tranif1 IC12341__bpl2_c2_2_C(n_IC12326__bpl2_c0_1_C_P_1, n_IC12339__bpl2_c2_2_C_P_2, BPL4_SH); // IC12341__bpl2_c2_2.C @(-645.16,-480.06)
  tranif1 IC12341__bpl2_c2_3_C(n_IC12326__bpl2_c0_2_C_P_1, n_IC12339__bpl2_c2_3_C_P_2, BPL4_SH); // IC12341__bpl2_c2_3.C @(-645.16,-480.06)
  tranif1 IC12342__bpl2_c2_1_C(n_IC12325__bpl2_c0_1_C_P_1, n_IC12339__bpl2_c2_1_C_P_2, BPL2_SH); // IC12342__bpl2_c2_1.C @(-624.84,-480.06)
  tranif1 IC12342__bpl2_c2_2_C(n_IC12325__bpl2_c0_2_C_P_1, n_IC12339__bpl2_c2_2_C_P_2, BPL2_SH); // IC12342__bpl2_c2_2.C @(-624.84,-480.06)
  tranif1 IC12342__bpl2_c2_3_C(n_IC12325__bpl2_c0_3_C_P_1, n_IC12339__bpl2_c2_3_C_P_2, BPL2_SH); // IC12342__bpl2_c2_3.C @(-624.84,-480.06)
  latch_d IC12343__bpl2_c2_1_G_1(.d(n_IC12339__bpl2_c2_1_C_P_2), .c(vcc), .q(n_IC12343__bpl2_c2_1_G_1_Q)); // IC12343__bpl2_c2_1.G$1 @(-690.88,-502.92)
  latch_d IC12343__bpl2_c2_2_G_1(.d(n_IC12339__bpl2_c2_2_C_P_2), .c(vcc), .q(n_IC12343__bpl2_c2_2_G_1_Q)); // IC12343__bpl2_c2_2.G$1 @(-690.88,-502.92)
  latch_d IC12343__bpl2_c2_3_G_1(.d(n_IC12339__bpl2_c2_3_C_P_2), .c(vcc), .q(n_IC12343__bpl2_c2_3_G_1_Q)); // IC12343__bpl2_c2_3.G$1 @(-690.88,-502.92)
  latch_d IC12344__bpl2_c2_1_G_1(.d(n_IC12343__bpl2_c2_1_G_1_Q), .c(C7M1), .q(B2_Q14)); // IC12344__bpl2_c2_1.G$1 @(-690.88,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12344__bpl2_c2_2_G_1(.d(n_IC12343__bpl2_c2_2_G_1_Q), .c(C7M1), .q(n_IC12325__bpl2_c0_1_C_P_1)); // IC12344__bpl2_c2_2.G$1 @(-690.88,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12344__bpl2_c2_3_G_1(.d(n_IC12343__bpl2_c2_3_G_1_Q), .c(C7M1), .q(n_IC12325__bpl2_c0_2_C_P_1)); // IC12344__bpl2_c2_3.G$1 @(-690.88,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12345__bpl2_c3_1_G_1(.d(D15in), .c(cBPL2DAT), .q(n_IC12345__bpl2_c3_1_G_1_Q)); // IC12345__bpl2_c3_1.G$1 @(-576.58,-469.9)
  latch_d IC12345__bpl2_c3_2_G_1(.d(D11in), .c(cBPL2DAT), .q(n_IC12345__bpl2_c3_2_G_1_Q)); // IC12345__bpl2_c3_2.G$1 @(-576.58,-469.9)
  latch_d IC12345__bpl2_c3_3_G_1(.d(D7in), .c(cBPL2DAT), .q(n_IC12345__bpl2_c3_3_G_1_Q)); // IC12345__bpl2_c3_3.G$1 @(-576.58,-469.9)
  latch_d IC12346__bpl2_c3_1_G_1(.d(n_IC12345__bpl2_c3_1_G_1_Q), .c(BPL_LDAT), .q(n_IC12346__bpl2_c3_1_G_1_Q)); // IC12346__bpl2_c3_1.G$1 @(-558.8,-469.9)
  latch_d IC12346__bpl2_c3_2_G_1(.d(n_IC12345__bpl2_c3_2_G_1_Q), .c(BPL_LDAT), .q(n_IC12346__bpl2_c3_2_G_1_Q)); // IC12346__bpl2_c3_2.G$1 @(-558.8,-469.9)
  latch_d IC12346__bpl2_c3_3_G_1(.d(n_IC12345__bpl2_c3_3_G_1_Q), .c(BPL_LDAT), .q(n_IC12346__bpl2_c3_3_G_1_Q)); // IC12346__bpl2_c3_3.G$1 @(-558.8,-469.9)
  tranif1 IC12347__bpl2_c3_1_C(n_IC12346__bpl2_c3_1_G_1_Q, n_IC12347__bpl2_c3_1_C_P_2, BPL2_LD); // IC12347__bpl2_c3_1.C @(-530.86,-480.06)
  tranif1 IC12347__bpl2_c3_2_C(n_IC12346__bpl2_c3_2_G_1_Q, n_IC12347__bpl2_c3_2_C_P_2, BPL2_LD); // IC12347__bpl2_c3_2.C @(-530.86,-480.06)
  tranif1 IC12347__bpl2_c3_3_C(n_IC12346__bpl2_c3_3_G_1_Q, n_IC12347__bpl2_c3_3_C_P_2, BPL2_LD); // IC12347__bpl2_c3_3.C @(-530.86,-480.06)
  tranif1 IC12348__bpl2_c3_1_C(B2_Q14, n_IC12347__bpl2_c3_1_C_P_2, BPL6_SH); // IC12348__bpl2_c3_1.C @(-510.54,-480.06)
  tranif1 IC12348__bpl2_c3_2_C(n_IC12325__bpl2_c0_1_C_P_1, n_IC12347__bpl2_c3_2_C_P_2, BPL6_SH); // IC12348__bpl2_c3_2.C @(-510.54,-480.06)
  tranif1 IC12348__bpl2_c3_3_C(n_IC12325__bpl2_c0_2_C_P_1, n_IC12347__bpl2_c3_3_C_P_2, BPL6_SH); // IC12348__bpl2_c3_3.C @(-510.54,-480.06)
  tranif1 IC12349__bpl2_c3_1_C(B2_Q13, n_IC12347__bpl2_c3_1_C_P_2, BPL4_SH); // IC12349__bpl2_c3_1.C @(-490.22,-480.06)
  tranif1 IC12349__bpl2_c3_2_C(n_IC12334__bpl2_c1_1_C_P_1, n_IC12347__bpl2_c3_2_C_P_2, BPL4_SH); // IC12349__bpl2_c3_2.C @(-490.22,-480.06)
  tranif1 IC12349__bpl2_c3_3_C(n_IC12334__bpl2_c1_2_C_P_1, n_IC12347__bpl2_c3_3_C_P_2, BPL4_SH); // IC12349__bpl2_c3_3.C @(-490.22,-480.06)
  tranif1 IC12350__bpl2_c3_1_C(n_IC12324__bpl2_c0_1_C_P_1, n_IC12347__bpl2_c3_1_C_P_2, BPL2_SH); // IC12350__bpl2_c3_1.C @(-469.9,-480.06)
  tranif1 IC12350__bpl2_c3_2_C(n_IC12324__bpl2_c0_2_C_P_1, n_IC12347__bpl2_c3_2_C_P_2, BPL2_SH); // IC12350__bpl2_c3_2.C @(-469.9,-480.06)
  tranif1 IC12350__bpl2_c3_3_C(n_IC12324__bpl2_c0_3_C_P_1, n_IC12347__bpl2_c3_3_C_P_2, BPL2_SH); // IC12350__bpl2_c3_3.C @(-469.9,-480.06)
  latch_d IC12351__bpl2_c3_1_G_1(.d(n_IC12347__bpl2_c3_1_C_P_2), .c(vcc), .q(n_IC12351__bpl2_c3_1_G_1_Q)); // IC12351__bpl2_c3_1.G$1 @(-535.94,-502.92)
  latch_d IC12351__bpl2_c3_2_G_1(.d(n_IC12347__bpl2_c3_2_C_P_2), .c(vcc), .q(n_IC12351__bpl2_c3_2_G_1_Q)); // IC12351__bpl2_c3_2.G$1 @(-535.94,-502.92)
  latch_d IC12351__bpl2_c3_3_G_1(.d(n_IC12347__bpl2_c3_3_C_P_2), .c(vcc), .q(n_IC12351__bpl2_c3_3_G_1_Q)); // IC12351__bpl2_c3_3.G$1 @(-535.94,-502.92)
  latch_d IC12352__bpl2_c3_1_G_1(.d(n_IC12351__bpl2_c3_1_G_1_Q), .c(C7M1), .q(B2_Q15)); // IC12352__bpl2_c3_1.G$1 @(-535.94,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12352__bpl2_c3_2_G_1(.d(n_IC12351__bpl2_c3_2_G_1_Q), .c(C7M1), .q(n_IC12324__bpl2_c0_1_C_P_1)); // IC12352__bpl2_c3_2.G$1 @(-535.94,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12352__bpl2_c3_3_G_1(.d(n_IC12351__bpl2_c3_3_G_1_Q), .c(C7M1), .q(n_IC12324__bpl2_c0_2_C_P_1)); // IC12352__bpl2_c3_3.G$1 @(-535.94,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12366__bpl1_c0_1_G_1(.d(D12in), .c(cBPL1DAT), .q(n_IC12366__bpl1_c0_1_G_1_Q)); // IC12366__bpl1_c0_1.G$1 @(-1666.24,-469.9)
  latch_d IC12366__bpl1_c0_2_G_1(.d(D8in), .c(cBPL1DAT), .q(n_IC12366__bpl1_c0_2_G_1_Q)); // IC12366__bpl1_c0_2.G$1 @(-1666.24,-469.9)
  latch_d IC12366__bpl1_c0_3_G_1(.d(D4in), .c(cBPL1DAT), .q(n_IC12366__bpl1_c0_3_G_1_Q)); // IC12366__bpl1_c0_3.G$1 @(-1666.24,-469.9)
  latch_d IC12367__bpl1_c0_1_G_1(.d(n_IC12366__bpl1_c0_1_G_1_Q), .c(BPL_LDAT), .q(n_IC12367__bpl1_c0_1_G_1_Q)); // IC12367__bpl1_c0_1.G$1 @(-1648.46,-469.9)
  latch_d IC12367__bpl1_c0_2_G_1(.d(n_IC12366__bpl1_c0_2_G_1_Q), .c(BPL_LDAT), .q(n_IC12367__bpl1_c0_2_G_1_Q)); // IC12367__bpl1_c0_2.G$1 @(-1648.46,-469.9)
  latch_d IC12367__bpl1_c0_3_G_1(.d(n_IC12366__bpl1_c0_3_G_1_Q), .c(BPL_LDAT), .q(n_IC12367__bpl1_c0_3_G_1_Q)); // IC12367__bpl1_c0_3.G$1 @(-1648.46,-469.9)
  tranif1 IC12368__bpl1_c0_1_C(n_IC12367__bpl1_c0_1_G_1_Q, n_IC12368__bpl1_c0_1_C_P_2, BPL1_LD); // IC12368__bpl1_c0_1.C @(-1620.52,-480.06)
  tranif1 IC12368__bpl1_c0_2_C(n_IC12367__bpl1_c0_2_G_1_Q, n_IC12368__bpl1_c0_2_C_P_2, BPL1_LD); // IC12368__bpl1_c0_2.C @(-1620.52,-480.06)
  tranif1 IC12368__bpl1_c0_3_C(n_IC12367__bpl1_c0_3_G_1_Q, n_IC12368__bpl1_c0_3_C_P_2, BPL1_LD); // IC12368__bpl1_c0_3.C @(-1620.52,-480.06)
  tranif1 IC12369__bpl1_c0_1_C(n_IC12369__bpl1_c0_1_C_P_1, n_IC12368__bpl1_c0_1_C_P_2, BPL5_SH); // IC12369__bpl1_c0_1.C @(-1600.2,-480.06)
  tranif1 IC12369__bpl1_c0_2_C(n_IC12369__bpl1_c0_2_C_P_1, n_IC12368__bpl1_c0_2_C_P_2, BPL5_SH); // IC12369__bpl1_c0_2.C @(-1600.2,-480.06)
  tranif1 IC12369__bpl1_c0_3_C(n_IC12369__bpl1_c0_3_C_P_1, n_IC12368__bpl1_c0_3_C_P_2, BPL5_SH); // IC12369__bpl1_c0_3.C @(-1600.2,-480.06)
  tranif1 IC12370__bpl1_c0_1_C(n_IC12370__bpl1_c0_1_C_P_1, n_IC12368__bpl1_c0_1_C_P_2, BPL3_SH); // IC12370__bpl1_c0_1.C @(-1579.88,-480.06)
  tranif1 IC12370__bpl1_c0_2_C(n_IC12370__bpl1_c0_2_C_P_1, n_IC12368__bpl1_c0_2_C_P_2, BPL3_SH); // IC12370__bpl1_c0_2.C @(-1579.88,-480.06)
  tranif1 IC12370__bpl1_c0_3_C(n_IC12370__bpl1_c0_3_C_P_1, n_IC12368__bpl1_c0_3_C_P_2, BPL3_SH); // IC12370__bpl1_c0_3.C @(-1579.88,-480.06)
  tranif1 IC12371__bpl1_c0_1_C(n_IC12371__bpl1_c0_1_C_P_1, n_IC12368__bpl1_c0_1_C_P_2, BPL1_SH); // IC12371__bpl1_c0_1.C @(-1559.56,-480.06)
  tranif1 IC12371__bpl1_c0_2_C(n_IC12371__bpl1_c0_2_C_P_1, n_IC12368__bpl1_c0_2_C_P_2, BPL1_SH); // IC12371__bpl1_c0_2.C @(-1559.56,-480.06)
  tranif1 IC12371__bpl1_c0_3_C(n_IC12371__bpl1_c0_3_C_P_1, n_IC12368__bpl1_c0_3_C_P_2, BPL1_SH); // IC12371__bpl1_c0_3.C @(-1559.56,-480.06)
  latch_d IC12372__bpl1_c0_1_G_1(.d(n_IC12368__bpl1_c0_1_C_P_2), .c(vcc), .q(n_IC12372__bpl1_c0_1_G_1_Q)); // IC12372__bpl1_c0_1.G$1 @(-1625.6,-502.92)
  latch_d IC12372__bpl1_c0_2_G_1(.d(n_IC12368__bpl1_c0_2_C_P_2), .c(vcc), .q(n_IC12372__bpl1_c0_2_G_1_Q)); // IC12372__bpl1_c0_2.G$1 @(-1625.6,-502.92)
  latch_d IC12372__bpl1_c0_3_G_1(.d(n_IC12368__bpl1_c0_3_C_P_2), .c(vcc), .q(n_IC12372__bpl1_c0_3_G_1_Q)); // IC12372__bpl1_c0_3.G$1 @(-1625.6,-502.92)
  latch_d IC12373__bpl1_c0_1_G_1(.d(n_IC12372__bpl1_c0_1_G_1_Q), .c(C7M1), .q(B1_Q12)); // IC12373__bpl1_c0_1.G$1 @(-1625.6,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12373__bpl1_c0_2_G_1(.d(n_IC12372__bpl1_c0_2_G_1_Q), .c(C7M1), .q(n_IC12371__bpl1_c0_1_C_P_1)); // IC12373__bpl1_c0_2.G$1 @(-1625.6,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12373__bpl1_c0_3_G_1(.d(n_IC12372__bpl1_c0_3_G_1_Q), .c(C7M1), .q(n_IC12371__bpl1_c0_2_C_P_1)); // IC12373__bpl1_c0_3.G$1 @(-1625.6,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12374__bpl1_c1_1_G_1(.d(D13in), .c(cBPL1DAT), .q(n_IC12374__bpl1_c1_1_G_1_Q)); // IC12374__bpl1_c1_1.G$1 @(-1511.3,-469.9)
  latch_d IC12374__bpl1_c1_2_G_1(.d(D9in), .c(cBPL1DAT), .q(n_IC12374__bpl1_c1_2_G_1_Q)); // IC12374__bpl1_c1_2.G$1 @(-1511.3,-469.9)
  latch_d IC12374__bpl1_c1_3_G_1(.d(D5in), .c(cBPL1DAT), .q(n_IC12374__bpl1_c1_3_G_1_Q)); // IC12374__bpl1_c1_3.G$1 @(-1511.3,-469.9)
  latch_d IC12375__bpl1_c1_1_G_1(.d(n_IC12374__bpl1_c1_1_G_1_Q), .c(BPL_LDAT), .q(n_IC12375__bpl1_c1_1_G_1_Q)); // IC12375__bpl1_c1_1.G$1 @(-1493.52,-469.9)
  latch_d IC12375__bpl1_c1_2_G_1(.d(n_IC12374__bpl1_c1_2_G_1_Q), .c(BPL_LDAT), .q(n_IC12375__bpl1_c1_2_G_1_Q)); // IC12375__bpl1_c1_2.G$1 @(-1493.52,-469.9)
  latch_d IC12375__bpl1_c1_3_G_1(.d(n_IC12374__bpl1_c1_3_G_1_Q), .c(BPL_LDAT), .q(n_IC12375__bpl1_c1_3_G_1_Q)); // IC12375__bpl1_c1_3.G$1 @(-1493.52,-469.9)
  tranif1 IC12376__bpl1_c1_1_C(n_IC12375__bpl1_c1_1_G_1_Q, n_IC12376__bpl1_c1_1_C_P_2, BPL1_LD); // IC12376__bpl1_c1_1.C @(-1465.58,-480.06)
  tranif1 IC12376__bpl1_c1_2_C(n_IC12375__bpl1_c1_2_G_1_Q, n_IC12376__bpl1_c1_2_C_P_2, BPL1_LD); // IC12376__bpl1_c1_2.C @(-1465.58,-480.06)
  tranif1 IC12376__bpl1_c1_3_C(n_IC12375__bpl1_c1_3_G_1_Q, n_IC12376__bpl1_c1_3_C_P_2, BPL1_LD); // IC12376__bpl1_c1_3.C @(-1465.58,-480.06)
  tranif1 IC12377__bpl1_c1_1_C(B1_Q12, n_IC12376__bpl1_c1_1_C_P_2, BPL5_SH); // IC12377__bpl1_c1_1.C @(-1445.26,-480.06)
  tranif1 IC12377__bpl1_c1_2_C(n_IC12371__bpl1_c0_1_C_P_1, n_IC12376__bpl1_c1_2_C_P_2, BPL5_SH); // IC12377__bpl1_c1_2.C @(-1445.26,-480.06)
  tranif1 IC12377__bpl1_c1_3_C(n_IC12371__bpl1_c0_2_C_P_1, n_IC12376__bpl1_c1_3_C_P_2, BPL5_SH); // IC12377__bpl1_c1_3.C @(-1445.26,-480.06)
  tranif1 IC12378__bpl1_c1_1_C(n_IC12369__bpl1_c0_1_C_P_1, n_IC12376__bpl1_c1_1_C_P_2, BPL3_SH); // IC12378__bpl1_c1_1.C @(-1424.94,-480.06)
  tranif1 IC12378__bpl1_c1_2_C(n_IC12369__bpl1_c0_2_C_P_1, n_IC12376__bpl1_c1_2_C_P_2, BPL3_SH); // IC12378__bpl1_c1_2.C @(-1424.94,-480.06)
  tranif1 IC12378__bpl1_c1_3_C(n_IC12369__bpl1_c0_3_C_P_1, n_IC12376__bpl1_c1_3_C_P_2, BPL3_SH); // IC12378__bpl1_c1_3.C @(-1424.94,-480.06)
  tranif1 IC12379__bpl1_c1_1_C(n_IC12379__bpl1_c1_1_C_P_1, n_IC12376__bpl1_c1_1_C_P_2, BPL1_SH); // IC12379__bpl1_c1_1.C @(-1404.62,-480.06)
  tranif1 IC12379__bpl1_c1_2_C(n_IC12379__bpl1_c1_2_C_P_1, n_IC12376__bpl1_c1_2_C_P_2, BPL1_SH); // IC12379__bpl1_c1_2.C @(-1404.62,-480.06)
  tranif1 IC12379__bpl1_c1_3_C(n_IC12379__bpl1_c1_3_C_P_1, n_IC12376__bpl1_c1_3_C_P_2, BPL1_SH); // IC12379__bpl1_c1_3.C @(-1404.62,-480.06)
  latch_d IC12380__bpl1_c1_1_G_1(.d(n_IC12376__bpl1_c1_1_C_P_2), .c(vcc), .q(n_IC12380__bpl1_c1_1_G_1_Q)); // IC12380__bpl1_c1_1.G$1 @(-1470.66,-502.92)
  latch_d IC12380__bpl1_c1_2_G_1(.d(n_IC12376__bpl1_c1_2_C_P_2), .c(vcc), .q(n_IC12380__bpl1_c1_2_G_1_Q)); // IC12380__bpl1_c1_2.G$1 @(-1470.66,-502.92)
  latch_d IC12380__bpl1_c1_3_G_1(.d(n_IC12376__bpl1_c1_3_C_P_2), .c(vcc), .q(n_IC12380__bpl1_c1_3_G_1_Q)); // IC12380__bpl1_c1_3.G$1 @(-1470.66,-502.92)
  latch_d IC12381__bpl1_c1_1_G_1(.d(n_IC12380__bpl1_c1_1_G_1_Q), .c(C7M1), .q(B1_Q13)); // IC12381__bpl1_c1_1.G$1 @(-1470.66,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12381__bpl1_c1_2_G_1(.d(n_IC12380__bpl1_c1_2_G_1_Q), .c(C7M1), .q(n_IC12379__bpl1_c1_1_C_P_1)); // IC12381__bpl1_c1_2.G$1 @(-1470.66,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12381__bpl1_c1_3_G_1(.d(n_IC12380__bpl1_c1_3_G_1_Q), .c(C7M1), .q(n_IC12379__bpl1_c1_2_C_P_1)); // IC12381__bpl1_c1_3.G$1 @(-1470.66,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12382__bpl1_c2_1_G_1(.d(D14in), .c(cBPL1DAT), .q(n_IC12382__bpl1_c2_1_G_1_Q)); // IC12382__bpl1_c2_1.G$1 @(-1356.36,-469.9)
  latch_d IC12382__bpl1_c2_2_G_1(.d(D10in), .c(cBPL1DAT), .q(n_IC12382__bpl1_c2_2_G_1_Q)); // IC12382__bpl1_c2_2.G$1 @(-1356.36,-469.9)
  latch_d IC12382__bpl1_c2_3_G_1(.d(D6in), .c(cBPL1DAT), .q(n_IC12382__bpl1_c2_3_G_1_Q)); // IC12382__bpl1_c2_3.G$1 @(-1356.36,-469.9)
  latch_d IC12383__bpl1_c2_1_G_1(.d(n_IC12382__bpl1_c2_1_G_1_Q), .c(BPL_LDAT), .q(n_IC12383__bpl1_c2_1_G_1_Q)); // IC12383__bpl1_c2_1.G$1 @(-1338.58,-469.9)
  latch_d IC12383__bpl1_c2_2_G_1(.d(n_IC12382__bpl1_c2_2_G_1_Q), .c(BPL_LDAT), .q(n_IC12383__bpl1_c2_2_G_1_Q)); // IC12383__bpl1_c2_2.G$1 @(-1338.58,-469.9)
  latch_d IC12383__bpl1_c2_3_G_1(.d(n_IC12382__bpl1_c2_3_G_1_Q), .c(BPL_LDAT), .q(n_IC12383__bpl1_c2_3_G_1_Q)); // IC12383__bpl1_c2_3.G$1 @(-1338.58,-469.9)
  tranif1 IC12384__bpl1_c2_1_C(n_IC12383__bpl1_c2_1_G_1_Q, n_IC12384__bpl1_c2_1_C_P_2, BPL1_LD); // IC12384__bpl1_c2_1.C @(-1310.64,-480.06)
  tranif1 IC12384__bpl1_c2_2_C(n_IC12383__bpl1_c2_2_G_1_Q, n_IC12384__bpl1_c2_2_C_P_2, BPL1_LD); // IC12384__bpl1_c2_2.C @(-1310.64,-480.06)
  tranif1 IC12384__bpl1_c2_3_C(n_IC12383__bpl1_c2_3_G_1_Q, n_IC12384__bpl1_c2_3_C_P_2, BPL1_LD); // IC12384__bpl1_c2_3.C @(-1310.64,-480.06)
  tranif1 IC12385__bpl1_c2_1_C(B1_Q13, n_IC12384__bpl1_c2_1_C_P_2, BPL5_SH); // IC12385__bpl1_c2_1.C @(-1290.32,-480.06)
  tranif1 IC12385__bpl1_c2_2_C(n_IC12379__bpl1_c1_1_C_P_1, n_IC12384__bpl1_c2_2_C_P_2, BPL5_SH); // IC12385__bpl1_c2_2.C @(-1290.32,-480.06)
  tranif1 IC12385__bpl1_c2_3_C(n_IC12379__bpl1_c1_2_C_P_1, n_IC12384__bpl1_c2_3_C_P_2, BPL5_SH); // IC12385__bpl1_c2_3.C @(-1290.32,-480.06)
  tranif1 IC12386__bpl1_c2_1_C(B1_Q12, n_IC12384__bpl1_c2_1_C_P_2, BPL3_SH); // IC12386__bpl1_c2_1.C @(-1270,-480.06)
  tranif1 IC12386__bpl1_c2_2_C(n_IC12371__bpl1_c0_1_C_P_1, n_IC12384__bpl1_c2_2_C_P_2, BPL3_SH); // IC12386__bpl1_c2_2.C @(-1270,-480.06)
  tranif1 IC12386__bpl1_c2_3_C(n_IC12371__bpl1_c0_2_C_P_1, n_IC12384__bpl1_c2_3_C_P_2, BPL3_SH); // IC12386__bpl1_c2_3.C @(-1270,-480.06)
  tranif1 IC12387__bpl1_c2_1_C(n_IC12370__bpl1_c0_1_C_P_1, n_IC12384__bpl1_c2_1_C_P_2, BPL1_SH); // IC12387__bpl1_c2_1.C @(-1249.68,-480.06)
  tranif1 IC12387__bpl1_c2_2_C(n_IC12370__bpl1_c0_2_C_P_1, n_IC12384__bpl1_c2_2_C_P_2, BPL1_SH); // IC12387__bpl1_c2_2.C @(-1249.68,-480.06)
  tranif1 IC12387__bpl1_c2_3_C(n_IC12370__bpl1_c0_3_C_P_1, n_IC12384__bpl1_c2_3_C_P_2, BPL1_SH); // IC12387__bpl1_c2_3.C @(-1249.68,-480.06)
  latch_d IC12388__bpl1_c2_1_G_1(.d(n_IC12384__bpl1_c2_1_C_P_2), .c(vcc), .q(n_IC12388__bpl1_c2_1_G_1_Q)); // IC12388__bpl1_c2_1.G$1 @(-1315.72,-502.92)
  latch_d IC12388__bpl1_c2_2_G_1(.d(n_IC12384__bpl1_c2_2_C_P_2), .c(vcc), .q(n_IC12388__bpl1_c2_2_G_1_Q)); // IC12388__bpl1_c2_2.G$1 @(-1315.72,-502.92)
  latch_d IC12388__bpl1_c2_3_G_1(.d(n_IC12384__bpl1_c2_3_C_P_2), .c(vcc), .q(n_IC12388__bpl1_c2_3_G_1_Q)); // IC12388__bpl1_c2_3.G$1 @(-1315.72,-502.92)
  latch_d IC12389__bpl1_c2_1_G_1(.d(n_IC12388__bpl1_c2_1_G_1_Q), .c(C7M1), .q(B1_Q14)); // IC12389__bpl1_c2_1.G$1 @(-1315.72,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12389__bpl1_c2_2_G_1(.d(n_IC12388__bpl1_c2_2_G_1_Q), .c(C7M1), .q(n_IC12370__bpl1_c0_1_C_P_1)); // IC12389__bpl1_c2_2.G$1 @(-1315.72,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12389__bpl1_c2_3_G_1(.d(n_IC12388__bpl1_c2_3_G_1_Q), .c(C7M1), .q(n_IC12370__bpl1_c0_2_C_P_1)); // IC12389__bpl1_c2_3.G$1 @(-1315.72,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12390__bpl1_c3_1_G_1(.d(D15in), .c(cBPL1DAT), .q(n_IC12390__bpl1_c3_1_G_1_Q)); // IC12390__bpl1_c3_1.G$1 @(-1201.42,-469.9)
  latch_d IC12390__bpl1_c3_2_G_1(.d(D11in), .c(cBPL1DAT), .q(n_IC12390__bpl1_c3_2_G_1_Q)); // IC12390__bpl1_c3_2.G$1 @(-1201.42,-469.9)
  latch_d IC12390__bpl1_c3_3_G_1(.d(D7in), .c(cBPL1DAT), .q(n_IC12390__bpl1_c3_3_G_1_Q)); // IC12390__bpl1_c3_3.G$1 @(-1201.42,-469.9)
  latch_d IC12391__bpl1_c3_1_G_1(.d(n_IC12390__bpl1_c3_1_G_1_Q), .c(BPL_LDAT), .q(n_IC12391__bpl1_c3_1_G_1_Q)); // IC12391__bpl1_c3_1.G$1 @(-1183.64,-469.9)
  latch_d IC12391__bpl1_c3_2_G_1(.d(n_IC12390__bpl1_c3_2_G_1_Q), .c(BPL_LDAT), .q(n_IC12391__bpl1_c3_2_G_1_Q)); // IC12391__bpl1_c3_2.G$1 @(-1183.64,-469.9)
  latch_d IC12391__bpl1_c3_3_G_1(.d(n_IC12390__bpl1_c3_3_G_1_Q), .c(BPL_LDAT), .q(n_IC12391__bpl1_c3_3_G_1_Q)); // IC12391__bpl1_c3_3.G$1 @(-1183.64,-469.9)
  tranif1 IC12392__bpl1_c3_1_C(n_IC12391__bpl1_c3_1_G_1_Q, n_IC12392__bpl1_c3_1_C_P_2, BPL1_LD); // IC12392__bpl1_c3_1.C @(-1155.7,-480.06)
  tranif1 IC12392__bpl1_c3_2_C(n_IC12391__bpl1_c3_2_G_1_Q, n_IC12392__bpl1_c3_2_C_P_2, BPL1_LD); // IC12392__bpl1_c3_2.C @(-1155.7,-480.06)
  tranif1 IC12392__bpl1_c3_3_C(n_IC12391__bpl1_c3_3_G_1_Q, n_IC12392__bpl1_c3_3_C_P_2, BPL1_LD); // IC12392__bpl1_c3_3.C @(-1155.7,-480.06)
  tranif1 IC12393__bpl1_c3_1_C(B1_Q14, n_IC12392__bpl1_c3_1_C_P_2, BPL5_SH); // IC12393__bpl1_c3_1.C @(-1135.38,-480.06)
  tranif1 IC12393__bpl1_c3_2_C(n_IC12370__bpl1_c0_1_C_P_1, n_IC12392__bpl1_c3_2_C_P_2, BPL5_SH); // IC12393__bpl1_c3_2.C @(-1135.38,-480.06)
  tranif1 IC12393__bpl1_c3_3_C(n_IC12370__bpl1_c0_2_C_P_1, n_IC12392__bpl1_c3_3_C_P_2, BPL5_SH); // IC12393__bpl1_c3_3.C @(-1135.38,-480.06)
  tranif1 IC12394__bpl1_c3_1_C(B1_Q13, n_IC12392__bpl1_c3_1_C_P_2, BPL3_SH); // IC12394__bpl1_c3_1.C @(-1115.06,-480.06)
  tranif1 IC12394__bpl1_c3_2_C(n_IC12379__bpl1_c1_1_C_P_1, n_IC12392__bpl1_c3_2_C_P_2, BPL3_SH); // IC12394__bpl1_c3_2.C @(-1115.06,-480.06)
  tranif1 IC12394__bpl1_c3_3_C(n_IC12379__bpl1_c1_2_C_P_1, n_IC12392__bpl1_c3_3_C_P_2, BPL3_SH); // IC12394__bpl1_c3_3.C @(-1115.06,-480.06)
  tranif1 IC12395__bpl1_c3_1_C(n_IC12369__bpl1_c0_1_C_P_1, n_IC12392__bpl1_c3_1_C_P_2, BPL1_SH); // IC12395__bpl1_c3_1.C @(-1094.74,-480.06)
  tranif1 IC12395__bpl1_c3_2_C(n_IC12369__bpl1_c0_2_C_P_1, n_IC12392__bpl1_c3_2_C_P_2, BPL1_SH); // IC12395__bpl1_c3_2.C @(-1094.74,-480.06)
  tranif1 IC12395__bpl1_c3_3_C(n_IC12369__bpl1_c0_3_C_P_1, n_IC12392__bpl1_c3_3_C_P_2, BPL1_SH); // IC12395__bpl1_c3_3.C @(-1094.74,-480.06)
  latch_d IC12396__bpl1_c3_1_G_1(.d(n_IC12392__bpl1_c3_1_C_P_2), .c(vcc), .q(n_IC12396__bpl1_c3_1_G_1_Q)); // IC12396__bpl1_c3_1.G$1 @(-1160.78,-502.92)
  latch_d IC12396__bpl1_c3_2_G_1(.d(n_IC12392__bpl1_c3_2_C_P_2), .c(vcc), .q(n_IC12396__bpl1_c3_2_G_1_Q)); // IC12396__bpl1_c3_2.G$1 @(-1160.78,-502.92)
  latch_d IC12396__bpl1_c3_3_G_1(.d(n_IC12392__bpl1_c3_3_C_P_2), .c(vcc), .q(n_IC12396__bpl1_c3_3_G_1_Q)); // IC12396__bpl1_c3_3.G$1 @(-1160.78,-502.92)
  latch_d IC12397__bpl1_c3_1_G_1(.d(n_IC12396__bpl1_c3_1_G_1_Q), .c(C7M1), .q(B1_Q15)); // IC12397__bpl1_c3_1.G$1 @(-1160.78,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12397__bpl1_c3_2_G_1(.d(n_IC12396__bpl1_c3_2_G_1_Q), .c(C7M1), .q(n_IC12369__bpl1_c0_1_C_P_1)); // IC12397__bpl1_c3_2.G$1 @(-1160.78,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12397__bpl1_c3_3_G_1(.d(n_IC12396__bpl1_c3_3_G_1_Q), .c(C7M1), .q(n_IC12369__bpl1_c0_2_C_P_1)); // IC12397__bpl1_c3_3.G$1 @(-1160.78,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12398__bpl4_c0_1_G_1(.d(D14in), .c(cBPL4DAT), .q(n_IC12398__bpl4_c0_1_G_1_Q)); // IC12398__bpl4_c0_1.G$1 @(-142.24,-447.04)
  latch_d IC12398__bpl4_c0_2_G_1(.d(D12in), .c(cBPL4DAT), .q(n_IC12398__bpl4_c0_2_G_1_Q)); // IC12398__bpl4_c0_2.G$1 @(-142.24,-447.04)
  latch_d IC12398__bpl4_c0_3_G_1(.d(D10in), .c(cBPL4DAT), .q(n_IC12398__bpl4_c0_3_G_1_Q)); // IC12398__bpl4_c0_3.G$1 @(-142.24,-447.04)
  latch_d IC12398__bpl4_c0_4_G_1(.d(D8in), .c(cBPL4DAT), .q(n_IC12398__bpl4_c0_4_G_1_Q)); // IC12398__bpl4_c0_4.G$1 @(-142.24,-447.04)
  latch_d IC12398__bpl4_c0_5_G_1(.d(D6in), .c(cBPL4DAT), .q(n_IC12398__bpl4_c0_5_G_1_Q)); // IC12398__bpl4_c0_5.G$1 @(-142.24,-447.04)
  latch_d IC12398__bpl4_c0_6_G_1(.d(D4in), .c(cBPL4DAT), .q(n_IC12398__bpl4_c0_6_G_1_Q)); // IC12398__bpl4_c0_6.G$1 @(-142.24,-447.04)
  latch_d IC12398__bpl4_c0_7_G_1(.d(D2in), .c(cBPL4DAT), .q(n_IC12398__bpl4_c0_7_G_1_Q)); // IC12398__bpl4_c0_7.G$1 @(-142.24,-447.04)
  latch_d IC12399__bpl4_c0_1_G_1(.d(n_IC12398__bpl4_c0_1_G_1_Q), .c(BPL_LDAT), .q(n_IC12399__bpl4_c0_1_G_1_Q)); // IC12399__bpl4_c0_1.G$1 @(-124.46,-447.04)
  latch_d IC12399__bpl4_c0_2_G_1(.d(n_IC12398__bpl4_c0_2_G_1_Q), .c(BPL_LDAT), .q(n_IC12399__bpl4_c0_2_G_1_Q)); // IC12399__bpl4_c0_2.G$1 @(-124.46,-447.04)
  latch_d IC12399__bpl4_c0_3_G_1(.d(n_IC12398__bpl4_c0_3_G_1_Q), .c(BPL_LDAT), .q(n_IC12399__bpl4_c0_3_G_1_Q)); // IC12399__bpl4_c0_3.G$1 @(-124.46,-447.04)
  latch_d IC12399__bpl4_c0_4_G_1(.d(n_IC12398__bpl4_c0_4_G_1_Q), .c(BPL_LDAT), .q(n_IC12399__bpl4_c0_4_G_1_Q)); // IC12399__bpl4_c0_4.G$1 @(-124.46,-447.04)
  latch_d IC12399__bpl4_c0_5_G_1(.d(n_IC12398__bpl4_c0_5_G_1_Q), .c(BPL_LDAT), .q(n_IC12399__bpl4_c0_5_G_1_Q)); // IC12399__bpl4_c0_5.G$1 @(-124.46,-447.04)
  latch_d IC12399__bpl4_c0_6_G_1(.d(n_IC12398__bpl4_c0_6_G_1_Q), .c(BPL_LDAT), .q(n_IC12399__bpl4_c0_6_G_1_Q)); // IC12399__bpl4_c0_6.G$1 @(-124.46,-447.04)
  latch_d IC12399__bpl4_c0_7_G_1(.d(n_IC12398__bpl4_c0_7_G_1_Q), .c(BPL_LDAT), .q(n_IC12399__bpl4_c0_7_G_1_Q)); // IC12399__bpl4_c0_7.G$1 @(-124.46,-447.04)
  tranif1 IC12400__bpl4_c0_1_C(n_IC12399__bpl4_c0_1_G_1_Q, n_IC12400__bpl4_c0_1_C_P_2, BPL4_LD); // IC12400__bpl4_c0_1.C @(-96.52,-457.2)
  tranif1 IC12400__bpl4_c0_2_C(n_IC12399__bpl4_c0_2_G_1_Q, n_IC12400__bpl4_c0_2_C_P_2, BPL4_LD); // IC12400__bpl4_c0_2.C @(-96.52,-457.2)
  tranif1 IC12400__bpl4_c0_3_C(n_IC12399__bpl4_c0_3_G_1_Q, n_IC12400__bpl4_c0_3_C_P_2, BPL4_LD); // IC12400__bpl4_c0_3.C @(-96.52,-457.2)
  tranif1 IC12400__bpl4_c0_4_C(n_IC12399__bpl4_c0_4_G_1_Q, n_IC12400__bpl4_c0_4_C_P_2, BPL4_LD); // IC12400__bpl4_c0_4.C @(-96.52,-457.2)
  tranif1 IC12400__bpl4_c0_5_C(n_IC12399__bpl4_c0_5_G_1_Q, n_IC12400__bpl4_c0_5_C_P_2, BPL4_LD); // IC12400__bpl4_c0_5.C @(-96.52,-457.2)
  tranif1 IC12400__bpl4_c0_6_C(n_IC12399__bpl4_c0_6_G_1_Q, n_IC12400__bpl4_c0_6_C_P_2, BPL4_LD); // IC12400__bpl4_c0_6.C @(-96.52,-457.2)
  tranif1 IC12400__bpl4_c0_7_C(n_IC12399__bpl4_c0_7_G_1_Q, n_IC12400__bpl4_c0_7_C_P_2, BPL4_LD); // IC12400__bpl4_c0_7.C @(-96.52,-457.2)
  tranif1 IC12401__bpl4_c0_1_C(n_IC12401__bpl4_c0_1_C_P_1, n_IC12400__bpl4_c0_1_C_P_2, BPL6_SH); // IC12401__bpl4_c0_1.C @(-76.2,-457.2)
  tranif1 IC12401__bpl4_c0_2_C(n_IC12401__bpl4_c0_2_C_P_1, n_IC12400__bpl4_c0_2_C_P_2, BPL6_SH); // IC12401__bpl4_c0_2.C @(-76.2,-457.2)
  tranif1 IC12401__bpl4_c0_3_C(n_IC12401__bpl4_c0_3_C_P_1, n_IC12400__bpl4_c0_3_C_P_2, BPL6_SH); // IC12401__bpl4_c0_3.C @(-76.2,-457.2)
  tranif1 IC12401__bpl4_c0_4_C(n_IC12401__bpl4_c0_4_C_P_1, n_IC12400__bpl4_c0_4_C_P_2, BPL6_SH); // IC12401__bpl4_c0_4.C @(-76.2,-457.2)
  tranif1 IC12401__bpl4_c0_5_C(n_IC12401__bpl4_c0_5_C_P_1, n_IC12400__bpl4_c0_5_C_P_2, BPL6_SH); // IC12401__bpl4_c0_5.C @(-76.2,-457.2)
  tranif1 IC12401__bpl4_c0_6_C(n_IC12401__bpl4_c0_6_C_P_1, n_IC12400__bpl4_c0_6_C_P_2, BPL6_SH); // IC12401__bpl4_c0_6.C @(-76.2,-457.2)
  tranif1 IC12401__bpl4_c0_7_C(n_IC12401__bpl4_c0_7_C_P_1, n_IC12400__bpl4_c0_7_C_P_2, BPL6_SH); // IC12401__bpl4_c0_7.C @(-76.2,-457.2)
  tranif1 IC12402__bpl4_c0_1_C(n_IC12402__bpl4_c0_1_C_P_1, n_IC12400__bpl4_c0_1_C_P_2, BPL4_SH); // IC12402__bpl4_c0_1.C @(-55.88,-457.2)
  tranif1 IC12402__bpl4_c0_2_C(n_IC12402__bpl4_c0_2_C_P_1, n_IC12400__bpl4_c0_2_C_P_2, BPL4_SH); // IC12402__bpl4_c0_2.C @(-55.88,-457.2)
  tranif1 IC12402__bpl4_c0_3_C(n_IC12402__bpl4_c0_3_C_P_1, n_IC12400__bpl4_c0_3_C_P_2, BPL4_SH); // IC12402__bpl4_c0_3.C @(-55.88,-457.2)
  tranif1 IC12402__bpl4_c0_4_C(n_IC12402__bpl4_c0_4_C_P_1, n_IC12400__bpl4_c0_4_C_P_2, BPL4_SH); // IC12402__bpl4_c0_4.C @(-55.88,-457.2)
  tranif1 IC12402__bpl4_c0_5_C(n_IC12402__bpl4_c0_5_C_P_1, n_IC12400__bpl4_c0_5_C_P_2, BPL4_SH); // IC12402__bpl4_c0_5.C @(-55.88,-457.2)
  tranif1 IC12402__bpl4_c0_6_C(n_IC12402__bpl4_c0_6_C_P_1, n_IC12400__bpl4_c0_6_C_P_2, BPL4_SH); // IC12402__bpl4_c0_6.C @(-55.88,-457.2)
  tranif1 IC12402__bpl4_c0_7_C(n_IC12402__bpl4_c0_7_C_P_1, n_IC12400__bpl4_c0_7_C_P_2, BPL4_SH); // IC12402__bpl4_c0_7.C @(-55.88,-457.2)
  latch_d IC12403__bpl4_c0_1_G_1(.d(n_IC12400__bpl4_c0_1_C_P_2), .c(vcc), .q(n_IC12403__bpl4_c0_1_G_1_Q)); // IC12403__bpl4_c0_1.G$1 @(-101.6,-480.06)
  latch_d IC12403__bpl4_c0_2_G_1(.d(n_IC12400__bpl4_c0_2_C_P_2), .c(vcc), .q(n_IC12403__bpl4_c0_2_G_1_Q)); // IC12403__bpl4_c0_2.G$1 @(-101.6,-480.06)
  latch_d IC12403__bpl4_c0_3_G_1(.d(n_IC12400__bpl4_c0_3_C_P_2), .c(vcc), .q(n_IC12403__bpl4_c0_3_G_1_Q)); // IC12403__bpl4_c0_3.G$1 @(-101.6,-480.06)
  latch_d IC12403__bpl4_c0_4_G_1(.d(n_IC12400__bpl4_c0_4_C_P_2), .c(vcc), .q(n_IC12403__bpl4_c0_4_G_1_Q)); // IC12403__bpl4_c0_4.G$1 @(-101.6,-480.06)
  latch_d IC12403__bpl4_c0_5_G_1(.d(n_IC12400__bpl4_c0_5_C_P_2), .c(vcc), .q(n_IC12403__bpl4_c0_5_G_1_Q)); // IC12403__bpl4_c0_5.G$1 @(-101.6,-480.06)
  latch_d IC12403__bpl4_c0_6_G_1(.d(n_IC12400__bpl4_c0_6_C_P_2), .c(vcc), .q(n_IC12403__bpl4_c0_6_G_1_Q)); // IC12403__bpl4_c0_6.G$1 @(-101.6,-480.06)
  latch_d IC12403__bpl4_c0_7_G_1(.d(n_IC12400__bpl4_c0_7_C_P_2), .c(vcc), .q(n_IC12403__bpl4_c0_7_G_1_Q)); // IC12403__bpl4_c0_7.G$1 @(-101.6,-480.06)
  latch_d IC12404__bpl4_c0_1_G_1(.d(n_IC12403__bpl4_c0_1_G_1_Q), .c(C7M1), .q(B4_Q14)); // IC12404__bpl4_c0_1.G$1 @(-101.6,-497.84) (clock C7M2 as drawn, see fixups)
  latch_d IC12404__bpl4_c0_2_G_1(.d(n_IC12403__bpl4_c0_2_G_1_Q), .c(C7M1), .q(n_IC12402__bpl4_c0_1_C_P_1)); // IC12404__bpl4_c0_2.G$1 @(-101.6,-497.84) (clock C7M2 as drawn, see fixups)
  latch_d IC12404__bpl4_c0_3_G_1(.d(n_IC12403__bpl4_c0_3_G_1_Q), .c(C7M1), .q(n_IC12402__bpl4_c0_2_C_P_1)); // IC12404__bpl4_c0_3.G$1 @(-101.6,-497.84) (clock C7M2 as drawn, see fixups)
  latch_d IC12404__bpl4_c0_4_G_1(.d(n_IC12403__bpl4_c0_4_G_1_Q), .c(C7M1), .q(n_IC12402__bpl4_c0_3_C_P_1)); // IC12404__bpl4_c0_4.G$1 @(-101.6,-497.84) (clock C7M2 as drawn, see fixups)
  latch_d IC12404__bpl4_c0_5_G_1(.d(n_IC12403__bpl4_c0_5_G_1_Q), .c(C7M1), .q(n_IC12402__bpl4_c0_4_C_P_1)); // IC12404__bpl4_c0_5.G$1 @(-101.6,-497.84) (clock C7M2 as drawn, see fixups)
  latch_d IC12404__bpl4_c0_6_G_1(.d(n_IC12403__bpl4_c0_6_G_1_Q), .c(C7M1), .q(n_IC12402__bpl4_c0_5_C_P_1)); // IC12404__bpl4_c0_6.G$1 @(-101.6,-497.84) (clock C7M2 as drawn, see fixups)
  latch_d IC12404__bpl4_c0_7_G_1(.d(n_IC12403__bpl4_c0_7_G_1_Q), .c(C7M1), .q(n_IC12402__bpl4_c0_6_C_P_1)); // IC12404__bpl4_c0_7.G$1 @(-101.6,-497.84) (clock C7M2 as drawn, see fixups)
  latch_d IC12405__bpl4_c1_1_G_1(.d(D15in), .c(cBPL4DAT), .q(n_IC12405__bpl4_c1_1_G_1_Q)); // IC12405__bpl4_c1_1.G$1 @(-7.62,-447.04)
  latch_d IC12405__bpl4_c1_2_G_1(.d(D13in), .c(cBPL4DAT), .q(n_IC12405__bpl4_c1_2_G_1_Q)); // IC12405__bpl4_c1_2.G$1 @(-7.62,-447.04)
  latch_d IC12405__bpl4_c1_3_G_1(.d(D11in), .c(cBPL4DAT), .q(n_IC12405__bpl4_c1_3_G_1_Q)); // IC12405__bpl4_c1_3.G$1 @(-7.62,-447.04)
  latch_d IC12405__bpl4_c1_4_G_1(.d(D9in), .c(cBPL4DAT), .q(n_IC12405__bpl4_c1_4_G_1_Q)); // IC12405__bpl4_c1_4.G$1 @(-7.62,-447.04)
  latch_d IC12405__bpl4_c1_5_G_1(.d(D7in), .c(cBPL4DAT), .q(n_IC12405__bpl4_c1_5_G_1_Q)); // IC12405__bpl4_c1_5.G$1 @(-7.62,-447.04)
  latch_d IC12405__bpl4_c1_6_G_1(.d(D5in), .c(cBPL4DAT), .q(n_IC12405__bpl4_c1_6_G_1_Q)); // IC12405__bpl4_c1_6.G$1 @(-7.62,-447.04)
  latch_d IC12405__bpl4_c1_7_G_1(.d(D3in), .c(cBPL4DAT), .q(n_IC12405__bpl4_c1_7_G_1_Q)); // IC12405__bpl4_c1_7.G$1 @(-7.62,-447.04)
  latch_d IC12406__bpl4_c1_1_G_1(.d(n_IC12405__bpl4_c1_1_G_1_Q), .c(BPL_LDAT), .q(n_IC12406__bpl4_c1_1_G_1_Q)); // IC12406__bpl4_c1_1.G$1 @(10.16,-447.04)
  latch_d IC12406__bpl4_c1_2_G_1(.d(n_IC12405__bpl4_c1_2_G_1_Q), .c(BPL_LDAT), .q(n_IC12406__bpl4_c1_2_G_1_Q)); // IC12406__bpl4_c1_2.G$1 @(10.16,-447.04)
  latch_d IC12406__bpl4_c1_3_G_1(.d(n_IC12405__bpl4_c1_3_G_1_Q), .c(BPL_LDAT), .q(n_IC12406__bpl4_c1_3_G_1_Q)); // IC12406__bpl4_c1_3.G$1 @(10.16,-447.04)
  latch_d IC12406__bpl4_c1_4_G_1(.d(n_IC12405__bpl4_c1_4_G_1_Q), .c(BPL_LDAT), .q(n_IC12406__bpl4_c1_4_G_1_Q)); // IC12406__bpl4_c1_4.G$1 @(10.16,-447.04)
  latch_d IC12406__bpl4_c1_5_G_1(.d(n_IC12405__bpl4_c1_5_G_1_Q), .c(BPL_LDAT), .q(n_IC12406__bpl4_c1_5_G_1_Q)); // IC12406__bpl4_c1_5.G$1 @(10.16,-447.04)
  latch_d IC12406__bpl4_c1_6_G_1(.d(n_IC12405__bpl4_c1_6_G_1_Q), .c(BPL_LDAT), .q(n_IC12406__bpl4_c1_6_G_1_Q)); // IC12406__bpl4_c1_6.G$1 @(10.16,-447.04)
  latch_d IC12406__bpl4_c1_7_G_1(.d(n_IC12405__bpl4_c1_7_G_1_Q), .c(BPL_LDAT), .q(n_IC12406__bpl4_c1_7_G_1_Q)); // IC12406__bpl4_c1_7.G$1 @(10.16,-447.04)
  tranif1 IC12407__bpl4_c1_1_C(n_IC12406__bpl4_c1_1_G_1_Q, n_IC12407__bpl4_c1_1_C_P_2, BPL4_LD); // IC12407__bpl4_c1_1.C @(38.1,-457.2)
  tranif1 IC12407__bpl4_c1_2_C(n_IC12406__bpl4_c1_2_G_1_Q, n_IC12407__bpl4_c1_2_C_P_2, BPL4_LD); // IC12407__bpl4_c1_2.C @(38.1,-457.2)
  tranif1 IC12407__bpl4_c1_3_C(n_IC12406__bpl4_c1_3_G_1_Q, n_IC12407__bpl4_c1_3_C_P_2, BPL4_LD); // IC12407__bpl4_c1_3.C @(38.1,-457.2)
  tranif1 IC12407__bpl4_c1_4_C(n_IC12406__bpl4_c1_4_G_1_Q, n_IC12407__bpl4_c1_4_C_P_2, BPL4_LD); // IC12407__bpl4_c1_4.C @(38.1,-457.2)
  tranif1 IC12407__bpl4_c1_5_C(n_IC12406__bpl4_c1_5_G_1_Q, n_IC12407__bpl4_c1_5_C_P_2, BPL4_LD); // IC12407__bpl4_c1_5.C @(38.1,-457.2)
  tranif1 IC12407__bpl4_c1_6_C(n_IC12406__bpl4_c1_6_G_1_Q, n_IC12407__bpl4_c1_6_C_P_2, BPL4_LD); // IC12407__bpl4_c1_6.C @(38.1,-457.2)
  tranif1 IC12407__bpl4_c1_7_C(n_IC12406__bpl4_c1_7_G_1_Q, n_IC12407__bpl4_c1_7_C_P_2, BPL4_LD); // IC12407__bpl4_c1_7.C @(38.1,-457.2)
  tranif1 IC12408__bpl4_c1_1_C(B4_Q14, n_IC12407__bpl4_c1_1_C_P_2, BPL6_SH); // IC12408__bpl4_c1_1.C @(58.42,-457.2)
  tranif1 IC12408__bpl4_c1_2_C(n_IC12402__bpl4_c0_1_C_P_1, n_IC12407__bpl4_c1_2_C_P_2, BPL6_SH); // IC12408__bpl4_c1_2.C @(58.42,-457.2)
  tranif1 IC12408__bpl4_c1_3_C(n_IC12402__bpl4_c0_2_C_P_1, n_IC12407__bpl4_c1_3_C_P_2, BPL6_SH); // IC12408__bpl4_c1_3.C @(58.42,-457.2)
  tranif1 IC12408__bpl4_c1_4_C(n_IC12402__bpl4_c0_3_C_P_1, n_IC12407__bpl4_c1_4_C_P_2, BPL6_SH); // IC12408__bpl4_c1_4.C @(58.42,-457.2)
  tranif1 IC12408__bpl4_c1_5_C(n_IC12402__bpl4_c0_4_C_P_1, n_IC12407__bpl4_c1_5_C_P_2, BPL6_SH); // IC12408__bpl4_c1_5.C @(58.42,-457.2)
  tranif1 IC12408__bpl4_c1_6_C(n_IC12402__bpl4_c0_5_C_P_1, n_IC12407__bpl4_c1_6_C_P_2, BPL6_SH); // IC12408__bpl4_c1_6.C @(58.42,-457.2)
  tranif1 IC12408__bpl4_c1_7_C(n_IC12402__bpl4_c0_6_C_P_1, n_IC12407__bpl4_c1_7_C_P_2, BPL6_SH); // IC12408__bpl4_c1_7.C @(58.42,-457.2)
  tranif1 IC12409__bpl4_c1_1_C(n_IC12401__bpl4_c0_1_C_P_1, n_IC12407__bpl4_c1_1_C_P_2, BPL4_SH); // IC12409__bpl4_c1_1.C @(78.74,-457.2)
  tranif1 IC12409__bpl4_c1_2_C(n_IC12401__bpl4_c0_2_C_P_1, n_IC12407__bpl4_c1_2_C_P_2, BPL4_SH); // IC12409__bpl4_c1_2.C @(78.74,-457.2)
  tranif1 IC12409__bpl4_c1_3_C(n_IC12401__bpl4_c0_3_C_P_1, n_IC12407__bpl4_c1_3_C_P_2, BPL4_SH); // IC12409__bpl4_c1_3.C @(78.74,-457.2)
  tranif1 IC12409__bpl4_c1_4_C(n_IC12401__bpl4_c0_4_C_P_1, n_IC12407__bpl4_c1_4_C_P_2, BPL4_SH); // IC12409__bpl4_c1_4.C @(78.74,-457.2)
  tranif1 IC12409__bpl4_c1_5_C(n_IC12401__bpl4_c0_5_C_P_1, n_IC12407__bpl4_c1_5_C_P_2, BPL4_SH); // IC12409__bpl4_c1_5.C @(78.74,-457.2)
  tranif1 IC12409__bpl4_c1_6_C(n_IC12401__bpl4_c0_6_C_P_1, n_IC12407__bpl4_c1_6_C_P_2, BPL4_SH); // IC12409__bpl4_c1_6.C @(78.74,-457.2)
  tranif1 IC12409__bpl4_c1_7_C(n_IC12401__bpl4_c0_7_C_P_1, n_IC12407__bpl4_c1_7_C_P_2, BPL4_SH); // IC12409__bpl4_c1_7.C @(78.74,-457.2)
  latch_d IC12410__bpl4_c1_1_G_1(.d(n_IC12407__bpl4_c1_1_C_P_2), .c(vcc), .q(n_IC12410__bpl4_c1_1_G_1_Q)); // IC12410__bpl4_c1_1.G$1 @(33.02,-480.06)
  latch_d IC12410__bpl4_c1_2_G_1(.d(n_IC12407__bpl4_c1_2_C_P_2), .c(vcc), .q(n_IC12410__bpl4_c1_2_G_1_Q)); // IC12410__bpl4_c1_2.G$1 @(33.02,-480.06)
  latch_d IC12410__bpl4_c1_3_G_1(.d(n_IC12407__bpl4_c1_3_C_P_2), .c(vcc), .q(n_IC12410__bpl4_c1_3_G_1_Q)); // IC12410__bpl4_c1_3.G$1 @(33.02,-480.06)
  latch_d IC12410__bpl4_c1_4_G_1(.d(n_IC12407__bpl4_c1_4_C_P_2), .c(vcc), .q(n_IC12410__bpl4_c1_4_G_1_Q)); // IC12410__bpl4_c1_4.G$1 @(33.02,-480.06)
  latch_d IC12410__bpl4_c1_5_G_1(.d(n_IC12407__bpl4_c1_5_C_P_2), .c(vcc), .q(n_IC12410__bpl4_c1_5_G_1_Q)); // IC12410__bpl4_c1_5.G$1 @(33.02,-480.06)
  latch_d IC12410__bpl4_c1_6_G_1(.d(n_IC12407__bpl4_c1_6_C_P_2), .c(vcc), .q(n_IC12410__bpl4_c1_6_G_1_Q)); // IC12410__bpl4_c1_6.G$1 @(33.02,-480.06)
  latch_d IC12410__bpl4_c1_7_G_1(.d(n_IC12407__bpl4_c1_7_C_P_2), .c(vcc), .q(n_IC12410__bpl4_c1_7_G_1_Q)); // IC12410__bpl4_c1_7.G$1 @(33.02,-480.06)
  latch_d IC12411__bpl4_c1_1_G_1(.d(n_IC12410__bpl4_c1_1_G_1_Q), .c(C7M1), .q(B4_Q15)); // IC12411__bpl4_c1_1.G$1 @(33.02,-497.84) (clock C7M2 as drawn, see fixups)
  latch_d IC12411__bpl4_c1_2_G_1(.d(n_IC12410__bpl4_c1_2_G_1_Q), .c(C7M1), .q(n_IC12401__bpl4_c0_1_C_P_1)); // IC12411__bpl4_c1_2.G$1 @(33.02,-497.84) (clock C7M2 as drawn, see fixups)
  latch_d IC12411__bpl4_c1_3_G_1(.d(n_IC12410__bpl4_c1_3_G_1_Q), .c(C7M1), .q(n_IC12401__bpl4_c0_2_C_P_1)); // IC12411__bpl4_c1_3.G$1 @(33.02,-497.84) (clock C7M2 as drawn, see fixups)
  latch_d IC12411__bpl4_c1_4_G_1(.d(n_IC12410__bpl4_c1_4_G_1_Q), .c(C7M1), .q(n_IC12401__bpl4_c0_3_C_P_1)); // IC12411__bpl4_c1_4.G$1 @(33.02,-497.84) (clock C7M2 as drawn, see fixups)
  latch_d IC12411__bpl4_c1_5_G_1(.d(n_IC12410__bpl4_c1_5_G_1_Q), .c(C7M1), .q(n_IC12401__bpl4_c0_4_C_P_1)); // IC12411__bpl4_c1_5.G$1 @(33.02,-497.84) (clock C7M2 as drawn, see fixups)
  latch_d IC12411__bpl4_c1_6_G_1(.d(n_IC12410__bpl4_c1_6_G_1_Q), .c(C7M1), .q(n_IC12401__bpl4_c0_5_C_P_1)); // IC12411__bpl4_c1_6.G$1 @(33.02,-497.84) (clock C7M2 as drawn, see fixups)
  latch_d IC12411__bpl4_c1_7_G_1(.d(n_IC12410__bpl4_c1_7_G_1_Q), .c(C7M1), .q(n_IC12401__bpl4_c0_6_C_P_1)); // IC12411__bpl4_c1_7.G$1 @(33.02,-497.84) (clock C7M2 as drawn, see fixups)
  latch_d IC12412__bpl6dat_1_G_1(.d(D1in), .c(cBPL6DAT), .q(n_IC12412__bpl6dat_1_G_1_Q)); // IC12412__bpl6dat_1.G$1 @(269.24,-447.04)
  latch_d IC12412__bpl6dat_10_G_1(.d(D10in), .c(cBPL6DAT), .q(n_IC12412__bpl6dat_10_G_1_Q)); // IC12412__bpl6dat_10.G$1 @(269.24,-447.04)
  latch_d IC12412__bpl6dat_11_G_1(.d(D11in), .c(cBPL6DAT), .q(n_IC12412__bpl6dat_11_G_1_Q)); // IC12412__bpl6dat_11.G$1 @(269.24,-447.04)
  latch_d IC12412__bpl6dat_12_G_1(.d(D12in), .c(cBPL6DAT), .q(n_IC12412__bpl6dat_12_G_1_Q)); // IC12412__bpl6dat_12.G$1 @(269.24,-447.04)
  latch_d IC12412__bpl6dat_13_G_1(.d(D13in), .c(cBPL6DAT), .q(n_IC12412__bpl6dat_13_G_1_Q)); // IC12412__bpl6dat_13.G$1 @(269.24,-447.04)
  latch_d IC12412__bpl6dat_14_G_1(.d(D14in), .c(cBPL6DAT), .q(n_IC12412__bpl6dat_14_G_1_Q)); // IC12412__bpl6dat_14.G$1 @(269.24,-447.04)
  latch_d IC12412__bpl6dat_15_G_1(.d(D15in), .c(cBPL6DAT), .q(n_IC12412__bpl6dat_15_G_1_Q)); // IC12412__bpl6dat_15.G$1 @(269.24,-447.04)
  latch_d IC12412__bpl6dat_2_G_1(.d(D2in), .c(cBPL6DAT), .q(n_IC12412__bpl6dat_2_G_1_Q)); // IC12412__bpl6dat_2.G$1 @(269.24,-447.04)
  latch_d IC12412__bpl6dat_3_G_1(.d(D3in), .c(cBPL6DAT), .q(n_IC12412__bpl6dat_3_G_1_Q)); // IC12412__bpl6dat_3.G$1 @(269.24,-447.04)
  latch_d IC12412__bpl6dat_4_G_1(.d(D4in), .c(cBPL6DAT), .q(n_IC12412__bpl6dat_4_G_1_Q)); // IC12412__bpl6dat_4.G$1 @(269.24,-447.04)
  latch_d IC12412__bpl6dat_5_G_1(.d(D5in), .c(cBPL6DAT), .q(n_IC12412__bpl6dat_5_G_1_Q)); // IC12412__bpl6dat_5.G$1 @(269.24,-447.04)
  latch_d IC12412__bpl6dat_6_G_1(.d(D6in), .c(cBPL6DAT), .q(n_IC12412__bpl6dat_6_G_1_Q)); // IC12412__bpl6dat_6.G$1 @(269.24,-447.04)
  latch_d IC12412__bpl6dat_7_G_1(.d(D7in), .c(cBPL6DAT), .q(n_IC12412__bpl6dat_7_G_1_Q)); // IC12412__bpl6dat_7.G$1 @(269.24,-447.04)
  latch_d IC12412__bpl6dat_8_G_1(.d(D8in), .c(cBPL6DAT), .q(n_IC12412__bpl6dat_8_G_1_Q)); // IC12412__bpl6dat_8.G$1 @(269.24,-447.04)
  latch_d IC12412__bpl6dat_9_G_1(.d(D9in), .c(cBPL6DAT), .q(n_IC12412__bpl6dat_9_G_1_Q)); // IC12412__bpl6dat_9.G$1 @(269.24,-447.04)
  latch_d IC12413__bpl6dat_1_G_1(.d(n_IC12412__bpl6dat_1_G_1_Q), .c(BPL_LDAT), .q(n_IC12413__bpl6dat_1_G_1_Q)); // IC12413__bpl6dat_1.G$1 @(287.02,-447.04)
  latch_d IC12413__bpl6dat_10_G_1(.d(n_IC12412__bpl6dat_10_G_1_Q), .c(BPL_LDAT), .q(n_IC12413__bpl6dat_10_G_1_Q)); // IC12413__bpl6dat_10.G$1 @(287.02,-447.04)
  latch_d IC12413__bpl6dat_11_G_1(.d(n_IC12412__bpl6dat_11_G_1_Q), .c(BPL_LDAT), .q(n_IC12413__bpl6dat_11_G_1_Q)); // IC12413__bpl6dat_11.G$1 @(287.02,-447.04)
  latch_d IC12413__bpl6dat_12_G_1(.d(n_IC12412__bpl6dat_12_G_1_Q), .c(BPL_LDAT), .q(n_IC12413__bpl6dat_12_G_1_Q)); // IC12413__bpl6dat_12.G$1 @(287.02,-447.04)
  latch_d IC12413__bpl6dat_13_G_1(.d(n_IC12412__bpl6dat_13_G_1_Q), .c(BPL_LDAT), .q(n_IC12413__bpl6dat_13_G_1_Q)); // IC12413__bpl6dat_13.G$1 @(287.02,-447.04)
  latch_d IC12413__bpl6dat_14_G_1(.d(n_IC12412__bpl6dat_14_G_1_Q), .c(BPL_LDAT), .q(n_IC12413__bpl6dat_14_G_1_Q)); // IC12413__bpl6dat_14.G$1 @(287.02,-447.04)
  latch_d IC12413__bpl6dat_15_G_1(.d(n_IC12412__bpl6dat_15_G_1_Q), .c(BPL_LDAT), .q(n_IC12413__bpl6dat_15_G_1_Q)); // IC12413__bpl6dat_15.G$1 @(287.02,-447.04)
  latch_d IC12413__bpl6dat_2_G_1(.d(n_IC12412__bpl6dat_2_G_1_Q), .c(BPL_LDAT), .q(n_IC12413__bpl6dat_2_G_1_Q)); // IC12413__bpl6dat_2.G$1 @(287.02,-447.04)
  latch_d IC12413__bpl6dat_3_G_1(.d(n_IC12412__bpl6dat_3_G_1_Q), .c(BPL_LDAT), .q(n_IC12413__bpl6dat_3_G_1_Q)); // IC12413__bpl6dat_3.G$1 @(287.02,-447.04)
  latch_d IC12413__bpl6dat_4_G_1(.d(n_IC12412__bpl6dat_4_G_1_Q), .c(BPL_LDAT), .q(n_IC12413__bpl6dat_4_G_1_Q)); // IC12413__bpl6dat_4.G$1 @(287.02,-447.04)
  latch_d IC12413__bpl6dat_5_G_1(.d(n_IC12412__bpl6dat_5_G_1_Q), .c(BPL_LDAT), .q(n_IC12413__bpl6dat_5_G_1_Q)); // IC12413__bpl6dat_5.G$1 @(287.02,-447.04)
  latch_d IC12413__bpl6dat_6_G_1(.d(n_IC12412__bpl6dat_6_G_1_Q), .c(BPL_LDAT), .q(n_IC12413__bpl6dat_6_G_1_Q)); // IC12413__bpl6dat_6.G$1 @(287.02,-447.04)
  latch_d IC12413__bpl6dat_7_G_1(.d(n_IC12412__bpl6dat_7_G_1_Q), .c(BPL_LDAT), .q(n_IC12413__bpl6dat_7_G_1_Q)); // IC12413__bpl6dat_7.G$1 @(287.02,-447.04)
  latch_d IC12413__bpl6dat_8_G_1(.d(n_IC12412__bpl6dat_8_G_1_Q), .c(BPL_LDAT), .q(n_IC12413__bpl6dat_8_G_1_Q)); // IC12413__bpl6dat_8.G$1 @(287.02,-447.04)
  latch_d IC12413__bpl6dat_9_G_1(.d(n_IC12412__bpl6dat_9_G_1_Q), .c(BPL_LDAT), .q(n_IC12413__bpl6dat_9_G_1_Q)); // IC12413__bpl6dat_9.G$1 @(287.02,-447.04)
  tranif1 IC12414__bpl6dat_1_C(n_IC12413__bpl6dat_1_G_1_Q, n_IC12414__bpl6dat_1_C_P_2, BPL6_LD); // IC12414__bpl6dat_1.C @(307.34,-447.04)
  tranif1 IC12414__bpl6dat_10_C(n_IC12413__bpl6dat_10_G_1_Q, n_IC12414__bpl6dat_10_C_P_2, BPL6_LD); // IC12414__bpl6dat_10.C @(307.34,-447.04)
  tranif1 IC12414__bpl6dat_11_C(n_IC12413__bpl6dat_11_G_1_Q, n_IC12414__bpl6dat_11_C_P_2, BPL6_LD); // IC12414__bpl6dat_11.C @(307.34,-447.04)
  tranif1 IC12414__bpl6dat_12_C(n_IC12413__bpl6dat_12_G_1_Q, n_IC12414__bpl6dat_12_C_P_2, BPL6_LD); // IC12414__bpl6dat_12.C @(307.34,-447.04)
  tranif1 IC12414__bpl6dat_13_C(n_IC12413__bpl6dat_13_G_1_Q, n_IC12414__bpl6dat_13_C_P_2, BPL6_LD); // IC12414__bpl6dat_13.C @(307.34,-447.04)
  tranif1 IC12414__bpl6dat_14_C(n_IC12413__bpl6dat_14_G_1_Q, n_IC12414__bpl6dat_14_C_P_2, BPL6_LD); // IC12414__bpl6dat_14.C @(307.34,-447.04)
  tranif1 IC12414__bpl6dat_15_C(n_IC12413__bpl6dat_15_G_1_Q, n_IC12414__bpl6dat_15_C_P_2, BPL6_LD); // IC12414__bpl6dat_15.C @(307.34,-447.04)
  tranif1 IC12414__bpl6dat_2_C(n_IC12413__bpl6dat_2_G_1_Q, n_IC12414__bpl6dat_2_C_P_2, BPL6_LD); // IC12414__bpl6dat_2.C @(307.34,-447.04)
  tranif1 IC12414__bpl6dat_3_C(n_IC12413__bpl6dat_3_G_1_Q, n_IC12414__bpl6dat_3_C_P_2, BPL6_LD); // IC12414__bpl6dat_3.C @(307.34,-447.04)
  tranif1 IC12414__bpl6dat_4_C(n_IC12413__bpl6dat_4_G_1_Q, n_IC12414__bpl6dat_4_C_P_2, BPL6_LD); // IC12414__bpl6dat_4.C @(307.34,-447.04)
  tranif1 IC12414__bpl6dat_5_C(n_IC12413__bpl6dat_5_G_1_Q, n_IC12414__bpl6dat_5_C_P_2, BPL6_LD); // IC12414__bpl6dat_5.C @(307.34,-447.04)
  tranif1 IC12414__bpl6dat_6_C(n_IC12413__bpl6dat_6_G_1_Q, n_IC12414__bpl6dat_6_C_P_2, BPL6_LD); // IC12414__bpl6dat_6.C @(307.34,-447.04)
  tranif1 IC12414__bpl6dat_7_C(n_IC12413__bpl6dat_7_G_1_Q, n_IC12414__bpl6dat_7_C_P_2, BPL6_LD); // IC12414__bpl6dat_7.C @(307.34,-447.04)
  tranif1 IC12414__bpl6dat_8_C(n_IC12413__bpl6dat_8_G_1_Q, n_IC12414__bpl6dat_8_C_P_2, BPL6_LD); // IC12414__bpl6dat_8.C @(307.34,-447.04)
  tranif1 IC12414__bpl6dat_9_C(n_IC12413__bpl6dat_9_G_1_Q, n_IC12414__bpl6dat_9_C_P_2, BPL6_LD); // IC12414__bpl6dat_9.C @(307.34,-447.04)
  tranif1 IC12415__bpl6dat_1_C(n_IC12414__bpl6dat_1_C_P_2, n_IC12415__bpl6dat_1_C_P_2, BPL6_SH); // IC12415__bpl6dat_1.C @(332.74,-447.04)
  tranif1 IC12415__bpl6dat_10_C(n_IC12414__bpl6dat_10_C_P_2, n_IC12415__bpl6dat_10_C_P_2, BPL6_SH); // IC12415__bpl6dat_10.C @(332.74,-447.04)
  tranif1 IC12415__bpl6dat_11_C(n_IC12414__bpl6dat_11_C_P_2, n_IC12415__bpl6dat_11_C_P_2, BPL6_SH); // IC12415__bpl6dat_11.C @(332.74,-447.04)
  tranif1 IC12415__bpl6dat_12_C(n_IC12414__bpl6dat_12_C_P_2, n_IC12415__bpl6dat_12_C_P_2, BPL6_SH); // IC12415__bpl6dat_12.C @(332.74,-447.04)
  tranif1 IC12415__bpl6dat_13_C(n_IC12414__bpl6dat_13_C_P_2, n_IC12415__bpl6dat_13_C_P_2, BPL6_SH); // IC12415__bpl6dat_13.C @(332.74,-447.04)
  tranif1 IC12415__bpl6dat_14_C(n_IC12414__bpl6dat_14_C_P_2, n_IC12415__bpl6dat_14_C_P_2, BPL6_SH); // IC12415__bpl6dat_14.C @(332.74,-447.04)
  tranif1 IC12415__bpl6dat_15_C(n_IC12414__bpl6dat_15_C_P_2, n_IC12415__bpl6dat_15_C_P_2, BPL6_SH); // IC12415__bpl6dat_15.C @(332.74,-447.04)
  tranif1 IC12415__bpl6dat_2_C(n_IC12414__bpl6dat_2_C_P_2, n_IC12415__bpl6dat_2_C_P_2, BPL6_SH); // IC12415__bpl6dat_2.C @(332.74,-447.04)
  tranif1 IC12415__bpl6dat_3_C(n_IC12414__bpl6dat_3_C_P_2, n_IC12415__bpl6dat_3_C_P_2, BPL6_SH); // IC12415__bpl6dat_3.C @(332.74,-447.04)
  tranif1 IC12415__bpl6dat_4_C(n_IC12414__bpl6dat_4_C_P_2, n_IC12415__bpl6dat_4_C_P_2, BPL6_SH); // IC12415__bpl6dat_4.C @(332.74,-447.04)
  tranif1 IC12415__bpl6dat_5_C(n_IC12414__bpl6dat_5_C_P_2, n_IC12415__bpl6dat_5_C_P_2, BPL6_SH); // IC12415__bpl6dat_5.C @(332.74,-447.04)
  tranif1 IC12415__bpl6dat_6_C(n_IC12414__bpl6dat_6_C_P_2, n_IC12415__bpl6dat_6_C_P_2, BPL6_SH); // IC12415__bpl6dat_6.C @(332.74,-447.04)
  tranif1 IC12415__bpl6dat_7_C(n_IC12414__bpl6dat_7_C_P_2, n_IC12415__bpl6dat_7_C_P_2, BPL6_SH); // IC12415__bpl6dat_7.C @(332.74,-447.04)
  tranif1 IC12415__bpl6dat_8_C(n_IC12414__bpl6dat_8_C_P_2, n_IC12415__bpl6dat_8_C_P_2, BPL6_SH); // IC12415__bpl6dat_8.C @(332.74,-447.04)
  tranif1 IC12415__bpl6dat_9_C(n_IC12414__bpl6dat_9_C_P_2, n_IC12415__bpl6dat_9_C_P_2, BPL6_SH); // IC12415__bpl6dat_9.C @(332.74,-447.04)
  latch_d IC12416__bpl6dat_1_G_1(.d(n_IC12414__bpl6dat_1_C_P_2), .c(vcc), .q(n_IC12416__bpl6dat_1_G_1_Q)); // IC12416__bpl6dat_1.G$1 @(322.58,-462.28)
  latch_d IC12416__bpl6dat_10_G_1(.d(n_IC12414__bpl6dat_10_C_P_2), .c(vcc), .q(n_IC12416__bpl6dat_10_G_1_Q)); // IC12416__bpl6dat_10.G$1 @(322.58,-462.28)
  latch_d IC12416__bpl6dat_11_G_1(.d(n_IC12414__bpl6dat_11_C_P_2), .c(vcc), .q(n_IC12416__bpl6dat_11_G_1_Q)); // IC12416__bpl6dat_11.G$1 @(322.58,-462.28)
  latch_d IC12416__bpl6dat_12_G_1(.d(n_IC12414__bpl6dat_12_C_P_2), .c(vcc), .q(n_IC12416__bpl6dat_12_G_1_Q)); // IC12416__bpl6dat_12.G$1 @(322.58,-462.28)
  latch_d IC12416__bpl6dat_13_G_1(.d(n_IC12414__bpl6dat_13_C_P_2), .c(vcc), .q(n_IC12416__bpl6dat_13_G_1_Q)); // IC12416__bpl6dat_13.G$1 @(322.58,-462.28)
  latch_d IC12416__bpl6dat_14_G_1(.d(n_IC12414__bpl6dat_14_C_P_2), .c(vcc), .q(n_IC12416__bpl6dat_14_G_1_Q)); // IC12416__bpl6dat_14.G$1 @(322.58,-462.28)
  latch_d IC12416__bpl6dat_15_G_1(.d(n_IC12414__bpl6dat_15_C_P_2), .c(vcc), .q(n_IC12416__bpl6dat_15_G_1_Q)); // IC12416__bpl6dat_15.G$1 @(322.58,-462.28)
  latch_d IC12416__bpl6dat_2_G_1(.d(n_IC12414__bpl6dat_2_C_P_2), .c(vcc), .q(n_IC12416__bpl6dat_2_G_1_Q)); // IC12416__bpl6dat_2.G$1 @(322.58,-462.28)
  latch_d IC12416__bpl6dat_3_G_1(.d(n_IC12414__bpl6dat_3_C_P_2), .c(vcc), .q(n_IC12416__bpl6dat_3_G_1_Q)); // IC12416__bpl6dat_3.G$1 @(322.58,-462.28)
  latch_d IC12416__bpl6dat_4_G_1(.d(n_IC12414__bpl6dat_4_C_P_2), .c(vcc), .q(n_IC12416__bpl6dat_4_G_1_Q)); // IC12416__bpl6dat_4.G$1 @(322.58,-462.28)
  latch_d IC12416__bpl6dat_5_G_1(.d(n_IC12414__bpl6dat_5_C_P_2), .c(vcc), .q(n_IC12416__bpl6dat_5_G_1_Q)); // IC12416__bpl6dat_5.G$1 @(322.58,-462.28)
  latch_d IC12416__bpl6dat_6_G_1(.d(n_IC12414__bpl6dat_6_C_P_2), .c(vcc), .q(n_IC12416__bpl6dat_6_G_1_Q)); // IC12416__bpl6dat_6.G$1 @(322.58,-462.28)
  latch_d IC12416__bpl6dat_7_G_1(.d(n_IC12414__bpl6dat_7_C_P_2), .c(vcc), .q(n_IC12416__bpl6dat_7_G_1_Q)); // IC12416__bpl6dat_7.G$1 @(322.58,-462.28)
  latch_d IC12416__bpl6dat_8_G_1(.d(n_IC12414__bpl6dat_8_C_P_2), .c(vcc), .q(n_IC12416__bpl6dat_8_G_1_Q)); // IC12416__bpl6dat_8.G$1 @(322.58,-462.28)
  latch_d IC12416__bpl6dat_9_G_1(.d(n_IC12414__bpl6dat_9_C_P_2), .c(vcc), .q(n_IC12416__bpl6dat_9_G_1_Q)); // IC12416__bpl6dat_9.G$1 @(322.58,-462.28)
  latch_d IC12417__bpl6dat_1_G_1(.d(n_IC12416__bpl6dat_1_G_1_Q), .c(C7M1), .q(n_IC12415__bpl6dat_2_C_P_2)); // IC12417__bpl6dat_1.G$1 @(322.58,-480.06) (clock C7M2 as drawn, see fixups)
  latch_d IC12417__bpl6dat_10_G_1(.d(n_IC12416__bpl6dat_10_G_1_Q), .c(C7M1), .q(n_IC12415__bpl6dat_11_C_P_2)); // IC12417__bpl6dat_10.G$1 @(322.58,-480.06) (clock C7M2 as drawn, see fixups)
  latch_d IC12417__bpl6dat_11_G_1(.d(n_IC12416__bpl6dat_11_G_1_Q), .c(C7M1), .q(n_IC12415__bpl6dat_12_C_P_2)); // IC12417__bpl6dat_11.G$1 @(322.58,-480.06) (clock C7M2 as drawn, see fixups)
  latch_d IC12417__bpl6dat_12_G_1(.d(n_IC12416__bpl6dat_12_G_1_Q), .c(C7M1), .q(n_IC12415__bpl6dat_13_C_P_2)); // IC12417__bpl6dat_12.G$1 @(322.58,-480.06) (clock C7M2 as drawn, see fixups)
  latch_d IC12417__bpl6dat_13_G_1(.d(n_IC12416__bpl6dat_13_G_1_Q), .c(C7M1), .q(n_IC12415__bpl6dat_14_C_P_2)); // IC12417__bpl6dat_13.G$1 @(322.58,-480.06) (clock C7M2 as drawn, see fixups)
  latch_d IC12417__bpl6dat_14_G_1(.d(n_IC12416__bpl6dat_14_G_1_Q), .c(C7M1), .q(n_IC12415__bpl6dat_15_C_P_2)); // IC12417__bpl6dat_14.G$1 @(322.58,-480.06) (clock C7M2 as drawn, see fixups)
  latch_d IC12417__bpl6dat_15_G_1(.d(n_IC12416__bpl6dat_15_G_1_Q), .c(C7M1), .q(B6_Q15)); // IC12417__bpl6dat_15.G$1 @(322.58,-480.06) (clock C7M2 as drawn, see fixups)
  latch_d IC12417__bpl6dat_2_G_1(.d(n_IC12416__bpl6dat_2_G_1_Q), .c(C7M1), .q(n_IC12415__bpl6dat_3_C_P_2)); // IC12417__bpl6dat_2.G$1 @(322.58,-480.06) (clock C7M2 as drawn, see fixups)
  latch_d IC12417__bpl6dat_3_G_1(.d(n_IC12416__bpl6dat_3_G_1_Q), .c(C7M1), .q(n_IC12415__bpl6dat_4_C_P_2)); // IC12417__bpl6dat_3.G$1 @(322.58,-480.06) (clock C7M2 as drawn, see fixups)
  latch_d IC12417__bpl6dat_4_G_1(.d(n_IC12416__bpl6dat_4_G_1_Q), .c(C7M1), .q(n_IC12415__bpl6dat_5_C_P_2)); // IC12417__bpl6dat_4.G$1 @(322.58,-480.06) (clock C7M2 as drawn, see fixups)
  latch_d IC12417__bpl6dat_5_G_1(.d(n_IC12416__bpl6dat_5_G_1_Q), .c(C7M1), .q(n_IC12415__bpl6dat_6_C_P_2)); // IC12417__bpl6dat_5.G$1 @(322.58,-480.06) (clock C7M2 as drawn, see fixups)
  latch_d IC12417__bpl6dat_6_G_1(.d(n_IC12416__bpl6dat_6_G_1_Q), .c(C7M1), .q(n_IC12415__bpl6dat_7_C_P_2)); // IC12417__bpl6dat_6.G$1 @(322.58,-480.06) (clock C7M2 as drawn, see fixups)
  latch_d IC12417__bpl6dat_7_G_1(.d(n_IC12416__bpl6dat_7_G_1_Q), .c(C7M1), .q(n_IC12415__bpl6dat_8_C_P_2)); // IC12417__bpl6dat_7.G$1 @(322.58,-480.06) (clock C7M2 as drawn, see fixups)
  latch_d IC12417__bpl6dat_8_G_1(.d(n_IC12416__bpl6dat_8_G_1_Q), .c(C7M1), .q(n_IC12415__bpl6dat_9_C_P_2)); // IC12417__bpl6dat_8.G$1 @(322.58,-480.06) (clock C7M2 as drawn, see fixups)
  latch_d IC12417__bpl6dat_9_G_1(.d(n_IC12416__bpl6dat_9_G_1_Q), .c(C7M1), .q(n_IC12415__bpl6dat_10_C_P_2)); // IC12417__bpl6dat_9.G$1 @(322.58,-480.06) (clock C7M2 as drawn, see fixups)
  keeper k_n_IC12303_C_P_2(n_IC12303_C_P_2);
  keeper k_n_IC12303__bpl5dat_10_C_P_2(n_IC12303__bpl5dat_10_C_P_2);
  keeper k_n_IC12303__bpl5dat_11_C_P_2(n_IC12303__bpl5dat_11_C_P_2);
  keeper k_n_IC12303__bpl5dat_12_C_P_2(n_IC12303__bpl5dat_12_C_P_2);
  keeper k_n_IC12303__bpl5dat_13_C_P_2(n_IC12303__bpl5dat_13_C_P_2);
  keeper k_n_IC12303__bpl5dat_14_C_P_2(n_IC12303__bpl5dat_14_C_P_2);
  keeper k_n_IC12303__bpl5dat_15_C_P_2(n_IC12303__bpl5dat_15_C_P_2);
  keeper k_n_IC12303__bpl5dat_1_C_P_2(n_IC12303__bpl5dat_1_C_P_2);
  keeper k_n_IC12303__bpl5dat_2_C_P_2(n_IC12303__bpl5dat_2_C_P_2);
  keeper k_n_IC12303__bpl5dat_3_C_P_2(n_IC12303__bpl5dat_3_C_P_2);
  keeper k_n_IC12303__bpl5dat_4_C_P_2(n_IC12303__bpl5dat_4_C_P_2);
  keeper k_n_IC12303__bpl5dat_5_C_P_2(n_IC12303__bpl5dat_5_C_P_2);
  keeper k_n_IC12303__bpl5dat_6_C_P_2(n_IC12303__bpl5dat_6_C_P_2);
  keeper k_n_IC12303__bpl5dat_7_C_P_2(n_IC12303__bpl5dat_7_C_P_2);
  keeper k_n_IC12303__bpl5dat_8_C_P_2(n_IC12303__bpl5dat_8_C_P_2);
  keeper k_n_IC12303__bpl5dat_9_C_P_2(n_IC12303__bpl5dat_9_C_P_2);
  keeper k_n_IC12309_C_P_2(n_IC12309_C_P_2);
  keeper k_n_IC12309__bpl3_c0_1_C_P_2(n_IC12309__bpl3_c0_1_C_P_2);
  keeper k_n_IC12309__bpl3_c0_2_C_P_2(n_IC12309__bpl3_c0_2_C_P_2);
  keeper k_n_IC12309__bpl3_c0_3_C_P_2(n_IC12309__bpl3_c0_3_C_P_2);
  keeper k_n_IC12309__bpl3_c0_4_C_P_2(n_IC12309__bpl3_c0_4_C_P_2);
  keeper k_n_IC12309__bpl3_c0_5_C_P_2(n_IC12309__bpl3_c0_5_C_P_2);
  keeper k_n_IC12309__bpl3_c0_6_C_P_2(n_IC12309__bpl3_c0_6_C_P_2);
  keeper k_n_IC12309__bpl3_c0_7_C_P_2(n_IC12309__bpl3_c0_7_C_P_2);
  keeper k_n_IC12316_C_P_2(n_IC12316_C_P_2);
  keeper k_n_IC12316__bpl3_c1_1_C_P_2(n_IC12316__bpl3_c1_1_C_P_2);
  keeper k_n_IC12316__bpl3_c1_2_C_P_2(n_IC12316__bpl3_c1_2_C_P_2);
  keeper k_n_IC12316__bpl3_c1_3_C_P_2(n_IC12316__bpl3_c1_3_C_P_2);
  keeper k_n_IC12316__bpl3_c1_4_C_P_2(n_IC12316__bpl3_c1_4_C_P_2);
  keeper k_n_IC12316__bpl3_c1_5_C_P_2(n_IC12316__bpl3_c1_5_C_P_2);
  keeper k_n_IC12316__bpl3_c1_6_C_P_2(n_IC12316__bpl3_c1_6_C_P_2);
  keeper k_n_IC12316__bpl3_c1_7_C_P_2(n_IC12316__bpl3_c1_7_C_P_2);
  keeper k_n_IC12323_C_P_2(n_IC12323_C_P_2);
  keeper k_n_IC12323__bpl2_c0_1_C_P_2(n_IC12323__bpl2_c0_1_C_P_2);
  keeper k_n_IC12323__bpl2_c0_2_C_P_2(n_IC12323__bpl2_c0_2_C_P_2);
  keeper k_n_IC12323__bpl2_c0_3_C_P_2(n_IC12323__bpl2_c0_3_C_P_2);
  keeper k_n_IC12331_C_P_2(n_IC12331_C_P_2);
  keeper k_n_IC12331__bpl2_c1_1_C_P_2(n_IC12331__bpl2_c1_1_C_P_2);
  keeper k_n_IC12331__bpl2_c1_2_C_P_2(n_IC12331__bpl2_c1_2_C_P_2);
  keeper k_n_IC12331__bpl2_c1_3_C_P_2(n_IC12331__bpl2_c1_3_C_P_2);
  keeper k_n_IC12339_C_P_2(n_IC12339_C_P_2);
  keeper k_n_IC12339__bpl2_c2_1_C_P_2(n_IC12339__bpl2_c2_1_C_P_2);
  keeper k_n_IC12339__bpl2_c2_2_C_P_2(n_IC12339__bpl2_c2_2_C_P_2);
  keeper k_n_IC12339__bpl2_c2_3_C_P_2(n_IC12339__bpl2_c2_3_C_P_2);
  keeper k_n_IC12347_C_P_2(n_IC12347_C_P_2);
  keeper k_n_IC12347__bpl2_c3_1_C_P_2(n_IC12347__bpl2_c3_1_C_P_2);
  keeper k_n_IC12347__bpl2_c3_2_C_P_2(n_IC12347__bpl2_c3_2_C_P_2);
  keeper k_n_IC12347__bpl2_c3_3_C_P_2(n_IC12347__bpl2_c3_3_C_P_2);
  keeper k_n_IC12368_C_P_2(n_IC12368_C_P_2);
  keeper k_n_IC12368__bpl1_c0_1_C_P_2(n_IC12368__bpl1_c0_1_C_P_2);
  keeper k_n_IC12368__bpl1_c0_2_C_P_2(n_IC12368__bpl1_c0_2_C_P_2);
  keeper k_n_IC12368__bpl1_c0_3_C_P_2(n_IC12368__bpl1_c0_3_C_P_2);
  keeper k_n_IC12376_C_P_2(n_IC12376_C_P_2);
  keeper k_n_IC12376__bpl1_c1_1_C_P_2(n_IC12376__bpl1_c1_1_C_P_2);
  keeper k_n_IC12376__bpl1_c1_2_C_P_2(n_IC12376__bpl1_c1_2_C_P_2);
  keeper k_n_IC12376__bpl1_c1_3_C_P_2(n_IC12376__bpl1_c1_3_C_P_2);
  keeper k_n_IC12384_C_P_2(n_IC12384_C_P_2);
  keeper k_n_IC12384__bpl1_c2_1_C_P_2(n_IC12384__bpl1_c2_1_C_P_2);
  keeper k_n_IC12384__bpl1_c2_2_C_P_2(n_IC12384__bpl1_c2_2_C_P_2);
  keeper k_n_IC12384__bpl1_c2_3_C_P_2(n_IC12384__bpl1_c2_3_C_P_2);
  keeper k_n_IC12392_C_P_2(n_IC12392_C_P_2);
  keeper k_n_IC12392__bpl1_c3_1_C_P_2(n_IC12392__bpl1_c3_1_C_P_2);
  keeper k_n_IC12392__bpl1_c3_2_C_P_2(n_IC12392__bpl1_c3_2_C_P_2);
  keeper k_n_IC12392__bpl1_c3_3_C_P_2(n_IC12392__bpl1_c3_3_C_P_2);
  keeper k_n_IC12400_C_P_2(n_IC12400_C_P_2);
  keeper k_n_IC12400__bpl4_c0_1_C_P_2(n_IC12400__bpl4_c0_1_C_P_2);
  keeper k_n_IC12400__bpl4_c0_2_C_P_2(n_IC12400__bpl4_c0_2_C_P_2);
  keeper k_n_IC12400__bpl4_c0_3_C_P_2(n_IC12400__bpl4_c0_3_C_P_2);
  keeper k_n_IC12400__bpl4_c0_4_C_P_2(n_IC12400__bpl4_c0_4_C_P_2);
  keeper k_n_IC12400__bpl4_c0_5_C_P_2(n_IC12400__bpl4_c0_5_C_P_2);
  keeper k_n_IC12400__bpl4_c0_6_C_P_2(n_IC12400__bpl4_c0_6_C_P_2);
  keeper k_n_IC12400__bpl4_c0_7_C_P_2(n_IC12400__bpl4_c0_7_C_P_2);
  keeper k_n_IC12407_C_P_2(n_IC12407_C_P_2);
  keeper k_n_IC12407__bpl4_c1_1_C_P_2(n_IC12407__bpl4_c1_1_C_P_2);
  keeper k_n_IC12407__bpl4_c1_2_C_P_2(n_IC12407__bpl4_c1_2_C_P_2);
  keeper k_n_IC12407__bpl4_c1_3_C_P_2(n_IC12407__bpl4_c1_3_C_P_2);
  keeper k_n_IC12407__bpl4_c1_4_C_P_2(n_IC12407__bpl4_c1_4_C_P_2);
  keeper k_n_IC12407__bpl4_c1_5_C_P_2(n_IC12407__bpl4_c1_5_C_P_2);
  keeper k_n_IC12407__bpl4_c1_6_C_P_2(n_IC12407__bpl4_c1_6_C_P_2);
  keeper k_n_IC12407__bpl4_c1_7_C_P_2(n_IC12407__bpl4_c1_7_C_P_2);
  keeper k_n_IC12414_C_P_2(n_IC12414_C_P_2);
  keeper k_n_IC12414__bpl6dat_10_C_P_2(n_IC12414__bpl6dat_10_C_P_2);
  keeper k_n_IC12414__bpl6dat_11_C_P_2(n_IC12414__bpl6dat_11_C_P_2);
  keeper k_n_IC12414__bpl6dat_12_C_P_2(n_IC12414__bpl6dat_12_C_P_2);
  keeper k_n_IC12414__bpl6dat_13_C_P_2(n_IC12414__bpl6dat_13_C_P_2);
  keeper k_n_IC12414__bpl6dat_14_C_P_2(n_IC12414__bpl6dat_14_C_P_2);
  keeper k_n_IC12414__bpl6dat_15_C_P_2(n_IC12414__bpl6dat_15_C_P_2);
  keeper k_n_IC12414__bpl6dat_1_C_P_2(n_IC12414__bpl6dat_1_C_P_2);
  keeper k_n_IC12414__bpl6dat_2_C_P_2(n_IC12414__bpl6dat_2_C_P_2);
  keeper k_n_IC12414__bpl6dat_3_C_P_2(n_IC12414__bpl6dat_3_C_P_2);
  keeper k_n_IC12414__bpl6dat_4_C_P_2(n_IC12414__bpl6dat_4_C_P_2);
  keeper k_n_IC12414__bpl6dat_5_C_P_2(n_IC12414__bpl6dat_5_C_P_2);
  keeper k_n_IC12414__bpl6dat_6_C_P_2(n_IC12414__bpl6dat_6_C_P_2);
  keeper k_n_IC12414__bpl6dat_7_C_P_2(n_IC12414__bpl6dat_7_C_P_2);
  keeper k_n_IC12414__bpl6dat_8_C_P_2(n_IC12414__bpl6dat_8_C_P_2);
  keeper k_n_IC12414__bpl6dat_9_C_P_2(n_IC12414__bpl6dat_9_C_P_2);
endmodule
