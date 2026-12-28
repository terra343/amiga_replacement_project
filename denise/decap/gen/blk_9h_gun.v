// Generated from 8373r4_0_cheatsheet_first_pass.sch sheet 1 by decap/tools.  Do not edit.
`timescale 1ns/100ps
`default_nettype none
module c9h_gun(
  inout wire C7M1,
  inout wire C7M10,
  inout wire C7M2,
  inout wire C7M20,
  inout wire CBL4_n,
  inout wire CDAC1,
  inout wire CDAC2,
  inout wire CNS0,
  inout wire CNS1,
  inout wire CNS2,
  inout wire CNS3,
  inout wire LCN,
  inout wire LSTR,
  inout wire MR0,
  inout wire MR1,
  inout wire MR2,
  inout wire MR3,
  inout wire NR0,
  inout wire NR1,
  inout wire NR2,
  inout wire NR3,
  inout wire R0,
  inout wire R0A,
  inout wire R0B,
  inout wire R0out,
  inout wire R1,
  inout wire R2,
  inout wire R3,
  inout wire SR0,
  inout wire SR1,
  inout wire SR2,
  inout wire SR3,
  inout wire S_HRE3_n,
  inout wire S_HRES1,
  inout wire S_HRES_n,
  inout wire XC0,
  inout wire XC1,
  inout wire XC2,
  inout wire XC3,
  inout wire n_9IQ1,
  inout wire n_9NQ3
);
  supply1 vcc;
  supply0 gnd;
  wire n_IC8171_C_P_2;
  wire n_IC8182_C_P_1;
  wire n_IC8183_C_P_2;
  wire n_IC8252_C_P_1;
  wire n_IC8257_G_1_Q;
  wire n_IC8258_G_1_NC;
  wire n_IC8259_G_1_Q;
  wire n_IC8260_G_1_NC;
  wire n_IC8260_G_1_Q;
  wire n_IC8261_G_1_NO;
  wire n_IC8261_G_1_Q;
  wire n_IC8262_G_1_NO;
  wire n_IC8262_G_1_Q;
  wire n_IC8264_G_1_Q;
  wire n_IC8266_G_1_Q;
  wire n_IC8268_G_1_Q;
  wire n_IC8269_G_1_Q;
  wire n_IC8270_A_I1;
  wire n_IC8270_A_O;
  wire n_IC8270_B_I1;
  wire n_IC8270_B_O;
  wire n_IC8274_G_1_Q;
  wire n_IC8276_C_P_1;
  wire n_IC8276_C_P_2;
  wire n_IC8277_C_P_1;
  wire n_IC8278_C_P_2;
  wire n_IC8279_C_P_1;
  wire n_IC8281_C_P_2;
  wire n_IC8284_G_1_Q;
  wire n_IC8285_G_1_NC;
  wire n_IC8286_G_1_Q;
  wire n_IC8287_G_1_NC;
  wire n_IC8287_G_1_Q;
  wire n_IC8288_G_1_NO;
  wire n_IC8288_G_1_Q;
  wire n_IC8289_G_1_NO;
  wire n_IC8289_G_1_Q;
  wire n_IC8291_G_1_Q;
  wire n_IC8293_G_1_Q;
  wire n_IC8295_G_1_Q;
  wire n_IC8296_G_1_Q;
  wire n_IC8297_A_I1;
  wire n_IC8297_A_O;
  wire n_IC8297_B_I1;
  wire n_IC8297_B_O;
  wire n_IC8301_G_1_Q;
  wire n_IC8303_C_P_2;
  wire n_IC8304_C_P_1;
  wire n_IC8305_C_P_2;
  wire n_IC8306_C_P_1;
  wire n_IC8311_G_1_Q;
  wire n_IC8312_G_1_NC;
  wire n_IC8313_G_1_Q;
  wire n_IC8314_G_1_NC;
  wire n_IC8314_G_1_Q;
  wire n_IC8315_G_1_NO;
  wire n_IC8315_G_1_Q;
  wire n_IC8316_G_1_NO;
  wire n_IC8316_G_1_Q;
  wire n_IC8318_G_1_Q;
  wire n_IC8320_G_1_Q;
  wire n_IC8322_G_1_Q;
  wire n_IC8323_G_1_Q;
  wire n_IC8324_A_I1;
  wire n_IC8324_A_O;
  wire n_IC8324_B_I1;
  wire n_IC8324_B_O;
  wire n_IC8328_G_1_Q;
  wire n_IC8330_C_P_2;
  wire n_IC8331_C_P_1;
  wire n_IC8332_C_P_2;
  wire n_IC8333_C_P_1;
  wire n_IC8338_G_1_Q;
  wire n_IC8339_G_1_NC;
  wire n_IC8340_G_1_Q;
  wire n_IC8341_G_1_Q;
  wire n_IC8342_G_1_NO;
  wire n_IC8342_G_1_Q;
  wire n_IC8343_G_1_NO;
  wire n_IC8343_G_1_Q;
  wire n_IC8345_G_1_Q;
  wire n_IC8347_G_1_Q;
  wire n_IC8349_G_1_Q;
  wire n_IC8350_G_1_Q;
  wire n_IC8351_A_I1;
  wire n_IC8351_A_O;
  wire n_IC8351_B_I1;
  wire n_IC8351_B_O;
  wire n_IC8355_G_1_Q;
  tranif1 IC8171_C(R0B, n_IC8171_C_P_2, CDAC1); // IC8171.C @(-322.58,160.02)
  tranif1 IC8182_C(n_IC8182_C_P_1, R0B, CDAC2); // IC8182.C @(-322.58,185.42)
  tranif1 IC8183_C(n_IC8182_C_P_1, n_IC8183_C_P_2, S_HRES_n); // IC8183.C @(-363.22,218.44)
  tranif1 IC8252_C(n_IC8252_C_P_1, n_IC8171_C_P_2, S_HRE3_n); // IC8252.C @(-363.22,134.62)
  tranif1 IC8253_C(R0, n_IC8183_C_P_2, C7M20); // IC8253.C @(-414.02,190.5)
  tranif1 IC8254_C(n_IC8183_C_P_2, R0A, S_HRES1); // IC8254.C @(-363.22,193.04)
  tranif1 IC8255_C(R0B, n_IC8252_C_P_1, S_HRES1); // IC8255.C @(-363.22,160.02)
  tranif1 IC8256_C(n_IC8252_C_P_1, R0, C7M10); // IC8256.C @(-414.02,165.1)
  tranif0 IC8257_nc(n_IC8257_G_1_Q, SR0, n_9NQ3); // IC8257.G$1 @(-40.64,190.5) SPDT (NC/NO swapped, see fixups)
  tranif1 IC8257_no(n_IC8257_G_1_Q, XC0, n_9NQ3);
  tranif0 IC8258_nc(R0out, n_IC8258_G_1_NC, CNS0); // IC8258.G$1 @(-104.14,200.66) SPDT
  tranif1 IC8258_no(R0out, NR0, CNS0);
  tranif0 IC8259_nc(n_IC8259_G_1_Q, MR0, CNS1); // IC8259.G$1 @(-88.9,147.32) SPDT
  tranif1 IC8259_no(n_IC8259_G_1_Q, NR0, CNS1);
  tranif0 IC8260_nc(n_IC8260_G_1_Q, n_IC8260_G_1_NC, LCN); // IC8260.G$1 @(-129.54,198.12) SPDT
  tranif1 IC8260_no(n_IC8260_G_1_Q, R0out, LCN);
  tranif0 IC8261_nc(n_IC8261_G_1_Q, n_IC8260_G_1_Q, LSTR); // IC8261.G$1 @(-193.04,200.66) SPDT
  tranif1 IC8261_no(n_IC8261_G_1_Q, n_IC8261_G_1_NO, LSTR);
  tranif0 IC8262_nc(n_IC8262_G_1_Q, n_IC8259_G_1_Q, LSTR); // IC8262.G$1 @(-193.04,149.86) SPDT
  tranif1 IC8262_no(n_IC8262_G_1_Q, n_IC8262_G_1_NO, LSTR);
  latch_d IC8263_G_1(.d(n_IC8257_G_1_Q), .c(n_9IQ1), .q(n_IC8258_G_1_NC)); // IC8263.G$1 @(-60.96,187.96)
  latch_d IC8264_G_1(.d(n_IC8260_G_1_Q), .c(C7M1), .q(n_IC8264_G_1_Q)); // IC8264.G$1 @(-152.4,208.28)
  latch_d IC8265_G_1(.d(n_IC8264_G_1_Q), .c(C7M2), .q(n_IC8261_G_1_NO)); // IC8265.G$1 @(-170.18,208.28)
  latch_d IC8266_G_1(.d(n_IC8259_G_1_Q), .c(C7M1), .q(n_IC8266_G_1_Q)); // IC8266.G$1 @(-152.4,157.48)
  latch_d IC8267_G_1(.d(n_IC8266_G_1_Q), .c(C7M2), .q(n_IC8262_G_1_NO)); // IC8267.G$1 @(-170.18,157.48)
  latch_d IC8268_G_1(.d(n_IC8261_G_1_Q), .c(C7M1), .q(n_IC8268_G_1_Q)); // IC8268.G$1 @(-213.36,203.2)
  latch_d IC8269_G_1(.d(n_IC8262_G_1_Q), .c(C7M1), .q(n_IC8269_G_1_Q)); // IC8269.G$1 @(-213.36,152.4)
  and #1 IC8270_A(n_IC8270_A_O, CBL4_n, n_IC8270_A_I1); // IC8270.A @(-256.54,147.32)
  and #1 IC8270_B(n_IC8270_B_O, CBL4_n, n_IC8270_B_I1); // IC8270.B @(-256.54,198.12)
  latch_d IC8271_G_1(.d(n_IC8268_G_1_Q), .c(C7M2), .q(n_IC8270_B_I1)); // IC8271.G$1 @(-231.14,203.2)
  latch_d IC8272_G_1(.d(n_IC8269_G_1_Q), .c(C7M2), .q(n_IC8270_A_I1)); // IC8272.G$1 @(-231.14,152.4)
  latch_d IC8273_G_1(.d(n_IC8270_B_O), .c(CDAC1), .q(n_IC8182_C_P_1)); // IC8273.G$1 @(-274.32,200.66)
  latch_d IC8274_G_1(.d(n_IC8270_A_O), .c(CDAC1), .q(n_IC8274_G_1_Q)); // IC8274.G$1 @(-274.32,149.86)
  latch_d IC8275_G_1(.d(n_IC8274_G_1_Q), .c(CDAC2), .q(n_IC8171_C_P_2)); // IC8275.G$1 @(-292.1,149.86)
  tranif1 IC8276_C(n_IC8276_C_P_1, n_IC8276_C_P_2, CDAC1); // IC8276.C @(-322.58,43.18)
  tranif1 IC8277_C(n_IC8277_C_P_1, n_IC8276_C_P_1, CDAC2); // IC8277.C @(-322.58,68.58)
  tranif1 IC8278_C(n_IC8277_C_P_1, n_IC8278_C_P_2, S_HRES_n); // IC8278.C @(-363.22,101.6)
  tranif1 IC8279_C(n_IC8279_C_P_1, n_IC8276_C_P_2, S_HRE3_n); // IC8279.C @(-363.22,17.78)
  tranif1 IC8280_C(R1, n_IC8278_C_P_2, C7M20); // IC8280.C @(-414.02,73.66)
  tranif1 IC8281_C(n_IC8278_C_P_2, n_IC8281_C_P_2, S_HRES1); // IC8281.C @(-363.22,76.2)
  tranif1 IC8282_C(n_IC8276_C_P_1, n_IC8279_C_P_1, S_HRES1); // IC8282.C @(-363.22,43.18)
  tranif1 IC8283_C(n_IC8279_C_P_1, R1, C7M10); // IC8283.C @(-414.02,48.26)
  tranif0 IC8284_nc(n_IC8284_G_1_Q, SR1, n_9NQ3); // IC8284.G$1 @(-40.64,73.66) SPDT (NC/NO swapped, see fixups)
  tranif1 IC8284_no(n_IC8284_G_1_Q, XC1, n_9NQ3);
  tranif0 IC8285_nc(n_IC8260_G_1_NC, n_IC8285_G_1_NC, CNS0); // IC8285.G$1 @(-104.14,83.82) SPDT
  tranif1 IC8285_no(n_IC8260_G_1_NC, NR1, CNS0);
  tranif0 IC8286_nc(n_IC8286_G_1_Q, MR1, CNS1); // IC8286.G$1 @(-88.9,30.48) SPDT
  tranif1 IC8286_no(n_IC8286_G_1_Q, NR1, CNS1);
  tranif0 IC8287_nc(n_IC8287_G_1_Q, n_IC8287_G_1_NC, LCN); // IC8287.G$1 @(-129.54,81.28) SPDT
  tranif1 IC8287_no(n_IC8287_G_1_Q, n_IC8260_G_1_NC, LCN);
  tranif0 IC8288_nc(n_IC8288_G_1_Q, n_IC8287_G_1_Q, LSTR); // IC8288.G$1 @(-193.04,83.82) SPDT
  tranif1 IC8288_no(n_IC8288_G_1_Q, n_IC8288_G_1_NO, LSTR);
  tranif0 IC8289_nc(n_IC8289_G_1_Q, n_IC8286_G_1_Q, LSTR); // IC8289.G$1 @(-193.04,33.02) SPDT
  tranif1 IC8289_no(n_IC8289_G_1_Q, n_IC8289_G_1_NO, LSTR);
  latch_d IC8290_G_1(.d(n_IC8284_G_1_Q), .c(n_9IQ1), .q(n_IC8285_G_1_NC)); // IC8290.G$1 @(-60.96,71.12)
  latch_d IC8291_G_1(.d(n_IC8287_G_1_Q), .c(C7M1), .q(n_IC8291_G_1_Q)); // IC8291.G$1 @(-152.4,91.44)
  latch_d IC8292_G_1(.d(n_IC8291_G_1_Q), .c(C7M2), .q(n_IC8288_G_1_NO)); // IC8292.G$1 @(-170.18,91.44)
  latch_d IC8293_G_1(.d(n_IC8286_G_1_Q), .c(C7M1), .q(n_IC8293_G_1_Q)); // IC8293.G$1 @(-152.4,40.64)
  latch_d IC8294_G_1(.d(n_IC8293_G_1_Q), .c(C7M2), .q(n_IC8289_G_1_NO)); // IC8294.G$1 @(-170.18,40.64)
  latch_d IC8295_G_1(.d(n_IC8288_G_1_Q), .c(C7M1), .q(n_IC8295_G_1_Q)); // IC8295.G$1 @(-213.36,86.36)
  latch_d IC8296_G_1(.d(n_IC8289_G_1_Q), .c(C7M1), .q(n_IC8296_G_1_Q)); // IC8296.G$1 @(-213.36,35.56)
  and #1 IC8297_A(n_IC8297_A_O, CBL4_n, n_IC8297_A_I1); // IC8297.A @(-256.54,30.48)
  and #1 IC8297_B(n_IC8297_B_O, CBL4_n, n_IC8297_B_I1); // IC8297.B @(-256.54,81.28)
  latch_d IC8298_G_1(.d(n_IC8295_G_1_Q), .c(C7M2), .q(n_IC8297_B_I1)); // IC8298.G$1 @(-231.14,86.36)
  latch_d IC8299_G_1(.d(n_IC8296_G_1_Q), .c(C7M2), .q(n_IC8297_A_I1)); // IC8299.G$1 @(-231.14,35.56)
  latch_d IC8300_G_1(.d(n_IC8297_B_O), .c(CDAC1), .q(n_IC8277_C_P_1)); // IC8300.G$1 @(-274.32,83.82)
  latch_d IC8301_G_1(.d(n_IC8297_A_O), .c(CDAC1), .q(n_IC8301_G_1_Q)); // IC8301.G$1 @(-274.32,33.02)
  latch_d IC8302_G_1(.d(n_IC8301_G_1_Q), .c(CDAC2), .q(n_IC8276_C_P_2)); // IC8302.G$1 @(-292.1,33.02)
  tranif1 IC8303_C(R0A, n_IC8303_C_P_2, CDAC2); // IC8303.C @(-322.58,-73.66) (gate relabelled, see fixups)
  tranif1 IC8304_C(n_IC8304_C_P_1, R0A, CDAC1); // IC8304.C @(-322.58,-48.26) (gate relabelled, see fixups)
  tranif1 IC8305_C(n_IC8304_C_P_1, n_IC8305_C_P_2, S_HRES_n); // IC8305.C @(-363.22,-15.24)
  tranif1 IC8306_C(n_IC8306_C_P_1, n_IC8303_C_P_2, S_HRE3_n); // IC8306.C @(-363.22,-99.06)
  tranif1 IC8307_C(R2, n_IC8305_C_P_2, C7M20); // IC8307.C @(-414.02,-43.18)
  tranif1 IC8308_C(n_IC8305_C_P_2, R0A, S_HRES1); // IC8308.C @(-363.22,-40.64)
  tranif1 IC8309_C(R0B, n_IC8306_C_P_1, S_HRES1); // IC8309.C @(-363.22,-73.66)
  tranif1 IC8310_C(n_IC8306_C_P_1, R2, C7M10); // IC8310.C @(-414.02,-68.58)
  tranif0 IC8311_nc(n_IC8311_G_1_Q, SR2, n_9NQ3); // IC8311.G$1 @(-40.64,-43.18) SPDT (NC/NO swapped, see fixups)
  tranif1 IC8311_no(n_IC8311_G_1_Q, XC2, n_9NQ3);
  tranif0 IC8312_nc(n_IC8287_G_1_NC, n_IC8312_G_1_NC, CNS2); // IC8312.G$1 @(-104.14,-33.02) SPDT
  tranif1 IC8312_no(n_IC8287_G_1_NC, NR2, CNS2);
  tranif0 IC8313_nc(n_IC8313_G_1_Q, MR2, CNS3); // IC8313.G$1 @(-88.9,-86.36) SPDT
  tranif1 IC8313_no(n_IC8313_G_1_Q, NR2, CNS3);
  tranif0 IC8314_nc(n_IC8314_G_1_Q, n_IC8314_G_1_NC, LCN); // IC8314.G$1 @(-129.54,-35.56) SPDT
  tranif1 IC8314_no(n_IC8314_G_1_Q, n_IC8287_G_1_NC, LCN);
  tranif0 IC8315_nc(n_IC8315_G_1_Q, n_IC8314_G_1_Q, LSTR); // IC8315.G$1 @(-193.04,-33.02) SPDT
  tranif1 IC8315_no(n_IC8315_G_1_Q, n_IC8315_G_1_NO, LSTR);
  tranif0 IC8316_nc(n_IC8316_G_1_Q, n_IC8313_G_1_Q, LSTR); // IC8316.G$1 @(-193.04,-83.82) SPDT
  tranif1 IC8316_no(n_IC8316_G_1_Q, n_IC8316_G_1_NO, LSTR);
  latch_d IC8317_G_1(.d(n_IC8311_G_1_Q), .c(n_9IQ1), .q(n_IC8312_G_1_NC)); // IC8317.G$1 @(-60.96,-45.72)
  latch_d IC8318_G_1(.d(n_IC8314_G_1_Q), .c(C7M1), .q(n_IC8318_G_1_Q)); // IC8318.G$1 @(-152.4,-25.4)
  latch_d IC8319_G_1(.d(n_IC8318_G_1_Q), .c(C7M2), .q(n_IC8315_G_1_NO)); // IC8319.G$1 @(-170.18,-25.4)
  latch_d IC8320_G_1(.d(n_IC8313_G_1_Q), .c(C7M1), .q(n_IC8320_G_1_Q)); // IC8320.G$1 @(-152.4,-76.2)
  latch_d IC8321_G_1(.d(n_IC8320_G_1_Q), .c(C7M2), .q(n_IC8316_G_1_NO)); // IC8321.G$1 @(-170.18,-76.2)
  latch_d IC8322_G_1(.d(n_IC8315_G_1_Q), .c(C7M1), .q(n_IC8322_G_1_Q)); // IC8322.G$1 @(-213.36,-30.48)
  latch_d IC8323_G_1(.d(n_IC8316_G_1_Q), .c(C7M1), .q(n_IC8323_G_1_Q)); // IC8323.G$1 @(-213.36,-81.28)
  and #1 IC8324_A(n_IC8324_A_O, CBL4_n, n_IC8324_A_I1); // IC8324.A @(-256.54,-86.36)
  and #1 IC8324_B(n_IC8324_B_O, CBL4_n, n_IC8324_B_I1); // IC8324.B @(-256.54,-35.56)
  latch_d IC8325_G_1(.d(n_IC8322_G_1_Q), .c(C7M2), .q(n_IC8324_B_I1)); // IC8325.G$1 @(-231.14,-30.48)
  latch_d IC8326_G_1(.d(n_IC8323_G_1_Q), .c(C7M2), .q(n_IC8324_A_I1)); // IC8326.G$1 @(-231.14,-81.28)
  latch_d IC8327_G_1(.d(n_IC8324_B_O), .c(CDAC1), .q(n_IC8304_C_P_1)); // IC8327.G$1 @(-274.32,-33.02)
  latch_d IC8328_G_1(.d(n_IC8324_A_O), .c(CDAC1), .q(n_IC8328_G_1_Q)); // IC8328.G$1 @(-274.32,-83.82)
  latch_d IC8329_G_1(.d(n_IC8328_G_1_Q), .c(CDAC2), .q(n_IC8303_C_P_2)); // IC8329.G$1 @(-292.1,-83.82)
  tranif1 IC8330_C(n_IC8281_C_P_2, n_IC8330_C_P_2, CDAC2); // IC8330.C @(-322.58,-190.5) (gate relabelled, see fixups)
  tranif1 IC8331_C(n_IC8331_C_P_1, n_IC8281_C_P_2, CDAC1); // IC8331.C @(-322.58,-165.1) (gate relabelled, see fixups)
  tranif1 IC8332_C(n_IC8331_C_P_1, n_IC8332_C_P_2, S_HRES_n); // IC8332.C @(-363.22,-132.08)
  tranif1 IC8333_C(n_IC8333_C_P_1, n_IC8330_C_P_2, S_HRE3_n); // IC8333.C @(-363.22,-215.9)
  tranif1 IC8334_C(R3, n_IC8332_C_P_2, C7M20); // IC8334.C @(-414.02,-160.02)
  tranif1 IC8335_C(n_IC8332_C_P_2, n_IC8281_C_P_2, S_HRES1); // IC8335.C @(-363.22,-157.48)
  tranif1 IC8336_C(n_IC8276_C_P_1, n_IC8333_C_P_1, S_HRES1); // IC8336.C @(-363.22,-190.5)
  tranif1 IC8337_C(n_IC8333_C_P_1, R3, C7M10); // IC8337.C @(-414.02,-185.42)
  tranif0 IC8338_nc(n_IC8338_G_1_Q, SR3, n_9NQ3); // IC8338.G$1 @(-40.64,-160.02) SPDT (NC/NO swapped, see fixups)
  tranif1 IC8338_no(n_IC8338_G_1_Q, XC3, n_9NQ3);
  tranif0 IC8339_nc(n_IC8314_G_1_NC, n_IC8339_G_1_NC, CNS2); // IC8339.G$1 @(-104.14,-149.86) SPDT
  tranif1 IC8339_no(n_IC8314_G_1_NC, NR3, CNS2);
  tranif0 IC8340_nc(n_IC8340_G_1_Q, MR3, CNS3); // IC8340.G$1 @(-88.9,-203.2) SPDT
  tranif1 IC8340_no(n_IC8340_G_1_Q, NR3, CNS3);
  tranif0 IC8341_nc(n_IC8341_G_1_Q, gnd, LCN); // IC8341.G$1 @(-129.54,-152.4) SPDT
  tranif1 IC8341_no(n_IC8341_G_1_Q, n_IC8314_G_1_NC, LCN);
  tranif0 IC8342_nc(n_IC8342_G_1_Q, n_IC8341_G_1_Q, LSTR); // IC8342.G$1 @(-193.04,-149.86) SPDT
  tranif1 IC8342_no(n_IC8342_G_1_Q, n_IC8342_G_1_NO, LSTR);
  tranif0 IC8343_nc(n_IC8343_G_1_Q, n_IC8340_G_1_Q, LSTR); // IC8343.G$1 @(-193.04,-200.66) SPDT
  tranif1 IC8343_no(n_IC8343_G_1_Q, n_IC8343_G_1_NO, LSTR);
  latch_d IC8344_G_1(.d(n_IC8338_G_1_Q), .c(n_9IQ1), .q(n_IC8339_G_1_NC)); // IC8344.G$1 @(-60.96,-162.56)
  latch_d IC8345_G_1(.d(n_IC8341_G_1_Q), .c(C7M1), .q(n_IC8345_G_1_Q)); // IC8345.G$1 @(-152.4,-142.24)
  latch_d IC8346_G_1(.d(n_IC8345_G_1_Q), .c(C7M2), .q(n_IC8342_G_1_NO)); // IC8346.G$1 @(-170.18,-142.24)
  latch_d IC8347_G_1(.d(n_IC8340_G_1_Q), .c(C7M1), .q(n_IC8347_G_1_Q)); // IC8347.G$1 @(-152.4,-193.04)
  latch_d IC8348_G_1(.d(n_IC8347_G_1_Q), .c(C7M2), .q(n_IC8343_G_1_NO)); // IC8348.G$1 @(-170.18,-193.04)
  latch_d IC8349_G_1(.d(n_IC8342_G_1_Q), .c(C7M1), .q(n_IC8349_G_1_Q)); // IC8349.G$1 @(-213.36,-147.32)
  latch_d IC8350_G_1(.d(n_IC8343_G_1_Q), .c(C7M1), .q(n_IC8350_G_1_Q)); // IC8350.G$1 @(-213.36,-198.12)
  and #1 IC8351_A(n_IC8351_A_O, CBL4_n, n_IC8351_A_I1); // IC8351.A @(-256.54,-203.2)
  and #1 IC8351_B(n_IC8351_B_O, CBL4_n, n_IC8351_B_I1); // IC8351.B @(-256.54,-152.4)
  latch_d IC8352_G_1(.d(n_IC8349_G_1_Q), .c(C7M2), .q(n_IC8351_B_I1)); // IC8352.G$1 @(-231.14,-147.32)
  latch_d IC8353_G_1(.d(n_IC8350_G_1_Q), .c(C7M2), .q(n_IC8351_A_I1)); // IC8353.G$1 @(-231.14,-198.12)
  latch_d IC8354_G_1(.d(n_IC8351_B_O), .c(CDAC1), .q(n_IC8331_C_P_1)); // IC8354.G$1 @(-274.32,-149.86)
  latch_d IC8355_G_1(.d(n_IC8351_A_O), .c(CDAC1), .q(n_IC8355_G_1_Q)); // IC8355.G$1 @(-274.32,-200.66)
  latch_d IC8356_G_1(.d(n_IC8355_G_1_Q), .c(CDAC2), .q(n_IC8330_C_P_2)); // IC8356.G$1 @(-292.1,-200.66)
  keeper k_MR0(MR0);
  keeper k_MR1(MR1);
  keeper k_MR2(MR2);
  keeper k_MR3(MR3);
  keeper k_NR0(NR0);
  keeper k_NR1(NR1);
  keeper k_NR2(NR2);
  keeper k_NR3(NR3);
  keeper_big k_R0(R0);
  keeper k_R0A(R0A);
  keeper k_R0B(R0B);
  keeper k_R0out(R0out);
  keeper_big k_R1(R1);
  keeper_big k_R2(R2);
  keeper_big k_R3(R3);
  keeper k_SR0(SR0);
  keeper k_SR1(SR1);
  keeper k_SR2(SR2);
  keeper k_SR3(SR3);
  keeper k_XC0(XC0);
  keeper k_XC1(XC1);
  keeper k_XC2(XC2);
  keeper k_XC3(XC3);
  keeper k_n_IC8183_C_P_2(n_IC8183_C_P_2);
  keeper k_n_IC8252_C_P_1(n_IC8252_C_P_1);
  keeper k_n_IC8257_G_1_Q(n_IC8257_G_1_Q);
  keeper k_n_IC8259_G_1_Q(n_IC8259_G_1_Q);
  keeper k_n_IC8260_G_1_NC(n_IC8260_G_1_NC);
  keeper k_n_IC8260_G_1_Q(n_IC8260_G_1_Q);
  keeper k_n_IC8261_G_1_Q(n_IC8261_G_1_Q);
  keeper k_n_IC8262_G_1_Q(n_IC8262_G_1_Q);
  keeper k_n_IC8276_C_P_1(n_IC8276_C_P_1);
  keeper k_n_IC8278_C_P_2(n_IC8278_C_P_2);
  keeper k_n_IC8279_C_P_1(n_IC8279_C_P_1);
  keeper k_n_IC8281_C_P_2(n_IC8281_C_P_2);
  keeper k_n_IC8284_G_1_Q(n_IC8284_G_1_Q);
  keeper k_n_IC8286_G_1_Q(n_IC8286_G_1_Q);
  keeper k_n_IC8287_G_1_NC(n_IC8287_G_1_NC);
  keeper k_n_IC8287_G_1_Q(n_IC8287_G_1_Q);
  keeper k_n_IC8288_G_1_Q(n_IC8288_G_1_Q);
  keeper k_n_IC8289_G_1_Q(n_IC8289_G_1_Q);
  keeper k_n_IC8305_C_P_2(n_IC8305_C_P_2);
  keeper k_n_IC8306_C_P_1(n_IC8306_C_P_1);
  keeper k_n_IC8311_G_1_Q(n_IC8311_G_1_Q);
  keeper k_n_IC8313_G_1_Q(n_IC8313_G_1_Q);
  keeper k_n_IC8314_G_1_NC(n_IC8314_G_1_NC);
  keeper k_n_IC8314_G_1_Q(n_IC8314_G_1_Q);
  keeper k_n_IC8315_G_1_Q(n_IC8315_G_1_Q);
  keeper k_n_IC8316_G_1_Q(n_IC8316_G_1_Q);
  keeper k_n_IC8332_C_P_2(n_IC8332_C_P_2);
  keeper k_n_IC8333_C_P_1(n_IC8333_C_P_1);
  keeper k_n_IC8338_G_1_Q(n_IC8338_G_1_Q);
  keeper k_n_IC8340_G_1_Q(n_IC8340_G_1_Q);
  keeper k_n_IC8341_G_1_Q(n_IC8341_G_1_Q);
  keeper k_n_IC8342_G_1_Q(n_IC8342_G_1_Q);
  keeper k_n_IC8343_G_1_Q(n_IC8343_G_1_Q);
endmodule
