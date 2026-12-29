// Generated from 8373r4_0_cheatsheet_first_pass.sch sheet 1 by decap/tools.  Do not edit.
`timescale 1ns/100ps
`default_nettype none
module denise8373_sheet1(
  inout wire BLU0,
  inout wire BLU1,
  inout wire BLU2,
  inout wire BLU3,
  inout wire BST_n,
  inout wire C7M,
  inout wire CAS_n,
  inout wire CBL_n,
  inout wire CDAC,
  inout wire D0,
  inout wire D1,
  inout wire D10,
  inout wire D11,
  inout wire D12,
  inout wire D13,
  inout wire D14,
  inout wire D15,
  inout wire D2,
  inout wire D3,
  inout wire D4,
  inout wire D5,
  inout wire D6,
  inout wire D7,
  inout wire D8,
  inout wire D9,
  inout wire GRN0,
  inout wire GRN1,
  inout wire GRN2,
  inout wire GRN3,
  inout wire M0H,
  inout wire M0V,
  inout wire M1H,
  inout wire M1V,
  inout wire RED0,
  inout wire RED1,
  inout wire RED2,
  inout wire RED3,
  inout wire RGA1,
  inout wire RGA2,
  inout wire RGA3,
  inout wire RGA4,
  inout wire RGA5,
  inout wire RGA6,
  inout wire RGA7,
  inout wire RGA8,
  inout wire VBB,
  inout wire ZD_n
);
  supply1 vcc;
  supply0 gnd;
  wire APFP0;
  wire APFP1;
  wire APFP2;
  wire B0;
  wire B1;
  wire B1Q12;
  wire B1Q13;
  wire B1Q14;
  wire B1Q15;
  wire B1_Q12;
  wire B1_Q13;
  wire B1_Q14;
  wire B1_Q15;
  wire B2;
  wire B2Q12;
  wire B2Q13;
  wire B2Q14;
  wire B2Q15;
  wire B2_Q12;
  wire B2_Q13;
  wire B2_Q14;
  wire B2_Q15;
  wire B3;
  wire B3Q14;
  wire B3Q15;
  wire B3_Q14;
  wire B3_Q15;
  wire B4Q14;
  wire B4Q15;
  wire B4_Q14;
  wire B4_Q15;
  wire B5Q15;
  wire B5_Q15;
  wire B6Q15;
  wire B6Q15_n;
  wire B6_Q15;
  wire BPFP0;
  wire BPFP1;
  wire BPFP2;
  wire BPL1DAT;
  wire BPL1_LD;
  wire BPL1_SH;
  wire BPL2DAT;
  wire BPL2_LD;
  wire BPL2_SH;
  wire BPL3DAT;
  wire BPL3_LD;
  wire BPL3_SH;
  wire BPL4DAT;
  wire BPL4_LD;
  wire BPL4_SH;
  wire BPL5DAT;
  wire BPL5_LD;
  wire BPL5_SH;
  wire BPL6DAT;
  wire BPL6_LD;
  wire BPL6_SH;
  wire BPLCON0;
  wire BPLCON1;
  wire BPLCON2;
  wire BPLCON3;
  wire BPL_LDAT;
  wire BPUC0;
  wire BPUC1;
  wire BPUC2;
  wire BRDNTRAN;
  wire BRDRBLNK;
  wire BURST;
  wire C7M1;
  wire C7M10;
  wire C7M2;
  wire C7M20;
  wire CAS;
  wire CAS1;
  wire CAS2;
  wire CASIN;
  wire CAS_n__1;
  wire CB2;
  wire CBD;
  wire CBL1;
  wire CBL2;
  wire CBL3;
  wire CBL4;
  wire CBL4_n;
  wire CDAC1;
  wire CDAC2;
  wire CK1;
  wire CK2;
  wire CLXCON;
  wire CLXDAT;
  wire CLX_CLR;
  wire CMA0;
  wire CMA1;
  wire CMA2;
  wire CMA3;
  wire CNA0;
  wire CNA1;
  wire CNA2;
  wire CNA3;
  wire CNI0;
  wire CNI1;
  wire CNI2;
  wire CNI3;
  wire CNS0;
  wire CNS1;
  wire CNS2;
  wire CNS3;
  wire COLOR;
  wire CSA0;
  wire CSA1;
  wire CSA2;
  wire CSA3;
  wire C_BD;
  wire C_BD_n;
  wire C_MA0;
  wire C_MA1;
  wire C_MA2;
  wire C_MA3;
  wire C_SA0;
  wire C_SA1;
  wire C_SA2;
  wire C_SA3;
  wire Cout12_m;
  wire Cout12_p;
  wire Cout13_m_n;
  wire Cout13_p_n;
  wire Cout14_m;
  wire Cout14_p;
  wire Cout15_m_n;
  wire Cout15_p_n;
  wire Cout2_m;
  wire Cout2_m__1;
  wire Cout2_p;
  wire Cout2_p__1;
  wire Cout3_m_n;
  wire Cout3_m_n__1;
  wire Cout3_p_n;
  wire Cout3_p_n__1;
  wire Cout4_m;
  wire Cout4_p;
  wire Cout5_m_n;
  wire Cout5_p_n;
  wire Cout6_m;
  wire Cout6_p;
  wire Cout7_m_n;
  wire Cout7_p_n;
  wire D0in;
  wire D0out;
  wire D10in;
  wire D10out;
  wire D11in;
  wire D11out;
  wire D12in;
  wire D12out;
  wire D13in;
  wire D13out;
  wire D14in;
  wire D14out;
  wire D15in;
  wire D15out;
  wire D1in;
  wire D1out;
  wire D2in;
  wire D2out;
  wire D3in;
  wire D3out;
  wire D4in;
  wire D4out;
  wire D5in;
  wire D5out;
  wire D6in;
  wire D6out;
  wire D7in;
  wire D7out;
  wire D8in;
  wire D8out;
  wire D9in;
  wire D9out;
  wire DENISEID;
  wire DIWHIGH;
  wire DIWSTOP;
  wire DIWSTRT;
  wire DPF;
  wire DWIN;
  wire EBKE;
  wire ENBP1;
  wire ENBP2;
  wire ENBP3;
  wire ENBP4;
  wire ENBP5;
  wire ENBP6;
  wire ENBPLCN3;
  wire EXTBLKEN;
  wire G0;
  wire G1;
  wire G2;
  wire G3;
  wire GAUD;
  wire H0;
  wire H0_n;
  wire H1;
  wire H1_n;
  wire H2;
  wire H2_n;
  wire H3;
  wire H3_n;
  wire H4;
  wire H4_n;
  wire H5;
  wire H5_n;
  wire H6;
  wire H6_n;
  wire H7;
  wire H7_n;
  wire H8;
  wire H8STR;
  wire H8STR_n;
  wire H8_n;
  wire HAM;
  wire HCMP1;
  wire HCMP2;
  wire HCMP3;
  wire HCMP4;
  wire HC_CLR;
  wire HC_CNT;
  wire HC_LD;
  wire HRES;
  wire HS_RES_n;
  wire JCW;
  wire JOY0DAT;
  wire JOY1DAT;
  wire JOYTEST;
  wire KILLEHB;
  wire KILLEHB_n;
  wire LCN;
  wire LONGSTR;
  wire LSTR;
  wire M0HA;
  wire M0HB;
  wire M0HEDGA;
  wire M0HLOW;
  wire M0HSTEP;
  wire M0VA;
  wire M0VB;
  wire M0VEDGA;
  wire M0VLOW;
  wire M0VSTEP;
  wire M1HA;
  wire M1HB;
  wire M1HEDGA;
  wire M1HLOW;
  wire M1HSTEP;
  wire M1VA;
  wire M1VB;
  wire M1VEDGA;
  wire M1VLOW;
  wire M1VSTEP;
  wire MB0;
  wire MB1;
  wire MB2;
  wire MB3;
  wire MBPA;
  wire MBPB;
  wire MG0;
  wire MG1;
  wire MG2;
  wire MG3;
  wire MPBA;
  wire MR0;
  wire MR1;
  wire MR2;
  wire MR3;
  wire MT1;
  wire MT2;
  wire MVBP1;
  wire MVBP2;
  wire MVBP3;
  wire MVBP4;
  wire MVBP5;
  wire MVBP6;
  wire NB0;
  wire NB1;
  wire NB2;
  wire NB3;
  wire NG0;
  wire NG1;
  wire NG2;
  wire NG3;
  wire NOCAS;
  wire NR0;
  wire NR1;
  wire NR2;
  wire NR3;
  wire NT1;
  wire NT2;
  wire OED_n;
  wire PF1P0;
  wire PF1P1;
  wire PF1P2;
  wire PF2P0;
  wire PF2P1;
  wire PF2P12;
  wire PF2P2;
  wire PF2PRI;
  wire R0;
  wire R0in;
  wire R1;
  wire R2;
  wire R3;
  wire RD;
  wire RGA1__1;
  wire RGA1_n;
  wire RGA2__1;
  wire RGA2_n;
  wire RGA3__1;
  wire RGA3_n;
  wire RGA4__1;
  wire RGA4_n;
  wire RGA5__1;
  wire RGA5_n;
  wire RGA6__1;
  wire RGA6_n;
  wire RGA7__1;
  wire RGA7_n;
  wire RGA8__1;
  wire RGA8_n;
  wire S0ABF;
  wire S0C4;
  wire S0_A14;
  wire S0_A15;
  wire S0_AF;
  wire S0_AG;
  wire S0_B14;
  wire S0_B15;
  wire S0_BF;
  wire S0_BG;
  wire S10C;
  wire S1ABF;
  wire S1C4;
  wire S1C7;
  wire S1E;
  wire S1_A14;
  wire S1_A15;
  wire S1_AF;
  wire S1_AG;
  wire S1_B14;
  wire S1_B15;
  wire S1_BF;
  wire S1_BG;
  wire S2ABF;
  wire S2C4;
  wire S2_A14;
  wire S2_A15;
  wire S2_AF;
  wire S2_AG;
  wire S2_B14;
  wire S2_B15;
  wire S2_BF;
  wire S2_BG;
  wire S32C;
  wire S3ABF;
  wire S3C4;
  wire S3C7;
  wire S3E;
  wire S3_A14;
  wire S3_A15;
  wire S3_AF;
  wire S3_AG;
  wire S3_B14;
  wire S3_B15;
  wire S3_BF;
  wire S3_BG;
  wire S4_A15;
  wire S4_B15;
  wire S4_O15;
  wire S54C;
  wire S5C7;
  wire S5E;
  wire S5_A15;
  wire S5_B15;
  wire S5_O15;
  wire S6_A15;
  wire S6_B15;
  wire S6_O15;
  wire S76C;
  wire S7C7;
  wire S7E;
  wire S7_A15;
  wire S7_B15;
  wire S7_O15;
  wire SA4;
  wire SA5;
  wire SA6;
  wire SA7;
  wire SAB4;
  wire SAB5;
  wire SAB6;
  wire SAB7;
  wire SB0;
  wire SB1;
  wire SB2;
  wire SB3;
  wire SB4;
  wire SB5;
  wire SB6;
  wire SB7;
  wire SG0;
  wire SG1;
  wire SG2;
  wire SG3;
  wire SHRES;
  wire SH_RES;
  wire SPR0CTL;
  wire SPR0DATA;
  wire SPR0DATB;
  wire SPR0POS;
  wire SPR1CTL;
  wire SPR1DATA;
  wire SPR1DATB;
  wire SPR1POS;
  wire SPR2CTL;
  wire SPR2DATA;
  wire SPR2DATB;
  wire SPR2POS;
  wire SPR3CTL;
  wire SPR3DATA;
  wire SPR3DATB;
  wire SPR3POS;
  wire SPR4CTL;
  wire SPR4DATA;
  wire SPR4DATB;
  wire SPR4POS;
  wire SPR5CTL;
  wire SPR5DATA;
  wire SPR5DATB;
  wire SPR5POS;
  wire SPR6CTL;
  wire SPR6DATA;
  wire SPR6DATB;
  wire SPR6POS;
  wire SPR7CTL;
  wire SPR7DATA;
  wire SPR7DATB;
  wire SPR7POS;
  wire SR0;
  wire SR1;
  wire SR2;
  wire SR3;
  wire ST1;
  wire ST2;
  wire STOPDIW;
  wire STREQU;
  wire STRHOR;
  wire STRLONG;
  wire STRVBL;
  wire S_HRE3_n;
  wire S_HRES;
  wire S_HRES_n;
  wire VBLSTR;
  wire VHPOSW;
  wire WRITE;
  wire WRITE__1;
  wire XC0;
  wire XC1;
  wire XC2;
  wire XC3;
  wire ZDBPEN;
  wire ZDCLKEN;
  wire ZDCTEN;
  wire ZDPSEL0;
  wire ZDPSEL1;
  wire ZDPSEL2;
  wire ZD_n__1;
  wire cBPL1DAT;
  wire cBPL2DAT;
  wire cBPL3DAT;
  wire cBPL4DAT;
  wire cBPL5DAT;
  wire cBPL6DAT;
  wire cBPLCON0;
  wire cBPLCON1;
  wire cBPLCON2;
  wire cBPLCON3;
  wire cCLXCON;
  wire cDIWHIGH;
  wire cDIWSTOP;
  wire cDIWSTRT;
  wire cJOYTEST;
  wire cSPR0CTL;
  wire cSPR0DATA;
  wire cSPR0DATB;
  wire cSPR0POS;
  wire cSPR1CTL;
  wire cSPR1DATA;
  wire cSPR1DATB;
  wire cSPR1POS;
  wire cSPR2CTL;
  wire cSPR2DATA;
  wire cSPR2DATB;
  wire cSPR2POS;
  wire cSPR3CTL;
  wire cSPR3DATA;
  wire cSPR3DATB;
  wire cSPR3POS;
  wire cSPR4CTL;
  wire cSPR4DATA;
  wire cSPR4DATB;
  wire cSPR4POS;
  wire cSPR5CTL;
  wire cSPR5DATA;
  wire cSPR5DATB;
  wire cSPR5POS;
  wire cSPR6CTL;
  wire cSPR6DATA;
  wire cSPR6DATB;
  wire cSPR6POS;
  wire cSPR7CTL;
  wire cSPR7DATA;
  wire cSPR7DATB;
  wire cSPR7POS;
  wire cSTREQU;
  wire cSTRHOR;
  wire cSTRVBL;
  wire cout;
  wire cout_n;
  wire dec_n;
  wire dec_n__1;
  wire disDIWSTRT;
  wire disSTRHOR;
  wire g_cSPR0CTL;
  wire g_cSPR0POS;
  wire g_cSPR1CTL;
  wire g_cSPR1DATA;
  wire g_cSPR1DATB;
  wire g_cSPR1POS;
  wire g_cSPR2CTL;
  wire g_cSPR2DATA;
  wire g_cSPR2DATB;
  wire g_cSPR2POS;
  wire g_cSPR3CTL;
  wire g_cSPR3DATA;
  wire g_cSPR3DATB;
  wire g_cSPR3POS;
  wire g_cSPR4CTL;
  wire g_cSPR4DATA;
  wire g_cSPR4DATB;
  wire g_cSPR4POS;
  wire g_cSPR5CTL;
  wire g_cSPR5DATA;
  wire g_cSPR5DATB;
  wire g_cSPR5POS;
  wire g_cSPR6CTL;
  wire g_cSPR6DATA;
  wire g_cSPR6DATB;
  wire g_cSPR6POS;
  wire g_cSPR7CTL;
  wire g_cSPR7DATA;
  wire g_cSPR7DATB;
  wire g_cSPR7POS;
  wire inc_n;
  wire inc_n__1;
  wire isDWSTRT;
  wire isPF1;
  wire isPF1_n;
  wire isPF2;
  wire isPF2_n;
  wire isPLAYFIELD1;
  wire isPLAYFIELD2;
  wire isSPR0;
  wire isSPR1;
  wire isSPR2;
  wire isSPR3;
  wire isSPR4;
  wire isSPR5;
  wire isSPR6;
  wire isSPR7;
  wire isSTRHOR;
  wire is_SPR0;
  wire is_SPR1;
  wire is_SPR2;
  wire is_SPR3;
  wire is_SPR4;
  wire is_SPR5;
  wire is_SPR6;
  wire is_SPR7;
  wire j0_Cout12_m;
  wire j0_Cout12_p;
  wire j0_Cout13_m_n;
  wire j0_Cout13_p_n;
  wire j0_Cout14_m;
  wire j0_Cout14_p;
  wire j0_Cout15_m_n;
  wire j0_Cout15_p_n;
  wire j0_Cout2_m;
  wire j0_Cout2_m__1;
  wire j0_Cout2_p;
  wire j0_Cout2_p__1;
  wire j0_Cout3_m_n;
  wire j0_Cout3_m_n__1;
  wire j0_Cout3_p_n;
  wire j0_Cout3_p_n__1;
  wire j0_Cout4_m;
  wire j0_Cout4_p;
  wire j0_Cout5_m_n;
  wire j0_Cout5_p_n;
  wire j0_Cout6_m;
  wire j0_Cout6_p;
  wire j0_Cout7_m_n;
  wire j0_Cout7_p_n;
  wire j0_dec_n;
  wire j0_dec_n__1;
  wire j0_inc_n;
  wire j0_inc_n__1;
  wire n_8BE_n;
  wire n_8BT0;
  wire n_8BT1;
  wire n_8BT10;
  wire n_8BT11;
  wire n_8BT2;
  wire n_8BT3;
  wire n_8BT4;
  wire n_8BT5;
  wire n_8BT6;
  wire n_8BT7;
  wire n_8BT8;
  wire n_8BT9;
  wire n_8BTL;
  wire n_8BTR;
  wire n_8D_Q2;
  wire n_8D_Q3;
  wire n_8E_Q0;
  wire n_8E_Q00_n;
  wire n_8E_Q1;
  wire n_8E_Q10_n;
  wire n_8FQ0;
  wire n_8FQ1;
  wire n_8FQ1_raw;
  wire n_8F_T0;
  wire n_8F_T1;
  wire n_8F_T2;
  wire n_8F_T3;
  wire n_8G_Q0;
  wire n_8G_Q1;
  wire n_8HQ0_n;
  wire n_8HQ1_n;
  wire n_8HQ2_n;
  wire n_8HQ3_n;
  wire n_8H_Q0;
  wire n_8H_Q0__1;
  wire n_8H_Q1;
  wire n_8H_Q1__1;
  wire n_8H_Q2;
  wire n_8H_Q2__1;
  wire n_8H_Q3;
  wire n_8H_Q3__1;
  wire n_8IQ0;
  wire n_8IQ1;
  wire n_8IQ2;
  wire n_8IQ3;
  wire n_8JQ0;
  wire n_8JQ1;
  wire n_8JQ2;
  wire n_8JQ3;
  wire n_8KQ;
  wire n_9IQ1;
  wire n_9JQ1;
  wire n_9KQ1;
  wire n_9MQ1;
  wire n_9MQ3;
  wire n_9NQ3;
  wire n_9OQ0;
  wire n_9OQ1;
  wire n_9OQ2;
  wire n_9OQ3;
  wire n_C24_G_1_2;
  wire n_C25_G_1_2;
  wire n_C26_G_1_2;
  wire n_C27_G_1_2;
  wire n_C28_G_1_1;
  wire n_C28_G_1_2;
  wire n_C29_G_1_1;
  wire n_C29_G_1_2;
  wire n_C7M_inv;
  wire n_CNI_EN;
  wire n_HAM_B6_C7M2;
  wire n_HRES_raw;
  wire n_IC11024_G_1_D;
  wire n_IC11024_G_1_Q;
  wire n_IC11189_G_1_D;
  wire n_IC11189_G_1_Q;
  wire n_IC11370_G_1_Q;
  wire n_IC11510_G_1_Q;
  wire n_IC11514_G_1_Q;
  wire n_IC11516_C_P_1;
  wire n_IC11516_C_P_3;
  wire n_IC11518_C_P_1;
  wire n_IC11518_C_P_3;
  wire n_IC11520_C_P_2;
  wire n_IC11520_C_P_3;
  wire n_IC11522_C_P_1;
  wire n_IC11523_C_P_3;
  wire n_IC11524_C_P_2;
  wire n_IC11524_C_P_3;
  wire n_IC11527_C_P_1;
  wire n_IC11527_C_P_2;
  wire n_IC11528_C_P_2;
  wire n_IC11529_C_P_1;
  wire n_IC11530_C_P_2;
  wire n_IC11532_C_P_2;
  wire n_IC11534_C_P_2;
  wire n_IC11535_C_P_1;
  wire n_IC11536_C_P_2;
  wire n_IC11537_A_O;
  wire n_IC11537_B_O;
  wire n_IC11538_G_1_D;
  wire n_IC11538_G_1_Q;
  wire n_IC11539_G_1_D;
  wire n_IC11539_G_1_Q;
  wire n_IC11540_G_1_D;
  wire n_IC11540_G_1_Q;
  wire n_IC11541_G_1_D;
  wire n_IC11541_G_1_Q;
  wire n_IC11542_G_1_Q;
  wire n_IC11543_G_1_Q;
  wire n_IC11544_G_1_Q;
  wire n_IC11545_G_1_Q;
  wire n_IC11546_G_1_D;
  wire n_IC11546_G_1_Q;
  wire n_IC11547_G_1_D;
  wire n_IC11547_G_1_Q;
  wire n_IC11548_G_1_D;
  wire n_IC11548_G_1_Q;
  wire n_IC11549_G_1_D;
  wire n_IC11549_G_1_Q;
  wire n_IC11551_G_1_D;
  wire n_IC11552_C_I1;
  wire n_IC11552_C_O;
  wire n_IC11557_G_1_Q;
  wire n_IC11558_G_1_Q;
  wire n_IC11560_G_1_Q;
  wire n_IC11565_D_O;
  wire n_IC11567_A_O;
  wire n_IC11567_B_O;
  wire n_IC11568_G_1_D;
  wire n_IC11568_G_1_Q;
  wire n_IC11569_G_1_D;
  wire n_IC11569_G_1_Q;
  wire n_IC11570_G_1_D;
  wire n_IC11571_G_1_D;
  wire n_IC11571_G_1_Q;
  wire n_IC11572_G_1_D;
  wire n_IC11572_G_1_Q;
  wire n_IC11573_A_O;
  wire n_IC11573_B_O;
  wire n_IC11573_C_I1;
  wire n_IC11573_D_I1;
  wire n_IC11574_A_I0;
  wire n_IC11574_A_O;
  wire n_IC11575_G_1_D;
  wire n_IC11575_G_1_Q;
  wire n_IC11577_G_1_D;
  wire n_IC11577_G_1_Q;
  wire n_IC11581_A_I0;
  wire n_IC11582_A_O;
  wire n_IC11582_B_O;
  wire n_IC11582_C_I0;
  wire n_IC11583_A_O;
  wire n_IC11584_G_1_Q;
  wire n_IC11585_G_1_Q;
  wire n_IC11587_A_O;
  wire n_IC11589_G_1_Q;
  wire n_IC11590_G_1_NC;
  wire n_IC11590_G_1_Q;
  wire n_IC11591_G_1_Q;
  wire n_IC11592_G_1_Q;
  wire n_IC11593_G_1_NO;
  wire n_IC11593_G_1_Q;
  wire n_IC11594_G_1_NO;
  wire n_IC11594_G_1_Q;
  wire n_IC11596_G_1_Q;
  wire n_IC11775_G_1_Q;
  wire n_IC11777_G_1_Q;
  wire n_IC11778_G_1_Q;
  wire n_IC11779_A_I1;
  wire n_IC11779_A_O;
  wire n_IC11779_B_I1;
  wire n_IC11779_B_O;
  wire n_IC11779_C_O;
  wire n_IC11782_G_1_Q;
  wire n_IC11783_G_1_Q;
  wire n_IC11785_G_1_Q;
  wire n_IC11786_C_P_2;
  wire n_IC11788_C_P_2;
  wire n_IC11789_C_P_1;
  wire n_IC11793_C_P_1;
  wire n_IC11795_G_1_D;
  wire n_IC11795_G_1_Q;
  wire n_IC11797_G_1_D;
  wire n_IC11797_G_1_Q;
  wire n_IC11798_G_1_D;
  wire n_IC11798_G_1_Q;
  wire n_IC11799_G_1_D;
  wire n_IC11800_G_1_D;
  wire n_IC11801_G_1_D;
  wire n_IC11802_G_1_D;
  wire n_IC11807_G_1_Q;
  wire n_IC11828_G_1_NC;
  wire n_IC11828_G_1_Q;
  wire n_IC11829_G_1_Q;
  wire n_IC11830_G_1_Q;
  wire n_IC11834_G_1_NO;
  wire n_IC11834_G_1_Q;
  wire n_IC11835_G_1_NO;
  wire n_IC11835_G_1_Q;
  wire n_IC11837_G_1_Q;
  wire n_IC11839_G_1_Q;
  wire n_IC11841_G_1_Q;
  wire n_IC11842_G_1_Q;
  wire n_IC11843_A_I1;
  wire n_IC11843_A_O;
  wire n_IC11843_B_I1;
  wire n_IC11843_B_O;
  wire n_IC11843_C_I1;
  wire n_IC11843_D_I1;
  wire n_IC11846_G_1_Q;
  wire n_IC11849_G_1_Q;
  wire n_IC11850_G_1_Q;
  wire n_IC11851_C_P_2;
  wire n_IC11853_C_P_2;
  wire n_IC11854_C_P_1;
  wire n_IC11861_C_P_1;
  wire n_IC11864_G_1_Q;
  wire n_IC11872_G_1_NC;
  wire n_IC11872_G_1_Q;
  wire n_IC11873_G_1_Q;
  wire n_IC11874_G_1_Q;
  wire n_IC11875_G_1_NO;
  wire n_IC11875_G_1_Q;
  wire n_IC11876_G_1_NO;
  wire n_IC11876_G_1_Q;
  wire n_IC11878_G_1_Q;
  wire n_IC11880_G_1_Q;
  wire n_IC11882_G_1_Q;
  wire n_IC11883_G_1_Q;
  wire n_IC11884_A_I1;
  wire n_IC11884_A_O;
  wire n_IC11884_B_I1;
  wire n_IC11884_B_O;
  wire n_IC11884_C_I1;
  wire n_IC11887_G_1_Q;
  wire n_IC11888_G_1_Q;
  wire n_IC11889_G_1_Q;
  wire n_IC11890_C_P_2;
  wire n_IC11892_C_P_2;
  wire n_IC11893_C_P_1;
  wire n_IC11896_C_P_1;
  wire n_IC11898_A_O;
  wire n_IC11898_B_O;
  wire n_IC11898_C_O;
  wire n_IC11898_D_O;
  wire n_IC11898_E_O;
  wire n_IC11899_G_1_D;
  wire n_IC11899_G_1_Q;
  wire n_IC11901_A_I2;
  wire n_IC11902_A_O;
  wire n_IC11902_B_O;
  wire n_IC11902_C_O;
  wire n_IC11902_D_O;
  wire n_IC11903_A_I0;
  wire n_IC11903_A_O;
  wire n_IC11903_B_I0;
  wire n_IC11903_B_O;
  wire n_IC11903_C_I0;
  wire n_IC11903_C_O;
  wire n_IC11903_D_I0;
  wire n_IC11903_D_O;
  wire n_IC11904_G_1_Q;
  wire n_IC11905_G_1_Q;
  wire n_IC11906_G_1_Q;
  wire n_IC11907_G_1_Q;
  wire n_IC11908_G_1_Q;
  wire n_IC11909_G_1_Q;
  wire n_IC11910_G_1_Q;
  wire n_IC11911_G_1_Q;
  wire n_IC11912_G_1_Q;
  wire n_IC11913_G_1_Q;
  wire n_IC11914_G_1_Q;
  wire n_IC11915_G_1_Q;
  wire n_IC11916_G_1_Q;
  wire n_IC11918_G_1_Q;
  wire n_IC11919_G_1_Q;
  wire n_IC11920_G_1_Q;
  wire n_IC11921_G_1_Q;
  wire n_IC11922_G_1_Q;
  wire n_IC11923_G_1_Q;
  wire n_IC11924_G_1_Q;
  wire n_IC11925_G_1_Q;
  wire n_IC11926_G_1_Q;
  wire n_IC11927_G_1_Q;
  wire n_IC11928_G_1_Q;
  wire n_IC11929_G_1_Q;
  wire n_IC11930_G_1_Q;
  wire n_IC11931_G_1_Q;
  wire n_IC11932_G_1_Q;
  wire n_IC11935_G_1_Q;
  wire n_IC11936_G_1_Q;
  wire n_IC11937_G_1_Q;
  wire n_IC11938_G_1_Q;
  wire n_IC11941_G_1_Q;
  wire n_IC11942_G_1_Q;
  wire n_IC11943_G_1_Q;
  wire n_IC11944_A_I0;
  wire n_IC11944_B_I0;
  wire n_IC11944_C_I0;
  wire n_IC11944_D_I0;
  wire n_IC11945_A_I0;
  wire n_IC11945_B_I1;
  wire n_IC11945_C_I0;
  wire n_IC11945_D_I1;
  wire n_IC11946_G_1_Q;
  wire n_IC11947_G_1_Q;
  wire n_IC11948_G_1_Q;
  wire n_IC11949_G_1_Q;
  wire n_IC11960_A_O;
  wire n_IC11960_C_I;
  wire n_IC11960_C_O;
  wire n_IC11960_D_I;
  wire n_IC11960_D_O;
  wire n_IC11960_E_I;
  wire n_IC11960_E_O;
  wire n_IC11960_F_I;
  wire n_IC11960_F_O;
  wire n_IC11961_C_I0;
  wire n_IC11961_C_I1;
  wire n_IC11961_C_I2;
  wire n_IC11961_C_O;
  wire n_IC11962_B_I0;
  wire n_IC11962_B_I1;
  wire n_IC11962_C_I0;
  wire n_IC11964_B_I0;
  wire n_IC11964_B_I1;
  wire n_IC11964_B_O;
  wire n_IC11965_A_Y0;
  wire n_IC11965_A_Y1;
  wire n_IC11965_A_Y2;
  wire n_IC11965_A_Y3;
  wire n_IC11965_A_Y4;
  wire n_IC11965_A_Y5;
  wire n_IC11965_A_Y6;
  wire n_IC11965_A_Y7;
  wire n_IC11966_A_O;
  wire n_IC11966_B_O;
  wire n_IC11966_C_O;
  wire n_IC11970_A_O;
  wire n_IC11970_B_O;
  wire n_IC11970_C_O;
  wire n_IC11970_D_O;
  wire n_IC11971_A_Y0;
  wire n_IC11971_A_Y1;
  wire n_IC11971_A_Y2;
  wire n_IC11971_A_Y3;
  wire n_IC11971_A_Y4;
  wire n_IC11971_A_Y5;
  wire n_IC11971_A_Y6;
  wire n_IC11971_A_Y7;
  wire n_IC11972_A_O;
  wire n_IC11972_B_O;
  wire n_IC11972_C_O;
  wire n_IC11972_D_O;
  wire n_IC11973_A_Y2;
  wire n_IC11973_A_Y4;
  wire n_IC11973_A_Y5;
  wire n_IC11973_A_Y6;
  wire n_IC11973_A_Y7;
  wire n_IC11975_A_O;
  wire n_IC11975_B_O;
  wire n_IC11976_C_O;
  wire n_IC11976_D_O;
  wire n_IC11977_A_I;
  wire n_IC11977_B_I;
  wire n_IC11977_D_O;
  wire n_IC11978_G_1_Q;
  wire n_IC11982_C_I0;
  wire n_IC11982_D_I0;
  wire n_IC11983_A_O;
  wire n_IC12015_G_1_D;
  wire n_IC12016_G_1_D;
  wire n_IC12017_G_1_D;
  wire n_IC12018_G_1_D;
  wire n_IC12023_G_1_NC;
  wire n_IC12023_G_1_NO;
  wire n_IC12023_G_1_Q;
  wire n_IC12024_G_1_NC;
  wire n_IC12024_G_1_NO;
  wire n_IC12024_G_1_Q;
  wire n_IC12025_G_1_NC;
  wire n_IC12025_G_1_NO;
  wire n_IC12025_G_1_Q;
  wire n_IC12026_G_1_NC;
  wire n_IC12026_G_1_NO;
  wire n_IC12026_G_1_Q;
  wire n_IC12027_G_1_NC;
  wire n_IC12027_G_1_NO;
  wire n_IC12027_G_1_Q;
  wire n_IC12028_G_1_NC;
  wire n_IC12028_G_1_NO;
  wire n_IC12028_G_1_Q;
  wire n_IC12029_G_1_NC;
  wire n_IC12029_G_1_NO;
  wire n_IC12029_G_1_Q;
  wire n_IC12030_G_1_NC;
  wire n_IC12030_G_1_NO;
  wire n_IC12030_G_1_Q;
  wire n_IC12031_G_1_NC;
  wire n_IC12031_G_1_NO;
  wire n_IC12031_G_1_Q;
  wire n_IC12032_G_1_NC;
  wire n_IC12032_G_1_NO;
  wire n_IC12032_G_1_Q;
  wire n_IC12033_G_1_NC;
  wire n_IC12033_G_1_NO;
  wire n_IC12033_G_1_Q;
  wire n_IC12034_G_1_NC;
  wire n_IC12034_G_1_NO;
  wire n_IC12034_G_1_Q;
  wire n_IC12035_G_1_NC;
  wire n_IC12035_G_1_NO;
  wire n_IC12035_G_1_Q;
  wire n_IC12036_G_1_NC;
  wire n_IC12036_G_1_NO;
  wire n_IC12036_G_1_Q;
  wire n_IC12049_B_I;
  wire n_IC12050_G_1_D;
  wire n_IC12050_G_1_Q;
  wire n_IC12053_A_Y4;
  wire n_IC12053_A_Y5;
  wire n_IC12053_A_Y6;
  wire n_IC12053_A_Y7;
  wire n_IC12055_A_I0;
  wire n_IC12055_A_I1;
  wire n_IC12055_A_O;
  wire n_IC12055_B_I0;
  wire n_IC12055_B_I1;
  wire n_IC12055_B_O;
  wire n_IC12055_D_I0;
  wire n_IC12055_D_I1;
  wire n_IC12055_D_O;
  wire n_IC12056_A_I0;
  wire n_IC12056_A_I1;
  wire n_IC12056_A_O;
  wire n_IC12056_B_I1;
  wire n_IC12056_B_O;
  wire n_IC12056_D_I1;
  wire n_IC12056_D_O;
  wire n_IC12057_A_I0;
  wire n_IC12057_A_I1;
  wire n_IC12057_A_O;
  wire n_IC12057_B_I0;
  wire n_IC12057_B_I1;
  wire n_IC12057_B_O;
  wire n_IC12058_C_O;
  wire n_IC12058_D_O;
  wire n_IC12059_C_O;
  wire n_IC12060_A_O;
  wire n_IC12060_B_I1;
  wire n_IC12060_B_O;
  wire n_IC12060_C_O;
  wire n_IC12061_D_O;
  wire n_IC12062_B_O;
  wire n_IC12063_A_I1;
  wire n_IC12063_A_O;
  wire n_IC12064_B_O;
  wire n_IC12065_C_O;
  wire n_IC12065_D_O;
  wire n_IC12066_A_I1;
  wire n_IC12066_A_O;
  wire n_IC12066_B_O;
  wire n_IC12068_E_O;
  wire n_IC12069_G_1_D;
  wire n_IC12070_G_1_D;
  wire n_IC12071_G_1_D;
  wire n_IC12072_G_1_D;
  wire n_IC12073_A_I0;
  wire n_IC12073_B_I0;
  wire n_IC12074_A_O;
  wire n_IC12074_B_O;
  wire n_IC12074_C_O;
  wire n_IC12075_A_O;
  wire n_IC12075_B_O;
  wire n_IC12075_C_O;
  wire n_IC12076_A_O;
  wire n_IC12076_B_O;
  wire n_IC12076_C_O;
  wire n_IC12077_A_O;
  wire n_IC12077_B_O;
  wire n_IC12077_C_O;
  wire n_IC12078_A_O;
  wire n_IC12078_B_O;
  wire n_IC12078_C_O;
  wire n_IC12079_A_O;
  wire n_IC12080_A_O;
  wire n_IC12081_C_O;
  wire n_IC12082_C_O;
  wire n_IC12083_A_O;
  wire n_IC12084_G_1_NO;
  wire n_IC12086_G_1_NO;
  wire n_IC12089_G_1_NC;
  wire n_IC12090_G_1_NC;
  wire n_IC12095_B_O;
  wire n_IC12097_B_O;
  wire n_IC12099_A_I0;
  wire n_IC12099_A_I1;
  wire n_IC12099_A_O;
  wire n_IC12100_A_I0;
  wire n_IC12100_A_I1;
  wire n_IC12100_A_O;
  wire n_IC12101_A_I0;
  wire n_IC12101_A_I1;
  wire n_IC12101_A_O;
  wire n_IC12103_G_1_NC;
  wire n_IC12103_G_1_Q;
  wire n_IC12106_A_O;
  wire n_IC12106_B_O;
  wire n_IC12106_C_O;
  wire n_IC12107_A_O;
  wire n_IC12107_B_O;
  wire n_IC12107_C_O;
  wire n_IC12107_D_O;
  wire n_IC12108_A_O;
  wire n_IC12108_B_O;
  wire n_IC12108_C_O;
  wire n_IC12108_D_O;
  wire n_IC12109_C_O;
  wire n_IC12109_D_O;
  wire n_IC12110_A_O;
  wire n_IC12110_B_O;
  wire n_IC12111_G_1_Q;
  wire n_IC12112_G_1_Q;
  wire n_IC12113_G_1_Q;
  wire n_IC12114_G_1_NO;
  wire n_IC12114_G_1_Q;
  wire n_IC12115_G_1_NO;
  wire n_IC12115_G_1_Q;
  wire n_IC12116_G_1_Q;
  wire n_IC12117_G_1_Q;
  wire n_IC12118_A_I0;
  wire n_IC12118_A_I1;
  wire n_IC12118_B_I0;
  wire n_IC12118_B_I1;
  wire n_IC12129_B_O;
  wire n_IC12130_D_I0;
  wire n_IC12130_D_I1;
  wire n_IC12130_D_O;
  wire n_IC12131_C_O;
  wire n_IC12131_D_I0;
  wire n_IC12131_D_O;
  wire n_IC12132_A_I0;
  wire n_IC12132_A_I1;
  wire n_IC12132_B_I0;
  wire n_IC12132_B_I1;
  wire n_IC12133_B_I0;
  wire n_IC12133_B_I1;
  wire n_IC12133_B_O;
  wire n_IC12135_A_O;
  wire n_IC12153_A_I0;
  wire n_IC12156_B_I3;
  wire n_IC12159_D_I0;
  wire n_IC12159_D_I1;
  wire n_IC12159_D_O;
  wire n_IC12160_C_I1;
  wire n_IC12160_C_O;
  wire n_IC12160_D_I0;
  wire n_IC12160_D_I1;
  wire n_IC12160_D_O;
  wire n_IC12161_A_I0;
  wire n_IC12161_A_O;
  wire n_IC12161_B_I0;
  wire n_IC12161_B_O;
  wire n_IC12161_C_I0;
  wire n_IC12161_C_O;
  wire n_IC12162_A_I1;
  wire n_IC12162_A_O;
  wire n_IC12162_B_I0;
  wire n_IC12162_B_O;
  wire n_IC12163_B_O;
  wire n_IC12167_B_I0;
  wire n_IC12167_B_I1;
  wire n_IC12168_A_O;
  wire n_IC12169_A_O;
  wire n_IC12170_B_O;
  wire n_IC12171_C_O;
  wire n_IC12172_C_O;
  wire n_IC12172_D_O;
  wire n_IC12175_A_I1;
  wire n_IC12175_B_I1;
  wire n_IC12176_C_I0;
  wire n_IC12176_C_I1;
  wire n_IC12178_G_1_Q;
  wire n_IC12179_G_1_D;
  wire n_IC12179_G_1_Q;
  wire n_IC12180_G_1_D;
  wire n_IC12180_G_1_Q;
  wire n_IC12181_G_1_Q;
  wire n_IC12182_G_1_Q;
  wire n_IC12183_G_1_D;
  wire n_IC12184_G_1_D;
  wire n_IC12184_G_1_Q;
  wire n_IC12185_G_1_D;
  wire n_IC12185_G_1_Q;
  wire n_IC12186_G_1_D;
  wire n_IC12186_G_1_Q;
  wire n_IC12187_G_1_D;
  wire n_IC12187_G_1_Q;
  wire n_IC12188_G_1_Q;
  wire n_IC12228_A_I;
  wire n_IC12228_A_O;
  wire n_IC12229_B_I1;
  wire n_IC12229_B_O;
  wire n_IC12230_A_I1;
  wire n_IC12230_A_O;
  wire n_IC12231_B_I;
  wire n_IC12231_B_O;
  wire n_IC12231_D_I;
  wire n_IC12231_E_I;
  wire n_IC12232_A_O;
  wire n_IC12233_G_1_D;
  wire n_IC12235_G_1_Q;
  wire n_IC12237_B_I0;
  wire n_IC12237_B_I1;
  wire n_IC12237_B_O;
  wire n_IC12239_C_P_3;
  wire n_IC12241_C_P_3;
  wire n_IC12243_A_I;
  wire n_IC12243_A_O;
  wire n_IC12243_B_I;
  wire n_IC12243_B_O;
  wire n_IC12244_A_I1;
  wire n_IC12244_B_I1;
  wire n_IC12244_C_I1;
  wire n_IC12244_C_O;
  wire n_IC12245_G_1_D;
  wire n_IC12246_G_1_Q;
  wire n_IC12247_G_1_Q;
  wire n_IC12248_G_1_D;
  wire n_IC12250_F_O;
  wire n_IC12251_A_O;
  wire n_IC12252_A_I0;
  wire n_IC12252_A_I1;
  wire n_IC12252_A_O;
  wire n_IC12252_B_I1;
  wire n_IC12252_B_O;
  wire n_IC12253_A_I1;
  wire n_IC12253_A_O;
  wire n_IC12253_C_I1;
  wire n_IC12253_C_O;
  wire n_IC12254_A_I1;
  wire n_IC12254_A_O;
  wire n_IC12254_B_I1;
  wire n_IC12254_B_O;
  wire n_IC12254_C_I1;
  wire n_IC12254_D_I1;
  wire n_IC12259_A_I1;
  wire n_IC12259_B_I1;
  wire n_IC12259_B_O;
  wire n_IC12259_C_I1;
  wire n_IC12259_C_O;
  wire n_IC12259_D_I1;
  wire n_IC12264_G_1_Q;
  wire n_IC12265_A_O;
  wire n_IC12267_B_I1;
  wire n_IC12267_B_O;
  wire n_IC12267_C_I1;
  wire n_IC12267_C_O;
  wire n_IC12267_D_I1;
  wire n_IC12267_D_O;
  wire n_IC12268_D_O;
  wire n_IC12269_C_I;
  wire n_IC12269_D_I;
  wire n_IC12269_E_I;
  wire n_IC12269_F_I;
  wire n_IC12269_F_O;
  wire n_IC12270_A_I;
  wire n_IC12270_A_O;
  wire n_IC12270_B_I;
  wire n_IC12270_B_O;
  wire n_IC12271_B_O;
  wire n_IC12271_C_O;
  wire n_IC12271_D_O;
  wire n_IC12272_C_P_3;
  wire n_IC12274_C_P_3;
  wire n_IC12276_C_P_3;
  wire n_IC12278_C_P_3;
  wire n_IC12280_C_P_3;
  wire n_IC12282_C_P_3;
  wire n_IC12284_B_I1;
  wire n_IC12284_C_I1;
  wire n_IC12284_D_I1;
  wire n_IC12285_A_Y4;
  wire n_IC12285_A_Y5;
  wire n_IC12285_A_Y6;
  wire n_IC12285_A_Y7;
  wire n_IC12287_C_P_3;
  wire n_IC12288_C_P_3;
  wire n_IC12290_C_P_3;
  wire n_IC12292_C_P_3;
  wire n_IC12294_C_P_3;
  wire n_IC12296_C_P_3;
  wire n_IC12299_A_O;
  wire n_IC12299_B_O;
  wire n_IC12299_C_O;
  wire n_IC12299_D_O;
  wire n_IC12300_A_O;
  wire n_IC12300_B_O;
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
  wire n_IC12353_G_1_Q;
  wire n_IC12353__bplcon3_1_G_1_Q;
  wire n_IC12353__bplcon3_2_G_1_Q;
  wire n_IC12353__bplcon3_3_G_1_Q;
  wire n_IC12357_G_1_Q;
  wire n_IC12357__clxcon_m_1_G_1_Q;
  wire n_IC12357__clxcon_m_2_G_1_Q;
  wire n_IC12357__clxcon_m_3_G_1_Q;
  wire n_IC12357__clxcon_m_4_G_1_Q;
  wire n_IC12357__clxcon_m_5_G_1_Q;
  wire n_IC12359_G_1_Q;
  wire n_IC12359__clxcon_l_1_G_1_Q;
  wire n_IC12359__clxcon_l_2_G_1_Q;
  wire n_IC12359__clxcon_l_3_G_1_Q;
  wire n_IC12359__clxcon_l_4_G_1_Q;
  wire n_IC12359__clxcon_l_5_G_1_Q;
  wire n_IC12360_G_1_Q;
  wire n_IC12360__clxcon_l_1_G_1_Q;
  wire n_IC12360__clxcon_l_2_G_1_Q;
  wire n_IC12360__clxcon_l_3_G_1_Q;
  wire n_IC12360__clxcon_l_4_G_1_Q;
  wire n_IC12360__clxcon_l_5_G_1_Q;
  wire n_IC12361_G_1_Q;
  wire n_IC12361__clxcon_h_1_G_1_Q;
  wire n_IC12361__clxcon_h_2_G_1_Q;
  wire n_IC12361__clxcon_h_3_G_1_Q;
  wire n_IC12364_G_1_Q;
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
  wire n_IC12420_A_O;
  wire n_IC12421_B_I0;
  wire n_IC12422_C_I0;
  wire n_IC12422_C_I1;
  wire n_IC12422_C_I2;
  wire n_IC12423_C_O;
  wire n_IC12424_B_O;
  wire n_IC12424_D_O;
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
  wire n_IC12434_C_P_3;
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
  wire n_IC12456_G_1_D;
  wire n_IC12456_G_1_Q;
  wire n_IC12456__spr4data_10_G_1_D;
  wire n_IC12456__spr4data_10_G_1_Q;
  wire n_IC12456__spr4data_11_G_1_D;
  wire n_IC12456__spr4data_11_G_1_Q;
  wire n_IC12456__spr4data_12_G_1_D;
  wire n_IC12456__spr4data_12_G_1_Q;
  wire n_IC12456__spr4data_13_G_1_D;
  wire n_IC12456__spr4data_13_G_1_Q;
  wire n_IC12456__spr4data_14_G_1_D;
  wire n_IC12456__spr4data_14_G_1_Q;
  wire n_IC12456__spr4data_15_G_1_D;
  wire n_IC12456__spr4data_15_G_1_Q;
  wire n_IC12456__spr4data_1_G_1_D;
  wire n_IC12456__spr4data_1_G_1_Q;
  wire n_IC12456__spr4data_2_G_1_D;
  wire n_IC12456__spr4data_2_G_1_Q;
  wire n_IC12456__spr4data_3_G_1_D;
  wire n_IC12456__spr4data_3_G_1_Q;
  wire n_IC12456__spr4data_4_G_1_D;
  wire n_IC12456__spr4data_4_G_1_Q;
  wire n_IC12456__spr4data_5_G_1_D;
  wire n_IC12456__spr4data_5_G_1_Q;
  wire n_IC12456__spr4data_6_G_1_D;
  wire n_IC12456__spr4data_6_G_1_Q;
  wire n_IC12456__spr4data_7_G_1_D;
  wire n_IC12456__spr4data_7_G_1_Q;
  wire n_IC12456__spr4data_8_G_1_D;
  wire n_IC12456__spr4data_8_G_1_Q;
  wire n_IC12456__spr4data_9_G_1_D;
  wire n_IC12456__spr4data_9_G_1_Q;
  wire n_IC12457_G_1_Q;
  wire n_IC12457__spr4data_10_G_1_Q;
  wire n_IC12457__spr4data_11_G_1_Q;
  wire n_IC12457__spr4data_12_G_1_Q;
  wire n_IC12457__spr4data_13_G_1_Q;
  wire n_IC12457__spr4data_14_G_1_Q;
  wire n_IC12457__spr4data_1_G_1_Q;
  wire n_IC12457__spr4data_2_G_1_Q;
  wire n_IC12457__spr4data_3_G_1_Q;
  wire n_IC12457__spr4data_4_G_1_Q;
  wire n_IC12457__spr4data_5_G_1_Q;
  wire n_IC12457__spr4data_6_G_1_Q;
  wire n_IC12457__spr4data_7_G_1_Q;
  wire n_IC12457__spr4data_8_G_1_Q;
  wire n_IC12457__spr4data_9_G_1_Q;
  wire n_IC12458_G_1_Q;
  wire n_IC12458__spr4data_10_G_1_Q;
  wire n_IC12458__spr4data_11_G_1_Q;
  wire n_IC12458__spr4data_12_G_1_Q;
  wire n_IC12458__spr4data_13_G_1_Q;
  wire n_IC12458__spr4data_14_G_1_Q;
  wire n_IC12458__spr4data_15_G_1_Q;
  wire n_IC12458__spr4data_1_G_1_Q;
  wire n_IC12458__spr4data_2_G_1_Q;
  wire n_IC12458__spr4data_3_G_1_Q;
  wire n_IC12458__spr4data_4_G_1_Q;
  wire n_IC12458__spr4data_5_G_1_Q;
  wire n_IC12458__spr4data_6_G_1_Q;
  wire n_IC12458__spr4data_7_G_1_Q;
  wire n_IC12458__spr4data_8_G_1_Q;
  wire n_IC12458__spr4data_9_G_1_Q;
  wire n_IC12460_G_1_D;
  wire n_IC12460_G_1_Q;
  wire n_IC12460__spr4datb_10_G_1_D;
  wire n_IC12460__spr4datb_10_G_1_Q;
  wire n_IC12460__spr4datb_11_G_1_D;
  wire n_IC12460__spr4datb_11_G_1_Q;
  wire n_IC12460__spr4datb_12_G_1_D;
  wire n_IC12460__spr4datb_12_G_1_Q;
  wire n_IC12460__spr4datb_13_G_1_D;
  wire n_IC12460__spr4datb_13_G_1_Q;
  wire n_IC12460__spr4datb_14_G_1_D;
  wire n_IC12460__spr4datb_14_G_1_Q;
  wire n_IC12460__spr4datb_15_G_1_D;
  wire n_IC12460__spr4datb_15_G_1_Q;
  wire n_IC12460__spr4datb_1_G_1_D;
  wire n_IC12460__spr4datb_1_G_1_Q;
  wire n_IC12460__spr4datb_2_G_1_D;
  wire n_IC12460__spr4datb_2_G_1_Q;
  wire n_IC12460__spr4datb_3_G_1_D;
  wire n_IC12460__spr4datb_3_G_1_Q;
  wire n_IC12460__spr4datb_4_G_1_D;
  wire n_IC12460__spr4datb_4_G_1_Q;
  wire n_IC12460__spr4datb_5_G_1_D;
  wire n_IC12460__spr4datb_5_G_1_Q;
  wire n_IC12460__spr4datb_6_G_1_D;
  wire n_IC12460__spr4datb_6_G_1_Q;
  wire n_IC12460__spr4datb_7_G_1_D;
  wire n_IC12460__spr4datb_7_G_1_Q;
  wire n_IC12460__spr4datb_8_G_1_D;
  wire n_IC12460__spr4datb_8_G_1_Q;
  wire n_IC12460__spr4datb_9_G_1_D;
  wire n_IC12460__spr4datb_9_G_1_Q;
  wire n_IC12461_G_1_Q;
  wire n_IC12461__spr4datb_10_G_1_Q;
  wire n_IC12461__spr4datb_11_G_1_Q;
  wire n_IC12461__spr4datb_12_G_1_Q;
  wire n_IC12461__spr4datb_13_G_1_Q;
  wire n_IC12461__spr4datb_14_G_1_Q;
  wire n_IC12461__spr4datb_1_G_1_Q;
  wire n_IC12461__spr4datb_2_G_1_Q;
  wire n_IC12461__spr4datb_3_G_1_Q;
  wire n_IC12461__spr4datb_4_G_1_Q;
  wire n_IC12461__spr4datb_5_G_1_Q;
  wire n_IC12461__spr4datb_6_G_1_Q;
  wire n_IC12461__spr4datb_7_G_1_Q;
  wire n_IC12461__spr4datb_8_G_1_Q;
  wire n_IC12461__spr4datb_9_G_1_Q;
  wire n_IC12462_G_1_Q;
  wire n_IC12462__spr4datb_10_G_1_Q;
  wire n_IC12462__spr4datb_11_G_1_Q;
  wire n_IC12462__spr4datb_12_G_1_Q;
  wire n_IC12462__spr4datb_13_G_1_Q;
  wire n_IC12462__spr4datb_14_G_1_Q;
  wire n_IC12462__spr4datb_15_G_1_Q;
  wire n_IC12462__spr4datb_1_G_1_Q;
  wire n_IC12462__spr4datb_2_G_1_Q;
  wire n_IC12462__spr4datb_3_G_1_Q;
  wire n_IC12462__spr4datb_4_G_1_Q;
  wire n_IC12462__spr4datb_5_G_1_Q;
  wire n_IC12462__spr4datb_6_G_1_Q;
  wire n_IC12462__spr4datb_7_G_1_Q;
  wire n_IC12462__spr4datb_8_G_1_Q;
  wire n_IC12462__spr4datb_9_G_1_Q;
  wire n_IC12465_G_1_Q;
  wire n_IC12465__sprsel_1_G_1_Q;
  wire n_IC12465__sprsel_2_G_1_Q;
  wire n_IC12465__sprsel_3_G_1_Q;
  wire n_IC12466_G_1_Q;
  wire n_IC12466__sprsel_1_G_1_Q;
  wire n_IC12466__sprsel_2_G_1_Q;
  wire n_IC12466__sprsel_3_G_1_Q;
  wire n_IC12469_G_1_Q;
  wire n_IC12469__sprsel_1_G_1_Q;
  wire n_IC12469__sprsel_2_G_1_Q;
  wire n_IC12469__sprsel_3_G_1_Q;
  wire n_IC12470_G_1_Q;
  wire n_IC12470__sprsel_1_G_1_Q;
  wire n_IC12470__sprsel_2_G_1_Q;
  wire n_IC12470__sprsel_3_G_1_Q;
  wire n_IC12472_B_I1;
  wire n_IC12472_B_O;
  wire n_IC12474_G_1_D;
  wire n_IC12475_G_1_D;
  wire n_IC12476_G_1_D;
  wire n_IC12486_B_O;
  wire n_IC12486_C_I1;
  wire n_IC12486_D_I0;
  wire n_IC12486_D_I1;
  wire n_IC12486__sprsel_1_B_O;
  wire n_IC12486__sprsel_2_B_O;
  wire n_IC12487_D_O;
  wire n_IC12488_C_P_3;
  wire n_IC12502_D_O;
  wire n_IC12502_F_O;
  wire n_IC12504_A_I0;
  wire n_IC12504_A_I1;
  wire n_IC12504_A_O;
  wire n_IC12505_D_I1;
  wire n_IC12505_D_O;
  wire n_IC12509_A_I0;
  wire n_IC12511_G_1_D;
  wire n_IC12511_G_1_Q;
  wire n_IC12514_C_P_3;
  wire n_IC12516_A_I0;
  wire n_IC12516_A_O;
  wire n_IC12516_B_I1;
  wire n_IC12516_B_O;
  wire n_IC12516__hcmp_stop_1_A_I0;
  wire n_IC12516__hcmp_stop_1_A_O;
  wire n_IC12516__hcmp_stop_2_A_I0;
  wire n_IC12516__hcmp_stop_2_A_O;
  wire n_IC12516__hcmp_stop_3_A_I0;
  wire n_IC12516__hcmp_stop_3_A_O;
  wire n_IC12516__hcmp_stop_4_A_I0;
  wire n_IC12516__hcmp_stop_4_A_O;
  wire n_IC12516__hcmp_stop_5_A_I0;
  wire n_IC12516__hcmp_stop_5_A_O;
  wire n_IC12516__hcmp_stop_6_A_I0;
  wire n_IC12516__hcmp_stop_6_A_O;
  wire n_IC12516__hcmp_stop_7_A_I0;
  wire n_IC12516__hcmp_stop_7_A_O;
  wire n_IC12518_B_I0;
  wire n_IC12518_B_I1;
  wire n_IC12518_C_I1;
  wire n_IC12520_C_P_3;
  wire n_IC12522_A_I0;
  wire n_IC12522_A_O;
  wire n_IC12522_B_I1;
  wire n_IC12522_B_O;
  wire n_IC12522__hcmp_strt_1_A_I0;
  wire n_IC12522__hcmp_strt_1_A_O;
  wire n_IC12522__hcmp_strt_2_A_I0;
  wire n_IC12522__hcmp_strt_2_A_O;
  wire n_IC12522__hcmp_strt_3_A_I0;
  wire n_IC12522__hcmp_strt_3_A_O;
  wire n_IC12522__hcmp_strt_4_A_I0;
  wire n_IC12522__hcmp_strt_4_A_O;
  wire n_IC12522__hcmp_strt_5_A_I0;
  wire n_IC12522__hcmp_strt_5_A_O;
  wire n_IC12522__hcmp_strt_6_A_I0;
  wire n_IC12522__hcmp_strt_6_A_O;
  wire n_IC12522__hcmp_strt_7_A_I0;
  wire n_IC12522__hcmp_strt_7_A_O;
  wire n_IC12526_C_P_1;
  wire n_IC12527_C_P_1;
  wire n_IC12528_C_P_3;
  wire n_IC12529_C_P_3;
  wire n_IC12534_C_P_3;
  wire n_IC12535_C_P_3;
  wire n_IC12537_C_P_3;
  wire n_IC12540_C_P_3;
  wire n_IC12541_C_P_3;
  wire n_IC12542_C_P_3;
  wire n_IC12547_A_I0;
  wire n_IC12547_A_O;
  wire n_IC12547_C_I0;
  wire n_IC12547_D_I0;
  wire n_IC12547_D_O;
  wire n_IC12548_A_O;
  wire n_IC12548_C_I1;
  wire n_IC12550_A_O;
  wire n_IC12550_B_I0;
  wire n_IC12551_A_I0;
  wire n_IC12552_G_1_D;
  wire n_IC12554_G_1_Q;
  wire n_IC12560_C_I0;
  wire n_IC12560_C_I1;
  wire n_IC12560_C_O;
  wire n_IC12562_B_I0;
  wire n_IC12562_B_O;
  wire n_IC12562__hcount_1_B_I0;
  wire n_IC12562__hcount_1_B_O;
  wire n_IC12562__hcount_2_B_I0;
  wire n_IC12562__hcount_2_B_I1;
  wire n_IC12562__hcount_2_B_O;
  wire n_IC12562__hcount_3_B_I0;
  wire n_IC12562__hcount_3_B_I1;
  wire n_IC12562__hcount_3_B_O;
  wire n_IC12562__hcount_4_B_I0;
  wire n_IC12562__hcount_4_B_I1;
  wire n_IC12562__hcount_4_B_O;
  wire n_IC12562__hcount_5_B_I0;
  wire n_IC12562__hcount_5_B_I1;
  wire n_IC12562__hcount_5_B_O;
  wire n_IC12562__hcount_6_B_I0;
  wire n_IC12562__hcount_6_B_I1;
  wire n_IC12562__hcount_6_B_O;
  wire n_IC12563__hcount_2_B_O;
  wire n_IC12563__hcount_6_B_O;
  wire n_IC12564_C_P_2;
  wire n_IC12567_G_1_Q;
  wire n_IC12569_C_P_2;
  wire n_IC12569__hcount_1_C_P_2;
  wire n_IC12569__hcount_2_C_P_2;
  wire n_IC12569__hcount_3_C_P_2;
  wire n_IC12569__hcount_4_C_P_2;
  wire n_IC12569__hcount_5_C_P_2;
  wire n_IC12569__hcount_6_C_P_2;
  wire n_IC12572_G_1_Q;
  wire n_IC12572__hcount_1_G_1_Q;
  wire n_IC12572__hcount_2_G_1_Q;
  wire n_IC12572__hcount_3_G_1_Q;
  wire n_IC12572__hcount_4_G_1_Q;
  wire n_IC12572__hcount_5_G_1_Q;
  wire n_IC12572__hcount_6_G_1_Q;
  wire n_IC12574_G_1_D;
  wire n_IC12587_B_I0;
  wire n_IC12590_C_O;
  wire n_IC12590__joyenc_1_C_O;
  wire n_IC12590__joyenc_2_C_O;
  wire n_IC12590__joyenc_3_C_O;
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
  wire n_IC12658_A_I0;
  wire n_IC12659_G_1_Q;
  wire n_IC12660_G_1_Q;
  wire n_IC12661_G_1_Q;
  wire n_IC12663_A_I0;
  wire n_IC12663_A_I1;
  wire n_IC12663_A_O;
  wire n_IC12664_A_O;
  wire n_IC12665_C_P_2;
  wire n_IC12667_F_O;
  wire n_IC12668_B_O;
  wire n_IC12668_C_O;
  wire n_IC12669_A_I;
  wire n_IC12669_A_O;
  wire n_IC12669_C_I;
  wire n_IC12669_C_O;
  wire n_IC12669__joysmp_1_A_I;
  wire n_IC12669__joysmp_1_A_O;
  wire n_IC12669__joysmp_1_C_I;
  wire n_IC12669__joysmp_1_C_O;
  wire n_IC12669__joysmp_2_A_I;
  wire n_IC12669__joysmp_2_A_O;
  wire n_IC12669__joysmp_2_C_I;
  wire n_IC12669__joysmp_2_C_O;
  wire n_IC12669__joysmp_3_A_I;
  wire n_IC12669__joysmp_3_A_O;
  wire n_IC12669__joysmp_3_C_I;
  wire n_IC12669__joysmp_3_C_O;
  wire n_IC12670_G_1_C;
  wire n_IC12670_G_1_Q;
  wire n_IC12670__joysmp_1_G_1_Q;
  wire n_IC12670__joysmp_2_G_1_Q;
  wire n_IC12670__joysmp_3_G_1_Q;
  wire n_IC12671_G_1_Q;
  wire n_IC12671__joysmp_1_G_1_Q;
  wire n_IC12671__joysmp_2_G_1_Q;
  wire n_IC12671__joysmp_3_G_1_Q;
  wire n_IC12675_G_1_Q;
  wire n_IC12675__joysmp_1_G_1_Q;
  wire n_IC12675__joysmp_2_G_1_Q;
  wire n_IC12675__joysmp_3_G_1_Q;
  wire n_IC12676_G_1_Q;
  wire n_IC12676__joysmp_1_G_1_Q;
  wire n_IC12676__joysmp_2_G_1_Q;
  wire n_IC12676__joysmp_3_G_1_Q;
  wire n_IC12677_G_1_Q;
  wire n_IC12677__joysmp_1_G_1_Q;
  wire n_IC12677__joysmp_2_G_1_Q;
  wire n_IC12677__joysmp_3_G_1_Q;
  wire n_IC12678_G_1_Q;
  wire n_IC12678__joysmp_1_G_1_Q;
  wire n_IC12678__joysmp_2_G_1_Q;
  wire n_IC12678__joysmp_3_G_1_Q;
  wire n_IC12679_G_1_Q;
  wire n_IC12679__joysmp_1_G_1_Q;
  wire n_IC12679__joysmp_2_G_1_Q;
  wire n_IC12679__joysmp_3_G_1_Q;
  wire n_IC12680_G_1_Q;
  wire n_IC12680__joysmp_1_G_1_Q;
  wire n_IC12680__joysmp_2_G_1_Q;
  wire n_IC12680__joysmp_3_G_1_Q;
  wire n_IC12685_C_P_3;
  wire n_IC12688_C_P_3;
  wire n_IC12689_C_P_3;
  wire n_IC12692_C_P_3;
  wire n_IC12693_C_P_3;
  wire n_IC12694_C_P_3;
  wire n_IC12695_C_P_3;
  wire n_IC12696_C_P_3;
  wire n_IC12697_C_P_3;
  wire n_IC12698_C_P_3;
  wire n_IC12705_C_P_3;
  wire n_IC12708_A_O;
  wire n_IC12708__rga_1_A_O;
  wire n_IC12708__rga_2_A_O;
  wire n_IC12708__rga_3_A_O;
  wire n_IC12708__rga_4_A_O;
  wire n_IC12708__rga_5_A_O;
  wire n_IC12708__rga_6_A_O;
  wire n_IC12708__rga_7_A_O;
  wire n_IC12711_A_I;
  wire n_IC12711_B_O;
  wire n_IC12711_C_O;
  wire n_IC12711_D_O;
  wire n_IC12711__dbus_10_A_I;
  wire n_IC12711__dbus_10_B_O;
  wire n_IC12711__dbus_10_C_O;
  wire n_IC12711__dbus_10_D_O;
  wire n_IC12711__dbus_11_A_I;
  wire n_IC12711__dbus_11_B_O;
  wire n_IC12711__dbus_11_C_O;
  wire n_IC12711__dbus_11_D_O;
  wire n_IC12711__dbus_12_A_I;
  wire n_IC12711__dbus_12_B_O;
  wire n_IC12711__dbus_12_C_O;
  wire n_IC12711__dbus_12_D_O;
  wire n_IC12711__dbus_13_A_I;
  wire n_IC12711__dbus_13_B_O;
  wire n_IC12711__dbus_13_C_O;
  wire n_IC12711__dbus_13_D_O;
  wire n_IC12711__dbus_14_A_I;
  wire n_IC12711__dbus_14_B_O;
  wire n_IC12711__dbus_14_C_O;
  wire n_IC12711__dbus_14_D_O;
  wire n_IC12711__dbus_15_A_I;
  wire n_IC12711__dbus_15_B_O;
  wire n_IC12711__dbus_15_C_O;
  wire n_IC12711__dbus_15_D_O;
  wire n_IC12711__dbus_1_A_I;
  wire n_IC12711__dbus_1_B_O;
  wire n_IC12711__dbus_1_C_O;
  wire n_IC12711__dbus_1_D_O;
  wire n_IC12711__dbus_2_A_I;
  wire n_IC12711__dbus_2_B_O;
  wire n_IC12711__dbus_2_C_O;
  wire n_IC12711__dbus_2_D_O;
  wire n_IC12711__dbus_3_A_I;
  wire n_IC12711__dbus_3_B_O;
  wire n_IC12711__dbus_3_C_O;
  wire n_IC12711__dbus_3_D_O;
  wire n_IC12711__dbus_4_A_I;
  wire n_IC12711__dbus_4_B_O;
  wire n_IC12711__dbus_4_C_O;
  wire n_IC12711__dbus_4_D_O;
  wire n_IC12711__dbus_5_A_I;
  wire n_IC12711__dbus_5_B_O;
  wire n_IC12711__dbus_5_C_O;
  wire n_IC12711__dbus_5_D_O;
  wire n_IC12711__dbus_6_A_I;
  wire n_IC12711__dbus_6_B_O;
  wire n_IC12711__dbus_6_C_O;
  wire n_IC12711__dbus_6_D_O;
  wire n_IC12711__dbus_7_A_I;
  wire n_IC12711__dbus_7_B_O;
  wire n_IC12711__dbus_7_C_O;
  wire n_IC12711__dbus_7_D_O;
  wire n_IC12711__dbus_8_A_I;
  wire n_IC12711__dbus_8_B_O;
  wire n_IC12711__dbus_8_C_O;
  wire n_IC12711__dbus_8_D_O;
  wire n_IC12711__dbus_9_A_I;
  wire n_IC12711__dbus_9_B_O;
  wire n_IC12711__dbus_9_C_O;
  wire n_IC12711__dbus_9_D_O;
  wire n_IC12713_C_I;
  wire n_IC12713_C_O;
  wire n_IC12713_D_O;
  wire n_IC12713_E_O;
  wire n_IC12713_F_O;
  wire n_IC12715_G_1_Q;
  wire n_IC12716_G_1_Q;
  wire n_IC12717_G_1_D;
  wire n_IC12717_G_1_Q;
  wire n_IC12720_A_I;
  wire n_IC12720_C_O;
  wire n_IC12720_D_O;
  wire n_IC12720_E_O;
  wire n_IC12720_F_O;
  wire n_IC12723_F_I;
  wire n_IC12723_F_O;
  wire n_IC12724_A_I;
  wire n_IC12724_A_O;
  wire n_IC12726_G_1_Q;
  wire n_IC12727_G_1_D;
  wire n_IC12727_G_1_Q;
  wire n_IC12728_G_1_D;
  wire n_IC12728_G_1_Q;
  wire n_IC12729_G_1_D;
  wire n_IC12729_G_1_Q;
  wire n_IC12730_G_1_D;
  wire n_IC12730_G_1_Q;
  wire n_IC12736_F_O;
  wire n_IC12737_A_O;
  wire n_IC12737_B_I1;
  wire n_IC12737_C_I0;
  wire n_IC12737_D_I0;
  wire n_IC12738_B_I;
  wire n_IC12739_C_O;
  wire n_IC12739_D_O;
  wire n_IC12740_A_I2;
  wire n_IC12742_A_O;
  wire n_IC12742_B_O;
  wire n_IC12743_C_I;
  wire n_IC12749_C_P_3;
  wire n_IC13266_G_1_D;
  wire n_IC13267_G_1_D;
  wire n_IC13268_G_1_D;
  wire n_IC13269_G_1_D;
  wire n_IC13269_G_1_Q;
  wire n_IC13270_G_1_D;
  wire n_IC13270_G_1_Q;
  wire n_IC13271_G_1_D;
  wire n_IC13271_G_1_Q;
  wire n_IC13272_A_Y2;
  wire n_IC13272_A_Y3;
  wire n_IC13272_A_Y4;
  wire n_IC13272_A_Y5;
  wire n_IC13272_A_Y6;
  wire n_IC13272_A_Y7;
  wire n_IC8532_G_1_Q;
  wire n_KILLEHB_true;
  wire n_P23_no45;
  wire n_P23_none;
  wire n_PF1P0_true;
  wire n_PF1P1_true;
  wire n_PF1P2_true;
  wire n_PF2P0_true;
  wire n_PF2P1_true;
  wire n_PF2P2_true;
  wire n_PF2PRI_true;
  wire n_ZDBPEN_true;
  wire n_ZDCTEN_true;
  wire n_ZDPSEL0_true;
  wire n_ZDPSEL1_true;
  wire n_ZDPSEL2_true;
  wire tS0_AF;
  wire tS0_BF;
  wire tS1_AF;
  wire tS1_BF;
  wire tS2_AF;
  wire tS2_BF;
  wire tS3_AF;
  wire tS3_BF;
  wire tSA4;
  wire tSA5;
  wire tSA6;
  wire tSA7;
  wire tSB4;
  wire tSB5;
  wire tSB6;
  wire tSB7;
  wire w_1189;
  wire w_1190;
  wire w_1191;
  wire w_1192;
  wire w_1193;
  wire w_1194;
  wire w_1232;
  wire w_1233;
  wire w_1234;
  wire w_1235;
  wire w_1236;
  wire w_1237;
  wire w_2135;
  wire w_2136;
  wire w_2144;
  wire w_2145;
  wire w_2146;
  wire w_2148;
  wire w_2151;
  wire w_2152;
  wire w_2153;
  wire w_2154;
  wire w_2200;
  wire w_2201;
  wire w_2209;
  wire w_2210;
  wire w_2211;
  wire w_2213;
  wire w_2216;
  wire w_2217;
  wire w_2218;
  wire w_2219;
  wire w_2251;
  wire w_2252;
  wire w_2266;
  wire w_2267;
  wire w_2268;
  wire w_2270;
  wire w_2273;
  wire w_2274;
  wire w_2275;
  wire w_2276;
  // alias BPUC0: BPUC0 PBUC0
  // alias BPUC1: BPUC1 PBUC1
  // alias BPUC2: BPUC2 PBUC2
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
  // alias S1C7: S1C7 S7C1
  // alias S1E: ENSP1 S1E
  // alias S3C7: S3C7 S7C3
  // alias S3E: ENSP3 S3E
  // alias S5C7: S5C7 S7C5
  // alias S5E: ENSP5 S5E
  // alias S7E: ENSP7 S7E
  // alias ZDPSEL0: ZDBPSEL0 ZDPSEL0
  // alias ZDPSEL1: ZDBPSEL1 ZDPSEL1
  // alias ZDPSEL2: ZDBPSEL2 ZDPSEL2
  // alias isDWSTRT: isDIWSTRT isDWSTRT
  // C-EU C24 not modelled: 1=gnd, 2=n_C24_G_1_2 // C24.G$1 @(-1087.12,660.4)
  // C-EU C25 not modelled: 1=gnd, 2=n_C25_G_1_2 // C25.G$1 @(-1049.02,660.4)
  // C-EU C26 not modelled: 1=gnd, 2=n_C26_G_1_2 // C26.G$1 @(-1010.92,660.4)
  // C-EU C27 not modelled: 1=gnd, 2=n_C27_G_1_2 // C27.G$1 @(-972.82,660.4)
  // C-EU C28 not modelled: 1=n_C28_G_1_1, 2=n_C28_G_1_2 // C28.G$1 @(-886.46,693.42)
  // C-EU C29 not modelled: 1=n_C29_G_1_1, 2=n_C29_G_1_2 // C29.G$1 @(-886.46,668.02)
  // 1N4148 D20 not modelled: A=VBB, C=n_C28_G_1_1 // D20.G$1 @(-876.3,688.34)
  // 1N4148 D21 not modelled: A=n_C28_G_1_1, C=gnd // D21.G$1 @(-876.3,698.5)
  // 1N4148 D22 not modelled: A=VBB, C=n_C29_G_1_1 // D22.G$1 @(-876.3,673.1)
  // 1N4148 D23 not modelled: A=n_C29_G_1_1, C=gnd // D23.G$1 @(-876.3,662.94)
  latch_d IC11024_G_1(.d(n_IC11024_G_1_D), .c(C7M1), .q(n_IC11024_G_1_Q)); // IC11024.G$1 @(1168.4,-556.26)
  latch_d IC11078_G_1(.d(n_IC11024_G_1_Q), .c(C7M2), .q(CNS0)); // IC11078.G$1 @(1183.64,-556.26)
  latch_d IC11189_G_1(.d(n_IC11189_G_1_D), .c(C7M2), .q(n_IC11189_G_1_Q)); // IC11189.G$1 @(1150.62,-574.04)
  latch_d IC11370_G_1(.d(n_IC11189_G_1_Q), .c(C7M1), .q(n_IC11370_G_1_Q)); // IC11370.G$1 @(1168.4,-574.04)
  latch_d IC11509_G_1(.d(n_IC11370_G_1_Q), .c(C7M2), .q(CNS1)); // IC11509.G$1 @(1183.64,-574.04)
  latch_d IC11510_G_1(.d(n_8D_Q3), .c(C7M2), .q(n_IC11510_G_1_Q)); // IC11510.G$1 @(1150.62,-591.82)
  latch_d IC11514_G_1(.d(n_IC11510_G_1_Q), .c(C7M1), .q(n_IC11514_G_1_Q)); // IC11514.G$1 @(1168.4,-591.82)
  latch_d IC11515_G_1(.d(n_IC11514_G_1_Q), .c(C7M2), .q(CNS3)); // IC11515.G$1 @(1183.64,-591.82)
  tranif1 IC11516_C(n_IC11516_C_P_1, C7M10, n_IC11516_C_P_3); // IC11516.C @(1181.1,-307.34)
  tranif1 IC11517_C(n_IC11516_C_P_1, gnd, C7M20); // IC11517.C @(1155.7,-312.42)
  tranif1 IC11518_C(n_IC11518_C_P_1, C7M20, n_IC11518_C_P_3); // IC11518.C @(1170.94,-330.2)
  tranif1 IC11519_C(n_IC11518_C_P_1, gnd, C7M10); // IC11519.C @(1198.88,-335.28)
  tranif1 IC11520_C(C7M20, n_IC11520_C_P_2, n_IC11520_C_P_3); // IC11520.C @(1170.94,-276.86)
  tranif1 IC11521_C(gnd, n_IC11520_C_P_2, C7M10); // IC11521.C @(1198.88,-281.94)
  tranif1 IC11522_C(n_IC11522_C_P_1, gnd, C7M20); // IC11522.C @(1155.7,-355.6)
  tranif1 IC11523_C(n_IC11522_C_P_1, C7M10, n_IC11523_C_P_3); // IC11523.C @(1181.1,-360.68)
  tranif1 IC11524_C(C7M20, n_IC11524_C_P_2, n_IC11524_C_P_3); // IC11524.C @(1170.94,-388.62)
  tranif1 IC11526_C(gnd, n_IC11524_C_P_2, C7M10); // IC11526.C @(1198.88,-393.7)
  tranif1 IC11527_C(n_IC11527_C_P_1, n_IC11527_C_P_2, n_IC11516_C_P_1); // IC11527.C @(1109.98,-302.26)
  tranif1 IC11528_C(n_IC11527_C_P_1, n_IC11528_C_P_2, n_IC11518_C_P_1); // IC11528.C @(1109.98,-330.2)
  tranif1 IC11529_C(n_IC11529_C_P_1, n_IC11527_C_P_1, n_IC11520_C_P_2); // IC11529.C @(1109.98,-264.16)
  tranif1 IC11530_C(n_IC11527_C_P_1, n_IC11530_C_P_2, n_IC11522_C_P_1); // IC11530.C @(1109.98,-388.62)
  tranif1 IC11531_C(GAUD, n_IC11527_C_P_1, n_IC11524_C_P_2); // IC11531.C @(1109.98,-411.48)
  tranif1 IC11532_C(n_IC11528_C_P_2, n_IC11532_C_P_2, CDAC2); // IC11532.C @(1082.04,-325.12)
  tranif1 IC11534_C(n_IC11528_C_P_2, n_IC11534_C_P_2, CDAC1); // IC11534.C @(1066.8,-274.32)
  tranif1 IC11535_C(n_IC11535_C_P_1, n_IC11530_C_P_2, CDAC1); // IC11535.C @(1066.8,-350.52)
  tranif1 IC11536_C(n_IC11530_C_P_2, n_IC11536_C_P_2, CDAC2); // IC11536.C @(1082.04,-388.62)
  not #1 IC11537_A(n_IC11537_A_O, ZDBPEN); // IC11537.A @(797.56,-403.86)
  not #1 IC11537_B(n_IC11537_B_O, BRDNTRAN); // IC11537.B @(604.52,-431.8)
  latch_d IC11538_G_1(.d(n_IC11538_G_1_D), .c(C7M1), .q(n_IC11538_G_1_Q)); // IC11538.G$1 @(934.72,-386.08)
  latch_d IC11539_G_1(.d(n_IC11539_G_1_D), .c(C7M1), .q(n_IC11539_G_1_Q)); // IC11539.G$1 @(934.72,-347.98)
  latch_d IC11540_G_1(.d(n_IC11540_G_1_D), .c(C7M1), .q(n_IC11540_G_1_Q)); // IC11540.G$1 @(934.72,-256.54)
  latch_d IC11541_G_1(.d(n_IC11541_G_1_D), .c(C7M1), .q(n_IC11541_G_1_Q)); // IC11541.G$1 @(934.72,-299.72)
  latch_d IC11542_G_1(.d(n_IC11538_G_1_Q), .c(C7M2), .q(n_IC11542_G_1_Q)); // IC11542.G$1 @(949.96,-386.08)
  latch_d IC11543_G_1(.d(n_IC11539_G_1_Q), .c(C7M2), .q(n_IC11543_G_1_Q)); // IC11543.G$1 @(949.96,-347.98)
  latch_d IC11544_G_1(.d(n_IC11540_G_1_Q), .c(C7M2), .q(n_IC11544_G_1_Q)); // IC11544.G$1 @(949.96,-256.54)
  latch_d IC11545_G_1(.d(n_IC11541_G_1_Q), .c(C7M2), .q(n_IC11545_G_1_Q)); // IC11545.G$1 @(949.96,-299.72)
  latch_d IC11546_G_1(.d(n_IC11546_G_1_D), .c(C7M1), .q(n_IC11546_G_1_Q)); // IC11546.G$1 @(993.14,-302.26)
  latch_d IC11547_G_1(.d(n_IC11547_G_1_D), .c(C7M1), .q(n_IC11547_G_1_Q)); // IC11547.G$1 @(993.14,-259.08)
  latch_d IC11548_G_1(.d(n_IC11548_G_1_D), .c(C7M1), .q(n_IC11548_G_1_Q)); // IC11548.G$1 @(993.14,-350.52)
  latch_d IC11549_G_1(.d(n_IC11549_G_1_D), .c(C7M1), .q(n_IC11549_G_1_Q)); // IC11549.G$1 @(993.14,-388.62)
  latch_d IC11550_G_1(.d(n_IC11532_C_P_2), .c(CDAC2), .q(n_IC11527_C_P_2)); // IC11550.G$1 @(1046.48,-302.26)
  latch_d IC11551_G_1(.d(n_IC11551_G_1_D), .c(CDAC2), .q(n_IC11535_C_P_1)); // IC11551.G$1 @(1046.48,-350.52)
  or #1 IC11552_A(n_IC11539_G_1_D, n_8JQ3, ZDCLKEN); // IC11552.A @(914.4,-358.14)
  or #1 IC11552_B(n_IC11541_G_1_D, n_8JQ1, ZDCLKEN); // IC11552.B @(914.4,-309.88)
  or #1 IC11552_C(n_IC11552_C_O, n_IC11537_B_O, n_IC11552_C_I1); // IC11552.C @(635,-439.42)
  or #1 IC11552_D(SAB6, SA6, SB6); // IC11552.D @(988.06,187.96)
  tranif0 IC11553_nc(n_IC11549_G_1_D, n_IC11538_G_1_D, LSTR); // IC11553.G$1 @(972.82,-391.16) SPDT
  tranif1 IC11553_no(n_IC11549_G_1_D, n_IC11542_G_1_Q, LSTR);
  tranif0 IC11554_nc(n_IC11548_G_1_D, n_IC11539_G_1_D, LSTR); // IC11554.G$1 @(972.82,-353.06) SPDT
  tranif1 IC11554_no(n_IC11548_G_1_D, n_IC11543_G_1_Q, LSTR);
  tranif0 IC11555_nc(n_IC11547_G_1_D, n_IC11540_G_1_D, LSTR); // IC11555.G$1 @(972.82,-261.62) SPDT
  tranif1 IC11555_no(n_IC11547_G_1_D, n_IC11544_G_1_Q, LSTR);
  tranif0 IC11556_nc(n_IC11546_G_1_D, n_IC11541_G_1_D, LSTR); // IC11556.G$1 @(972.82,-304.8) SPDT
  tranif1 IC11556_no(n_IC11546_G_1_D, n_IC11545_G_1_Q, LSTR);
  latch_d IC11557_G_1(.d(n_IC11549_G_1_Q), .c(C7M2), .q(n_IC11557_G_1_Q)); // IC11557.G$1 @(1008.38,-388.62)
  latch_d IC11558_G_1(.d(n_IC11548_G_1_Q), .c(C7M2), .q(n_IC11558_G_1_Q)); // IC11558.G$1 @(1008.38,-350.52)
  latch_d IC11559_G_1(.d(n_IC11547_G_1_Q), .c(C7M2), .q(n_IC11534_C_P_2)); // IC11559.G$1 @(1008.38,-259.08)
  latch_d IC11560_G_1(.d(n_IC11546_G_1_Q), .c(C7M2), .q(n_IC11560_G_1_Q)); // IC11560.G$1 @(1008.38,-302.26)
  latch_d IC11561_G_1(.d(n_IC11557_G_1_Q), .c(CDAC1), .q(n_IC11536_C_P_2)); // IC11561.G$1 @(1026.16,-388.62)
  latch_d IC11562_G_1(.d(n_IC11558_G_1_Q), .c(CDAC1), .q(n_IC11551_G_1_D)); // IC11562.G$1 @(1026.16,-350.52)
  latch_d IC11563_G_1(.d(n_IC11534_C_P_2), .c(CDAC1), .q(n_IC11529_C_P_1)); // IC11563.G$1 @(1026.16,-259.08)
  latch_d IC11564_G_1(.d(n_IC11560_G_1_Q), .c(CDAC1), .q(n_IC11532_C_P_2)); // IC11564.G$1 @(1026.16,-302.26)
  not #1 IC11565_B(C_BD_n, C_BD); // IC11565.B @(1084.58,-642.62)
  not #1 IC11565_D(n_IC11565_D_O, S_HRES); // IC11565.D @(1277.62,-271.78)
  and #1 IC11566_C(S_HRE3_n, S_HRES_n, HRES); // IC11566.C @(1762.76,-210.82)
  nor #1 IC11567_A(n_IC11567_A_O, HAM, DPF); // IC11567.A @(942.34,-571.5)
  nor #1 IC11567_B(n_IC11567_B_O, S_HRES, HRES); // IC11567.B @(492.76,736.6)
  latch_d IC11568_G_1(.d(n_HAM_B6_C7M2), .c(C7M1), .q(n_IC11568_G_1_Q)); // IC11568.G$1 @(982.98,-500.38) (pin relabelled, see fixups)
  latch_d IC11569_G_1(.d(n_IC11569_G_1_D), .c(C7M2), .q(n_IC11569_G_1_Q)); // IC11569.G$1 @(1104.9,-482.6)
  latch_d IC11570_G_1(.d(n_IC11570_G_1_D), .c(C7M2), .q(n_9NQ3)); // IC11570.G$1 @(1104.9,-497.84)
  latch_d IC11571_G_1(.d(n_IC11571_G_1_D), .c(C7M2), .q(n_IC11571_G_1_Q)); // IC11571.G$1 @(1104.9,-467.36)
  latch_d IC11572_G_1(.d(n_IC11572_G_1_D), .c(C7M2), .q(n_IC11572_G_1_Q)); // IC11572.G$1 @(1104.9,-513.08)
  and #1 IC11573_A(n_IC11573_A_O, HAM, n_9MQ1); // IC11573.A @(1036.32,-477.52)
  and #1 IC11573_B(n_IC11573_B_O, HAM, n_IC11568_G_1_Q); // IC11573.B @(1036.32,-492.76)
  and #1 IC11573_C(n_IC11540_G_1_D, n_8JQ0, n_IC11573_C_I1); // IC11573.C @(914.4,-266.7)
  and #1 IC11573_D(n_IC11538_G_1_D, n_8JQ2, n_IC11573_D_I1); // IC11573.D @(914.4,-396.24)
  nor #1 IC11574_A(n_IC11574_A_O, n_IC11574_A_I0, n_8HQ3_n); // IC11574.A @(492.76,441.96)
  latch_d IC11575_G_1(.d(n_IC11575_G_1_D), .c(C7M2), .q(n_IC11575_G_1_Q)); // IC11575.G$1 @(988.06,-543.56)
  latch_d IC11576_G_1(.d(n_IC11575_G_1_Q), .c(C7M1), .q(n_9MQ1)); // IC11576.G$1 @(1005.84,-543.56)
  latch_d IC11577_G_1(.d(n_IC11577_G_1_D), .c(C7M1), .q(n_IC11577_G_1_Q)); // IC11577.G$1 @(1038.86,-581.66)
  latch_d IC11578_G_1(.d(n_IC11577_G_1_Q), .c(C7M2), .q(CNS2)); // IC11578.G$1 @(1056.64,-581.66)
  latch_d IC11579_G_1(.d(n_9MQ3), .c(C7M2), .q(n_IC11577_G_1_D)); // IC11579.G$1 @(1021.08,-581.66)
  latch_d IC11580_G_1(.d(CBD), .c(C7M1), .q(C_BD)); // IC11580.G$1 @(942.34,-546.1)
  or #1 IC11581_A(n_9MQ3, n_IC11581_A_I0, n_8D_Q2); // IC11581.A @(1000.76,-584.2)
  or #1 IC11581_B(SAB7, SA7, SB7); // IC11581.B @(988.06,175.26)
  or #1 IC11581_C(SAB4, SA4, SB4); // IC11581.C @(988.06,162.56)
  or #1 IC11581_D(SAB5, SA5, SB5); // IC11581.D @(988.06,149.86)
  or #1 IC11582_A(n_IC11582_A_O, n_8D_Q2, DPF, KILLEHB_n); // IC11582.A @(1137.92,-622.3)
  or #1 IC11582_B(n_IC11582_B_O, C_BD_n, B6Q15_n, HAM); // IC11582.B @(1137.92,-637.54)
  or #1 IC11582_C(n_8BE_n, n_IC11582_C_I0, S_HRES, HRES); // IC11582.C @(1397,195.58)
  or #1 IC11583_A(n_IC11583_A_O, n_IC11582_A_O, n_IC11582_B_O); // IC11583.A @(1153.16,-629.92)
  or #1 IC11583_B(S2ABF, S2_AF, S2_BF); // IC11583.B @(988.06,137.16)
  or #1 IC11583_C(S3ABF, S3_AF, S3_BF); // IC11583.C @(988.06,124.46)
  or #1 IC11583_D(S0ABF, S0_AF, S0_BF); // IC11583.D @(988.06,111.76)
  latch_d IC11584_G_1(.d(n_IC11583_A_O), .c(C7M2), .q(n_IC11584_G_1_Q)); // IC11584.G$1 @(1170.94,-627.38)
  latch_d IC11585_G_1(.d(n_IC11584_G_1_Q), .c(C7M1), .q(n_IC11585_G_1_Q)); // IC11585.G$1 @(1188.72,-627.38)
  latch_d IC11586_G_1(.d(n_IC11585_G_1_Q), .c(C7M2), .q(LCN)); // IC11586.G$1 @(1203.96,-627.38)
  nor #1 IC11587_A(n_IC11587_A_O, n_8HQ3_n, n_8FQ0); // IC11587.A @(492.76,421.64)
  latch_d IC11588_G_1(.d(n_IC11527_C_P_1), .c(vcc), .q(ZD_n__1)); // IC11588.G$1 @(1120.14,-248.92)
  and #1 IC11779_C(n_IC11779_C_O, RGA7__1, RGA8__1); // IC11779.C @(919.48,751.84)
  and #1 IC11779_D(PF2P12, PF2P1, PF2P2); // IC11779.D @(962.66,-88.9)
  latch_d IC11795_G_1(.d(n_IC11795_G_1_D), .c(C7M2), .q(n_IC11795_G_1_Q)); // IC11795.G$1 @(929.64,-210.82)
  latch_d IC11796_G_1(.d(CBL3), .c(C7M1), .q(n_IC11795_G_1_D)); // IC11796.G$1 @(911.86,-210.82)
  latch_d IC11797_G_1(.d(n_IC11797_G_1_D), .c(C7M2), .q(n_IC11797_G_1_Q)); // IC11797.G$1 @(993.14,-703.58)
  latch_d IC11798_G_1(.d(n_IC11798_G_1_D), .c(C7M2), .q(n_IC11798_G_1_Q)); // IC11798.G$1 @(967.74,-210.82)
  latch_d IC11799_G_1(.d(n_IC11799_G_1_D), .c(C7M2), .q(BURST)); // IC11799.G$1 @(1051.56,-701.04)
  latch_d IC11800_G_1(.d(n_IC11800_G_1_D), .c(C7M2), .q(CBL4)); // IC11800.G$1 @(1028.7,-208.28)
  latch_d IC11801_G_1(.d(n_IC11801_G_1_D), .c(C7M1), .q(n_IC11800_G_1_D)); // IC11801.G$1 @(1010.92,-208.28)
  latch_d IC11802_G_1(.d(n_IC11802_G_1_D), .c(C7M1), .q(n_IC11799_G_1_D)); // IC11802.G$1 @(1036.32,-701.04)
  latch_d IC11803_G_1(.d(VBLSTR), .c(C7M1), .q(n_IC11797_G_1_D)); // IC11803.G$1 @(977.9,-703.58)
  latch_d IC11804_G_1(.d(n_IC11795_G_1_Q), .c(C7M1), .q(n_IC11798_G_1_D)); // IC11804.G$1 @(949.96,-210.82)
  tranif0 IC11805_nc(n_IC11802_G_1_D, VBLSTR, LSTR); // IC11805.G$1 @(1016,-703.58) SPDT
  tranif1 IC11805_no(n_IC11802_G_1_D, n_IC11797_G_1_Q, LSTR);
  tranif0 IC11806_nc(n_IC11801_G_1_D, n_IC11795_G_1_Q, LSTR); // IC11806.G$1 @(990.6,-210.82) SPDT
  tranif1 IC11806_no(n_IC11801_G_1_D, n_IC11798_G_1_Q, LSTR);
  and #1 IC11843_C(n_9JQ1, C7M1, n_IC11843_C_I1); // IC11843.C @(1188.72,-502.92)
  and #1 IC11843_D(n_9KQ1, C7M1, n_IC11843_D_I1); // IC11843.D @(1188.72,-480.06)
  and #1 IC11884_C(n_9IQ1, C7M1, n_IC11884_C_I1); // IC11884.C @(1188.72,-457.2)
  and #1 IC11884_D(n_IC11568_G_1_D, B6Q15, C_BD); // IC11884.D @(967.74,-502.92)
  not #1 IC11898_A(n_IC11898_A_O, n_8HQ2_n); // IC11898.A @(490.22,520.7)
  not #1 IC11898_B(n_IC11898_B_O, n_8HQ3_n); // IC11898.B @(490.22,353.06)
  not #1 IC11898_C(n_IC11898_C_O, n_8HQ0_n); // IC11898.C @(490.22,546.1)
  not #1 IC11898_D(n_IC11898_D_O, HRES); // IC11898.D @(581.66,-223.52)
  not #1 IC11898_E(n_IC11898_E_O, n_8HQ1_n); // IC11898.E @(490.22,378.46)
  not #1 IC11898_F(n_IC11574_A_I0, n_8FQ0); // IC11898.F @(459.74,431.8)
  latch_d IC11899_G_1(.d(n_IC11899_G_1_D), .c(C7M1), .q(n_IC11899_G_1_Q)); // IC11899.G$1 @(614.68,-220.98)
  or #1 IC11900_A(n_8KQ, n_IC11899_G_1_Q, n_8D_Q2); // IC11900.A @(632.46,-226.06)
  or #1 IC11900_B(S1ABF, S1_AF, S1_BF); // IC11900.B @(988.06,99.06)
  and #1 IC11901_A(n_IC11899_G_1_D, B5_Q15, n_IC11898_D_O, n_IC11901_A_I2); // IC11901.A @(599.44,-223.52)
  nor #1 IC11902_A(n_IC11902_A_O, n_8D_Q2, n_8H_Q2); // IC11902.A @(632.46,-243.84)
  nor #1 IC11902_B(n_IC11902_B_O, n_8H_Q3, n_8D_Q3); // IC11902.B @(632.46,-314.96)
  nor #1 IC11902_C(n_IC11902_C_O, n_8G_Q0, n_8H_Q0); // IC11902.C @(632.46,-350.52)
  nor #1 IC11902_D(n_IC11902_D_O, n_8G_Q1, n_8H_Q1); // IC11902.D @(635,-421.64)
  and #1 IC11903_A(n_IC11903_A_O, n_IC11903_A_I0, n_IC11537_A_O); // IC11903.A @(810.26,-388.62)
  and #1 IC11903_B(n_IC11903_B_O, n_IC11903_B_I0, n_IC11537_A_O); // IC11903.B @(810.26,-370.84)
  and #1 IC11903_C(n_IC11903_C_O, n_IC11903_C_I0, n_IC11537_A_O); // IC11903.C @(810.26,-264.16)
  and #1 IC11903_D(n_IC11903_D_O, n_IC11903_D_I0, n_IC11537_A_O); // IC11903.D @(810.26,-281.94)
  latch_d IC11904_G_1(.d(n_8KQ), .c(C7M2), .q(n_IC11904_G_1_Q)); // IC11904.G$1 @(652.78,-223.52)
  latch_d IC11905_G_1(.d(n_IC11902_A_O), .c(C7M2), .q(n_IC11905_G_1_Q)); // IC11905.G$1 @(652.78,-241.3)
  latch_d IC11906_G_1(.d(n_8IQ3), .c(C7M2), .q(n_IC11906_G_1_Q)); // IC11906.G$1 @(652.78,-259.08)
  latch_d IC11907_G_1(.d(n_8IQ2), .c(C7M2), .q(n_IC11907_G_1_Q)); // IC11907.G$1 @(652.78,-276.86)
  latch_d IC11908_G_1(.d(n_IC11902_B_O), .c(C7M2), .q(n_IC11908_G_1_Q)); // IC11908.G$1 @(652.78,-312.42)
  latch_d IC11909_G_1(.d(n_8D_Q3), .c(C7M2), .q(n_IC11909_G_1_Q)); // IC11909.G$1 @(652.78,-330.2)
  latch_d IC11910_G_1(.d(n_8G_Q0), .c(C7M2), .q(n_IC11910_G_1_Q)); // IC11910.G$1 @(652.78,-294.64)
  latch_d IC11911_G_1(.d(n_IC11902_C_O), .c(C7M2), .q(n_IC11911_G_1_Q)); // IC11911.G$1 @(652.78,-347.98)
  latch_d IC11912_G_1(.d(n_8IQ1), .c(C7M2), .q(n_IC11912_G_1_Q)); // IC11912.G$1 @(652.78,-365.76)
  latch_d IC11913_G_1(.d(n_8IQ0), .c(C7M2), .q(n_IC11913_G_1_Q)); // IC11913.G$1 @(652.78,-383.54)
  latch_d IC11914_G_1(.d(n_IC11902_D_O), .c(C7M2), .q(n_IC11914_G_1_Q)); // IC11914.G$1 @(652.78,-419.1)
  latch_d IC11915_G_1(.d(n_8G_Q1), .c(C7M2), .q(n_IC11915_G_1_Q)); // IC11915.G$1 @(652.78,-401.32)
  latch_d IC11916_G_1(.d(n_IC11552_C_O), .c(C7M2), .q(n_IC11916_G_1_Q)); // IC11916.G$1 @(652.78,-436.88)
  latch_d IC11917_G_1(.d(CBD), .c(C7M1), .q(n_IC11552_C_I1)); // IC11917.G$1 @(614.68,-444.5)
  latch_d IC11918_G_1(.d(n_IC11904_G_1_Q), .c(C7M1), .q(n_IC11918_G_1_Q)); // IC11918.G$1 @(670.56,-223.52)
  latch_d IC11919_G_1(.d(n_IC11905_G_1_Q), .c(C7M1), .q(n_IC11919_G_1_Q)); // IC11919.G$1 @(670.56,-241.3)
  latch_d IC11920_G_1(.d(n_IC11906_G_1_Q), .c(C7M1), .q(n_IC11920_G_1_Q)); // IC11920.G$1 @(670.56,-259.08)
  latch_d IC11921_G_1(.d(n_IC11907_G_1_Q), .c(C7M1), .q(n_IC11921_G_1_Q)); // IC11921.G$1 @(670.56,-276.86)
  latch_d IC11922_G_1(.d(n_IC11908_G_1_Q), .c(C7M1), .q(n_IC11922_G_1_Q)); // IC11922.G$1 @(670.56,-312.42)
  latch_d IC11923_G_1(.d(n_IC11909_G_1_Q), .c(C7M1), .q(n_IC11923_G_1_Q)); // IC11923.G$1 @(670.56,-330.2)
  latch_d IC11924_G_1(.d(n_IC11910_G_1_Q), .c(C7M1), .q(n_IC11924_G_1_Q)); // IC11924.G$1 @(670.56,-294.64)
  latch_d IC11925_G_1(.d(n_IC11911_G_1_Q), .c(C7M1), .q(n_IC11925_G_1_Q)); // IC11925.G$1 @(670.56,-347.98)
  latch_d IC11926_G_1(.d(n_IC11912_G_1_Q), .c(C7M1), .q(n_IC11926_G_1_Q)); // IC11926.G$1 @(670.56,-365.76)
  latch_d IC11927_G_1(.d(n_IC11913_G_1_Q), .c(C7M1), .q(n_IC11927_G_1_Q)); // IC11927.G$1 @(670.56,-383.54)
  latch_d IC11928_G_1(.d(n_IC11914_G_1_Q), .c(C7M1), .q(n_IC11928_G_1_Q)); // IC11928.G$1 @(670.56,-419.1)
  latch_d IC11929_G_1(.d(n_IC11915_G_1_Q), .c(C7M1), .q(n_IC11929_G_1_Q)); // IC11929.G$1 @(670.56,-401.32)
  latch_d IC11930_G_1(.d(n_IC11916_G_1_Q), .c(C7M1), .q(n_IC11930_G_1_Q)); // IC11930.G$1 @(670.56,-436.88)
  latch_d IC11931_G_1(.d(n_IC11918_G_1_Q), .c(C7M2), .q(n_IC11931_G_1_Q)); // IC11931.G$1 @(688.34,-223.52)
  latch_d IC11932_G_1(.d(n_IC11919_G_1_Q), .c(C7M2), .q(n_IC11932_G_1_Q)); // IC11932.G$1 @(688.34,-241.3)
  latch_d IC11933_G_1(.d(n_IC11920_G_1_Q), .c(C7M2), .q(n_IC11903_C_I0)); // IC11933.G$1 @(688.34,-259.08)
  latch_d IC11934_G_1(.d(n_IC11921_G_1_Q), .c(C7M2), .q(n_IC11903_D_I0)); // IC11934.G$1 @(688.34,-276.86)
  latch_d IC11935_G_1(.d(n_IC11922_G_1_Q), .c(C7M2), .q(n_IC11935_G_1_Q)); // IC11935.G$1 @(688.34,-312.42)
  latch_d IC11936_G_1(.d(n_IC11923_G_1_Q), .c(C7M2), .q(n_IC11936_G_1_Q)); // IC11936.G$1 @(688.34,-330.2)
  latch_d IC11937_G_1(.d(n_IC11924_G_1_Q), .c(C7M2), .q(n_IC11937_G_1_Q)); // IC11937.G$1 @(688.34,-294.64)
  latch_d IC11938_G_1(.d(n_IC11925_G_1_Q), .c(C7M2), .q(n_IC11938_G_1_Q)); // IC11938.G$1 @(688.34,-347.98)
  latch_d IC11939_G_1(.d(n_IC11926_G_1_Q), .c(C7M2), .q(n_IC11903_B_I0)); // IC11939.G$1 @(688.34,-365.76)
  latch_d IC11940_G_1(.d(n_IC11927_G_1_Q), .c(C7M2), .q(n_IC11903_A_I0)); // IC11940.G$1 @(688.34,-383.54)
  latch_d IC11941_G_1(.d(n_IC11928_G_1_Q), .c(C7M2), .q(n_IC11941_G_1_Q)); // IC11941.G$1 @(688.34,-419.1)
  latch_d IC11942_G_1(.d(n_IC11929_G_1_Q), .c(C7M2), .q(n_IC11942_G_1_Q)); // IC11942.G$1 @(688.34,-401.32)
  latch_d IC11943_G_1(.d(n_IC11930_G_1_Q), .c(C7M2), .q(n_IC11943_G_1_Q)); // IC11943.G$1 @(688.34,-436.88)
  and #1 IC11944_A(n_8JQ0, n_IC11944_A_I0, n_IC11943_G_1_Q); // IC11944.A @(855.98,-264.16)
  and #1 IC11944_B(n_8JQ1, n_IC11944_B_I0, n_IC11943_G_1_Q); // IC11944.B @(855.98,-287.02)
  and #1 IC11944_C(n_8JQ2, n_IC11944_C_I0, n_IC11943_G_1_Q); // IC11944.C @(855.98,-370.84)
  and #1 IC11944_D(n_8JQ3, n_IC11944_D_I0, n_IC11943_G_1_Q); // IC11944.D @(855.98,-393.7)
  or #1 IC11945_A(n_IC11944_A_I0, n_IC11945_A_I0, n_IC11903_C_O); // IC11945.A @(830.58,-261.62)
  or #1 IC11945_B(n_IC11944_B_I0, n_IC11903_D_O, n_IC11945_B_I1); // IC11945.B @(830.58,-284.48)
  or #1 IC11945_C(n_IC11944_C_I0, n_IC11945_C_I0, n_IC11903_B_O); // IC11945.C @(830.58,-368.3)
  or #1 IC11945_D(n_IC11944_D_I0, n_IC11903_A_O, n_IC11945_D_I1); // IC11945.D @(830.58,-391.16)
  tranif0 IC11946_nc(n_IC11946_G_1_Q, ST1, n_IC11931_G_1_Q); // IC11946.G$1 @(756.92,-238.76) SPDT
  tranif1 IC11946_no(n_IC11946_G_1_Q, NT1, n_IC11931_G_1_Q);
  tranif0 IC11947_nc(n_IC11947_G_1_Q, MT1, n_IC11936_G_1_Q); // IC11947.G$1 @(756.92,-309.88) SPDT
  tranif1 IC11947_no(n_IC11947_G_1_Q, NT1, n_IC11936_G_1_Q);
  tranif0 IC11948_nc(n_IC11948_G_1_Q, ST2, n_IC11937_G_1_Q); // IC11948.G$1 @(756.92,-345.44) SPDT
  tranif1 IC11948_no(n_IC11948_G_1_Q, NT2, n_IC11937_G_1_Q);
  tranif0 IC11949_nc(n_IC11949_G_1_Q, MT2, n_IC11942_G_1_Q); // IC11949.G$1 @(756.92,-416.56) SPDT
  tranif1 IC11949_no(n_IC11949_G_1_Q, NT2, n_IC11942_G_1_Q);
  tranif0 IC11950_nc(n_IC11945_A_I0, n_IC11946_G_1_Q, ZDCTEN); // IC11950.G$1 @(782.32,-241.3) SPDT
  tranif1 IC11950_no(n_IC11945_A_I0, n_IC11932_G_1_Q, ZDCTEN);
  tranif0 IC11951_nc(n_IC11945_B_I1, n_IC11947_G_1_Q, ZDCTEN); // IC11951.G$1 @(782.32,-312.42) SPDT
  tranif1 IC11951_no(n_IC11945_B_I1, n_IC11935_G_1_Q, ZDCTEN);
  tranif0 IC11952_nc(n_IC11945_C_I0, n_IC11948_G_1_Q, ZDCTEN); // IC11952.G$1 @(782.32,-347.98) SPDT
  tranif1 IC11952_no(n_IC11945_C_I0, n_IC11938_G_1_Q, ZDCTEN);
  tranif0 IC11953_nc(n_IC11945_D_I1, n_IC11949_G_1_Q, ZDCTEN); // IC11953.G$1 @(782.32,-419.1) SPDT
  tranif1 IC11953_no(n_IC11945_D_I1, n_IC11941_G_1_Q, ZDCTEN);
  tranif0 IC11954_nc(BPFP0, PF1P0, n_8FQ1); // IC11954.G$1 @(960.12,-17.78) SPDT
  tranif1 IC11954_no(BPFP0, PF2P0, n_8FQ1);
  tranif0 IC11955_nc(BPFP1, PF1P1, n_8FQ1); // IC11955.G$1 @(960.12,-38.1) SPDT
  tranif1 IC11955_no(BPFP1, PF2P1, n_8FQ1);
  tranif0 IC11956_nc(BPFP2, PF1P2, n_8FQ1); // IC11956.G$1 @(960.12,-58.42) SPDT
  tranif1 IC11956_no(BPFP2, PF2P2, n_8FQ1);
  tranif0 IC11957_nc(APFP0, PF1P0, n_8FQ0); // IC11957.G$1 @(960.12,48.26) SPDT
  tranif1 IC11957_no(APFP0, PF2P0, n_8FQ0);
  tranif0 IC11958_nc(APFP1, PF1P1, n_8FQ0); // IC11958.G$1 @(960.12,27.94) SPDT
  tranif1 IC11958_no(APFP1, PF2P1, n_8FQ0);
  tranif0 IC11959_nc(APFP2, PF1P2, n_8FQ0); // IC11959.G$1 @(960.12,7.62) SPDT
  tranif1 IC11959_no(APFP2, PF2P2, n_8FQ0);
  not #1 IC11960_A(n_IC11960_A_O, n_8FQ1); // IC11960.A @(441.96,622.3)
  not #1 IC11960_B(n_IC11573_C_I1, ZDCLKEN); // IC11960.B @(904.24,-281.94)
  not #1 IC11960_C(n_IC11960_C_O, n_IC11960_C_I); // IC11960.C @(1099.82,180.34)
  not #1 IC11960_D(n_IC11960_D_O, n_IC11960_D_I); // IC11960.D @(1099.82,154.94)
  not #1 IC11960_E(n_IC11960_E_O, n_IC11960_E_I); // IC11960.E @(1099.82,129.54)
  not #1 IC11960_F(n_IC11960_F_O, n_IC11960_F_I); // IC11960.F @(1099.82,106.68)
  nor #1 IC11961_C(n_IC11961_C_O, n_IC11961_C_I0, n_IC11961_C_I1, n_IC11961_C_I2); // IC11961.C @(1109.98,-81.28)
  or #1 IC11962_B(n_8HQ3_n, n_IC11962_B_I0, n_IC11962_B_I1, n_8F_T2); // IC11962.B @(1188.72,38.1)
  or #1 IC11962_C(n_8HQ2_n, n_IC11962_C_I0, n_IC11962_B_I1, n_8F_T0); // IC11962.C @(1188.72,-25.4)
  or #1 IC11963_B(n_8HQ0_n, n_IC11961_C_O, n_IC11962_B_I1, n_8F_T1); // IC11963.B @(1188.72,-83.82)
  or #1 IC11963_C(n_8HQ1_n, n_IC11961_C_O, n_IC11962_B_I1, n_8F_T3); // IC11963.C @(1188.72,-55.88)
  or #1 IC11964_B(n_IC11964_B_O, n_IC11964_B_I0, n_IC11964_B_I1); // IC11964.B @(1051.56,-68.58)
  or #1 IC11964_D(n_IC11884_C_I1, n_IC11571_G_1_Q, n_9NQ3); // IC11964.D @(1163.32,-459.74)
  dec3to8 IC11965_A(.a(APFP0), .b(APFP1), .c(APFP2), .g1(vcc), .g2a_n(gnd), .g2b_n(gnd), .y0(n_IC11965_A_Y0), .y1(n_IC11965_A_Y1), .y2(n_IC11965_A_Y2), .y3(n_IC11965_A_Y3), .y4(n_IC11965_A_Y4), .y5(n_IC11965_A_Y5), .y6(n_IC11965_A_Y6), .y7(n_IC11965_A_Y7)); // IC11965.A @(1023.62,40.64)
  or #1 IC11966_A(n_IC11966_A_O, SAB6, SAB7); // IC11966.A @(1021.08,182.88)
  or #1 IC11966_B(n_IC11966_B_O, SAB4, SAB5); // IC11966.B @(1021.08,157.48)
  or #1 IC11966_C(n_IC11966_C_O, S2ABF, S3ABF); // IC11966.C @(1021.08,132.08)
  or #1 IC11966_D(n_IC11960_F_I, S0ABF, S1ABF); // IC11966.D @(1021.08,106.68)
  or #1 IC11967_A(n_IC11960_C_I, n_IC11966_A_O, n_IC11960_D_I); // IC11967.A @(1082.04,180.34)
  or #1 IC11968_A(n_IC11960_D_I, n_IC11966_B_O, n_IC11960_E_I); // IC11968.A @(1061.72,154.94)
  or #1 IC11969_A(n_IC11960_E_I, n_IC11966_C_O, n_IC11960_F_I); // IC11969.A @(1041.4,129.54)
  and #1 IC11970_A(n_IC11970_A_O, n_IC11960_C_O, n_IC11965_A_Y3); // IC11970.A @(1089.66,63.5)
  and #1 IC11970_B(n_IC11970_B_O, n_IC11960_D_O, n_IC11965_A_Y4); // IC11970.B @(1089.66,50.8)
  and #1 IC11970_C(n_IC11970_C_O, n_IC11960_E_O, n_IC11965_A_Y5); // IC11970.C @(1089.66,38.1)
  and #1 IC11970_D(n_IC11970_D_O, n_IC11960_F_O, n_IC11965_A_Y6); // IC11970.D @(1089.66,25.4)
  dec3to8 IC11971_A(.a(BPFP0), .b(BPFP1), .c(BPFP2), .g1(vcc), .g2a_n(gnd), .g2b_n(gnd), .y0(n_IC11971_A_Y0), .y1(n_IC11971_A_Y1), .y2(n_IC11971_A_Y2), .y3(n_IC11971_A_Y3), .y4(n_IC11971_A_Y4), .y5(n_IC11971_A_Y5), .y6(n_IC11971_A_Y6), .y7(n_IC11971_A_Y7)); // IC11971.A @(1023.62,-25.4)
  and #1 IC11972_A(n_IC11972_A_O, n_IC11960_C_O, n_IC11971_A_Y3); // IC11972.A @(1089.66,2.54)
  and #1 IC11972_B(n_IC11972_B_O, n_IC11960_D_O, n_IC11971_A_Y4); // IC11972.B @(1089.66,-12.7)
  and #1 IC11972_C(n_IC11972_C_O, n_IC11960_E_O, n_IC11971_A_Y5); // IC11972.C @(1089.66,-27.94)
  and #1 IC11972_D(n_IC11972_D_O, n_IC11960_F_O, n_IC11971_A_Y6); // IC11972.D @(1089.66,-43.18)
  dec3to8 IC11973_A(.a(PF2P0), .b(PF2P12), .c(gnd), .g1(vcc), .g2a_n(gnd), .g2b_n(gnd), .y0(n_IC11964_B_I0), .y1(n_IC11964_B_I1), .y2(n_IC11973_A_Y2), .y3(n_IC11961_C_I2), .y4(n_IC11973_A_Y4), .y5(n_IC11973_A_Y5), .y6(n_IC11973_A_Y6), .y7(n_IC11973_A_Y7)); // IC11973.A @(1023.62,-86.36)
  and #1 IC11974_A(n_IC11961_C_I0, n_P23_none, n_IC11964_B_O); // IC11974.A @(1089.66,-66.04)
  and #1 IC11974_B(n_IC11961_C_I1, n_P23_no45, n_IC11973_A_Y2); // IC11974.B @(1089.66,-81.28)
  and #1 IC11974_C(n_IC11575_G_1_D, B5Q15, C_BD); // IC11974.C @(967.74,-561.34)
  and #1 IC11974_D(n_IC11581_A_I0, n_IC11575_G_1_D, n_IC11567_A_O); // IC11974.D @(988.06,-563.88)
  or #1 IC11975_A(n_IC11975_A_O, n_IC11970_A_O, n_IC11970_B_O, n_IC11970_C_O, n_IC11970_D_O); // IC11975.A @(1115.06,43.18)
  or #1 IC11975_B(n_IC11975_B_O, n_IC11972_A_O, n_IC11972_B_O, n_IC11972_C_O, n_IC11972_D_O); // IC11975.B @(1115.06,-20.32)
  nor #1 IC11976_A(n_IC11962_B_I0, n_IC11975_A_O, n_IC11965_A_Y7); // IC11976.A @(1135.38,40.64)
  nor #1 IC11976_B(n_IC11962_C_I0, n_IC11975_B_O, n_IC11971_A_Y7); // IC11976.B @(1135.38,-22.86)
  nor #1 IC11976_C(n_IC11976_C_O, n_IC11960_A_O, n_8HQ2_n); // IC11976.C @(492.76,632.46)
  nor #1 IC11976_D(n_IC11976_D_O, n_8HQ2_n, n_8FQ1); // IC11976.D @(492.76,612.14)
  not #1 IC11977_A(n_8H_Q1, n_IC11977_A_I); // IC11977.A @(1656.08,-2.54)
  not #1 IC11977_B(n_8H_Q0, n_IC11977_B_I); // IC11977.B @(1656.08,-33.02)
  not #1 IC11977_C(n_IC11573_D_I1, ZDCLKEN); // IC11977.C @(904.24,-411.48)
  not #1 IC11977_D(n_IC11977_D_O, S_HRES); // IC11977.D @(1437.64,-96.52)
  not #1 IC11977_F(CBL4_n, CBL4); // IC11977.F @(1590.04,-190.5)
  latch_d IC11978_G_1(.d(n_8BTL), .c(C7M1), .q(n_IC11978_G_1_Q)); // IC11978.G$1 @(1623.06,17.78)
  latch_d IC11979_G_1(.d(n_8HQ1_n), .c(C7M1), .q(n_IC11977_A_I)); // IC11979.G$1 @(1623.06,0)
  latch_d IC11980_G_1(.d(n_8HQ0_n), .c(C7M1), .q(n_IC11977_B_I)); // IC11980.G$1 @(1623.06,-30.48)
  or #1 IC11981_D(n_IC11843_D_I1, n_IC11571_G_1_Q, n_IC11572_G_1_Q); // IC11981.D @(1163.32,-482.6)
  and #1 IC11982_C(n_8D_Q2, n_IC11982_C_I0, n_IC11582_C_I0); // IC11982.C @(1653.54,-121.92)
  and #1 IC11982_D(n_8D_Q3, n_IC11982_D_I0, n_IC11982_C_I0); // IC11982.D @(1653.54,-86.36)
  not #1 IC11983_A(n_IC11983_A_O, PF2PRI); // IC11983.A @(693.42,-76.2)
  not #1 IC11983_B(n_IC11901_A_I2, S_HRES); // IC11983.B @(581.66,-236.22)
  not #1 IC11983_C(B6Q15_n, B6Q15); // IC11983.C @(1084.58,-655.32)
  not #1 IC11983_D(KILLEHB_n, KILLEHB); // IC11983.D @(1084.58,-627.38)
  latch_d IC11984_G_1(.d(n_IC11898_E_O), .c(C7M1), .q(n_8H_Q1__1)); // IC11984.G$1 @(510.54,381)
  latch_d IC11985_G_1(.d(n_IC11976_C_O), .c(C7M1), .q(n_8E_Q1)); // IC11985.G$1 @(510.54,635)
  latch_d IC11986_G_1(.d(n_IC11976_D_O), .c(C7M1), .q(n_8E_Q10_n)); // IC11986.G$1 @(510.54,614.68)
  latch_d IC11987_G_1(.d(n_IC11574_A_O), .c(C7M1), .q(n_8E_Q0)); // IC11987.G$1 @(510.54,444.5)
  latch_d IC11988_G_1(.d(n_IC11587_A_O), .c(C7M1), .q(n_8E_Q00_n)); // IC11988.G$1 @(510.54,424.18)
  latch_d IC11989_G_1(.d(n_IC11567_B_O), .c(C7M1), .q(HS_RES_n)); // IC11989.G$1 @(510.54,739.14)
  latch_d IC11990_G_1(.d(S_HRES), .c(C7M1), .q(SH_RES)); // IC11990.G$1 @(510.54,756.92)
  latch_d IC11991_G_1(.d(n_IC11898_A_O), .c(C7M1), .q(n_8H_Q2__1)); // IC11991.G$1 @(510.54,523.24)
  latch_d IC11992_G_1(.d(n_IC11898_B_O), .c(C7M1), .q(n_8H_Q3__1)); // IC11992.G$1 @(510.54,355.6)
  latch_d IC11993_G_1(.d(n_IC11898_C_O), .c(C7M1), .q(n_8H_Q0__1)); // IC11993.G$1 @(510.54,548.64)
  or #1 IC11994_B(n_IC11843_C_I1, n_IC11571_G_1_Q, n_IC11569_G_1_Q); // IC11994.B @(1163.32,-505.46)
  not #1 IC11995_A(S_HRES_n, S_HRES); // IC11995.A @(1778,-187.96)
  not #1 IC11995_B(n_8H_Q2, n_IC11582_C_I0); // IC11995.B @(1656.08,-106.68)
  not #1 IC11995_C(n_8H_Q3, n_IC11982_D_I0); // IC11995.C @(1656.08,-71.12)
  not #1 IC11995_D(n_IC11962_B_I1, CBD); // IC11995.D @(1148.08,58.42)
  latch_d IC11996_G_1(.d(n_8HQ3_n), .c(C7M1), .q(n_IC11982_D_I0)); // IC11996.G$1 @(1623.06,-68.58)
  latch_d IC11997_G_1(.d(n_8BTR), .c(C7M1), .q(n_IC11982_C_I0)); // IC11997.G$1 @(1623.06,-86.36)
  latch_d IC11998_G_1(.d(n_8HQ2_n), .c(C7M1), .q(n_IC11582_C_I0)); // IC11998.G$1 @(1623.06,-104.14)
  latch_d IC11999_G_1(.d(SB7), .c(C7M1), .q(tSB7)); // IC11999.G$1 @(1358.9,307.34)
  latch_d IC12000_G_1(.d(SA7), .c(C7M1), .q(tSA7)); // IC12000.G$1 @(1348.74,307.34)
  latch_d IC12001_G_1(.d(SB6), .c(C7M1), .q(tSB6)); // IC12001.G$1 @(1338.58,307.34)
  latch_d IC12002_G_1(.d(SA6), .c(C7M1), .q(tSA6)); // IC12002.G$1 @(1328.42,307.34)
  latch_d IC12003_G_1(.d(SB5), .c(C7M1), .q(tSB5)); // IC12003.G$1 @(1318.26,307.34)
  latch_d IC12004_G_1(.d(SA5), .c(C7M1), .q(tSA5)); // IC12004.G$1 @(1308.1,307.34)
  latch_d IC12005_G_1(.d(SB4), .c(C7M1), .q(tSB4)); // IC12005.G$1 @(1297.94,307.34)
  latch_d IC12006_G_1(.d(SA4), .c(C7M1), .q(tSA4)); // IC12006.G$1 @(1287.78,307.34)
  latch_d IC12007_G_1(.d(S3_BF), .c(C7M1), .q(tS3_BF)); // IC12007.G$1 @(1277.62,307.34)
  latch_d IC12008_G_1(.d(S3_AF), .c(C7M1), .q(tS3_AF)); // IC12008.G$1 @(1267.46,307.34)
  latch_d IC12009_G_1(.d(S2_BF), .c(C7M1), .q(tS2_BF)); // IC12009.G$1 @(1257.3,307.34)
  latch_d IC12010_G_1(.d(S2_AF), .c(C7M1), .q(tS2_AF)); // IC12010.G$1 @(1247.14,307.34)
  latch_d IC12011_G_1(.d(S1_BF), .c(C7M1), .q(tS1_BF)); // IC12011.G$1 @(1236.98,307.34)
  latch_d IC12012_G_1(.d(S1_AF), .c(C7M1), .q(tS1_AF)); // IC12012.G$1 @(1226.82,307.34)
  latch_d IC12013_G_1(.d(S0_BF), .c(C7M1), .q(tS0_BF)); // IC12013.G$1 @(1216.66,307.34)
  latch_d IC12014_G_1(.d(S0_AF), .c(C7M1), .q(tS0_AF)); // IC12014.G$1 @(1206.5,307.34)
  latch_d IC12015_G_1(.d(n_IC12015_G_1_D), .c(C7M2), .q(XC0)); // IC12015.G$1 @(1125.22,629.92) (pin relabelled, see fixups)
  latch_d IC12016_G_1(.d(n_IC12016_G_1_D), .c(C7M2), .q(XC1)); // IC12016.G$1 @(1125.22,647.7) (pin relabelled, see fixups)
  latch_d IC12017_G_1(.d(n_IC12017_G_1_D), .c(C7M2), .q(XC2)); // IC12017.G$1 @(1125.22,665.48) (pin relabelled, see fixups)
  latch_d IC12018_G_1(.d(n_IC12018_G_1_D), .c(C7M2), .q(XC3)); // IC12018.G$1 @(1125.22,683.26) (pin relabelled, see fixups)
  latch_d IC12019_G_1(.d(CSA0), .c(C7M1), .q(n_IC12015_G_1_D)); // IC12019.G$1 @(1107.44,629.92)
  latch_d IC12020_G_1(.d(CSA1), .c(C7M1), .q(n_IC12016_G_1_D)); // IC12020.G$1 @(1107.44,647.7)
  latch_d IC12021_G_1(.d(CSA2), .c(C7M1), .q(n_IC12017_G_1_D)); // IC12021.G$1 @(1107.44,665.48)
  latch_d IC12022_G_1(.d(CSA3), .c(C7M1), .q(n_IC12018_G_1_D)); // IC12022.G$1 @(1107.44,683.26)
  bufif0 #1 IC12037_A(RED0, R0, gnd); // IC12037.A @(1849.12,-256.54) 74125 (OE#)
  bufif0 #1 IC12038_A(RED1, R1, gnd); // IC12038.A @(1849.12,-302.26) 74125 (OE#)
  bufif0 #1 IC12039_A(RED2, R2, gnd); // IC12039.A @(1849.12,-335.28) 74125 (OE#)
  bufif0 #1 IC12040_A(RED3, R3, gnd); // IC12040.A @(1849.12,-368.3) 74125 (OE#)
  bufif0 #1 IC12041_A(GRN0, G0, gnd); // IC12041.A @(1849.12,-452.12) 74125 (OE#)
  bufif0 #1 IC12042_A(GRN1, G1, gnd); // IC12042.A @(1849.12,-497.84) 74125 (OE#)
  bufif0 #1 IC12043_A(GRN2, G2, gnd); // IC12043.A @(1849.12,-530.86) 74125 (OE#)
  bufif0 #1 IC12044_A(GRN3, G3, gnd); // IC12044.A @(1849.12,-563.88) 74125 (OE#)
  bufif0 #1 IC12045_A(BLU0, B0, gnd); // IC12045.A @(1849.12,-647.7) 74125 (OE#)
  bufif0 #1 IC12046_A(BLU1, B1, gnd); // IC12046.A @(1849.12,-693.42) 74125 (OE#)
  bufif0 #1 IC12047_A(BLU2, B2, gnd); // IC12047.A @(1849.12,-726.44) 74125 (OE#)
  bufif0 #1 IC12048_A(BLU3, B3, gnd); // IC12048.A @(1849.12,-759.46) 74125 (OE#)
  not #1 IC12049_B(BST_n, n_IC12049_B_I); // IC12049.B @(1145.54,-706.12)
  latch_d IC12050_G_1(.d(n_IC12050_G_1_D), .c(C7M1), .q(n_IC12050_G_1_Q)); // IC12050.G$1 @(1109.98,-703.58)
  latch_d IC12051_G_1(.d(n_IC12050_G_1_Q), .c(C7M2), .q(n_IC12049_B_I)); // IC12051.G$1 @(1125.22,-703.58)
  and #1 IC12052_A(n_IC12050_G_1_D, BURST, COLOR); // IC12052.A @(1092.2,-706.12)
  and #1 IC12052_B(n_8G_Q0, n_IC11978_G_1_Q, n_IC11977_B_I); // IC12052.B @(1653.54,-17.78)
  and #1 IC12052_C(n_8G_Q1, n_IC11978_G_1_Q, n_IC11977_A_I); // IC12052.C @(1653.54,12.7)
  dec3to8 IC12053_A(.a(n_IC11573_A_O), .b(n_IC11573_B_O), .c(gnd), .g1(vcc), .g2a_n(gnd), .g2b_n(gnd), .y0(n_IC11571_G_1_D), .y1(n_IC11569_G_1_D), .y2(n_IC11570_G_1_D), .y3(n_IC11572_G_1_D), .y4(n_IC12053_A_Y4), .y5(n_IC12053_A_Y5), .y6(n_IC12053_A_Y6), .y7(n_IC12053_A_Y7)); // IC12053.A @(1071.88,-497.84)
  bufif0 #1 IC12054_A(ZD_n, ZD_n__1, gnd); // IC12054.A @(1849.12,-116.84) 74125 (OE#)
  or #1 IC12055_A(n_IC12055_A_O, n_IC12055_A_I0, n_IC12055_A_I1); // IC12055.A @(1595.12,589.28)
  or #1 IC12055_B(n_IC12055_B_O, n_IC12055_B_I0, n_IC12055_B_I1); // IC12055.B @(1595.12,652.78)
  or #1 IC12055_D(n_IC12055_D_O, n_IC12055_D_I0, n_IC12055_D_I1); // IC12055.D @(1569.72,815.34)
  or #1 IC12056_A(n_IC12056_A_O, n_IC12056_A_I0, n_IC12056_A_I1); // IC12056.A @(1567.18,924.56)
  or #1 IC12056_B(n_IC12056_B_O, n_IC12055_D_O, n_IC12056_B_I1); // IC12056.B @(1658.62,764.54)
  or #1 IC12056_D(n_IC12056_D_O, n_IC12056_A_O, n_IC12056_D_I1); // IC12056.D @(1658.62,881.38)
  or #1 IC12057_A(n_IC12057_A_O, n_IC12057_A_I0, n_IC12057_A_I1); // IC12057.A @(1569.72,508)
  or #1 IC12057_B(n_IC12057_B_O, n_IC12057_B_I0, n_IC12057_B_I1); // IC12057.B @(1569.72,480.06)
  and #1 IC12058_C(n_IC12058_C_O, tSB7, n_8BT11); // IC12058.C @(1546.86,408.94)
  and #1 IC12058_D(n_IC12058_D_O, tSB6, n_8BT10); // IC12058.D @(1546.86,396.24)
  and #1 IC12059_C(n_IC12059_C_O, tSA5, n_8BT9); // IC12059.C @(1546.86,436.88)
  and #1 IC12060_A(n_IC12060_A_O, tSA4, n_8BT8); // IC12060.A @(1546.86,424.18)
  and #1 IC12060_B(n_IC12060_B_O, n_8BT2, n_IC12060_B_I1); // IC12060.B @(1546.86,642.62)
  and #1 IC12060_C(n_IC12060_C_O, n_8BT3, n_IC12060_B_I1); // IC12060.C @(1546.86,655.32)
  and #1 IC12061_D(n_IC12061_D_O, tSB5, n_8BT9); // IC12061.D @(1546.86,383.54)
  and #1 IC12062_B(n_IC12062_B_O, tSB4, n_8BT8); // IC12062.B @(1546.86,370.84)
  and #1 IC12063_A(n_IC12063_A_O, n_8BT4, n_IC12063_A_I1); // IC12063.A @(1546.86,586.74)
  and #1 IC12064_B(n_IC12064_B_O, n_8BT5, n_IC12063_A_I1); // IC12064.B @(1546.86,599.44)
  and #1 IC12065_C(n_IC12065_C_O, tSA7, n_8BT11); // IC12065.C @(1546.86,462.28)
  and #1 IC12065_D(n_IC12065_D_O, tSA6, n_8BT10); // IC12065.D @(1546.86,449.58)
  and #1 IC12066_A(n_IC12066_A_O, n_8BT7, n_IC12066_A_I1); // IC12066.A @(1546.86,627.38)
  and #1 IC12066_B(n_IC12066_B_O, n_8BT6, n_IC12066_A_I1); // IC12066.B @(1546.86,614.68)
  and #1 IC12067_C(n_IC12057_B_I1, n_8BT3, tS3_BF); // IC12067.C @(1546.86,477.52)
  and #1 IC12067_D(n_IC12057_B_I0, n_8BT1, tS1_BF); // IC12067.D @(1546.86,490.22)
  not #1 IC12068_B(n_IC12066_A_I1, S7C7); // IC12068.B @(1376.68,358.14)
  not #1 IC12068_C(n_IC12063_A_I1, S5C7); // IC12068.C @(1386.84,358.14)
  not #1 IC12068_D(n_IC12060_B_I1, S3C7); // IC12068.D @(1397,358.14)
  not #1 IC12068_E(n_IC12068_E_O, S1C7); // IC12068.E @(1407.16,358.14)
  latch_d IC12069_G_1(.d(n_IC12069_G_1_D), .c(C7M2), .q(CNA0)); // IC12069.G$1 @(906.78,914.4)
  latch_d IC12070_G_1(.d(n_IC12070_G_1_D), .c(C7M2), .q(CNA1)); // IC12070.G$1 @(906.78,899.16)
  latch_d IC12071_G_1(.d(n_IC12071_G_1_D), .c(C7M2), .q(CNA2)); // IC12071.G$1 @(906.78,883.92)
  latch_d IC12072_G_1(.d(n_IC12072_G_1_D), .c(C7M2), .q(CNA3)); // IC12072.G$1 @(906.78,868.68)
  or #1 IC12073_A(n_IC12072_G_1_D, n_IC12073_A_I0, CNI3); // IC12073.A @(889,866.14)
  or #1 IC12073_B(n_IC12071_G_1_D, n_IC12073_B_I0, CNI2); // IC12073.B @(889,881.38)
  or #1 IC12073_C(n_IC12070_G_1_D, n_IC12056_B_O, CNI1); // IC12073.C @(889,896.62)
  or #1 IC12073_D(n_IC12069_G_1_D, n_IC12056_D_O, CNI0); // IC12073.D @(889,911.86)
  and #1 IC12074_A(n_IC12074_A_O, n_8BT1, S1C7, tS1_AF); // IC12074.A @(1546.86,670.56)
  and #1 IC12074_B(n_IC12074_B_O, n_8BT1, S1C7, tS1_BF); // IC12074.B @(1546.86,533.4)
  and #1 IC12074_C(n_IC12074_C_O, n_8BT1, n_IC12068_E_O, tS1_AF); // IC12074.C @(1546.86,861.06)
  and #1 IC12075_A(n_IC12075_A_O, n_8BT1, n_IC12068_E_O, tS1_BF); // IC12075.A @(1546.86,751.84)
  and #1 IC12075_B(n_IC12075_B_O, n_8BT3, S3C7, tS3_AF); // IC12075.B @(1546.86,683.26)
  and #1 IC12075_C(n_IC12075_C_O, n_8BT3, S3C7, tS3_BF); // IC12075.C @(1546.86,546.1)
  and #1 IC12076_A(n_IC12076_A_O, n_8BT3, n_IC12060_B_I1, tS3_AF); // IC12076.A @(1546.86,873.76)
  and #1 IC12076_B(n_IC12076_B_O, n_8BT3, n_IC12060_B_I1, tS3_BF); // IC12076.B @(1546.86,764.54)
  and #1 IC12076_C(n_IC12076_C_O, n_8BT5, S5C7, tSA5); // IC12076.C @(1546.86,695.96)
  and #1 IC12077_A(n_IC12077_A_O, n_8BT5, S5C7, tSB5); // IC12077.A @(1546.86,558.8)
  and #1 IC12077_B(n_IC12077_B_O, n_8BT5, n_IC12063_A_I1, tSA5); // IC12077.B @(1546.86,886.46)
  and #1 IC12077_C(n_IC12077_C_O, n_8BT5, n_IC12063_A_I1, tSB5); // IC12077.C @(1546.86,777.24)
  and #1 IC12078_A(n_IC12078_A_O, n_8BT7, S7C7, tSA7); // IC12078.A @(1546.86,708.66)
  and #1 IC12078_B(n_IC12078_B_O, n_8BT7, S7C7, tSB7); // IC12078.B @(1546.86,571.5)
  and #1 IC12078_C(n_IC12078_C_O, n_8BT7, n_IC12066_A_I1, tSA7); // IC12078.C @(1546.86,899.16)
  and #1 IC12079_A(n_IC12079_A_O, n_8BT7, n_IC12066_A_I1, tSB7); // IC12079.A @(1546.86,789.94)
  and #1 IC12080_A(n_IC12080_A_O, n_8BT6, tSB6); // IC12080.A @(1546.86,723.9)
  and #1 IC12081_A(n_IC12057_A_I1, n_8BT3, tS3_AF); // IC12081.A @(1546.86,505.46)
  and #1 IC12081_C(n_IC12081_C_O, n_8BT4, tSB4); // IC12081.C @(1546.86,736.6)
  and #1 IC12081_D(n_IC12057_A_I0, n_8BT1, tS1_AF); // IC12081.D @(1546.86,518.16)
  and #1 IC12082_A(n_IC12055_D_I0, n_8BT2, tS2_BF); // IC12082.A @(1546.86,817.88)
  and #1 IC12082_B(n_IC12056_A_I0, tS2_AF, n_8BT2); // IC12082.B @(1546.86,927.1)
  and #1 IC12082_C(n_IC12082_C_O, n_8BT4, tSA4); // IC12082.C @(1546.86,833.12)
  and #1 IC12083_A(n_IC12083_A_O, n_8BT6, tSA6); // IC12083.A @(1546.86,845.82)
  and #1 IC12083_C(n_IC12055_D_I1, n_8BT0, tS0_BF); // IC12083.C @(1546.86,805.18)
  and #1 IC12083_D(n_IC12056_A_I1, tS0_AF, n_8BT0); // IC12083.D @(1546.86,914.4)
  tranif0 IC12084_nc(n_IC12073_A_I0, n_IC12055_A_O, S_HRES); // IC12084.G$1 @(1635.76,586.74) SPDT
  tranif1 IC12084_no(n_IC12073_A_I0, n_IC12084_G_1_NO, S_HRES);
  or #1 IC12085_B(n_IC12084_G_1_NO, n_IC12058_C_O, n_IC12058_D_O, n_IC12061_D_O, n_IC12062_B_O); // IC12085.B @(1569.72,386.08)
  tranif0 IC12086_nc(n_IC12073_B_I0, n_IC12055_B_O, S_HRES); // IC12086.G$1 @(1635.76,650.24) SPDT
  tranif1 IC12086_no(n_IC12073_B_I0, n_IC12086_G_1_NO, S_HRES);
  or #1 IC12087_B(n_IC12086_G_1_NO, n_IC12065_C_O, n_IC12065_D_O, n_IC12059_C_O, n_IC12060_A_O); // IC12087.B @(1569.72,439.42)
  or #1 IC12088_A(RD, DENISEID, CLXDAT, JOY0DAT, JOY1DAT); // IC12088.A @(-548.64,-78.74)
  tranif0 IC12089_nc(n_IC12056_B_I1, n_IC12089_G_1_NC, S_HRES); // IC12089.G$1 @(1635.76,762) SPDT
  tranif1 IC12089_no(n_IC12056_B_I1, n_IC12057_B_O, S_HRES);
  tranif0 IC12090_nc(n_IC12056_D_I1, n_IC12090_G_1_NC, S_HRES); // IC12090.G$1 @(1635.76,878.84) SPDT
  tranif1 IC12090_no(n_IC12056_D_I1, n_IC12057_A_O, S_HRES);
  or #1 IC12091_B(n_IC12055_A_I1, n_IC12078_B_O, n_IC12077_A_O, n_IC12075_C_O, n_IC12074_B_O); // IC12091.B @(1569.72,548.64)
  or #1 IC12092_B(n_IC12055_A_I0, n_IC12066_A_O, n_IC12066_B_O, n_IC12064_B_O, n_IC12063_A_O); // IC12092.B @(1577.34,591.82)
  or #1 IC12093_B(n_IC12055_B_I1, n_IC12060_C_O, n_IC12060_B_O, n_IC12066_B_O, n_IC12066_A_O); // IC12093.B @(1577.34,650.24)
  or #1 IC12094_B(n_IC12055_B_I0, n_IC12078_A_O, n_IC12076_C_O, n_IC12075_B_O, n_IC12074_A_O); // IC12094.B @(1577.34,693.42)
  or #1 IC12095_B(n_IC12095_B_O, n_IC12079_A_O, n_IC12077_C_O, n_IC12076_B_O, n_IC12075_A_O); // IC12095.B @(1569.72,767.08)
  or #1 IC12096_C(n_IC12089_G_1_NC, n_IC12095_B_O, n_IC12081_C_O, n_IC12080_A_O); // IC12096.C @(1590.04,764.54)
  or #1 IC12097_B(n_IC12097_B_O, n_IC12078_C_O, n_IC12077_B_O, n_IC12076_A_O, n_IC12074_C_O); // IC12097.B @(1572.26,883.92)
  or #1 IC12098_C(n_IC12090_G_1_NC, n_IC12097_B_O, n_IC12083_A_O, n_IC12082_C_O); // IC12098.C @(1595.12,881.38)
  or #1 IC12099_A(n_IC12099_A_O, n_IC12099_A_I0, n_IC12099_A_I1); // IC12099.A @(726.44,619.76)
  or #1 IC12100_A(n_IC12100_A_O, n_IC12100_A_I0, n_IC12100_A_I1); // IC12100.A @(726.44,594.36)
  or #1 IC12101_A(n_IC12101_A_O, n_IC12101_A_I0, n_IC12101_A_I1); // IC12101.A @(726.44,568.96)
  and #1 IC12102_C(n_IC12099_A_I0, n_8E_Q1, B6Q15); // IC12102.C @(706.12,622.3)
  and #1 IC12102_D(n_IC12100_A_I0, n_8E_Q1, B4Q15); // IC12102.D @(706.12,596.9)
  tranif0 IC12103_nc(n_IC12103_G_1_Q, n_IC12103_G_1_NC, DPF); // IC12103.G$1 @(767.08,635) SPDT
  tranif1 IC12103_no(n_IC12103_G_1_Q, n_8E_Q1, DPF);
  and #1 IC12104_A(CNI3, n_CNI_EN, B4Q15); // IC12104.A @(706.12,734.06)
  and #1 IC12104_B(CNI2, n_CNI_EN, B3Q15); // IC12104.B @(706.12,721.36)
  and #1 IC12104_C(CNI1, n_CNI_EN, B2Q15); // IC12104.C @(706.12,708.66)
  and #1 IC12104_D(CNI0, n_CNI_EN, B1Q15); // IC12104.D @(706.12,695.96)
  and #1 IC12105_D(n_IC12103_G_1_NC, B4Q15, C_BD); // IC12105.D @(706.12,680.72)
  and #1 IC12106_A(n_IC12106_A_O, B3Q15, C_BD); // IC12106.A @(706.12,668.02)
  and #1 IC12106_B(n_IC12106_B_O, B2Q15, C_BD); // IC12106.B @(706.12,655.32)
  and #1 IC12106_C(n_IC12106_C_O, B1Q15, C_BD); // IC12106.C @(706.12,642.62)
  and #1 IC12106_D(n_IC12101_A_I0, n_8E_Q1, B2Q15); // IC12106.D @(706.12,571.5)
  and #1 IC12107_A(n_IC12107_A_O, n_8H_Q0__1, B2Q13); // IC12107.A @(706.12,543.56)
  and #1 IC12107_B(n_IC12107_B_O, n_8H_Q0__1, B1Q13); // IC12107.B @(706.12,530.86)
  and #1 IC12107_C(n_IC12107_C_O, n_8H_Q2__1, B2Q15); // IC12107.C @(706.12,518.16)
  and #1 IC12107_D(n_IC12107_D_O, n_8H_Q2__1, B1Q15); // IC12107.D @(706.12,505.46)
  and #1 IC12108_A(n_IC12108_A_O, n_8H_Q1__1, B2Q12); // IC12108.A @(706.12,375.92)
  and #1 IC12108_B(n_IC12108_B_O, n_8H_Q1__1, B1Q12); // IC12108.B @(706.12,363.22)
  and #1 IC12108_C(n_IC12108_C_O, n_8H_Q3__1, B2Q14); // IC12108.C @(706.12,350.52)
  and #1 IC12108_D(n_IC12108_D_O, n_8H_Q3__1, B1Q14); // IC12108.D @(706.12,337.82)
  and #1 IC12109_C(n_IC12109_C_O, C_BD, B4Q14); // IC12109.C @(706.12,490.22)
  and #1 IC12109_D(n_IC12109_D_O, C_BD, B3Q14); // IC12109.D @(706.12,477.52)
  and #1 IC12110_A(n_IC12110_A_O, C_BD, B2Q14); // IC12110.A @(706.12,464.82)
  and #1 IC12110_B(n_IC12110_B_O, C_BD, B1Q14); // IC12110.B @(706.12,452.12)
  and #1 IC12110_C(n_IC12099_A_I1, n_8E_Q10_n, B5Q15); // IC12110.C @(706.12,609.6)
  and #1 IC12110_D(n_IC12100_A_I1, n_8E_Q10_n, B3Q15); // IC12110.D @(706.12,584.2)
  tranif0 IC12111_nc(n_IC12111_G_1_Q, n_IC12106_A_O, DPF); // IC12111.G$1 @(767.08,622.3) SPDT
  tranif1 IC12111_no(n_IC12111_G_1_Q, n_IC12099_A_O, DPF);
  tranif0 IC12112_nc(n_IC12112_G_1_Q, n_IC12106_B_O, DPF); // IC12112.G$1 @(767.08,596.9) SPDT
  tranif1 IC12112_no(n_IC12112_G_1_Q, n_IC12100_A_O, DPF);
  tranif0 IC12113_nc(n_IC12113_G_1_Q, n_IC12106_C_O, DPF); // IC12113.G$1 @(767.08,571.5) SPDT
  tranif1 IC12113_no(n_IC12113_G_1_Q, n_IC12101_A_O, DPF);
  tranif0 IC12114_nc(n_IC12114_G_1_Q, n_IC12110_B_O, DPF); // IC12114.G$1 @(767.08,449.58) SPDT
  tranif1 IC12114_no(n_IC12114_G_1_Q, n_IC12114_G_1_NO, DPF);
  tranif0 IC12115_nc(n_IC12115_G_1_Q, n_IC12110_A_O, DPF); // IC12115.G$1 @(767.08,462.28) SPDT
  tranif1 IC12115_no(n_IC12115_G_1_Q, n_IC12115_G_1_NO, DPF);
  tranif0 IC12116_nc(n_IC12116_G_1_Q, n_IC12109_D_O, DPF); // IC12116.G$1 @(767.08,474.98) SPDT
  tranif1 IC12116_no(n_IC12116_G_1_Q, gnd, DPF);
  tranif0 IC12117_nc(n_IC12117_G_1_Q, n_IC12109_C_O, DPF); // IC12117.G$1 @(767.08,487.68) SPDT
  tranif1 IC12117_no(n_IC12117_G_1_Q, n_8E_Q0, DPF);
  or #1 IC12118_A(n_IC12115_G_1_NO, n_IC12118_A_I0, n_IC12118_A_I1); // IC12118.A @(726.44,429.26)
  or #1 IC12118_B(n_IC12114_G_1_NO, n_IC12118_B_I0, n_IC12118_B_I1); // IC12118.B @(726.44,401.32)
  and #1 IC12119_A(n_IC12101_A_I1, n_8E_Q10_n, B1Q15); // IC12119.A @(706.12,558.8)
  and #1 IC12119_B(n_IC12118_A_I0, n_8E_Q0, B4Q14); // IC12119.B @(706.12,431.8)
  and #1 IC12119_C(n_IC12118_B_I0, n_8E_Q0, B2Q14); // IC12119.C @(706.12,403.86)
  and #1 IC12119_D(n_IC12118_A_I1, n_8E_Q00_n, B3Q14); // IC12119.D @(706.12,419.1)
  and #1 IC12120_A(n_IC12118_B_I1, n_8E_Q00_n, B1Q14); // IC12120.A @(706.12,391.16)
  tranif0 IC12121_nc(C_SA3, n_IC12103_G_1_Q, SH_RES); // IC12121.G$1 @(810.26,632.46) SPDT
  tranif1 IC12121_no(C_SA3, n_IC12107_A_O, SH_RES);
  tranif0 IC12122_nc(C_SA2, n_IC12111_G_1_Q, SH_RES); // IC12122.G$1 @(810.26,619.76) SPDT
  tranif1 IC12122_no(C_SA2, n_IC12107_B_O, SH_RES);
  tranif0 IC12123_nc(C_SA1, n_IC12112_G_1_Q, SH_RES); // IC12123.G$1 @(810.26,594.36) SPDT
  tranif1 IC12123_no(C_SA1, n_IC12107_C_O, SH_RES);
  tranif0 IC12124_nc(C_SA0, n_IC12113_G_1_Q, SH_RES); // IC12124.G$1 @(810.26,568.96) SPDT
  tranif1 IC12124_no(C_SA0, n_IC12107_D_O, SH_RES);
  tranif0 IC12125_nc(C_MA3, n_IC12117_G_1_Q, SH_RES); // IC12125.G$1 @(789.94,378.46) SPDT
  tranif1 IC12125_no(C_MA3, n_IC12108_A_O, SH_RES);
  tranif0 IC12126_nc(C_MA2, n_IC12116_G_1_Q, SH_RES); // IC12126.G$1 @(789.94,365.76) SPDT
  tranif1 IC12126_no(C_MA2, n_IC12108_B_O, SH_RES);
  tranif0 IC12127_nc(C_MA1, n_IC12115_G_1_Q, SH_RES); // IC12127.G$1 @(789.94,353.06) SPDT
  tranif1 IC12127_no(C_MA1, n_IC12108_C_O, SH_RES);
  tranif0 IC12128_nc(C_MA0, n_IC12114_G_1_Q, SH_RES); // IC12128.G$1 @(789.94,340.36) SPDT
  tranif1 IC12128_no(C_MA0, n_IC12108_D_O, SH_RES);
  or #1 IC12129_B(n_IC12129_B_O, n_IC11983_A_O, S_HRES); // IC12129.B @(713.74,-43.18)
  or #1 IC12130_D(n_IC12130_D_O, n_IC12130_D_I0, n_IC12130_D_I1); // IC12130.D @(680.72,-5.08)
  and #1 IC12131_C(n_IC12131_C_O, n_IC12130_D_O, n_IC11983_A_O); // IC12131.C @(734.06,-7.62)
  and #1 IC12131_D(n_IC12131_D_O, n_IC12131_D_I0, n_IC12129_B_O); // IC12131.D @(734.06,-35.56)
  nor #1 IC12132_A(n_8F_T3, n_IC12132_A_I0, n_IC12132_A_I1); // IC12132.A @(685.8,22.86)
  nor #1 IC12132_B(n_8F_T1, n_IC12132_B_I0, n_IC12132_B_I1); // IC12132.B @(685.8,10.16)
  nor #1 IC12133_B(n_IC12133_B_O, n_IC12133_B_I0, n_IC12133_B_I1); // IC12133.B @(680.72,-17.78)
  nor #1 IC12134_B(n_8F_T2, n_IC12130_D_I1, n_IC12133_B_I1, n_IC12130_D_I0, n_IC12133_B_I0); // IC12134.B @(685.8,66.04)
  nor #1 IC12135_A(n_IC12135_A_O, B1_Q15, B3_Q15, B5_Q15); // IC12135.A @(680.72,-53.34)
  latch_d IC12136_G_1(.d(n_IC12132_A_I0), .c(C7M1), .q(B2Q12)); // IC12136.G$1 @(515.62,83.82)
  latch_d IC12137_G_1(.d(n_IC12132_B_I0), .c(C7M1), .q(B2Q13)); // IC12137.G$1 @(525.78,83.82)
  latch_d IC12138_G_1(.d(n_IC12132_A_I1), .c(C7M1), .q(B1Q12)); // IC12138.G$1 @(535.94,83.82)
  latch_d IC12139_G_1(.d(n_IC12132_B_I1), .c(C7M1), .q(B1Q13)); // IC12139.G$1 @(546.1,83.82)
  latch_d IC12140_G_1(.d(B6_Q15), .c(C7M1), .q(B6Q15)); // IC12140.G$1 @(574.04,83.82)
  latch_d IC12141_G_1(.d(B5_Q15), .c(C7M1), .q(B5Q15)); // IC12141.G$1 @(584.2,83.82)
  latch_d IC12142_G_1(.d(n_IC12130_D_I1), .c(C7M1), .q(B4Q14)); // IC12142.G$1 @(594.36,83.82)
  latch_d IC12143_G_1(.d(B4_Q15), .c(C7M1), .q(B4Q15)); // IC12143.G$1 @(604.52,83.82)
  latch_d IC12144_G_1(.d(n_IC12133_B_I1), .c(C7M1), .q(B3Q14)); // IC12144.G$1 @(614.68,83.82)
  latch_d IC12145_G_1(.d(B3_Q15), .c(C7M1), .q(B3Q15)); // IC12145.G$1 @(624.84,83.82)
  latch_d IC12146_G_1(.d(n_IC12130_D_I0), .c(C7M1), .q(B2Q14)); // IC12146.G$1 @(635,83.82)
  latch_d IC12148_G_1(.d(B2_Q15), .c(C7M1), .q(B2Q15)); // IC12148.G$1 @(645.16,83.82)
  latch_d IC12150_G_1(.d(n_IC12133_B_I0), .c(C7M1), .q(B1Q14)); // IC12150.G$1 @(655.32,83.82)
  latch_d IC12151_G_1(.d(B1_Q15), .c(C7M1), .q(B1Q15)); // IC12151.G$1 @(665.48,83.82)
  and #1 IC12152_A(n_IC12132_A_I0, S_HRES, B2_Q12); // IC12152.A @(518.16,-68.58)
  and #1 IC12152_B(n_IC12132_B_I0, S_HRES, B2_Q13); // IC12152.B @(528.32,-68.58)
  and #1 IC12152_C(n_IC12132_A_I1, S_HRES, B1_Q12); // IC12152.C @(538.48,-68.58)
  and #1 IC12152_D(n_IC12132_B_I1, S_HRES, B1_Q13); // IC12152.D @(548.64,-68.58)
  and #1 IC12153_A(n_IC12130_D_I1, n_IC12153_A_I0, B4_Q14); // IC12153.A @(596.9,-68.58)
  and #1 IC12153_B(n_IC12133_B_I1, n_IC12153_A_I0, B3_Q14); // IC12153.B @(617.22,-68.58)
  and #1 IC12153_C(n_IC12130_D_I0, n_IC12153_A_I0, B2_Q14); // IC12153.C @(637.54,-68.58)
  and #1 IC12153_D(n_IC12133_B_I0, n_IC12153_A_I0, B1_Q14); // IC12153.D @(657.86,-68.58)
  or #1 IC12154_A(n_IC12153_A_I0, HRES, S_HRES); // IC12154.A @(563.88,-83.82)
  nor #1 IC12155_A(n_8F_T0, B6_Q15, B6_Q15, B5_Q15, B4_Q15, B3_Q15, B2_Q15, B1_Q15, B1_Q15); // IC12155.A @(685.8,43.18)
  or #1 IC12156_B(n_8FQ0, n_IC12131_C_O, n_IC12133_B_O, S_HRES, n_IC12156_B_I3); // IC12156.B @(764.54,-20.32)
  not #1 IC12157_B(n_IC12156_B_I3, DPF); // IC12157.B @(751.84,-88.9)
  or #1 IC12158_A(n_IC12131_D_I0, B2_Q15, B4_Q15, B6_Q15); // IC12158.A @(680.72,-33.02)
  or #1 IC12158_B(n_8FQ1_raw, n_IC12131_D_O, n_IC12135_A_O, n_IC12156_B_I3); // IC12158.B @(764.54,-53.34)
  and #1 IC12159_D(n_IC12159_D_O, n_IC12159_D_I0, n_IC12159_D_I1); // IC12159.D @(1414.78,25.4)
  and #1 IC12160_C(n_IC12160_C_O, n_IC12159_D_O, n_IC12160_C_I1); // IC12160.C @(1473.2,22.86)
  and #1 IC12160_D(n_IC12160_D_O, n_IC12160_D_I0, n_IC12160_D_I1); // IC12160.D @(1414.78,-20.32)
  and #1 IC12161_A(n_IC12161_A_O, n_IC12161_A_I0, SAB5); // IC12161.A @(1430.02,7.62)
  and #1 IC12161_B(n_IC12161_B_O, n_IC12161_B_I0, S3ABF); // IC12161.B @(1430.02,-38.1)
  and #1 IC12161_C(n_IC12161_C_O, n_IC12161_C_I0, SAB7); // IC12161.C @(1430.02,58.42)
  and #1 IC12162_A(n_IC12162_A_O, n_IC12161_B_O, n_IC12162_A_I1); // IC12162.A @(1465.58,-40.64)
  and #1 IC12162_B(n_IC12162_B_O, n_IC12162_B_I0, SAB7); // IC12162.B @(1414.78,76.2)
  and #1 IC12163_B(n_IC12163_B_O, CBD, n_IC12162_B_O, n_IC12159_D_O); // IC12163.B @(1430.02,109.22)
  and #1 IC12163_C(n_IC12160_C_I1, n_IC12160_D_O, n_IC12162_A_I1, n_IC11977_D_O); // IC12163.C @(1465.58,-22.86)
  not #1 IC12164_B(n_IC12162_B_I0, SAB6); // IC12164.B @(1381.76,78.74)
  or #1 IC12165_A(n_IC12161_C_I0, n_IC12162_B_I0, S7C7); // IC12165.A @(1414.78,60.96)
  or #1 IC12165_B(n_IC12161_A_I0, n_IC12159_D_I0, S5C7); // IC12165.B @(1414.78,10.16)
  or #1 IC12166_A(n_IC12161_B_I0, n_IC12160_D_I0, S3C7); // IC12166.A @(1414.78,-35.56)
  and #1 IC12167_B(n_IC12162_A_I1, n_IC12167_B_I0, n_IC12167_B_I1); // IC12167.B @(1414.78,-63.5)
  or #1 IC12168_A(n_IC12168_A_O, n_IC12167_B_I0, S1C7); // IC12168.A @(1414.78,-78.74)
  and #1 IC12169_A(n_IC12169_A_O, CBD, SAB4); // IC12169.A @(1460.5,109.22)
  and #1 IC12170_B(n_IC12170_B_O, n_IC12168_A_O, S1ABF); // IC12170.B @(1430.02,-81.28)
  and #1 IC12171_C(n_IC12171_C_O, CBD, n_IC12162_A_O); // IC12171.C @(1511.3,109.22)
  and #1 IC12172_C(n_IC12172_C_O, CBD, n_IC12170_B_O); // IC12172.C @(1531.62,109.22)
  and #1 IC12172_D(n_IC12172_D_O, CBD, S0ABF); // IC12172.D @(1541.78,109.22)
  not #1 IC12173_F(n_IC12159_D_I0, SAB4); // IC12173.F @(1384.3,27.94)
  not #1 IC12174_B(n_IC12159_D_I1, SAB5); // IC12174.B @(1384.3,17.78)
  and #1 IC12175_A(n_8BT11, n_8BE_n, n_IC12175_A_I1); // IC12175.A @(1427.48,208.28)
  and #1 IC12175_B(n_8BT10, n_8BE_n, n_IC12175_B_I1); // IC12175.B @(1437.64,208.28)
  or #1 IC12176_C(n_8BTR, n_IC12176_C_I0, n_IC12176_C_I1); // IC12176.C @(1574.8,134.62)
  latch_d IC12177_G_1(.d(n_IC12163_B_O), .c(C7M1), .q(n_IC12175_A_I1)); // IC12177.G$1 @(1427.48,182.88)
  latch_d IC12178_G_1(.d(n_IC12169_A_O), .c(C7M1), .q(n_IC12178_G_1_Q)); // IC12178.G$1 @(1457.96,182.88)
  latch_d IC12179_G_1(.d(n_IC12179_G_1_D), .c(C7M1), .q(n_IC12179_G_1_Q)); // IC12179.G$1 @(1468.12,182.88)
  latch_d IC12180_G_1(.d(n_IC12180_G_1_D), .c(C7M1), .q(n_IC12180_G_1_Q)); // IC12180.G$1 @(1498.6,182.88)
  latch_d IC12181_G_1(.d(n_IC12171_C_O), .c(C7M1), .q(n_IC12181_G_1_Q)); // IC12181.G$1 @(1508.76,182.88)
  latch_d IC12182_G_1(.d(n_IC12172_D_O), .c(C7M1), .q(n_IC12182_G_1_Q)); // IC12182.G$1 @(1539.24,182.88)
  latch_d IC12183_G_1(.d(n_IC12183_G_1_D), .c(C7M1), .q(n_IC12175_B_I1)); // IC12183.G$1 @(1437.64,182.88)
  latch_d IC12184_G_1(.d(n_IC12184_G_1_D), .c(C7M1), .q(n_IC12184_G_1_Q)); // IC12184.G$1 @(1447.8,182.88)
  latch_d IC12185_G_1(.d(n_IC12185_G_1_D), .c(C7M1), .q(n_IC12185_G_1_Q)); // IC12185.G$1 @(1478.28,182.88)
  latch_d IC12186_G_1(.d(n_IC12186_G_1_D), .c(C7M1), .q(n_IC12186_G_1_Q)); // IC12186.G$1 @(1488.44,182.88)
  latch_d IC12187_G_1(.d(n_IC12187_G_1_D), .c(C7M1), .q(n_IC12187_G_1_Q)); // IC12187.G$1 @(1518.92,182.88)
  latch_d IC12188_G_1(.d(n_IC12172_C_O), .c(C7M1), .q(n_IC12188_G_1_Q)); // IC12188.G$1 @(1529.08,182.88)
  and #1 IC12189_D(n_8BT9, n_8BE_n, n_IC12184_G_1_Q); // IC12189.D @(1447.8,208.28)
  or #1 IC12190_B(n_8BTL, n_IC12163_B_O, n_IC12183_G_1_D, n_IC12184_G_1_D, n_IC12169_A_O); // IC12190.B @(1554.48,165.1)
  or #1 IC12214_B(n_IC12176_C_I0, n_IC12179_G_1_D, n_IC12185_G_1_D, n_IC12186_G_1_D, n_IC12180_G_1_D); // IC12214.B @(1554.48,144.78)
  or #1 IC12215_A(n_IC12176_C_I1, n_IC12171_C_O, n_IC12187_G_1_D, n_IC12172_C_O, n_IC12172_D_O); // IC12215.A @(1554.48,124.46)
  and #1 IC12216_A(n_8BT6, n_8BE_n, n_IC12185_G_1_Q); // IC12216.A @(1478.28,208.28)
  and #1 IC12216_B(n_8BT5, n_8BE_n, n_IC12186_G_1_Q); // IC12216.B @(1488.44,208.28)
  and #1 IC12217_A(n_8BT4, n_8BE_n, n_IC12180_G_1_Q); // IC12217.A @(1498.6,208.28)
  and #1 IC12217_B(n_8BT3, n_8BE_n, n_IC12181_G_1_Q); // IC12217.B @(1508.76,208.28)
  and #1 IC12217_C(n_8BT2, n_8BE_n, n_IC12187_G_1_Q); // IC12217.C @(1518.92,208.28)
  and #1 IC12218_A(n_8BT1, n_8BE_n, n_IC12188_G_1_Q); // IC12218.A @(1529.08,208.28)
  and #1 IC12218_C(n_8BT0, n_8BE_n, n_IC12182_G_1_Q); // IC12218.C @(1539.24,208.28)
  and #1 IC12219_D(n_8BT8, n_8BE_n, n_IC12178_G_1_Q); // IC12219.D @(1457.96,208.28)
  and #1 IC12220_B(n_8BT7, n_8BE_n, n_IC12179_G_1_Q); // IC12220.B @(1468.12,208.28)
  not #1 IC12221_A(n_IC12160_D_I0, S2ABF); // IC12221.A @(1384.3,-17.78)
  not #1 IC12221_D(n_IC12160_D_I1, S3ABF); // IC12221.D @(1384.3,-27.94)
  not #1 IC12221_F(n_IC12167_B_I0, S0ABF); // IC12221.F @(1384.3,-60.96)
  not #1 IC12222_C(n_IC12167_B_I1, S1ABF); // IC12222.C @(1384.3,-71.12)
  and #1 IC12223_B(n_IC12183_G_1_D, CBD, SAB6, n_IC12159_D_O); // IC12223.B @(1440.18,109.22)
  and #1 IC12223_C(n_IC12184_G_1_D, CBD, n_IC12159_D_I0, SAB5); // IC12223.C @(1450.34,109.22)
  and #1 IC12224_A(n_IC12179_G_1_D, CBD, n_IC12161_C_O, n_IC12160_C_O); // IC12224.A @(1470.66,109.22)
  and #1 IC12224_B(n_IC12185_G_1_D, CBD, SAB6, n_IC12160_C_O); // IC12224.B @(1480.82,109.22)
  and #1 IC12224_C(n_IC12186_G_1_D, CBD, n_IC12161_A_O, n_IC12160_C_I1); // IC12224.C @(1490.98,109.22)
  and #1 IC12225_A(n_IC12180_G_1_D, CBD, n_IC12160_C_I1, SAB4); // IC12225.A @(1501.14,109.22)
  and #1 IC12225_B(n_IC12187_G_1_D, CBD, S2ABF, n_IC12162_A_I1); // IC12225.B @(1521.46,109.22)
  latch_d IC12226_G_1(.d(C_MA0), .c(C7M2), .q(CMA0)); // IC12226.G$1 @(820.42,342.9)
  latch_d IC12227_G_1(.d(C_MA3), .c(C7M2), .q(CMA3)); // IC12227.G$1 @(820.42,381)
  not #1 IC12228_A(n_IC12228_A_O, n_IC12228_A_I); // IC12228.A @(-1140.46,-134.62)
  and #1 IC12229_B(n_IC12229_B_O, n_IC12228_A_O, n_IC12229_B_I1); // IC12229.B @(-1117.6,-137.16)
  nor #1 IC12230_A(n_IC12230_A_O, n_IC12229_B_O, n_IC12230_A_I1); // IC12230.A @(-1087.12,-139.7)
  nor #1 IC12230_B(n_IC12230_A_I1, n_IC12230_A_O, cBPL1DAT); // IC12230.B @(-1087.12,-165.1)
  nor #1 IC12230_C(CBD, DWIN, n_IC12230_A_I1); // IC12230.C @(-1054.1,-162.56)
  not #1 IC12231_A(isPF1_n, isPF1); // IC12231.A @(-1092.2,-213.36)
  not #1 IC12231_B(n_IC12231_B_O, n_IC12231_B_I); // IC12231.B @(-995.68,-149.86)
  not #1 IC12231_C(isPF2_n, isPF2); // IC12231.C @(-1092.2,-223.52)
  not #1 IC12231_D(MBPB, n_IC12231_D_I); // IC12231.D @(-619.76,-111.76)
  not #1 IC12231_E(MBPA, n_IC12231_E_I); // IC12231.E @(-619.76,-137.16)
  and #1 IC12232_A(n_IC12232_A_O, n_IC12231_B_O, BRDRBLNK); // IC12232.A @(-972.82,-152.4)
  and #1 IC12232_B(CB2, CBD, C7M2); // IC12232.B @(-1026.16,-165.1)
  latch_d IC12233_G_1(.d(n_IC12233_G_1_D), .c(C7M2), .q(n_IC12231_B_I)); // IC12233.G$1 @(-1016,-147.32)
  latch_d IC12234_G_1(.d(CBD), .c(C7M1), .q(n_IC12233_G_1_D)); // IC12234.G$1 @(-1033.78,-147.32)
  latch_d IC12235_G_1(.d(n_IC12229_B_I1), .c(C7M1), .q(n_IC12235_G_1_Q)); // IC12235.G$1 @(-1178.56,-132.08)
  latch_d IC12236_G_1(.d(n_IC12235_G_1_Q), .c(C7M2), .q(n_IC12228_A_I)); // IC12236.G$1 @(-1160.78,-132.08)
  or #1 IC12237_A(CBL3, n_IC12229_B_I1, n_IC12232_A_O); // IC12237.A @(-952.5,-149.86)
  or #1 IC12237_B(n_IC12237_B_O, n_IC12237_B_I0, n_IC12237_B_I1); // IC12237.B @(-657.86,-111.76)
  tranif0 IC12238_nc(n_IC12229_B_I1, STOPDIW, EBKE); // IC12238.G$1 @(-1214.12,-134.62) SPDT
  tranif1 IC12238_no(n_IC12229_B_I1, CBL2, EBKE);
  tranif1 IC12239_C(cBPLCON1, CK1, n_IC12239_C_P_3); // IC12239.C @(-1651,-330.2)
  tranif1 IC12240_C(gnd, cBPLCON1, CK2); // IC12240.C @(-1651,-355.6)
  tranif1 IC12241_C(cBPL1DAT, CK1, n_IC12241_C_P_3); // IC12241.C @(-1612.9,-330.2)
  tranif1 IC12242_C(gnd, cBPL1DAT, CK2); // IC12242.C @(-1612.9,-355.6)
  not #1 IC12243_A(n_IC12243_A_O, n_IC12243_A_I); // IC12243.A @(-1518.92,-289.56)
  not #1 IC12243_B(n_IC12243_B_O, n_IC12243_B_I); // IC12243.B @(-1518.92,-345.44)
  nor #1 IC12244_A(n_IC12243_A_I, cBPL1DAT, n_IC12244_A_I1); // IC12244.A @(-1546.86,-289.56)
  nor #1 IC12244_B(n_IC12244_A_I1, n_IC12243_A_I, n_IC12244_B_I1); // IC12244.B @(-1546.86,-314.96)
  nor #1 IC12244_C(n_IC12244_C_O, n_IC12243_B_I, n_IC12244_C_I1); // IC12244.C @(-1546.86,-370.84)
  nor #1 IC12244_D(n_IC12243_B_I, cBPL1DAT, n_IC12244_C_O); // IC12244.D @(-1546.86,-345.44)
  latch_d IC12245_G_1(.d(n_IC12245_G_1_D), .c(C7M2), .q(isPF2)); // IC12245.G$1 @(-1445.26,-284.48)
  latch_d IC12246_G_1(.d(n_IC12243_A_O), .c(C7M1), .q(n_IC12246_G_1_Q)); // IC12246.G$1 @(-1498.6,-287.02)
  latch_d IC12247_G_1(.d(n_IC12243_B_O), .c(C7M1), .q(n_IC12247_G_1_Q)); // IC12247.G$1 @(-1498.6,-342.9)
  latch_d IC12248_G_1(.d(n_IC12248_G_1_D), .c(C7M2), .q(isPF1)); // IC12248.G$1 @(-1445.26,-340.36)
  and #1 IC12249_A(n_IC12245_G_1_D, isPLAYFIELD2, n_IC12246_G_1_Q); // IC12249.A @(-1465.58,-287.02)
  and #1 IC12249_B(n_IC12248_G_1_D, isPLAYFIELD1, n_IC12247_G_1_Q); // IC12249.B @(-1465.58,-342.9)
  and #1 IC12249_C(n_IC12244_B_I1, C7M2, n_IC12245_G_1_D); // IC12249.C @(-1579.88,-317.5)
  and #1 IC12249_D(n_IC12244_C_I1, C7M2, n_IC12248_G_1_D); // IC12249.D @(-1579.88,-373.38)
  not #1 IC12250_F(n_IC12250_F_O, HRES); // IC12250.F @(-1541.78,-73.66)
  not #1 IC12251_A(n_IC12251_A_O, S_HRES); // IC12251.A @(-1541.78,-86.36)
  and #1 IC12252_A(n_IC12252_A_O, n_IC12252_A_I0, n_IC12252_A_I1); // IC12252.A @(-1554.48,-238.76)
  and #1 IC12252_B(n_IC12252_B_O, n_IC12251_A_O, n_IC12252_B_I1); // IC12252.B @(-1554.48,-220.98)
  and #1 IC12253_A(n_IC12253_A_O, n_IC12252_A_I0, n_IC12253_A_I1); // IC12253.A @(-1554.48,-160.02)
  and #1 IC12253_C(n_IC12253_C_O, n_IC12251_A_O, n_IC12253_C_I1); // IC12253.C @(-1554.48,-142.24)
  and #1 IC12253_D(n_IC12252_A_I0, n_IC12251_A_O, n_IC12250_F_O); // IC12253.D @(-1564.64,-83.82)
  xor #1 IC12254_A(n_IC12254_A_O, H0, n_IC12254_A_I1); // IC12254.A @(-1587.5,-109.22)
  xor #1 IC12254_B(n_IC12254_B_O, H1, n_IC12254_B_I1); // IC12254.B @(-1587.5,-127)
  xor #1 IC12254_C(n_IC12253_C_I1, H2, n_IC12254_C_I1); // IC12254.C @(-1587.5,-144.78)
  xor #1 IC12254_D(n_IC12253_A_I1, H3, n_IC12254_D_I1); // IC12254.D @(-1587.5,-162.56)
  latch_d IC12255_G_1(.d(D0in), .c(cBPLCON1), .q(n_IC12254_A_I1)); // IC12255.G$1 @(-1635.76,-114.3)
  latch_d IC12256_G_1(.d(D1in), .c(cBPLCON1), .q(n_IC12254_B_I1)); // IC12256.G$1 @(-1635.76,-132.08)
  latch_d IC12257_G_1(.d(D2in), .c(cBPLCON1), .q(n_IC12254_C_I1)); // IC12257.G$1 @(-1635.76,-149.86)
  latch_d IC12258_G_1(.d(D3in), .c(cBPLCON1), .q(n_IC12254_D_I1)); // IC12258.G$1 @(-1635.76,-167.64)
  xor #1 IC12259_A(n_IC12252_A_I1, H3, n_IC12259_A_I1); // IC12259.A @(-1587.5,-241.3)
  xor #1 IC12259_B(n_IC12259_B_O, H0, n_IC12259_B_I1); // IC12259.B @(-1587.5,-187.96)
  xor #1 IC12259_C(n_IC12259_C_O, H1, n_IC12259_C_I1); // IC12259.C @(-1587.5,-205.74)
  xor #1 IC12259_D(n_IC12252_B_I1, H2, n_IC12259_D_I1); // IC12259.D @(-1587.5,-223.52)
  latch_d IC12260_G_1(.d(D4in), .c(cBPLCON1), .q(n_IC12259_B_I1)); // IC12260.G$1 @(-1635.76,-193.04)
  latch_d IC12261_G_1(.d(D5in), .c(cBPLCON1), .q(n_IC12259_C_I1)); // IC12261.G$1 @(-1635.76,-210.82)
  latch_d IC12262_G_1(.d(D6in), .c(cBPLCON1), .q(n_IC12259_D_I1)); // IC12262.G$1 @(-1635.76,-228.6)
  latch_d IC12263_G_1(.d(D7in), .c(cBPLCON1), .q(n_IC12259_A_I1)); // IC12263.G$1 @(-1635.76,-246.38)
  latch_d IC12264_G_1(.d(cBPL1DAT), .c(C7M1), .q(n_IC12264_G_1_Q)); // IC12264.G$1 @(-1478.28,-210.82)
  not #1 IC12265_A(n_IC12265_A_O, n_IC12264_G_1_Q); // IC12265.A @(-1457.96,-213.36)
  nor #1 IC12266_A(BPL_LDAT, C7M1, n_IC12265_A_O); // IC12266.A @(-1435.1,-210.82)
  and #1 IC12267_B(n_IC12267_B_O, isPF1, n_IC12267_B_I1); // IC12267.B @(-1163.32,-246.38)
  and #1 IC12267_C(n_IC12267_C_O, isPF2, n_IC12267_C_I1); // IC12267.C @(-1163.32,-266.7)
  and #1 IC12267_D(n_IC12267_D_O, isPF1, n_IC12267_D_I1); // IC12267.D @(-1163.32,-287.02)
  nor #1 IC12268_D(n_IC12268_D_O, S_HRES, HRES); // IC12268.D @(-1031.24,-322.58)
  not #1 IC12269_C(n_IC12267_B_I1, n_IC12269_C_I); // IC12269.C @(-1198.88,-248.92)
  not #1 IC12269_D(n_IC12267_C_I1, n_IC12269_D_I); // IC12269.D @(-1198.88,-269.24)
  not #1 IC12269_E(n_IC12267_D_I1, n_IC12269_E_I); // IC12269.E @(-1198.88,-289.56)
  not #1 IC12269_F(n_IC12269_F_O, n_IC12269_F_I); // IC12269.F @(-1198.88,-309.88)
  not #1 IC12270_A(n_IC12270_A_O, n_IC12270_A_I); // IC12270.A @(-1198.88,-330.2)
  not #1 IC12270_B(n_IC12270_B_O, n_IC12270_B_I); // IC12270.B @(-1198.88,-350.52)
  and #1 IC12271_B(n_IC12271_B_O, isPF2, n_IC12269_F_O); // IC12271.B @(-1163.32,-307.34)
  and #1 IC12271_C(n_IC12271_C_O, isPF1, n_IC12270_A_O); // IC12271.C @(-1163.32,-327.66)
  and #1 IC12271_D(n_IC12271_D_O, isPF2, n_IC12270_B_O); // IC12271.D @(-1163.32,-347.98)
  tranif1 IC12272_C(BPL6_SH, C7M2, n_IC12272_C_P_3); // IC12272.C @(-970.28,-358.14)
  tranif1 IC12273_C(BPL6_SH, gnd, C7M1); // IC12273.C @(-944.88,-363.22)
  tranif1 IC12274_C(BPL5_SH, C7M2, n_IC12274_C_P_3); // IC12274.C @(-970.28,-337.82)
  tranif1 IC12275_C(BPL5_SH, gnd, C7M1); // IC12275.C @(-944.88,-342.9)
  tranif1 IC12276_C(BPL4_SH, C7M2, n_IC12276_C_P_3); // IC12276.C @(-970.28,-317.5)
  tranif1 IC12277_C(BPL4_SH, gnd, C7M1); // IC12277.C @(-944.88,-322.58)
  tranif1 IC12278_C(BPL3_SH, C7M2, n_IC12278_C_P_3); // IC12278.C @(-970.28,-297.18)
  tranif1 IC12279_C(BPL3_SH, gnd, C7M1); // IC12279.C @(-944.88,-302.26)
  tranif1 IC12280_C(BPL2_SH, C7M2, n_IC12280_C_P_3); // IC12280.C @(-970.28,-276.86)
  tranif1 IC12281_C(BPL2_SH, gnd, C7M1); // IC12281.C @(-944.88,-281.94)
  tranif1 IC12282_C(BPL1_SH, C7M2, n_IC12282_C_P_3); // IC12282.C @(-970.28,-256.54)
  tranif1 IC12283_C(BPL1_SH, gnd, C7M1); // IC12283.C @(-944.88,-261.62)
  or #1 IC12284_B(n_IC12269_D_I, n_IC12269_C_I, n_IC12284_B_I1); // IC12284.B @(-1214.12,-259.08)
  or #1 IC12284_C(n_IC12269_E_I, n_IC12269_D_I, n_IC12284_C_I1); // IC12284.C @(-1216.66,-279.4)
  or #1 IC12284_D(n_IC12269_F_I, n_IC12269_E_I, n_IC12284_D_I1); // IC12284.D @(-1219.2,-299.72)
  dec3to8 IC12285_A(.a(BPUC0), .b(BPUC1), .c(BPUC2), .g1(vcc), .g2a_n(gnd), .g2b_n(gnd), .y0(n_IC12269_C_I), .y1(n_IC12284_B_I1), .y2(n_IC12284_C_I1), .y3(n_IC12284_D_I1), .y4(n_IC12285_A_Y4), .y5(n_IC12285_A_Y5), .y6(n_IC12285_A_Y6), .y7(n_IC12285_A_Y7)); // IC12285.A @(-1257.3,-289.56)
  or #1 IC12286_A(n_IC12270_A_I, n_IC12269_F_I, n_IC12285_A_Y4); // IC12286.A @(-1221.74,-320.04)
  or #1 IC12286_B(n_IC12270_B_I, n_IC12270_A_I, n_IC12285_A_Y5); // IC12286.B @(-1224.28,-340.36)
  tranif1 IC12287_C(C7M2, BPL6_LD, n_IC12287_C_P_3); // IC12287.C @(-1130.3,-358.14)
  tranif1 IC12288_C(C7M2, BPL5_LD, n_IC12288_C_P_3); // IC12288.C @(-1130.3,-337.82)
  tranif1 IC12289_C(gnd, BPL5_LD, C7M1); // IC12289.C @(-1104.9,-342.9)
  tranif1 IC12290_C(C7M2, BPL4_LD, n_IC12290_C_P_3); // IC12290.C @(-1130.3,-317.5)
  tranif1 IC12291_C(gnd, BPL4_LD, C7M1); // IC12291.C @(-1104.9,-322.58)
  tranif1 IC12292_C(C7M2, BPL3_LD, n_IC12292_C_P_3); // IC12292.C @(-1130.3,-297.18)
  tranif1 IC12293_C(gnd, BPL3_LD, C7M1); // IC12293.C @(-1104.9,-302.26)
  tranif1 IC12294_C(C7M2, BPL2_LD, n_IC12294_C_P_3); // IC12294.C @(-1130.3,-276.86)
  tranif1 IC12295_C(gnd, BPL2_LD, C7M1); // IC12295.C @(-1104.9,-281.94)
  tranif1 IC12296_C(C7M2, BPL1_LD, n_IC12296_C_P_3); // IC12296.C @(-1130.3,-256.54)
  tranif1 IC12297_C(gnd, BPL1_LD, C7M1); // IC12297.C @(-1104.9,-261.62)
  tranif1 IC12298_C(gnd, BPL6_LD, C7M1); // IC12298.C @(-1104.9,-363.22)
  and #1 IC12299_A(n_IC12299_A_O, isPF1_n, S_HRES); // IC12299.A @(-1003.3,-246.38)
  and #1 IC12299_B(n_IC12299_B_O, isPF2_n, S_HRES); // IC12299.B @(-1003.3,-266.7)
  and #1 IC12299_C(n_IC12299_C_O, isPF1_n, HRES); // IC12299.C @(-1003.3,-287.02)
  and #1 IC12299_D(n_IC12299_D_O, isPF2_n, HRES); // IC12299.D @(-1003.3,-307.34)
  and #1 IC12300_A(n_IC12300_A_O, n_IC12268_D_O, isPF2_n); // IC12300.A @(-1003.3,-347.98)
  and #1 IC12300_B(n_IC12300_B_O, isPF1_n, n_IC12268_D_O); // IC12300.B @(-1003.3,-327.66)
  latch_d IC12301_G_1(.d(D0in), .c(cBPL5DAT), .q(n_IC12301_G_1_Q)); // IC12301.G$1 @(142.24,-447.04)
  latch_d IC12302_G_1(.d(n_IC12301_G_1_Q), .c(BPL_LDAT), .q(n_IC12302_G_1_Q)); // IC12302.G$1 @(160.02,-447.04)
  tranif1 IC12303_C(n_IC12302_G_1_Q, n_IC12303_C_P_2, BPL5_LD); // IC12303.C @(180.34,-447.04)
  bufif1 (strong0, pull1) IC12304_C(n_IC12303_C_P_2, gnd, BPL5_SH); // IC12304.C @(205.74,-447.04)
  latch_d IC12305_G_1(.d(n_IC12303_C_P_2), .c(vcc), .q(n_IC12305_G_1_Q)); // IC12305.G$1 @(195.58,-462.28)
  latch_d IC12306_G_1(.d(n_IC12305_G_1_Q), .c(C7M1), .q(n_IC12304__bpl5dat_1_C_P_2)); // IC12306.G$1 @(195.58,-480.06) (clock C7M2 as drawn, see fixups)
  latch_d IC12307_G_1(.d(D0in), .c(cBPL3DAT), .q(n_IC12307_G_1_Q)); // IC12307.G$1 @(-416.56,-447.04)
  latch_d IC12308_G_1(.d(n_IC12307_G_1_Q), .c(BPL_LDAT), .q(n_IC12308_G_1_Q)); // IC12308.G$1 @(-398.78,-447.04)
  tranif1 IC12309_C(n_IC12308_G_1_Q, n_IC12309_C_P_2, BPL3_LD); // IC12309.C @(-370.84,-457.2)
  bufif1 (strong0, pull1) IC12310_C(n_IC12309_C_P_2, gnd, BPL5_SH); // IC12310.C @(-350.52,-457.2)
  bufif1 (strong0, pull1) IC12311_C(n_IC12309_C_P_2, gnd, BPL3_SH); // IC12311.C @(-330.2,-457.2)
  latch_d IC12312_G_1(.d(n_IC12309_C_P_2), .c(vcc), .q(n_IC12312_G_1_Q)); // IC12312.G$1 @(-375.92,-480.06)
  latch_d IC12313_G_1(.d(n_IC12312_G_1_Q), .c(C7M1), .q(n_IC12311__bpl3_c0_7_C_P_1)); // IC12313.G$1 @(-375.92,-497.84) (clock C7M2 as drawn, see fixups)
  latch_d IC12314_G_1(.d(D1in), .c(cBPL3DAT), .q(n_IC12314_G_1_Q)); // IC12314.G$1 @(-281.94,-447.04)
  latch_d IC12315_G_1(.d(n_IC12314_G_1_Q), .c(BPL_LDAT), .q(n_IC12315_G_1_Q)); // IC12315.G$1 @(-264.16,-447.04)
  tranif1 IC12316_C(n_IC12315_G_1_Q, n_IC12316_C_P_2, BPL3_LD); // IC12316.C @(-236.22,-457.2)
  bufif1 (strong0, pull1) IC12317_C(n_IC12316_C_P_2, n_IC12311__bpl3_c0_7_C_P_1, BPL5_SH); // IC12317.C @(-215.9,-457.2)
  bufif1 (strong0, pull1) IC12318_C(n_IC12316_C_P_2, gnd, BPL3_SH); // IC12318.C @(-195.58,-457.2)
  latch_d IC12319_G_1(.d(n_IC12316_C_P_2), .c(vcc), .q(n_IC12319_G_1_Q)); // IC12319.G$1 @(-241.3,-480.06)
  latch_d IC12320_G_1(.d(n_IC12319_G_1_Q), .c(C7M1), .q(n_IC12310__bpl3_c0_7_C_P_1)); // IC12320.G$1 @(-241.3,-497.84) (clock C7M2 as drawn, see fixups)
  latch_d IC12321_G_1(.d(D0in), .c(cBPL2DAT), .q(n_IC12321_G_1_Q)); // IC12321.G$1 @(-1041.4,-469.9)
  latch_d IC12322_G_1(.d(n_IC12321_G_1_Q), .c(BPL_LDAT), .q(n_IC12322_G_1_Q)); // IC12322.G$1 @(-1023.62,-469.9)
  tranif1 IC12323_C(n_IC12322_G_1_Q, n_IC12323_C_P_2, BPL2_LD); // IC12323.C @(-995.68,-480.06)
  bufif1 (strong0, pull1) IC12324_C(n_IC12323_C_P_2, gnd, BPL6_SH); // IC12324.C @(-975.36,-480.06)
  bufif1 (strong0, pull1) IC12325_C(n_IC12323_C_P_2, gnd, BPL4_SH); // IC12325.C @(-955.04,-480.06)
  bufif1 (strong0, pull1) IC12326_C(n_IC12323_C_P_2, gnd, BPL2_SH); // IC12326.C @(-934.72,-480.06)
  latch_d IC12327_G_1(.d(n_IC12323_C_P_2), .c(vcc), .q(n_IC12327_G_1_Q)); // IC12327.G$1 @(-1000.76,-502.92)
  latch_d IC12328_G_1(.d(n_IC12327_G_1_Q), .c(C7M1), .q(n_IC12326__bpl2_c0_3_C_P_1)); // IC12328.G$1 @(-1000.76,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12329_G_1(.d(D1in), .c(cBPL2DAT), .q(n_IC12329_G_1_Q)); // IC12329.G$1 @(-886.46,-469.9)
  latch_d IC12330_G_1(.d(n_IC12329_G_1_Q), .c(BPL_LDAT), .q(n_IC12330_G_1_Q)); // IC12330.G$1 @(-868.68,-469.9)
  tranif1 IC12331_C(n_IC12330_G_1_Q, n_IC12331_C_P_2, BPL2_LD); // IC12331.C @(-840.74,-480.06)
  bufif1 (strong0, pull1) IC12332_C(n_IC12331_C_P_2, n_IC12326__bpl2_c0_3_C_P_1, BPL6_SH); // IC12332.C @(-820.42,-480.06)
  bufif1 (strong0, pull1) IC12333_C(n_IC12331_C_P_2, gnd, BPL4_SH); // IC12333.C @(-800.1,-480.06)
  bufif1 (strong0, pull1) IC12334_C(n_IC12331_C_P_2, gnd, BPL2_SH); // IC12334.C @(-779.78,-480.06)
  latch_d IC12335_G_1(.d(n_IC12331_C_P_2), .c(vcc), .q(n_IC12335_G_1_Q)); // IC12335.G$1 @(-845.82,-502.92)
  latch_d IC12336_G_1(.d(n_IC12335_G_1_Q), .c(C7M1), .q(n_IC12334__bpl2_c1_3_C_P_1)); // IC12336.G$1 @(-845.82,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12337_G_1(.d(D2in), .c(cBPL2DAT), .q(n_IC12337_G_1_Q)); // IC12337.G$1 @(-731.52,-469.9)
  latch_d IC12338_G_1(.d(n_IC12337_G_1_Q), .c(BPL_LDAT), .q(n_IC12338_G_1_Q)); // IC12338.G$1 @(-713.74,-469.9)
  tranif1 IC12339_C(n_IC12338_G_1_Q, n_IC12339_C_P_2, BPL2_LD); // IC12339.C @(-685.8,-480.06)
  bufif1 (strong0, pull1) IC12340_C(n_IC12339_C_P_2, n_IC12334__bpl2_c1_3_C_P_1, BPL6_SH); // IC12340.C @(-665.48,-480.06)
  bufif1 (strong0, pull1) IC12341_C(n_IC12339_C_P_2, n_IC12326__bpl2_c0_3_C_P_1, BPL4_SH); // IC12341.C @(-645.16,-480.06)
  bufif1 (strong0, pull1) IC12342_C(n_IC12339_C_P_2, gnd, BPL2_SH); // IC12342.C @(-624.84,-480.06)
  latch_d IC12343_G_1(.d(n_IC12339_C_P_2), .c(vcc), .q(n_IC12343_G_1_Q)); // IC12343.G$1 @(-690.88,-502.92)
  latch_d IC12344_G_1(.d(n_IC12343_G_1_Q), .c(C7M1), .q(n_IC12325__bpl2_c0_3_C_P_1)); // IC12344.G$1 @(-690.88,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12345_G_1(.d(D3in), .c(cBPL2DAT), .q(n_IC12345_G_1_Q)); // IC12345.G$1 @(-576.58,-469.9)
  latch_d IC12346_G_1(.d(n_IC12345_G_1_Q), .c(BPL_LDAT), .q(n_IC12346_G_1_Q)); // IC12346.G$1 @(-558.8,-469.9)
  tranif1 IC12347_C(n_IC12346_G_1_Q, n_IC12347_C_P_2, BPL2_LD); // IC12347.C @(-530.86,-480.06)
  bufif1 (strong0, pull1) IC12348_C(n_IC12347_C_P_2, n_IC12325__bpl2_c0_3_C_P_1, BPL6_SH); // IC12348.C @(-510.54,-480.06)
  bufif1 (strong0, pull1) IC12349_C(n_IC12347_C_P_2, n_IC12334__bpl2_c1_3_C_P_1, BPL4_SH); // IC12349.C @(-490.22,-480.06)
  bufif1 (strong0, pull1) IC12350_C(n_IC12347_C_P_2, gnd, BPL2_SH); // IC12350.C @(-469.9,-480.06)
  latch_d IC12351_G_1(.d(n_IC12347_C_P_2), .c(vcc), .q(n_IC12351_G_1_Q)); // IC12351.G$1 @(-535.94,-502.92)
  latch_d IC12352_G_1(.d(n_IC12351_G_1_Q), .c(C7M1), .q(n_IC12324__bpl2_c0_3_C_P_1)); // IC12352.G$1 @(-535.94,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12353_G_1(.d(D0in), .c(cBPLCON3), .q(n_IC12353_G_1_Q)); // IC12353.G$1 @(-1353.82,-172.72)
  and #1 IC12354_A(EXTBLKEN, n_IC12353_G_1_Q, ENBPLCN3); // IC12354.A @(-1328.42,-177.8)
  latch_d IC12355_G_1(.d(D0in), .c(cBPLCON0), .q(ENBPLCN3)); // IC12355.G$1 @(-1353.82,-276.86)
  latch_d IC12356_G_1(.d(D0in), .c(cBPLCON2), .q(n_PF1P0_true)); // IC12356.G$1 @(-711.2,-233.68) (pin relabelled, see fixups)
  latch_d IC12357_G_1(.d(D6in), .c(cCLXCON), .q(n_IC12357_G_1_Q)); // IC12357.G$1 @(-828.04,-243.84)
  latch_d IC12358_G_1(.d(n_IC12357_G_1_Q), .c(C7M2), .q(ENBP1)); // IC12358.G$1 @(-810.26,-243.84)
  latch_d IC12359_G_1(.d(D0in), .c(cCLXCON), .q(n_IC12359_G_1_Q)); // IC12359.G$1 @(-828.04,-121.92)
  latch_d IC12360_G_1(.d(n_IC12359_G_1_Q), .c(C7M2), .q(n_IC12360_G_1_Q)); // IC12360.G$1 @(-810.26,-121.92)
  latch_d IC12361_G_1(.d(D12in), .c(cCLXCON), .q(n_IC12361_G_1_Q)); // IC12361.G$1 @(-828.04,-322.58)
  latch_d IC12362_G_1(.d(n_IC12361_G_1_Q), .c(C7M2), .q(S1E)); // IC12362.G$1 @(-810.26,-322.58)
  latch_d IC12363_G_1(.d(EXTBLKEN), .c(CAS1), .q(EBKE)); // IC12363.G$1 @(-1216.66,-172.72)
  latch_d IC12364_G_1(.d(LONGSTR), .c(CBL3), .q(n_IC12364_G_1_Q)); // IC12364.G$1 @(-1168.4,73.66)
  latch_d IC12365_G_1(.d(n_IC12364_G_1_Q), .c(C7M1), .q(LSTR)); // IC12365.G$1 @(-1168.4,55.88)
  latch_d IC12366_G_1(.d(D0in), .c(cBPL1DAT), .q(n_IC12366_G_1_Q)); // IC12366.G$1 @(-1666.24,-469.9)
  latch_d IC12367_G_1(.d(n_IC12366_G_1_Q), .c(BPL_LDAT), .q(n_IC12367_G_1_Q)); // IC12367.G$1 @(-1648.46,-469.9)
  tranif1 IC12368_C(n_IC12367_G_1_Q, n_IC12368_C_P_2, BPL1_LD); // IC12368.C @(-1620.52,-480.06)
  bufif1 (strong0, pull1) IC12369_C(n_IC12368_C_P_2, gnd, BPL5_SH); // IC12369.C @(-1600.2,-480.06)
  bufif1 (strong0, pull1) IC12370_C(n_IC12368_C_P_2, gnd, BPL3_SH); // IC12370.C @(-1579.88,-480.06)
  bufif1 (strong0, pull1) IC12371_C(n_IC12368_C_P_2, gnd, BPL1_SH); // IC12371.C @(-1559.56,-480.06)
  latch_d IC12372_G_1(.d(n_IC12368_C_P_2), .c(vcc), .q(n_IC12372_G_1_Q)); // IC12372.G$1 @(-1625.6,-502.92)
  latch_d IC12373_G_1(.d(n_IC12372_G_1_Q), .c(C7M1), .q(n_IC12371__bpl1_c0_3_C_P_1)); // IC12373.G$1 @(-1625.6,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12374_G_1(.d(D1in), .c(cBPL1DAT), .q(n_IC12374_G_1_Q)); // IC12374.G$1 @(-1511.3,-469.9)
  latch_d IC12375_G_1(.d(n_IC12374_G_1_Q), .c(BPL_LDAT), .q(n_IC12375_G_1_Q)); // IC12375.G$1 @(-1493.52,-469.9)
  tranif1 IC12376_C(n_IC12375_G_1_Q, n_IC12376_C_P_2, BPL1_LD); // IC12376.C @(-1465.58,-480.06)
  bufif1 (strong0, pull1) IC12377_C(n_IC12376_C_P_2, n_IC12371__bpl1_c0_3_C_P_1, BPL5_SH); // IC12377.C @(-1445.26,-480.06)
  bufif1 (strong0, pull1) IC12378_C(n_IC12376_C_P_2, gnd, BPL3_SH); // IC12378.C @(-1424.94,-480.06)
  bufif1 (strong0, pull1) IC12379_C(n_IC12376_C_P_2, gnd, BPL1_SH); // IC12379.C @(-1404.62,-480.06)
  latch_d IC12380_G_1(.d(n_IC12376_C_P_2), .c(vcc), .q(n_IC12380_G_1_Q)); // IC12380.G$1 @(-1470.66,-502.92)
  latch_d IC12381_G_1(.d(n_IC12380_G_1_Q), .c(C7M1), .q(n_IC12379__bpl1_c1_3_C_P_1)); // IC12381.G$1 @(-1470.66,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12382_G_1(.d(D2in), .c(cBPL1DAT), .q(n_IC12382_G_1_Q)); // IC12382.G$1 @(-1356.36,-469.9)
  latch_d IC12383_G_1(.d(n_IC12382_G_1_Q), .c(BPL_LDAT), .q(n_IC12383_G_1_Q)); // IC12383.G$1 @(-1338.58,-469.9)
  tranif1 IC12384_C(n_IC12383_G_1_Q, n_IC12384_C_P_2, BPL1_LD); // IC12384.C @(-1310.64,-480.06)
  bufif1 (strong0, pull1) IC12385_C(n_IC12384_C_P_2, n_IC12379__bpl1_c1_3_C_P_1, BPL5_SH); // IC12385.C @(-1290.32,-480.06)
  bufif1 (strong0, pull1) IC12386_C(n_IC12384_C_P_2, n_IC12371__bpl1_c0_3_C_P_1, BPL3_SH); // IC12386.C @(-1270,-480.06)
  bufif1 (strong0, pull1) IC12387_C(n_IC12384_C_P_2, gnd, BPL1_SH); // IC12387.C @(-1249.68,-480.06)
  latch_d IC12388_G_1(.d(n_IC12384_C_P_2), .c(vcc), .q(n_IC12388_G_1_Q)); // IC12388.G$1 @(-1315.72,-502.92)
  latch_d IC12389_G_1(.d(n_IC12388_G_1_Q), .c(C7M1), .q(n_IC12370__bpl1_c0_3_C_P_1)); // IC12389.G$1 @(-1315.72,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12390_G_1(.d(D3in), .c(cBPL1DAT), .q(n_IC12390_G_1_Q)); // IC12390.G$1 @(-1201.42,-469.9)
  latch_d IC12391_G_1(.d(n_IC12390_G_1_Q), .c(BPL_LDAT), .q(n_IC12391_G_1_Q)); // IC12391.G$1 @(-1183.64,-469.9)
  tranif1 IC12392_C(n_IC12391_G_1_Q, n_IC12392_C_P_2, BPL1_LD); // IC12392.C @(-1155.7,-480.06)
  bufif1 (strong0, pull1) IC12393_C(n_IC12392_C_P_2, n_IC12370__bpl1_c0_3_C_P_1, BPL5_SH); // IC12393.C @(-1135.38,-480.06)
  bufif1 (strong0, pull1) IC12394_C(n_IC12392_C_P_2, n_IC12379__bpl1_c1_3_C_P_1, BPL3_SH); // IC12394.C @(-1115.06,-480.06)
  bufif1 (strong0, pull1) IC12395_C(n_IC12392_C_P_2, gnd, BPL1_SH); // IC12395.C @(-1094.74,-480.06)
  latch_d IC12396_G_1(.d(n_IC12392_C_P_2), .c(vcc), .q(n_IC12396_G_1_Q)); // IC12396.G$1 @(-1160.78,-502.92)
  latch_d IC12397_G_1(.d(n_IC12396_G_1_Q), .c(C7M1), .q(n_IC12369__bpl1_c0_3_C_P_1)); // IC12397.G$1 @(-1160.78,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12398_G_1(.d(D0in), .c(cBPL4DAT), .q(n_IC12398_G_1_Q)); // IC12398.G$1 @(-142.24,-447.04)
  latch_d IC12399_G_1(.d(n_IC12398_G_1_Q), .c(BPL_LDAT), .q(n_IC12399_G_1_Q)); // IC12399.G$1 @(-124.46,-447.04)
  tranif1 IC12400_C(n_IC12399_G_1_Q, n_IC12400_C_P_2, BPL4_LD); // IC12400.C @(-96.52,-457.2)
  bufif1 (strong0, pull1) IC12401_C(n_IC12400_C_P_2, gnd, BPL6_SH); // IC12401.C @(-76.2,-457.2)
  bufif1 (strong0, pull1) IC12402_C(n_IC12400_C_P_2, gnd, BPL4_SH); // IC12402.C @(-55.88,-457.2)
  latch_d IC12403_G_1(.d(n_IC12400_C_P_2), .c(vcc), .q(n_IC12403_G_1_Q)); // IC12403.G$1 @(-101.6,-480.06)
  latch_d IC12404_G_1(.d(n_IC12403_G_1_Q), .c(C7M1), .q(n_IC12402__bpl4_c0_7_C_P_1)); // IC12404.G$1 @(-101.6,-497.84) (clock C7M2 as drawn, see fixups)
  latch_d IC12405_G_1(.d(D1in), .c(cBPL4DAT), .q(n_IC12405_G_1_Q)); // IC12405.G$1 @(-7.62,-447.04)
  latch_d IC12406_G_1(.d(n_IC12405_G_1_Q), .c(BPL_LDAT), .q(n_IC12406_G_1_Q)); // IC12406.G$1 @(10.16,-447.04)
  tranif1 IC12407_C(n_IC12406_G_1_Q, n_IC12407_C_P_2, BPL4_LD); // IC12407.C @(38.1,-457.2)
  bufif1 (strong0, pull1) IC12408_C(n_IC12407_C_P_2, n_IC12402__bpl4_c0_7_C_P_1, BPL6_SH); // IC12408.C @(58.42,-457.2)
  bufif1 (strong0, pull1) IC12409_C(n_IC12407_C_P_2, gnd, BPL4_SH); // IC12409.C @(78.74,-457.2)
  latch_d IC12410_G_1(.d(n_IC12407_C_P_2), .c(vcc), .q(n_IC12410_G_1_Q)); // IC12410.G$1 @(33.02,-480.06)
  latch_d IC12411_G_1(.d(n_IC12410_G_1_Q), .c(C7M1), .q(n_IC12401__bpl4_c0_7_C_P_1)); // IC12411.G$1 @(33.02,-497.84) (clock C7M2 as drawn, see fixups)
  latch_d IC12412_G_1(.d(D0in), .c(cBPL6DAT), .q(n_IC12412_G_1_Q)); // IC12412.G$1 @(269.24,-447.04)
  latch_d IC12413_G_1(.d(n_IC12412_G_1_Q), .c(BPL_LDAT), .q(n_IC12413_G_1_Q)); // IC12413.G$1 @(287.02,-447.04)
  tranif1 IC12414_C(n_IC12413_G_1_Q, n_IC12414_C_P_2, BPL6_LD); // IC12414.C @(307.34,-447.04)
  bufif1 (strong0, pull1) IC12415_C(n_IC12414_C_P_2, gnd, BPL6_SH); // IC12415.C @(332.74,-447.04)
  latch_d IC12416_G_1(.d(n_IC12414_C_P_2), .c(vcc), .q(n_IC12416_G_1_Q)); // IC12416.G$1 @(322.58,-462.28)
  latch_d IC12417_G_1(.d(n_IC12416_G_1_Q), .c(C7M1), .q(n_IC12415__bpl6dat_1_C_P_2)); // IC12417.G$1 @(322.58,-480.06) (clock C7M2 as drawn, see fixups)
  nor #1 IC12418_A(isPLAYFIELD2, n_IC12259_B_O, n_IC12259_C_O, n_IC12252_B_O, n_IC12252_A_O); // IC12418.A @(-1531.62,-213.36)
  nor #1 IC12418_B(isPLAYFIELD1, n_IC12254_A_O, n_IC12254_B_O, n_IC12253_C_O, n_IC12253_A_O); // IC12418.B @(-1531.62,-134.62)
  xor #1 IC12419_A(MVBP1, n_IC12360_G_1_Q, B1_Q15); // IC12419.A @(-789.94,-127)
  not #1 IC12420_A(n_IC12420_A_O, DPF); // IC12420.A @(-665.48,-152.4)
  and #1 IC12421_B(n_IC12237_B_I1, n_IC12421_B_I0, n_IC12420_A_O); // IC12421.B @(-668.02,-124.46)
  or #1 IC12422_C(n_IC12421_B_I0, n_IC12422_C_I0, n_IC12422_C_I1, n_IC12422_C_I2); // IC12422.C @(-680.72,-137.16)
  and #1 IC12423_A(n_IC12422_C_I1, ENBP4, MVBP4); // IC12423.A @(-721.36,-152.4)
  and #1 IC12423_C(n_IC12423_C_O, ENBP5, MVBP5); // IC12423.C @(-721.36,-167.64)
  and #1 IC12423_D(n_IC12422_C_I2, ENBP6, MVBP6); // IC12423.D @(-721.36,-182.88)
  and #1 IC12424_B(n_IC12424_B_O, ENBP1, MVBP1); // IC12424.B @(-721.36,-106.68)
  and #1 IC12424_C(n_IC12422_C_I0, ENBP2, MVBP2); // IC12424.C @(-721.36,-121.92)
  and #1 IC12424_D(n_IC12424_D_O, ENBP3, MVBP3); // IC12424.D @(-721.36,-137.16)
  latch_d IC12425_G_1(.d(n_IC12421_B_I0), .c(C7M1), .q(n_IC12231_E_I)); // IC12425.G$1 @(-640.08,-139.7)
  latch_d IC12426_G_1(.d(n_IC12237_B_O), .c(C7M1), .q(n_IC12231_D_I)); // IC12426.G$1 @(-640.08,-114.3)
  or #1 IC12427_C(n_IC12237_B_I0, n_IC12424_B_O, n_IC12424_D_O, n_IC12423_C_O); // IC12427.C @(-680.72,-109.22)
  latch_d IC12428_G_1(.d(D0in), .c(cSPR0POS), .q(n_IC12428_G_1_Q)); // IC12428.G$1 @(-269.24,810.26)
  xor #1 IC12429_C(n_IC12429_C_O, H1, n_IC12428_G_1_Q); // IC12429.C @(-248.92,815.34)
  latch_d IC12430_G_1(.d(isSPR0), .c(C7M2), .q(is_SPR0)); // IC12430.G$1 @(-220.98,581.66) (clock CAS2 as drawn, see fixups)
  nor #1 IC12431_B(n_IC12431_B_O, cSPR0DATA, n_IC12431_B_I1); // IC12431.B @(-248.92,622.3)
  nor #1 IC12431_C(n_IC12431_B_I1, n_IC12431_B_O, cSPR0CTL); // IC12431.C @(-248.92,596.9)
  latch_d IC12432_G_1(.d(D0in), .c(cSPR0CTL), .q(n_IC12432_G_1_Q)); // IC12432.G$1 @(-269.24,645.16)
  xor #1 IC12433_A(n_IC12433_A_O, H0, n_IC12432_G_1_Q); // IC12433.A @(-248.92,650.24)
  tranif1 IC12434_C(CK1, cSPR0DATA, n_IC12434_C_P_3); // IC12434.C @(-259.08,441.96)
  tranif1 IC12435_C(cSPR0DATA, gnd, CK2); // IC12435.C @(-259.08,416.56)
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
  latch_d IC12456_G_1(.d(n_IC12456_G_1_D), .c(C7M1), .q(n_IC12456_G_1_Q)); // IC12456.G$1 @(-510.54,233.68)
  latch_d IC12457_G_1(.d(n_IC12456_G_1_Q), .c(C7M2), .q(n_IC12457_G_1_Q)); // IC12457.G$1 @(-510.54,215.9)
  latch_d IC12458_G_1(.d(D0in), .c(cSPR4DATA), .q(n_IC12458_G_1_Q)); // IC12458.G$1 @(-525.78,269.24)
  tranif0 IC12459_nc(n_IC12456_G_1_D, gnd, is_SPR4); // IC12459.G$1 @(-513.08,254) SPDT
  tranif1 IC12459_no(n_IC12456_G_1_D, n_IC12458_G_1_Q, is_SPR4);
  latch_d IC12460_G_1(.d(n_IC12460_G_1_D), .c(C7M1), .q(n_IC12460_G_1_Q)); // IC12460.G$1 @(-429.26,233.68)
  latch_d IC12461_G_1(.d(n_IC12460_G_1_Q), .c(C7M2), .q(n_IC12461_G_1_Q)); // IC12461.G$1 @(-429.26,215.9)
  latch_d IC12462_G_1(.d(D0in), .c(cSPR4DATB), .q(n_IC12462_G_1_Q)); // IC12462.G$1 @(-444.5,269.24)
  tranif0 IC12463_nc(n_IC12460_G_1_D, gnd, is_SPR4); // IC12463.G$1 @(-431.8,254) SPDT
  tranif1 IC12463_no(n_IC12460_G_1_D, n_IC12462_G_1_Q, is_SPR4);
  tranif0 IC12464_nc(S3_BG, S3_B14, S3C4); // IC12464.G$1 @(238.76,58.42) SPDT
  tranif1 IC12464_no(S3_BG, S3_B15, S3C4);
  latch_d IC12465_G_1(.d(S3_B14), .c(C7M1), .q(n_IC12465_G_1_Q)); // IC12465.G$1 @(193.04,33.02)
  latch_d IC12466_G_1(.d(n_IC12465_G_1_Q), .c(C7M2), .q(n_IC12466_G_1_Q)); // IC12466.G$1 @(210.82,33.02)
  tranif0 IC12467_nc(S3_BF, S3_B15, S3C4); // IC12467.G$1 @(238.76,33.02) SPDT
  tranif1 IC12467_no(S3_BF, n_IC12466_G_1_Q, S3C4);
  tranif0 IC12468_nc(S3_AG, S3_A14, S3C4); // IC12468.G$1 @(238.76,104.14) SPDT
  tranif1 IC12468_no(S3_AG, S3_A15, S3C4);
  latch_d IC12469_G_1(.d(S3_A14), .c(C7M1), .q(n_IC12469_G_1_Q)); // IC12469.G$1 @(193.04,78.74)
  latch_d IC12470_G_1(.d(n_IC12469_G_1_Q), .c(C7M2), .q(n_IC12470_G_1_Q)); // IC12470.G$1 @(210.82,78.74)
  tranif0 IC12471_nc(S3_AF, S3_A15, S3C4); // IC12471.G$1 @(238.76,78.74) SPDT
  tranif1 IC12471_no(S3_AF, n_IC12470_G_1_Q, S3C4);
  or #1 IC12472_A(S6_O15, S6_A15, S6_B15); // IC12472.A @(185.42,378.46)
  or #1 IC12472_B(n_IC12472_B_O, S6_O15, n_IC12472_B_I1); // IC12472.B @(314.96,368.3)
  or #1 IC12472_C(S7_O15, S7_A15, S7_B15); // IC12472.C @(185.42,363.22)
  or #1 IC12472_D(S4_O15, S4_A15, S4_B15); // IC12472.D @(185.42,347.98)
  latch_d IC12473_G_1(.d(n_IC12472_B_O), .c(C7M1), .q(S76C)); // IC12473.G$1 @(332.74,370.84)
  latch_d IC12474_G_1(.d(n_IC12474_G_1_D), .c(C7M1), .q(S54C)); // IC12474.G$1 @(332.74,340.36)
  latch_d IC12475_G_1(.d(n_IC12475_G_1_D), .c(C7M1), .q(S32C)); // IC12475.G$1 @(332.74,317.5)
  latch_d IC12476_G_1(.d(n_IC12476_G_1_D), .c(C7M1), .q(S10C)); // IC12476.G$1 @(332.74,294.64)
  tranif0 IC12477_nc(SB7, S7_B15, S_HRES); // IC12477.G$1 @(347.98,60.96) SPDT
  tranif1 IC12477_no(SB7, S3_BG, S_HRES);
  tranif0 IC12478_nc(SA7, S7_A15, S_HRES); // IC12478.G$1 @(347.98,106.68) SPDT
  tranif1 IC12478_no(SA7, S3_AG, S_HRES);
  tranif0 IC12479_nc(SB6, S6_B15, S_HRES); // IC12479.G$1 @(347.98,142.24) SPDT
  tranif1 IC12479_no(SB6, S2_BG, S_HRES);
  tranif0 IC12480_nc(SA6, S6_A15, S_HRES); // IC12480.G$1 @(347.98,167.64) SPDT
  tranif1 IC12480_no(SA6, S2_AG, S_HRES);
  tranif0 IC12481_nc(SB5, S5_B15, S_HRES); // IC12481.G$1 @(347.98,193.04) SPDT
  tranif1 IC12481_no(SB5, S1_BG, S_HRES);
  tranif0 IC12482_nc(SA5, S5_A15, S_HRES); // IC12482.G$1 @(347.98,218.44) SPDT
  tranif1 IC12482_no(SA5, S1_AG, S_HRES);
  tranif0 IC12483_nc(SB4, S4_B15, S_HRES); // IC12483.G$1 @(347.98,243.84) SPDT
  tranif1 IC12483_no(SB4, S0_BG, S_HRES);
  tranif0 IC12484_nc(SA4, S4_A15, S_HRES); // IC12484.G$1 @(347.98,269.24) SPDT
  tranif1 IC12484_no(SA4, S0_AG, S_HRES);
  latch_d IC12485_G_1(.d(SHRES), .c(CAS1), .q(S_HRES)); // IC12485.G$1 @(317.5,414.02)
  or #1 IC12486_A(S5_O15, S5_A15, S5_B15); // IC12486.A @(185.42,332.74)
  or #1 IC12486_B(n_IC12486_B_O, S3_AF, S3_BF); // IC12486.B @(254,91.44)
  or #1 IC12486_C(n_IC12474_G_1_D, S4_O15, n_IC12486_C_I1); // IC12486.C @(314.96,337.82)
  or #1 IC12486_D(n_IC12475_G_1_D, n_IC12486_D_I0, n_IC12486_D_I1); // IC12486.D @(314.96,314.96)
  and #1 IC12487_A(n_IC12472_B_I1, S7E, S7_O15); // IC12487.A @(294.64,365.76)
  and #1 IC12487_B(n_IC12486_C_I1, S5E, S5_O15); // IC12487.B @(294.64,335.28)
  and #1 IC12487_C(n_IC12486_D_I0, S3E, n_IC12486_B_O); // IC12487.C @(294.64,320.04)
  and #1 IC12487_D(n_IC12487_D_O, S1E, n_IC12486__sprsel_2_B_O); // IC12487.D @(294.64,297.18)
  tranif1 IC12488_C(CK1, cSPR0DATB, n_IC12488_C_P_3); // IC12488.C @(-220.98,441.96)
  tranif1 IC12489_C(cSPR0DATB, gnd, CK2); // IC12489.C @(-220.98,416.56)
  latch_d IC12490_G_1(.d(D4in), .c(cSPR3CTL), .q(S3C4)); // IC12490.G$1 @(-22.86,444.5)
  latch_d IC12491_G_1(.d(D4in), .c(cSPR2CTL), .q(S2C4)); // IC12491.G$1 @(7.62,444.5)
  latch_d IC12492_G_1(.d(D4in), .c(cSPR1CTL), .q(S1C4)); // IC12492.G$1 @(38.1,444.5)
  latch_d IC12493_G_1(.d(D4in), .c(cSPR0CTL), .q(S0C4)); // IC12493.G$1 @(68.58,444.5)
  latch_d IC12494_G_1(.d(D7in), .c(cSPR7CTL), .q(S7C7)); // IC12494.G$1 @(-144.78,505.46)
  latch_d IC12495_G_1(.d(D7in), .c(cSPR5CTL), .q(S5C7)); // IC12495.G$1 @(-83.82,505.46)
  latch_d IC12496_G_1(.d(D7in), .c(cSPR3CTL), .q(S3C7)); // IC12496.G$1 @(-22.86,505.46)
  latch_d IC12497_G_1(.d(D7in), .c(cSPR1CTL), .q(S1C7)); // IC12497.G$1 @(38.1,505.46)
  assign #1 isSPR0 = n_IC12429_C_O ? 1'b0 : 1'bz; // IC12498.A @(-228.6,815.34) 74*05 open-drain
  assign #1 isSPR0 = n_IC12433_A_O ? 1'b0 : 1'bz; // IC12499.A @(-228.6,650.24) 74*05 open-drain
  assign #1 isSPR0 = n_IC12431_B_O ? 1'b0 : 1'bz; // IC12500.A @(-228.6,640.08) 74*05 open-drain
  or #1 IC12501_A(n_IC12476_G_1_D, n_IC12487_D_O, n_IC12486__sprsel_1_B_O); // IC12501.A @(314.96,292.1)
  not #1 IC12502_D(n_IC12502_D_O, H8); // IC12502.D @(-960.12,520.7)
  not #1 IC12502_F(n_IC12502_F_O, cDIWHIGH); // IC12502.F @(-988.06,558.8)
  not #1 IC12503_A(H8STR_n, H8STR); // IC12503.A @(-1102.36,505.46)
  nor #1 IC12504_A(n_IC12504_A_O, n_IC12504_A_I0, n_IC12504_A_I1); // IC12504.A @(-866.14,58.42)
  and #1 IC12505_D(n_IC12505_D_O, n_IC12502_F_O, n_IC12505_D_I1); // IC12505.D @(-1010.92,561.34)
  and #1 IC12506_B(disDIWSTRT, n_IC12502_D_O, H8STR); // IC12506.B @(-975.36,510.54)
  and #1 IC12506_C(disSTRHOR, H8STR, H8); // IC12506.C @(-886.46,510.54)
  not #1 IC12507_A(H8_n, H8); // IC12507.A @(-810.26,441.96)
  not #1 IC12507_B(H7_n, H7); // IC12507.B @(-810.26,419.1)
  not #1 IC12507_C(H6_n, H6); // IC12507.C @(-810.26,396.24)
  not #1 IC12508_C(H5_n, H5); // IC12508.C @(-810.26,373.38)
  not #1 IC12508_D(H4_n, H4); // IC12508.D @(-810.26,350.52)
  not #1 IC12508_E(H3_n, H3); // IC12508.E @(-810.26,327.66)
  nor #1 IC12509_A(DWIN, n_IC12509_A_I0, isSTRHOR); // IC12509.A @(-850.9,508)
  nor #1 IC12509_B(n_IC12509_A_I0, isDWSTRT, DWIN); // IC12509.B @(-850.9,533.4)
  latch_d IC12510_G_1(.d(n_IC12505_D_I1), .c(C7M1), .q(H8STR)); // IC12510.G$1 @(-1092.2,561.34)
  latch_d IC12511_G_1(.d(n_IC12511_G_1_D), .c(C7M1), .q(n_IC12511_G_1_Q)); // IC12511.G$1 @(-1049.02,561.34)
  latch_d IC12512_G_1(.d(n_IC12511_G_1_Q), .c(C7M2), .q(n_IC12505_D_I1)); // IC12512.G$1 @(-1066.8,561.34)
  not #1 IC12513_A(H2_n, H2); // IC12513.A @(-810.26,304.8)
  not #1 IC12513_B(H1_n, H1); // IC12513.B @(-810.26,281.94)
  not #1 IC12513_C(H0_n, H0); // IC12513.C @(-810.26,259.08)
  tranif1 IC12514_C(gnd, isSTRHOR, n_IC12514_C_P_3); // IC12514.C @(-881.38,414.02)
  tranif1 IC12515_C(isSTRHOR, gnd, disSTRHOR); // IC12515.C @(-861.06,414.02)
  xor #1 IC12516_A(n_IC12516_A_O, n_IC12516_A_I0, H0); // IC12516.A @(-906.78,368.3)
  xor #1 IC12516_B(n_IC12516_B_O, H8, n_IC12516_B_I1); // IC12516.B @(-919.48,411.48)
  latch_d IC12517_G_1(.d(D0in), .c(cSTRHOR), .q(n_IC12516_A_I0)); // IC12517.G$1 @(-929.64,368.3)
  and #1 IC12518_A(n_IC12514_C_P_3, H8STR_n, n_IC12516_B_O); // IC12518.A @(-899.16,414.02)
  and #1 IC12518_B(HC_CNT, n_IC12518_B_I0, n_IC12518_B_I1); // IC12518.B @(-1176.02,198.12)
  and #1 IC12518_C(HC_CLR, n_IC12518_B_I1, n_IC12518_C_I1); // IC12518.C @(-1150.62,198.12)
  latch_d IC12519_G_1(.d(D5in), .c(cDIWHIGH), .q(n_IC12516_B_I1)); // IC12519.G$1 @(-942.34,411.48)
  tranif1 IC12520_C(gnd, isDWSTRT, n_IC12520_C_P_3); // IC12520.C @(-1005.84,414.02)
  tranif1 IC12521_C(isDWSTRT, gnd, disDIWSTRT); // IC12521.C @(-985.52,414.02)
  xor #1 IC12522_A(n_IC12522_A_O, n_IC12522_A_I0, H0); // IC12522.A @(-1031.24,368.3)
  xor #1 IC12522_B(n_IC12522_B_O, H8, n_IC12522_B_I1); // IC12522.B @(-1043.94,411.48)
  latch_d IC12523_G_1(.d(D0in), .c(cDIWSTRT), .q(n_IC12522_A_I0)); // IC12523.G$1 @(-1054.1,368.3)
  and #1 IC12524_A(n_IC12520_C_P_3, H8STR_n, n_IC12522_B_O); // IC12524.A @(-1023.62,414.02)
  latch_d IC12525_G_1(.d(D13in), .c(cDIWHIGH), .q(n_IC12522_B_I1)); // IC12525.G$1 @(-1066.8,411.48)
  tranif1 IC12526_C(n_IC12526_C_P_1, gnd, CK2); // IC12526.C @(-1257.3,101.6)
  tranif1 IC12527_C(n_IC12527_C_P_1, gnd, CK2); // IC12527.C @(-1226.82,101.6)
  tranif1 IC12528_C(CK1, n_IC12527_C_P_1, n_IC12528_C_P_3); // IC12528.C @(-1226.82,127)
  tranif1 IC12529_C(n_IC12526_C_P_1, CK1, n_IC12529_C_P_3); // IC12529.C @(-1257.3,127)
  tranif1 IC12532_C(cSTRHOR, gnd, CK2); // IC12532.C @(-1033.78,73.66)
  tranif1 IC12533_C(cDIWSTRT, gnd, CK2); // IC12533.C @(-1064.26,73.66)
  tranif1 IC12534_C(CK1, cDIWSTRT, n_IC12534_C_P_3); // IC12534.C @(-1064.26,99.06)
  tranif1 IC12535_C(cSTRHOR, CK1, n_IC12535_C_P_3); // IC12535.C @(-1033.78,99.06)
  tranif1 IC12536_C(gnd, cDIWSTOP, CK2); // IC12536.C @(-985.52,73.66)
  tranif1 IC12537_C(CK1, cDIWSTOP, n_IC12537_C_P_3); // IC12537.C @(-985.52,99.06)
  tranif1 IC12538_C(cSTRVBL, gnd, CK2); // IC12538.C @(-924.56,73.66)
  tranif1 IC12539_C(cSTREQU, gnd, CK2); // IC12539.C @(-955.04,73.66)
  tranif1 IC12540_C(CK1, cSTREQU, n_IC12540_C_P_3); // IC12540.C @(-955.04,99.06)
  tranif1 IC12541_C(cSTRVBL, CK1, n_IC12541_C_P_3); // IC12541.C @(-924.56,99.06)
  tranif1 IC12542_C(HCMP1, gnd, n_IC12542_C_P_3); // IC12542.C @(-797.56,193.04)
  tranif1 IC12543_C(gnd, HCMP2, n_IC12542_C_P_3); // IC12543.C @(-764.54,193.04)
  not #1 IC12544_E(n_IC12518_B_I0, n_IC12518_C_I1); // IC12544.E @(-1165.86,175.26)
  not #1 IC12545_D(n_IC12518_B_I1, HC_LD); // IC12545.D @(-1193.8,185.42)
  not #1 IC12546_B(n_IC12542_C_P_3, C7M2); // IC12546.B @(-817.88,193.04)
  nor #1 IC12547_A(n_IC12547_A_O, n_IC12547_A_I0, HCMP1); // IC12547.A @(-782.32,99.06)
  nor #1 IC12547_B(n_IC12547_A_I0, HCMP2, n_IC12547_A_O); // IC12547.B @(-782.32,124.46)
  nor #1 IC12547_C(VBLSTR, n_IC12547_C_I0, n_IC12547_A_O); // IC12547.C @(-751.84,101.6)
  nor #1 IC12547_D(n_IC12547_D_O, n_IC12547_D_I0, STOPDIW); // IC12547.D @(-782.32,73.66)
  nor #1 IC12548_A(n_IC12548_A_O, n_IC12547_C_I0, cSTREQU); // IC12548.A @(-866.14,114.3)
  nor #1 IC12548_B(n_IC12547_C_I0, cSTRVBL, n_IC12548_A_O); // IC12548.B @(-866.14,139.7)
  nor #1 IC12548_C(STOPDIW, n_IC12547_D_O, n_IC12548_C_I1); // IC12548.C @(-782.32,48.26)
  nor #1 IC12549_A(n_IC12504_A_I0, cDIWSTOP, n_IC12504_A_O); // IC12549.A @(-866.14,83.82)
  nor #1 IC12550_A(n_IC12550_A_O, LONGSTR, n_IC12527_C_P_1); // IC12550.A @(-1196.34,109.22)
  nor #1 IC12550_B(LONGSTR, n_IC12550_B_I0, n_IC12550_A_O); // IC12550.B @(-1170.94,109.22)
  and #1 IC12551_A(n_IC12548_C_I1, n_IC12551_A_I0, n_IC12504_A_O); // IC12551.A @(-807.72,45.72)
  latch_d IC12552_G_1(.d(n_IC12552_G_1_D), .c(C7M1), .q(n_IC12550_B_I0)); // IC12552.G$1 @(-1145.54,144.78)
  latch_d IC12553_G_1(.d(n_IC12550_B_I0), .c(C7M2), .q(n_IC12518_C_I1)); // IC12553.G$1 @(-1145.54,165.1)
  latch_d IC12554_G_1(.d(n_IC12526_C_P_1), .c(C7M1), .q(n_IC12554_G_1_Q)); // IC12554.G$1 @(-1249.68,157.48)
  latch_d IC12555_G_1(.d(n_IC12554_G_1_Q), .c(C7M2), .q(HC_LD)); // IC12555.G$1 @(-1249.68,175.26)
  latch_d IC12556_G_1(.d(HCMP3), .c(C7M2), .q(n_IC12547_D_I0)); // IC12556.G$1 @(-828.04,91.44)
  latch_d IC12557_G_1(.d(HCMP4), .c(C7M2), .q(n_IC12551_A_I0)); // IC12557.G$1 @(-828.04,73.66)
  tranif1 IC12558_C(isSTRHOR, gnd, C7M1); // IC12558.C @(-873.76,177.8)
  tranif1 IC12559_C(isDWSTRT, gnd, C7M1); // IC12559.C @(-998.22,177.8)
  xor #1 IC12560_C(n_IC12560_C_O, n_IC12560_C_I0, n_IC12560_C_I1); // IC12560.C @(-1214.12,439.42)
  nand #1 IC12561_A(cout_n, n_IC12560_C_I1, n_IC12560_C_I0); // IC12561.A @(-1193.8,439.42)
  xnor #1 IC12562_B(n_IC12562_B_O, n_IC12562_B_I0, cout_n); // IC12562.B @(-1214.12,375.92)
  nor #1 IC12563_B(cout, cout_n, n_IC12562_B_I0); // IC12563.B @(-1193.8,375.92)
  tranif1 IC12564_C(D0in, n_IC12564_C_P_2, HC_LD); // IC12564.C @(-1300.48,426.72)
  tranif1 IC12565_C(n_IC12564_C_P_2, n_IC12560_C_O, HC_CNT); // IC12565.C @(-1275.08,436.88)
  tranif1 IC12566_C(n_IC12564_C_P_2, vcc, HC_CLR); // PATCH set, not clear (fixups.HC_SET) IC12566.C @(-1270,411.48)
  latch_d IC12567_G_1(.d(n_IC12564_C_P_2), .c(C7M1), .q(n_IC12567_G_1_Q)); // IC12567.G$1 @(-1247.14,426.72)
  latch_d IC12568_G_1(.d(n_IC12567_G_1_Q), .c(C7M2), .q(n_IC12560_C_I0)); // IC12568.G$1 @(-1229.36,426.72)
  tranif1 IC12569_C(D1in, n_IC12569_C_P_2, HC_LD); // IC12569.C @(-1300.48,363.22)
  tranif1 IC12570_C(n_IC12569_C_P_2, n_IC12562_B_O, HC_CNT); // IC12570.C @(-1275.08,373.38)
  tranif1 IC12571_C(n_IC12569_C_P_2, gnd, HC_CLR); // IC12571.C @(-1270,347.98)
  latch_d IC12572_G_1(.d(n_IC12569_C_P_2), .c(C7M1), .q(n_IC12572_G_1_Q)); // IC12572.G$1 @(-1247.14,363.22)
  latch_d IC12573_G_1(.d(n_IC12572_G_1_Q), .c(C7M2), .q(n_IC12562_B_I0)); // IC12573.G$1 @(-1229.36,363.22)
  latch_d IC12574_G_1(.d(n_IC12574_G_1_D), .c(C7M2), .q(n_IC12560_C_I1)); // IC12574.G$1 @(-1229.36,464.82)
  latch_d IC12575_G_1(.d(CAS2), .c(C7M1), .q(n_IC12574_G_1_D)); // IC12575.G$1 @(-1247.14,464.82)
  latch_d IC12576_G_1(.d(n_IC12560_C_I0), .c(C7M1), .q(H1)); // IC12576.G$1 @(-1150.62,426.72)
  latch_d IC12577_G_1(.d(n_IC12562_B_I0), .c(C7M1), .q(H2)); // IC12577.G$1 @(-1150.62,363.22)
  latch_d IC12578_G_1(.d(n_IC12562__hcount_1_B_I0), .c(C7M1), .q(H3)); // IC12578.G$1 @(-1150.62,325.12)
  latch_d IC12579_G_1(.d(n_IC12562__hcount_2_B_I0), .c(C7M1), .q(H4)); // IC12579.G$1 @(-1150.62,314.96)
  latch_d IC12580_G_1(.d(n_IC12562__hcount_6_B_I0), .c(C7M1), .q(H8)); // IC12580.G$1 @(-1150.62,251.46)
  latch_d IC12581_G_1(.d(n_IC12562__hcount_5_B_I0), .c(C7M1), .q(H7)); // IC12581.G$1 @(-1150.62,261.62)
  latch_d IC12582_G_1(.d(n_IC12562__hcount_4_B_I0), .c(C7M1), .q(H6)); // IC12582.G$1 @(-1150.62,271.78)
  latch_d IC12583_G_1(.d(n_IC12562__hcount_3_B_I0), .c(C7M1), .q(H5)); // IC12583.G$1 @(-1150.62,281.94)
  latch_d IC12584_G_1(.d(n_IC12560_C_I1), .c(C7M1), .q(H0)); // IC12584.G$1 @(-1150.62,464.82)
  or #1 IC12586_A(n_IC12552_G_1_D, cDIWSTOP, cSTREQU, cSTRVBL); // IC12586.A @(-985.52,134.62)
  or #1 IC12587_A(n_IC12504_A_I1, cSTRVBL, cSTREQU); // IC12587.A @(-894.08,99.06)
  or #1 IC12587_B(n_IC12511_G_1_D, n_IC12587_B_I0, n_IC12505_D_O); // IC12587.B @(-1031.24,558.8)
  or #1 IC12587_C(n_IC12587_B_I0, cDIWSTRT, cSTRHOR); // IC12587.C @(-1033.78,508)
  assign #1 isDWSTRT = n_IC12522_A_O ? 1'b0 : 1'bz; // IC12588.A @(-1008.38,368.3) 74*05 open-drain
  assign #1 isSTRHOR = n_IC12516_A_O ? 1'b0 : 1'bz; // IC12589.A @(-883.92,368.3) 74*05 open-drain
  not #1 IC12590_C(n_IC12590_C_O, M0VB); // IC12590.C @(-1551.94,744.22)
  and #1 IC12591_C(M0VEDGA, M0VA, n_IC12590_C_O); // IC12591.C @(-1529.08,746.76)
  nor #1 IC12592_A(M0VLOW, M0VA, M0VB); // IC12592.A @(-1529.08,721.36)
  xor #1 IC12593_A(M0VSTEP, M0VB, M0VA); // IC12593.A @(-1529.08,706.12)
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
  nor #1 IC12658_A(JCW, n_IC12658_A_I0, CAS1); // IC12658.A @(-1404.62,594.36)
  nor #1 IC12658_B(n_IC12658_A_I0, cJOYTEST, JCW); // IC12658.B @(-1404.62,619.76)
  latch_d IC12659_G_1(.d(CLXDAT), .c(C7M1), .q(n_IC12659_G_1_Q)); // IC12659.G$1 @(266.7,815.34)
  latch_d IC12660_G_1(.d(n_IC12659_G_1_Q), .c(C7M2), .q(n_IC12660_G_1_Q)); // IC12660.G$1 @(284.48,815.34)
  latch_d IC12661_G_1(.d(n_IC12660_G_1_Q), .c(C7M1), .q(n_IC12661_G_1_Q)); // IC12661.G$1 @(304.8,815.34)
  latch_d IC12662_G_1(.d(n_IC12661_G_1_Q), .c(C7M2), .q(CLX_CLR)); // IC12662.G$1 @(322.58,815.34)
  nor #1 IC12663_A(n_IC12663_A_O, n_IC12663_A_I0, n_IC12663_A_I1); // IC12663.A @(271.78,756.92)
  nor #1 IC12663_B(n_IC12663_A_I1, n_IC12663_A_O, CLX_CLR); // IC12663.B @(271.78,731.52)
  assign #1 n_IC12664_A_O = n_IC12663_A_O ? 1'b0 : 1'bz; // IC12664.A @(299.72,756.92) 74*05 open-drain
  tranif1 IC12665_C(n_IC12664_A_O, n_IC12665_C_P_2, CASIN); // IC12665.C @(322.58,759.46)
  tranif1 IC12666_C(n_IC12665_C_P_2, D0out, CLXDAT); // IC12666.C @(345.44,759.46)
  not #1 IC12667_F(n_IC12667_F_O, CASIN); // IC12667.F @(-1719.58,754.38)
  and #1 IC12668_B(n_IC12668_B_O, n_IC12667_F_O, C7M2); // IC12668.B @(-1722.12,734.06)
  and #1 IC12668_C(n_IC12668_C_O, C7M2, CASIN); // IC12668.C @(-1737.36,734.06)
  not #1 IC12669_A(n_IC12669_A_O, n_IC12669_A_I); // IC12669.A @(-1701.8,711.2)
  not #1 IC12669_C(n_IC12669_C_O, n_IC12669_C_I); // IC12669.C @(-1701.8,690.88)
  latch_d IC12670_G_1(.d(n_IC12669_C_O), .c(n_IC12670_G_1_C), .q(n_IC12670_G_1_Q)); // IC12670.G$1 @(-1681.48,688.34)
  latch_d IC12671_G_1(.d(n_IC12669_A_O), .c(n_IC12670_G_1_C), .q(n_IC12671_G_1_Q)); // IC12671.G$1 @(-1681.48,708.66)
  latch_d IC12672_G_1(.d(M0V), .c(n_IC12668_C_O), .q(n_IC12669_C_I)); // IC12672.G$1 @(-1737.36,693.42)
  latch_d IC12673_G_1(.d(M0V), .c(n_IC12668_B_O), .q(n_IC12669_A_I)); // IC12673.G$1 @(-1722.12,713.74)
  and #1 IC12674_A(n_IC12670_G_1_C, CAS1, C7M1); // IC12674.A @(-1681.48,609.6)
  latch_d IC12675_G_1(.d(n_IC12671_G_1_Q), .c(CAS2), .q(n_IC12675_G_1_Q)); // IC12675.G$1 @(-1661.16,713.74)
  latch_d IC12676_G_1(.d(n_IC12670_G_1_Q), .c(CAS2), .q(n_IC12676_G_1_Q)); // IC12676.G$1 @(-1661.16,693.42)
  latch_d IC12677_G_1(.d(n_IC12675_G_1_Q), .c(CAS1), .q(n_IC12677_G_1_Q)); // IC12677.G$1 @(-1643.38,708.66)
  latch_d IC12678_G_1(.d(n_IC12676_G_1_Q), .c(CAS1), .q(n_IC12678_G_1_Q)); // IC12678.G$1 @(-1643.38,688.34)
  latch_d IC12679_G_1(.d(n_IC12677_G_1_Q), .c(CAS2), .q(n_IC12679_G_1_Q)); // IC12679.G$1 @(-1623.06,713.74)
  latch_d IC12680_G_1(.d(n_IC12678_G_1_Q), .c(CAS2), .q(n_IC12680_G_1_Q)); // IC12680.G$1 @(-1623.06,693.42)
  latch_d IC12681_G_1(.d(n_IC12679_G_1_Q), .c(CAS1), .q(M0VA)); // IC12681.G$1 @(-1605.28,708.66)
  latch_d IC12682_G_1(.d(n_IC12680_G_1_Q), .c(CAS1), .q(M0VB)); // IC12682.G$1 @(-1605.28,688.34)
  and #2 IC12683_A(n_IC12663_A_I0, MBPA, CB2, MBPB); // IC12683.A @(238.76,759.46)
  assign #1 D0out = (CASIN & DENISEID) ? 1'b0 : 1'bz; // IC12684.A @(-1402.08,698.5) 74*01 open-drain
  assign #1 D1out = (CASIN & DENISEID) ? 1'b0 : 1'bz; // IC12684.B @(-1402.08,683.26) 74*01 open-drain
  tranif1 IC12685_C(CK1, cCLXCON, n_IC12685_C_P_3); // IC12685.C @(231.14,-307.34)
  tranif1 IC12686_C(cCLXCON, gnd, CK2); // IC12686.C @(226.06,-332.74)
  tranif1 IC12687_C(gnd, cBPL3DAT, CK2); // IC12687.C @(254,-332.74)
  tranif1 IC12688_C(cBPL3DAT, CK1, n_IC12688_C_P_3); // IC12688.C @(259.08,-307.34)
  tranif1 IC12689_C(CK1, cBPL2DAT, n_IC12689_C_P_3); // IC12689.C @(287.02,-307.34)
  tranif1 IC12690_C(cBPL2DAT, gnd, CK2); // IC12690.C @(281.94,-332.74)
  tranif1 IC12691_C(gnd, cBPL1DAT, CK2); // IC12691.C @(309.88,-332.74)
  tranif1 IC12692_C(cBPL1DAT, CK1, n_IC12692_C_P_3); // IC12692.C @(314.96,-307.34)
  tranif1 IC12693_C(cBPL6DAT, CK1, n_IC12693_C_P_3); // IC12693.C @(99.06,-307.34)
  tranif1 IC12694_C(CK1, cBPL5DAT, n_IC12694_C_P_3); // IC12694.C @(124.46,-307.34)
  tranif1 IC12695_C(cBPL4DAT, CK1, n_IC12695_C_P_3); // IC12695.C @(149.86,-307.34)
  tranif1 IC12696_C(CK1, cBPLCON2, n_IC12696_C_P_3); // IC12696.C @(175.26,-307.34)
  tranif1 IC12697_C(cBPLCON0, CK1, n_IC12697_C_P_3); // IC12697.C @(73.66,-307.34)
  tranif1 IC12698_C(CK1, cBPLCON3, n_IC12698_C_P_3); // IC12698.C @(203.2,-307.34)
  tranif1 IC12699_C(gnd, cBPL6DAT, CK2); // IC12699.C @(93.98,-332.74)
  tranif1 IC12700_C(gnd, cBPL5DAT, CK2); // IC12700.C @(119.38,-332.74)
  tranif1 IC12701_C(gnd, cBPL4DAT, CK2); // IC12701.C @(144.78,-332.74)
  tranif1 IC12702_C(gnd, cBPLCON2, CK2); // IC12702.C @(170.18,-332.74)
  tranif1 IC12703_C(gnd, cBPLCON0, CK2); // IC12703.C @(68.58,-332.74)
  tranif1 IC12704_C(gnd, cBPLCON3, CK2); // IC12704.C @(198.12,-332.74)
  tranif1 IC12705_C(CK1, cDIWHIGH, n_IC12705_C_P_3); // IC12705.C @(2.54,-121.92)
  tranif1 IC12706_C(gnd, cDIWHIGH, CK2); // IC12706.C @(7.62,-147.32)
  nand #1 IC12707_A(OED_n, CASIN, RD); // IC12707.A @(-1831.34,-106.68)
  not #1 IC12708_A(n_IC12708_A_O, RGA1); // IC12708.A @(-1849.12,157.48)
  not #1 IC12708_B(RGA1__1, RGA1_n); // IC12708.B @(-1805.94,157.48)
  latch_d IC12709_G_1(.d(n_IC12708_A_O), .c(NOCAS), .q(RGA1_n)); // IC12709.G$1 @(-1828.8,160.02)
  bufif0 #1 IC12710_B(D0, D0out, OED_n); // IC12710.B @(-1846.58,-147.32) 74125 (OE#)
  not #6 IC12711_A(D0in, n_IC12711_A_I); // IC12711.A @(-1750.06,-134.62)
  not #1 IC12711_B(n_IC12711_B_O, D0); // IC12711.B @(-1831.34,-134.62)
  not #1 IC12711_C(n_IC12711_C_O, n_IC12711_B_O); // IC12711.C @(-1811.02,-134.62)
  not #1 IC12711_D(n_IC12711_D_O, n_IC12711_C_O); // IC12711.D @(-1790.7,-134.62)
  latch_d IC12712_G_1(.d(n_IC12711_D_O), .c(CASIN), .q(n_IC12711_A_I)); // IC12712.G$1 @(-1770.38,-132.08)
  not #1 IC12713_C(n_IC12713_C_O, n_IC12713_C_I); // IC12713.C @(-1831.34,-20.32)
  not #1 IC12713_D(n_IC12713_D_O, n_IC12713_C_O); // IC12713.D @(-1811.02,-20.32)
  not #1 IC12713_E(n_IC12713_E_O, n_IC12713_D_O); // IC12713.E @(-1790.7,-20.32)
  not #1 IC12713_F(n_IC12713_F_O, n_IC12713_E_O); // IC12713.F @(-1770.38,-20.32)
  not #1 IC12714_E(n_IC12713_C_I, CBL_n); // IC12714.E @(-1851.66,-20.32)
  latch_d IC12715_G_1(.d(n_IC12713_F_O), .c(C7M1), .q(n_IC12715_G_1_Q)); // IC12715.G$1 @(-1841.5,-60.96)
  latch_d IC12716_G_1(.d(n_IC12715_G_1_Q), .c(C7M2), .q(n_IC12716_G_1_Q)); // IC12716.G$1 @(-1823.72,-66.04)
  latch_d IC12717_G_1(.d(n_IC12717_G_1_D), .c(C7M1), .q(n_IC12717_G_1_Q)); // IC12717.G$1 @(-1780.54,-53.34)
  latch_d IC12718_G_1(.d(n_IC12717_G_1_Q), .c(C7M2), .q(CBL1)); // IC12718.G$1 @(-1762.76,-58.42)
  tranif0 IC12719_nc(n_IC12717_G_1_D, n_IC12716_G_1_Q, LSTR); // IC12719.G$1 @(-1800.86,-55.88) SPDT
  tranif1 IC12719_no(n_IC12717_G_1_D, n_IC12713_F_O, LSTR);
  not #1 IC12720_A(n_C28_G_1_2, n_IC12720_A_I); // IC12720.A @(-904.24,693.42)
  not #1 IC12720_C(n_IC12720_C_O, n_C27_G_1_2); // IC12720.C @(-960.12,668.02)
  not #1 IC12720_D(n_IC12720_D_O, n_C26_G_1_2); // IC12720.D @(-998.22,668.02)
  not #1 IC12720_E(n_IC12720_E_O, n_C25_G_1_2); // IC12720.E @(-1036.32,668.02)
  not #1 IC12720_F(n_IC12720_F_O, n_C24_G_1_2); // IC12720.F @(-1074.42,668.02)
  not #1 IC12721_A(n_IC12720_A_I, n_IC12720_C_O); // IC12721.A @(-934.72,668.02)
  bufif0 #1 IC12722_D(n_C29_G_1_2, n_IC12720_A_I, gnd); // IC12722.D @(-904.24,668.02) 74125 (OE#)
  not #1 IC12723_F(n_IC12723_F_O, n_IC12723_F_I); // IC12723.F @(-1805.94,-528.32)
  not #1 IC12724_A(n_IC12724_A_O, n_IC12724_A_I); // IC12724.A @(-1780.54,-624.84)
  not #1 IC12725_E(CAS, CAS_n); // IC12725.E @(-1849.12,-734.06)
  latch_d IC12726_G_1(.d(CBL1), .c(C7M1), .q(n_IC12726_G_1_Q)); // IC12726.G$1 @(-1440.18,-88.9) (pin relabelled, see fixups)
  latch_d IC12727_G_1(.d(n_IC12727_G_1_D), .c(C7M1), .q(n_IC12727_G_1_Q)); // IC12727.G$1 @(-1402.08,-88.9) (pin relabelled, see fixups)
  latch_d IC12728_G_1(.d(n_IC12728_G_1_D), .c(C7M1), .q(n_IC12728_G_1_Q)); // IC12728.G$1 @(-1363.98,-88.9) (pin relabelled, see fixups)
  latch_d IC12729_G_1(.d(n_IC12729_G_1_D), .c(C7M1), .q(n_IC12729_G_1_Q)); // IC12729.G$1 @(-1325.88,-88.9) (pin relabelled, see fixups)
  latch_d IC12730_G_1(.d(n_IC12730_G_1_D), .c(C7M1), .q(n_IC12730_G_1_Q)); // IC12730.G$1 @(-1287.78,-88.9) (pin relabelled, see fixups)
  latch_d IC12731_G_1(.d(n_IC12726_G_1_Q), .c(C7M2), .q(n_IC12727_G_1_D)); // IC12731.G$1 @(-1422.4,-93.98) (pin relabelled, see fixups)
  latch_d IC12732_G_1(.d(n_IC12727_G_1_Q), .c(C7M2), .q(n_IC12728_G_1_D)); // IC12732.G$1 @(-1384.3,-93.98) (pin relabelled, see fixups)
  latch_d IC12733_G_1(.d(n_IC12728_G_1_Q), .c(C7M2), .q(n_IC12729_G_1_D)); // IC12733.G$1 @(-1346.2,-93.98) (pin relabelled, see fixups)
  latch_d IC12734_G_1(.d(n_IC12729_G_1_Q), .c(C7M2), .q(n_IC12730_G_1_D)); // IC12734.G$1 @(-1308.1,-93.98) (pin relabelled, see fixups)
  latch_d IC12735_G_1(.d(n_IC12730_G_1_Q), .c(C7M2), .q(CBL2)); // IC12735.G$1 @(-1270,-93.98) (pin relabelled, see fixups)
  not #1 IC12736_F(n_IC12736_F_O, n_C7M_inv); // IC12736.F @(-1805.94,-591.82)
  nor #1 IC12737_A(n_IC12737_A_O, C7M1, CAS_n__1); // IC12737.A @(-1798.32,-695.96)
  nor #1 IC12737_B(CDAC2, CDAC1, n_IC12737_C_I0); // IC12737.B @(-1778,-474.98)
  nor #1 IC12737_C(CDAC1, n_IC12737_B_I1, CDAC2); // IC12737.C @(-1778,-449.58)
  nor #1 IC12737_D(C7M10, n_IC12737_D_I0, C7M20); // IC12737.D @(-1778,-500.38)
  not #1 IC12738_B(n_IC12737_B_I1, n_IC12738_B_I); // IC12738.B @(-1805.94,-477.52)
  nor #1 IC12739_B(C7M20, C7M10, n_IC12723_F_O); // IC12739.B @(-1778,-525.78)
  nor #1 IC12739_C(n_IC12739_C_O, n_C7M_inv, C7M2); // IC12739.C @(-1778,-558.8)
  nor #1 IC12739_D(n_IC12739_D_O, C7M1, n_IC12736_F_O); // IC12739.D @(-1778,-589.28)
  nor #1 IC12740_A(n_IC12724_A_I, n_IC12739_D_O, n_C7M_inv, n_IC12740_A_I2); // IC12740.A @(-1803.4,-655.32)
  nor #1 IC12741_A(CK1, n_IC12724_A_O, CK2); // IC12741.A @(-1752.6,-627.38)
  nor #1 IC12741_B(CK2, CK1, n_IC12724_A_I); // IC12741.B @(-1752.6,-652.78)
  nor #1 IC12741_C(NOCAS, C7M1, CASIN); // IC12741.C @(-1798.32,-754.38)
  nor #1 IC12741_D(n_IC12740_A_I2, n_IC12737_A_O, CAS2); // IC12741.D @(-1772.92,-698.5)
  nor #1 IC12742_A(n_IC12742_A_O, C7M1, CAS); // IC12742.A @(-1798.32,-731.52)
  nor #1 IC12742_B(n_IC12742_B_O, CAS1, n_IC12742_A_O); // IC12742.B @(-1772.92,-728.98)
  bufif0 #1 IC12743_A(C7M1, n_IC12739_C_O, gnd); // IC12743.A @(-1755.14,-558.8) 74125 (OE#)
  bufif0 #1 IC12743_B(CAS_n__1, CAS_n, gnd); // IC12743.B @(-1849.12,-698.5) 74125 (OE#)
  bufif0 #1 IC12743_C(n_IC12723_F_I, n_IC12743_C_I, gnd); // IC12743.C @(-1831.34,-497.84) 74125 (OE#)
  bufif0 #1 IC12743_D(CASIN, CAS, gnd); // IC12743.D @(-1823.72,-764.54) 74125 (OE#)
  bufif0 #1 IC12744_A(C7M2, n_IC12739_D_O, gnd); // IC12744.A @(-1755.14,-589.28) 74125 (OE#)
  bufif0 #1 IC12744_B(CAS1, n_IC12740_A_I2, gnd); // IC12744.B @(-1750.06,-698.5) 74125 (OE#)
  bufif0 #1 IC12744_C(CAS2, n_IC12742_B_O, gnd); // IC12744.C @(-1750.06,-728.98) 74125 (OE#)
  bufif0 #1 IC12744_D(n_IC12737_C_I0, n_IC12738_B_I, gnd); // IC12744.D @(-1805.94,-447.04) 74125 (OE#)
  bufif0 #1 IC12745_D(n_IC12738_B_I, CDAC, gnd); // IC12745.D @(-1831.34,-447.04) 74125 (OE#)
  bufif0 #1 IC12746_D(n_IC12743_C_I, C7M, gnd); // IC12746.D @(-1854.2,-497.84) 74125 (OE#)
  bufif0 #1 IC12747_D(n_IC12737_D_I0, n_IC12723_F_I, gnd); // IC12747.D @(-1805.94,-497.84) 74125 (OE#)
  tranif1 IC12748_C(cJOYTEST, gnd, CK2); // IC12748.C @(-1457.96,609.6)
  tranif1 IC12749_C(cJOYTEST, CK1, n_IC12749_C_P_3); // IC12749.C @(-1452.88,635)
  latch_d IC13260_G_1(.d(C_MA2), .c(C7M2), .q(CMA2)); // IC13260.G$1 @(820.42,368.3)
  latch_d IC13261_G_1(.d(C_MA1), .c(C7M2), .q(CMA1)); // IC13261.G$1 @(820.42,355.6)
  latch_d IC13262_G_1(.d(C_SA0), .c(C7M2), .q(CSA0)); // IC13262.G$1 @(830.58,571.5)
  latch_d IC13263_G_1(.d(C_SA3), .c(C7M2), .q(CSA3)); // IC13263.G$1 @(830.58,635)
  latch_d IC13264_G_1(.d(C_SA2), .c(C7M2), .q(CSA2)); // IC13264.G$1 @(830.58,622.3)
  latch_d IC13265_G_1(.d(C_SA1), .c(C7M2), .q(CSA1)); // IC13265.G$1 @(830.58,596.9)
  latch_d IC13266_G_1(.d(n_IC13266_G_1_D), .c(C7M2), .q(SB0)); // IC13266.G$1 @(1125.22,566.42)
  latch_d IC13267_G_1(.d(n_IC13267_G_1_D), .c(C7M2), .q(MB0)); // IC13267.G$1 @(1125.22,368.3)
  latch_d IC13268_G_1(.d(n_IC13268_G_1_D), .c(C7M2), .q(NB0)); // IC13268.G$1 @(1125.22,886.46)
  latch_d IC13269_G_1(.d(n_IC13269_G_1_D), .c(C7M1), .q(n_IC13269_G_1_Q)); // IC13269.G$1 @(1026.16,375.92)
  latch_d IC13270_G_1(.d(n_IC13270_G_1_D), .c(C7M1), .q(n_IC13270_G_1_Q)); // IC13270.G$1 @(1026.16,574.04)
  latch_d IC13271_G_1(.d(n_IC13271_G_1_D), .c(C7M1), .q(n_IC13271_G_1_Q)); // IC13271.G$1 @(1026.16,894.08)
  dec3to8 IC13272_A(.a(RGA4__1), .b(gnd), .c(gnd), .g1(n_IC11779_C_O), .g2a_n(RGA5__1), .g2b_n(RGA6__1), .y0(WRITE), .y1(WRITE__1), .y2(n_IC13272_A_Y2), .y3(n_IC13272_A_Y3), .y4(n_IC13272_A_Y4), .y5(n_IC13272_A_Y5), .y6(n_IC13272_A_Y6), .y7(n_IC13272_A_Y7)); // IC13272.A @(934.72,779.78)
  tranif0 IC8532_nc(n_IC8532_G_1_Q, n_9MQ3, S_HRES); // IC8532.G$1 @(1130.3,-558.8) SPDT
  tranif1 IC8532_no(n_IC8532_G_1_Q, n_8G_Q0, S_HRES);
  tranif0 IC8566_nc(n_IC11189_G_1_D, n_8D_Q3, S_HRES); // IC8566.G$1 @(1130.3,-576.58) SPDT
  tranif1 IC8566_no(n_IC11189_G_1_D, n_8G_Q1, S_HRES);
  latch_d IC9392_G_1(.d(n_IC8532_G_1_Q), .c(C7M2), .q(n_IC11024_G_1_D)); // IC9392.G$1 @(1150.62,-556.26)
  bootstrap_t R3174(.d(n_9OQ0), .clk(C7M20), .q(n_IC11524_C_P_3)); // R3174.G$1 @(1178.56,-378.46) R (clockogator gate)
  bootstrap_t R3175(.d(n_9OQ1), .clk(C7M10), .q(n_IC11523_C_P_3)); // R3175.G$1 @(1188.72,-370.84) R (clockogator gate)
  bootstrap_t R3188(.d(n_9OQ2), .clk(C7M20), .q(n_IC11520_C_P_3)); // R3188.G$1 @(1178.56,-266.7) R (clockogator gate)
  bootstrap_t R3189(.d(n_9OQ1), .clk(C7M20), .q(n_IC11518_C_P_3)); // R3189.G$1 @(1178.56,-320.04) R (clockogator gate)
  bootstrap_t R3190(.d(n_9OQ3), .clk(C7M10), .q(n_IC11516_C_P_3)); // R3190.G$1 @(1188.72,-297.18) R (clockogator gate)
  bootstrap R3191(.d(BPLCON1), .clk(CK1), .q(n_IC12239_C_P_3)); // R3191.G$1 @(-1663.7,-322.58) R (clockogator gate)
  bootstrap R3192(.d(BPL1DAT), .clk(CK1), .q(n_IC12241_C_P_3)); // R3192.G$1 @(-1625.6,-322.58) R (clockogator gate)
  bootstrap R3193(.d(n_IC12300_A_O), .clk(C7M2), .q(n_IC12272_C_P_3)); // R3193.G$1 @(-977.9,-347.98) R (clockogator gate)
  bootstrap R3194(.d(n_IC12300_B_O), .clk(C7M2), .q(n_IC12274_C_P_3)); // R3194.G$1 @(-977.9,-327.66) R (clockogator gate)
  bootstrap R3249(.d(n_IC12299_D_O), .clk(C7M2), .q(n_IC12276_C_P_3)); // R3249.G$1 @(-977.9,-307.34) R (clockogator gate)
  bootstrap R3325(.d(n_IC12299_C_O), .clk(C7M2), .q(n_IC12278_C_P_3)); // R3325.G$1 @(-977.9,-287.02) R (clockogator gate)
  bootstrap R3326(.d(n_IC12299_B_O), .clk(C7M2), .q(n_IC12280_C_P_3)); // R3326.G$1 @(-977.9,-266.7) R (clockogator gate)
  bootstrap R3327(.d(n_IC12299_A_O), .clk(C7M2), .q(n_IC12282_C_P_3)); // R3327.G$1 @(-977.9,-246.38) R (clockogator gate)
  bootstrap R3328(.d(n_IC12271_D_O), .clk(C7M2), .q(n_IC12287_C_P_3)); // R3328.G$1 @(-1137.92,-347.98) R (clockogator gate)
  bootstrap R3329(.d(n_IC12271_C_O), .clk(C7M2), .q(n_IC12288_C_P_3)); // R3329.G$1 @(-1137.92,-327.66) R (clockogator gate)
  bootstrap R3330(.d(n_IC12271_B_O), .clk(C7M2), .q(n_IC12290_C_P_3)); // R3330.G$1 @(-1137.92,-307.34) R (clockogator gate)
  bootstrap R3331(.d(n_IC12267_D_O), .clk(C7M2), .q(n_IC12292_C_P_3)); // R3331.G$1 @(-1137.92,-287.02) R (clockogator gate)
  bootstrap R3332(.d(n_IC12267_C_O), .clk(C7M2), .q(n_IC12294_C_P_3)); // R3332.G$1 @(-1137.92,-266.7) R (clockogator gate)
  bootstrap R3333(.d(n_IC12267_B_O), .clk(C7M2), .q(n_IC12296_C_P_3)); // R3333.G$1 @(-1137.92,-246.38) R (clockogator gate)
  bootstrap R3334(.d(SPR0DATA), .clk(CK1), .q(n_IC12434_C_P_3)); // R3334.G$1 @(-269.24,449.58) R (clockogator gate)
  bootstrap R3335(.d(SPR0DATB), .clk(CK1), .q(n_IC12488_C_P_3)); // R3335.G$1 @(-231.14,449.58) R (clockogator gate)
  pullup(isSPR0); // R3336.G$1 @(-223.52,835.66) R
  pullup(isSPR1); // R3337.G$1 @(-309.88,838.2) R
  pullup(isSPR2); // R3338.G$1 @(-345.44,838.2) R
  pullup(isSPR3); // R3339.G$1 @(-381,838.2) R
  pullup(isSPR4); // R3340.G$1 @(-525.78,838.2) R
  pullup(isSPR5); // R3341.G$1 @(-586.74,838.2) R
  pullup(isSPR6); // R3342.G$1 @(-622.3,838.2) R
  pullup(isSPR7); // R3343.G$1 @(-657.86,838.2) R
  pullup(HCMP1); // R3344.G$1 @(-795.02,213.36) R
  pullup(HCMP2); // R3345.G$1 @(-762,213.36) R
  pullup(HCMP3); // R3346.G$1 @(-751.84,139.7) R
  pullup(HCMP4); // R3347.G$1 @(-741.68,139.7) R
  bootstrap R3348(.d(STRLONG), .clk(CK1), .q(n_IC12528_C_P_3)); // R3348.G$1 @(-1239.52,119.38) R (clockogator gate)
  bootstrap R3353(.d(VHPOSW), .clk(CK1), .q(n_IC12529_C_P_3)); // R3353.G$1 @(-1270,119.38) R (clockogator gate)
  bootstrap R3355(.d(DIWSTOP), .clk(CK1), .q(n_IC12534_C_P_3)); // R3355.G$1 @(-1076.96,91.44) R (clockogator gate) (decoder input relabelled, see fixups)
  bootstrap R3356(.d(DIWSTRT), .clk(CK1), .q(n_IC12535_C_P_3)); // R3356.G$1 @(-1046.48,91.44) R (clockogator gate) (decoder input relabelled, see fixups)
  bootstrap R3357(.d(STRHOR), .clk(CK1), .q(n_IC12537_C_P_3)); // R3357.G$1 @(-998.22,91.44) R (clockogator gate) (decoder input relabelled, see fixups)
  bootstrap R3358(.d(STREQU), .clk(CK1), .q(n_IC12540_C_P_3)); // R3358.G$1 @(-967.74,91.44) R (clockogator gate)
  bootstrap R3359(.d(STRVBL), .clk(CK1), .q(n_IC12541_C_P_3)); // R3359.G$1 @(-937.26,91.44) R (clockogator gate)
  pullup(isSTRHOR); // R3360.G$1 @(-863.6,190.5) R
  pullup(isDWSTRT); // R3361.G$1 @(-988.06,190.5) R
  pullup(D0out); // R3362.G$1 @(370.84,762) R
  pullup(D1out); // R3363.G$1 @(370.84,711.2) R
  pullup(D2out); // R3364.G$1 @(370.84,693.42) R
  pullup(D3out); // R3365.G$1 @(370.84,675.64) R
  pullup(D4out); // R3366.G$1 @(370.84,657.86) R
  pullup(D5out); // R3419.G$1 @(370.84,640.08) R
  pullup(D6out); // R3420.G$1 @(370.84,622.3) R
  pullup(D7out); // R3421.G$1 @(370.84,604.52) R
  pullup(D8out); // R3422.G$1 @(370.84,586.74) R
  pullup(D9out); // R3423.G$1 @(370.84,568.96) R
  pullup(D10out); // R3424.G$1 @(370.84,551.18) R
  pullup(D11out); // R3425.G$1 @(370.84,533.4) R
  pullup(D12out); // R3426.G$1 @(370.84,515.62) R
  pullup(D13out); // R3427.G$1 @(370.84,497.84) R
  pullup(D14out); // R3428.G$1 @(370.84,480.06) R
  pullup(BPLCON0); // R3429.G$1 @(88.9,-73.66) R
  pullup(BPL6DAT); // R3430.G$1 @(114.3,-73.66) R
  pullup(BPL5DAT); // R3431.G$1 @(139.7,-73.66) R
  pullup(BPL4DAT); // R3432.G$1 @(165.1,-73.66) R
  pullup(BPLCON2); // R3433.G$1 @(190.5,-73.66) R
  pullup(BPLCON3); // R3434.G$1 @(218.44,-73.66) R
  bootstrap R3435(.d(JOYTEST), .clk(CK1), .q(n_IC12749_C_P_3)); // R3435.G$1 @(-1437.64,635) R (clockogator gate)
  pullup(CLXCON); // R3467.G$1 @(246.38,-73.66) R
  pullup(BPL3DAT); // R3468.G$1 @(274.32,-73.66) R
  pullup(BPL2DAT); // R3469.G$1 @(302.26,-73.66) R
  pullup(BPL1DAT); // R3470.G$1 @(330.2,-73.66) R
  bootstrap R3516(.d(BPL6DAT), .clk(CK1), .q(n_IC12693_C_P_3)); // R3516.G$1 @(109.22,-299.72) R (clockogator gate)
  bootstrap R3517(.d(BPL5DAT), .clk(CK1), .q(n_IC12694_C_P_3)); // R3517.G$1 @(134.62,-299.72) R (clockogator gate)
  bootstrap R3518(.d(BPL4DAT), .clk(CK1), .q(n_IC12695_C_P_3)); // R3518.G$1 @(160.02,-299.72) R (clockogator gate)
  bootstrap R3519(.d(BPLCON2), .clk(CK1), .q(n_IC12696_C_P_3)); // R3519.G$1 @(185.42,-299.72) R (clockogator gate)
  bootstrap R3520(.d(BPLCON0), .clk(CK1), .q(n_IC12697_C_P_3)); // R3520.G$1 @(83.82,-299.72) R (clockogator gate)
  bootstrap R3521(.d(BPLCON3), .clk(CK1), .q(n_IC12698_C_P_3)); // R3521.G$1 @(213.36,-299.72) R (clockogator gate)
  bootstrap R3522(.d(CLXCON), .clk(CK1), .q(n_IC12685_C_P_3)); // R3522.G$1 @(241.3,-299.72) R (clockogator gate)
  bootstrap R3523(.d(BPL3DAT), .clk(CK1), .q(n_IC12688_C_P_3)); // R3523.G$1 @(269.24,-299.72) R (clockogator gate)
  bootstrap R3524(.d(BPL2DAT), .clk(CK1), .q(n_IC12689_C_P_3)); // R3524.G$1 @(297.18,-299.72) R (clockogator gate)
  bootstrap R3525(.d(BPL1DAT), .clk(CK1), .q(n_IC12692_C_P_3)); // R3525.G$1 @(325.12,-299.72) R (clockogator gate)
  pullup(DENISEID); // R3526.G$1 @(-533.4,-337.82) R
  pullup(VHPOSW); // R3527.G$1 @(-502.92,-127) R
  pullup(STRLONG); // R3528.G$1 @(-492.76,-127) R
  pullup(JOYTEST); // R3529.G$1 @(-477.52,-127) R
  pullup(DIWSTRT); // R3530.G$1 @(-467.36,-127) R
  pullup(STRHOR); // R3531.G$1 @(-447.04,-127) R
  pullup(DIWSTOP); // R3532.G$1 @(-436.88,-127) R
  pullup(STREQU); // R3533.G$1 @(-426.72,-127) R
  pullup(STRVBL); // R3534.G$1 @(-411.48,-127) R
  pullup(BPL1DAT); // R3535.G$1 @(-401.32,-127) R
  pullup(BPLCON1); // R3536.G$1 @(-391.16,-127) R
  pullup(SPR7CTL); // R3537.G$1 @(-370.84,-127) R
  pullup(SPR7POS); // R3538.G$1 @(-350.52,-127) R
  pullup(SPR6CTL); // R3539.G$1 @(-304.8,-127) R
  pullup(SPR6POS); // R3540.G$1 @(-325.12,-127) R
  pullup(SPR5POS); // R3541.G$1 @(-259.08,-127) R
  pullup(SPR4POS); // R3542.G$1 @(-233.68,-127) R
  pullup(SPR4CTL); // R3543.G$1 @(-213.36,-127) R
  pullup(SPR5CTL); // R3544.G$1 @(-279.4,-127) R
  pullup(SPR0CTL); // R3545.G$1 @(-30.48,-127) R
  pullup(SPR0POS); // R3546.G$1 @(-50.8,-127) R
  pullup(SPR1POS); // R3547.G$1 @(-76.2,-127) R
  pullup(SPR1CTL); // R3548.G$1 @(-96.52,-127) R
  pullup(SPR2CTL); // R3549.G$1 @(-121.92,-127) R
  pullup(SPR2POS); // R3550.G$1 @(-142.24,-127) R
  pullup(SPR3POS); // R3551.G$1 @(-167.64,-127) R
  pullup(SPR3CTL); // R3552.G$1 @(-187.96,-127) R
  pullup(DIWHIGH); // R3553.G$1 @(-20.32,-337.82) R
  pullup(SPR7DATB); // R3554.G$1 @(-381,-337.82) R
  pullup(SPR7DATA); // R3555.G$1 @(-360.68,-337.82) R
  pullup(SPR6DATB); // R3556.G$1 @(-335.28,-337.82) R
  pullup(SPR6DATA); // R3557.G$1 @(-314.96,-337.82) R
  pullup(SPR5DATB); // R3558.G$1 @(-289.56,-337.82) R
  pullup(SPR5DATA); // R3559.G$1 @(-269.24,-337.82) R
  pullup(SPR4DATB); // R3560.G$1 @(-243.84,-337.82) R
  pullup(SPR4DATA); // R3561.G$1 @(-223.52,-337.82) R
  pullup(SPR3DATB); // R3562.G$1 @(-198.12,-337.82) R
  pullup(SPR3DATA); // R3563.G$1 @(-177.8,-337.82) R
  pullup(SPR2DATB); // R3564.G$1 @(-152.4,-337.82) R
  pullup(SPR2DATA); // R3565.G$1 @(-132.08,-337.82) R
  pullup(SPR1DATB); // R3566.G$1 @(-106.68,-337.82) R
  pullup(SPR1DATA); // R3567.G$1 @(-86.36,-337.82) R
  pullup(SPR0DATB); // R3568.G$1 @(-60.96,-337.82) R
  pullup(SPR0DATA); // R3569.G$1 @(-40.64,-337.82) R
  bootstrap R3570(.d(DIWHIGH), .clk(CK1), .q(n_IC12705_C_P_3)); // R3570.G$1 @(-7.62,-129.54) R (clockogator gate)
  rtran R3571(n_IC12720_A_I, n_C24_G_1_2); // R3571.G$1 @(-1094.74,668.02) R
  rtran R3572(n_IC12720_F_O, n_C25_G_1_2); // R3572.G$1 @(-1056.64,668.02) R
  rtran R3573(n_IC12720_E_O, n_C26_G_1_2); // R3573.G$1 @(-1018.54,668.02) R
  rtran R3574(n_IC12720_D_O, n_C27_G_1_2); // R3574.G$1 @(-980.44,668.02) R
  pullup(JOY0DAT); // R3575.G$1 @(-518.16,-127) R
  pullup(CLXDAT); // R3576.G$1 @(-528.32,-127) R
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
  bufif1 (strong0, pull1) IC12304__bpl5dat_1_C(n_IC12303__bpl5dat_1_C_P_2, n_IC12304__bpl5dat_1_C_P_2, BPL5_SH); // IC12304__bpl5dat_1.C @(205.74,-447.04)
  bufif1 (strong0, pull1) IC12304__bpl5dat_10_C(n_IC12303__bpl5dat_10_C_P_2, n_IC12304__bpl5dat_10_C_P_2, BPL5_SH); // IC12304__bpl5dat_10.C @(205.74,-447.04)
  bufif1 (strong0, pull1) IC12304__bpl5dat_11_C(n_IC12303__bpl5dat_11_C_P_2, n_IC12304__bpl5dat_11_C_P_2, BPL5_SH); // IC12304__bpl5dat_11.C @(205.74,-447.04)
  bufif1 (strong0, pull1) IC12304__bpl5dat_12_C(n_IC12303__bpl5dat_12_C_P_2, n_IC12304__bpl5dat_12_C_P_2, BPL5_SH); // IC12304__bpl5dat_12.C @(205.74,-447.04)
  bufif1 (strong0, pull1) IC12304__bpl5dat_13_C(n_IC12303__bpl5dat_13_C_P_2, n_IC12304__bpl5dat_13_C_P_2, BPL5_SH); // IC12304__bpl5dat_13.C @(205.74,-447.04)
  bufif1 (strong0, pull1) IC12304__bpl5dat_14_C(n_IC12303__bpl5dat_14_C_P_2, n_IC12304__bpl5dat_14_C_P_2, BPL5_SH); // IC12304__bpl5dat_14.C @(205.74,-447.04)
  bufif1 (strong0, pull1) IC12304__bpl5dat_15_C(n_IC12303__bpl5dat_15_C_P_2, n_IC12304__bpl5dat_15_C_P_2, BPL5_SH); // IC12304__bpl5dat_15.C @(205.74,-447.04)
  bufif1 (strong0, pull1) IC12304__bpl5dat_2_C(n_IC12303__bpl5dat_2_C_P_2, n_IC12304__bpl5dat_2_C_P_2, BPL5_SH); // IC12304__bpl5dat_2.C @(205.74,-447.04)
  bufif1 (strong0, pull1) IC12304__bpl5dat_3_C(n_IC12303__bpl5dat_3_C_P_2, n_IC12304__bpl5dat_3_C_P_2, BPL5_SH); // IC12304__bpl5dat_3.C @(205.74,-447.04)
  bufif1 (strong0, pull1) IC12304__bpl5dat_4_C(n_IC12303__bpl5dat_4_C_P_2, n_IC12304__bpl5dat_4_C_P_2, BPL5_SH); // IC12304__bpl5dat_4.C @(205.74,-447.04)
  bufif1 (strong0, pull1) IC12304__bpl5dat_5_C(n_IC12303__bpl5dat_5_C_P_2, n_IC12304__bpl5dat_5_C_P_2, BPL5_SH); // IC12304__bpl5dat_5.C @(205.74,-447.04)
  bufif1 (strong0, pull1) IC12304__bpl5dat_6_C(n_IC12303__bpl5dat_6_C_P_2, n_IC12304__bpl5dat_6_C_P_2, BPL5_SH); // IC12304__bpl5dat_6.C @(205.74,-447.04)
  bufif1 (strong0, pull1) IC12304__bpl5dat_7_C(n_IC12303__bpl5dat_7_C_P_2, n_IC12304__bpl5dat_7_C_P_2, BPL5_SH); // IC12304__bpl5dat_7.C @(205.74,-447.04)
  bufif1 (strong0, pull1) IC12304__bpl5dat_8_C(n_IC12303__bpl5dat_8_C_P_2, n_IC12304__bpl5dat_8_C_P_2, BPL5_SH); // IC12304__bpl5dat_8.C @(205.74,-447.04)
  bufif1 (strong0, pull1) IC12304__bpl5dat_9_C(n_IC12303__bpl5dat_9_C_P_2, n_IC12304__bpl5dat_9_C_P_2, BPL5_SH); // IC12304__bpl5dat_9.C @(205.74,-447.04)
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
  bufif1 (strong0, pull1) IC12310__bpl3_c0_1_C(n_IC12309__bpl3_c0_1_C_P_2, n_IC12310__bpl3_c0_1_C_P_1, BPL5_SH); // IC12310__bpl3_c0_1.C @(-350.52,-457.2)
  bufif1 (strong0, pull1) IC12310__bpl3_c0_2_C(n_IC12309__bpl3_c0_2_C_P_2, n_IC12310__bpl3_c0_2_C_P_1, BPL5_SH); // IC12310__bpl3_c0_2.C @(-350.52,-457.2)
  bufif1 (strong0, pull1) IC12310__bpl3_c0_3_C(n_IC12309__bpl3_c0_3_C_P_2, n_IC12310__bpl3_c0_3_C_P_1, BPL5_SH); // IC12310__bpl3_c0_3.C @(-350.52,-457.2)
  bufif1 (strong0, pull1) IC12310__bpl3_c0_4_C(n_IC12309__bpl3_c0_4_C_P_2, n_IC12310__bpl3_c0_4_C_P_1, BPL5_SH); // IC12310__bpl3_c0_4.C @(-350.52,-457.2)
  bufif1 (strong0, pull1) IC12310__bpl3_c0_5_C(n_IC12309__bpl3_c0_5_C_P_2, n_IC12310__bpl3_c0_5_C_P_1, BPL5_SH); // IC12310__bpl3_c0_5.C @(-350.52,-457.2)
  bufif1 (strong0, pull1) IC12310__bpl3_c0_6_C(n_IC12309__bpl3_c0_6_C_P_2, n_IC12310__bpl3_c0_6_C_P_1, BPL5_SH); // IC12310__bpl3_c0_6.C @(-350.52,-457.2)
  bufif1 (strong0, pull1) IC12310__bpl3_c0_7_C(n_IC12309__bpl3_c0_7_C_P_2, n_IC12310__bpl3_c0_7_C_P_1, BPL5_SH); // IC12310__bpl3_c0_7.C @(-350.52,-457.2)
  bufif1 (strong0, pull1) IC12311__bpl3_c0_1_C(n_IC12309__bpl3_c0_1_C_P_2, n_IC12311__bpl3_c0_1_C_P_1, BPL3_SH); // IC12311__bpl3_c0_1.C @(-330.2,-457.2)
  bufif1 (strong0, pull1) IC12311__bpl3_c0_2_C(n_IC12309__bpl3_c0_2_C_P_2, n_IC12311__bpl3_c0_2_C_P_1, BPL3_SH); // IC12311__bpl3_c0_2.C @(-330.2,-457.2)
  bufif1 (strong0, pull1) IC12311__bpl3_c0_3_C(n_IC12309__bpl3_c0_3_C_P_2, n_IC12311__bpl3_c0_3_C_P_1, BPL3_SH); // IC12311__bpl3_c0_3.C @(-330.2,-457.2)
  bufif1 (strong0, pull1) IC12311__bpl3_c0_4_C(n_IC12309__bpl3_c0_4_C_P_2, n_IC12311__bpl3_c0_4_C_P_1, BPL3_SH); // IC12311__bpl3_c0_4.C @(-330.2,-457.2)
  bufif1 (strong0, pull1) IC12311__bpl3_c0_5_C(n_IC12309__bpl3_c0_5_C_P_2, n_IC12311__bpl3_c0_5_C_P_1, BPL3_SH); // IC12311__bpl3_c0_5.C @(-330.2,-457.2)
  bufif1 (strong0, pull1) IC12311__bpl3_c0_6_C(n_IC12309__bpl3_c0_6_C_P_2, n_IC12311__bpl3_c0_6_C_P_1, BPL3_SH); // IC12311__bpl3_c0_6.C @(-330.2,-457.2)
  bufif1 (strong0, pull1) IC12311__bpl3_c0_7_C(n_IC12309__bpl3_c0_7_C_P_2, n_IC12311__bpl3_c0_7_C_P_1, BPL3_SH); // IC12311__bpl3_c0_7.C @(-330.2,-457.2)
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
  bufif1 (strong0, pull1) IC12317__bpl3_c1_1_C(n_IC12316__bpl3_c1_1_C_P_2, B3_Q14, BPL5_SH); // IC12317__bpl3_c1_1.C @(-215.9,-457.2)
  bufif1 (strong0, pull1) IC12317__bpl3_c1_2_C(n_IC12316__bpl3_c1_2_C_P_2, n_IC12311__bpl3_c0_1_C_P_1, BPL5_SH); // IC12317__bpl3_c1_2.C @(-215.9,-457.2)
  bufif1 (strong0, pull1) IC12317__bpl3_c1_3_C(n_IC12316__bpl3_c1_3_C_P_2, n_IC12311__bpl3_c0_2_C_P_1, BPL5_SH); // IC12317__bpl3_c1_3.C @(-215.9,-457.2)
  bufif1 (strong0, pull1) IC12317__bpl3_c1_4_C(n_IC12316__bpl3_c1_4_C_P_2, n_IC12311__bpl3_c0_3_C_P_1, BPL5_SH); // IC12317__bpl3_c1_4.C @(-215.9,-457.2)
  bufif1 (strong0, pull1) IC12317__bpl3_c1_5_C(n_IC12316__bpl3_c1_5_C_P_2, n_IC12311__bpl3_c0_4_C_P_1, BPL5_SH); // IC12317__bpl3_c1_5.C @(-215.9,-457.2)
  bufif1 (strong0, pull1) IC12317__bpl3_c1_6_C(n_IC12316__bpl3_c1_6_C_P_2, n_IC12311__bpl3_c0_5_C_P_1, BPL5_SH); // IC12317__bpl3_c1_6.C @(-215.9,-457.2)
  bufif1 (strong0, pull1) IC12317__bpl3_c1_7_C(n_IC12316__bpl3_c1_7_C_P_2, n_IC12311__bpl3_c0_6_C_P_1, BPL5_SH); // IC12317__bpl3_c1_7.C @(-215.9,-457.2)
  bufif1 (strong0, pull1) IC12318__bpl3_c1_1_C(n_IC12316__bpl3_c1_1_C_P_2, n_IC12310__bpl3_c0_1_C_P_1, BPL3_SH); // IC12318__bpl3_c1_1.C @(-195.58,-457.2)
  bufif1 (strong0, pull1) IC12318__bpl3_c1_2_C(n_IC12316__bpl3_c1_2_C_P_2, n_IC12310__bpl3_c0_2_C_P_1, BPL3_SH); // IC12318__bpl3_c1_2.C @(-195.58,-457.2)
  bufif1 (strong0, pull1) IC12318__bpl3_c1_3_C(n_IC12316__bpl3_c1_3_C_P_2, n_IC12310__bpl3_c0_3_C_P_1, BPL3_SH); // IC12318__bpl3_c1_3.C @(-195.58,-457.2)
  bufif1 (strong0, pull1) IC12318__bpl3_c1_4_C(n_IC12316__bpl3_c1_4_C_P_2, n_IC12310__bpl3_c0_4_C_P_1, BPL3_SH); // IC12318__bpl3_c1_4.C @(-195.58,-457.2)
  bufif1 (strong0, pull1) IC12318__bpl3_c1_5_C(n_IC12316__bpl3_c1_5_C_P_2, n_IC12310__bpl3_c0_5_C_P_1, BPL3_SH); // IC12318__bpl3_c1_5.C @(-195.58,-457.2)
  bufif1 (strong0, pull1) IC12318__bpl3_c1_6_C(n_IC12316__bpl3_c1_6_C_P_2, n_IC12310__bpl3_c0_6_C_P_1, BPL3_SH); // IC12318__bpl3_c1_6.C @(-195.58,-457.2)
  bufif1 (strong0, pull1) IC12318__bpl3_c1_7_C(n_IC12316__bpl3_c1_7_C_P_2, n_IC12310__bpl3_c0_7_C_P_1, BPL3_SH); // IC12318__bpl3_c1_7.C @(-195.58,-457.2)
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
  bufif1 (strong0, pull1) IC12324__bpl2_c0_1_C(n_IC12323__bpl2_c0_1_C_P_2, n_IC12324__bpl2_c0_1_C_P_1, BPL6_SH); // IC12324__bpl2_c0_1.C @(-975.36,-480.06)
  bufif1 (strong0, pull1) IC12324__bpl2_c0_2_C(n_IC12323__bpl2_c0_2_C_P_2, n_IC12324__bpl2_c0_2_C_P_1, BPL6_SH); // IC12324__bpl2_c0_2.C @(-975.36,-480.06)
  bufif1 (strong0, pull1) IC12324__bpl2_c0_3_C(n_IC12323__bpl2_c0_3_C_P_2, n_IC12324__bpl2_c0_3_C_P_1, BPL6_SH); // IC12324__bpl2_c0_3.C @(-975.36,-480.06)
  bufif1 (strong0, pull1) IC12325__bpl2_c0_1_C(n_IC12323__bpl2_c0_1_C_P_2, n_IC12325__bpl2_c0_1_C_P_1, BPL4_SH); // IC12325__bpl2_c0_1.C @(-955.04,-480.06)
  bufif1 (strong0, pull1) IC12325__bpl2_c0_2_C(n_IC12323__bpl2_c0_2_C_P_2, n_IC12325__bpl2_c0_2_C_P_1, BPL4_SH); // IC12325__bpl2_c0_2.C @(-955.04,-480.06)
  bufif1 (strong0, pull1) IC12325__bpl2_c0_3_C(n_IC12323__bpl2_c0_3_C_P_2, n_IC12325__bpl2_c0_3_C_P_1, BPL4_SH); // IC12325__bpl2_c0_3.C @(-955.04,-480.06)
  bufif1 (strong0, pull1) IC12326__bpl2_c0_1_C(n_IC12323__bpl2_c0_1_C_P_2, n_IC12326__bpl2_c0_1_C_P_1, BPL2_SH); // IC12326__bpl2_c0_1.C @(-934.72,-480.06)
  bufif1 (strong0, pull1) IC12326__bpl2_c0_2_C(n_IC12323__bpl2_c0_2_C_P_2, n_IC12326__bpl2_c0_2_C_P_1, BPL2_SH); // IC12326__bpl2_c0_2.C @(-934.72,-480.06)
  bufif1 (strong0, pull1) IC12326__bpl2_c0_3_C(n_IC12323__bpl2_c0_3_C_P_2, n_IC12326__bpl2_c0_3_C_P_1, BPL2_SH); // IC12326__bpl2_c0_3.C @(-934.72,-480.06)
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
  bufif1 (strong0, pull1) IC12332__bpl2_c1_1_C(n_IC12331__bpl2_c1_1_C_P_2, B2_Q12, BPL6_SH); // IC12332__bpl2_c1_1.C @(-820.42,-480.06)
  bufif1 (strong0, pull1) IC12332__bpl2_c1_2_C(n_IC12331__bpl2_c1_2_C_P_2, n_IC12326__bpl2_c0_1_C_P_1, BPL6_SH); // IC12332__bpl2_c1_2.C @(-820.42,-480.06)
  bufif1 (strong0, pull1) IC12332__bpl2_c1_3_C(n_IC12331__bpl2_c1_3_C_P_2, n_IC12326__bpl2_c0_2_C_P_1, BPL6_SH); // IC12332__bpl2_c1_3.C @(-820.42,-480.06)
  bufif1 (strong0, pull1) IC12333__bpl2_c1_1_C(n_IC12331__bpl2_c1_1_C_P_2, n_IC12324__bpl2_c0_1_C_P_1, BPL4_SH); // IC12333__bpl2_c1_1.C @(-800.1,-480.06)
  bufif1 (strong0, pull1) IC12333__bpl2_c1_2_C(n_IC12331__bpl2_c1_2_C_P_2, n_IC12324__bpl2_c0_2_C_P_1, BPL4_SH); // IC12333__bpl2_c1_2.C @(-800.1,-480.06)
  bufif1 (strong0, pull1) IC12333__bpl2_c1_3_C(n_IC12331__bpl2_c1_3_C_P_2, n_IC12324__bpl2_c0_3_C_P_1, BPL4_SH); // IC12333__bpl2_c1_3.C @(-800.1,-480.06)
  bufif1 (strong0, pull1) IC12334__bpl2_c1_1_C(n_IC12331__bpl2_c1_1_C_P_2, n_IC12334__bpl2_c1_1_C_P_1, BPL2_SH); // IC12334__bpl2_c1_1.C @(-779.78,-480.06)
  bufif1 (strong0, pull1) IC12334__bpl2_c1_2_C(n_IC12331__bpl2_c1_2_C_P_2, n_IC12334__bpl2_c1_2_C_P_1, BPL2_SH); // IC12334__bpl2_c1_2.C @(-779.78,-480.06)
  bufif1 (strong0, pull1) IC12334__bpl2_c1_3_C(n_IC12331__bpl2_c1_3_C_P_2, n_IC12334__bpl2_c1_3_C_P_1, BPL2_SH); // IC12334__bpl2_c1_3.C @(-779.78,-480.06)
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
  bufif1 (strong0, pull1) IC12340__bpl2_c2_1_C(n_IC12339__bpl2_c2_1_C_P_2, B2_Q13, BPL6_SH); // IC12340__bpl2_c2_1.C @(-665.48,-480.06)
  bufif1 (strong0, pull1) IC12340__bpl2_c2_2_C(n_IC12339__bpl2_c2_2_C_P_2, n_IC12334__bpl2_c1_1_C_P_1, BPL6_SH); // IC12340__bpl2_c2_2.C @(-665.48,-480.06)
  bufif1 (strong0, pull1) IC12340__bpl2_c2_3_C(n_IC12339__bpl2_c2_3_C_P_2, n_IC12334__bpl2_c1_2_C_P_1, BPL6_SH); // IC12340__bpl2_c2_3.C @(-665.48,-480.06)
  bufif1 (strong0, pull1) IC12341__bpl2_c2_1_C(n_IC12339__bpl2_c2_1_C_P_2, B2_Q12, BPL4_SH); // IC12341__bpl2_c2_1.C @(-645.16,-480.06)
  bufif1 (strong0, pull1) IC12341__bpl2_c2_2_C(n_IC12339__bpl2_c2_2_C_P_2, n_IC12326__bpl2_c0_1_C_P_1, BPL4_SH); // IC12341__bpl2_c2_2.C @(-645.16,-480.06)
  bufif1 (strong0, pull1) IC12341__bpl2_c2_3_C(n_IC12339__bpl2_c2_3_C_P_2, n_IC12326__bpl2_c0_2_C_P_1, BPL4_SH); // IC12341__bpl2_c2_3.C @(-645.16,-480.06)
  bufif1 (strong0, pull1) IC12342__bpl2_c2_1_C(n_IC12339__bpl2_c2_1_C_P_2, n_IC12325__bpl2_c0_1_C_P_1, BPL2_SH); // IC12342__bpl2_c2_1.C @(-624.84,-480.06)
  bufif1 (strong0, pull1) IC12342__bpl2_c2_2_C(n_IC12339__bpl2_c2_2_C_P_2, n_IC12325__bpl2_c0_2_C_P_1, BPL2_SH); // IC12342__bpl2_c2_2.C @(-624.84,-480.06)
  bufif1 (strong0, pull1) IC12342__bpl2_c2_3_C(n_IC12339__bpl2_c2_3_C_P_2, n_IC12325__bpl2_c0_3_C_P_1, BPL2_SH); // IC12342__bpl2_c2_3.C @(-624.84,-480.06)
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
  bufif1 (strong0, pull1) IC12348__bpl2_c3_1_C(n_IC12347__bpl2_c3_1_C_P_2, B2_Q14, BPL6_SH); // IC12348__bpl2_c3_1.C @(-510.54,-480.06)
  bufif1 (strong0, pull1) IC12348__bpl2_c3_2_C(n_IC12347__bpl2_c3_2_C_P_2, n_IC12325__bpl2_c0_1_C_P_1, BPL6_SH); // IC12348__bpl2_c3_2.C @(-510.54,-480.06)
  bufif1 (strong0, pull1) IC12348__bpl2_c3_3_C(n_IC12347__bpl2_c3_3_C_P_2, n_IC12325__bpl2_c0_2_C_P_1, BPL6_SH); // IC12348__bpl2_c3_3.C @(-510.54,-480.06)
  bufif1 (strong0, pull1) IC12349__bpl2_c3_1_C(n_IC12347__bpl2_c3_1_C_P_2, B2_Q13, BPL4_SH); // IC12349__bpl2_c3_1.C @(-490.22,-480.06)
  bufif1 (strong0, pull1) IC12349__bpl2_c3_2_C(n_IC12347__bpl2_c3_2_C_P_2, n_IC12334__bpl2_c1_1_C_P_1, BPL4_SH); // IC12349__bpl2_c3_2.C @(-490.22,-480.06)
  bufif1 (strong0, pull1) IC12349__bpl2_c3_3_C(n_IC12347__bpl2_c3_3_C_P_2, n_IC12334__bpl2_c1_2_C_P_1, BPL4_SH); // IC12349__bpl2_c3_3.C @(-490.22,-480.06)
  bufif1 (strong0, pull1) IC12350__bpl2_c3_1_C(n_IC12347__bpl2_c3_1_C_P_2, n_IC12324__bpl2_c0_1_C_P_1, BPL2_SH); // IC12350__bpl2_c3_1.C @(-469.9,-480.06)
  bufif1 (strong0, pull1) IC12350__bpl2_c3_2_C(n_IC12347__bpl2_c3_2_C_P_2, n_IC12324__bpl2_c0_2_C_P_1, BPL2_SH); // IC12350__bpl2_c3_2.C @(-469.9,-480.06)
  bufif1 (strong0, pull1) IC12350__bpl2_c3_3_C(n_IC12347__bpl2_c3_3_C_P_2, n_IC12324__bpl2_c0_3_C_P_1, BPL2_SH); // IC12350__bpl2_c3_3.C @(-469.9,-480.06)
  latch_d IC12351__bpl2_c3_1_G_1(.d(n_IC12347__bpl2_c3_1_C_P_2), .c(vcc), .q(n_IC12351__bpl2_c3_1_G_1_Q)); // IC12351__bpl2_c3_1.G$1 @(-535.94,-502.92)
  latch_d IC12351__bpl2_c3_2_G_1(.d(n_IC12347__bpl2_c3_2_C_P_2), .c(vcc), .q(n_IC12351__bpl2_c3_2_G_1_Q)); // IC12351__bpl2_c3_2.G$1 @(-535.94,-502.92)
  latch_d IC12351__bpl2_c3_3_G_1(.d(n_IC12347__bpl2_c3_3_C_P_2), .c(vcc), .q(n_IC12351__bpl2_c3_3_G_1_Q)); // IC12351__bpl2_c3_3.G$1 @(-535.94,-502.92)
  latch_d IC12352__bpl2_c3_1_G_1(.d(n_IC12351__bpl2_c3_1_G_1_Q), .c(C7M1), .q(B2_Q15)); // IC12352__bpl2_c3_1.G$1 @(-535.94,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12352__bpl2_c3_2_G_1(.d(n_IC12351__bpl2_c3_2_G_1_Q), .c(C7M1), .q(n_IC12324__bpl2_c0_1_C_P_1)); // IC12352__bpl2_c3_2.G$1 @(-535.94,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12352__bpl2_c3_3_G_1(.d(n_IC12351__bpl2_c3_3_G_1_Q), .c(C7M1), .q(n_IC12324__bpl2_c0_2_C_P_1)); // IC12352__bpl2_c3_3.G$1 @(-535.94,-520.7) (clock C7M2 as drawn, see fixups)
  latch_d IC12353__bplcon3_1_G_1(.d(D2in), .c(cBPLCON3), .q(n_IC12353__bplcon3_1_G_1_Q)); // IC12353__bplcon3_1.G$1 @(-1353.82,-172.72)
  latch_d IC12353__bplcon3_2_G_1(.d(D4in), .c(cBPLCON3), .q(n_IC12353__bplcon3_2_G_1_Q)); // IC12353__bplcon3_2.G$1 @(-1353.82,-172.72)
  latch_d IC12353__bplcon3_3_G_1(.d(D5in), .c(cBPLCON3), .q(n_IC12353__bplcon3_3_G_1_Q)); // IC12353__bplcon3_3.G$1 @(-1353.82,-172.72)
  and #1 IC12354__bplcon3_1_A(ZDCLKEN, n_IC12353__bplcon3_1_G_1_Q, ENBPLCN3); // IC12354__bplcon3_1.A @(-1328.42,-177.8)
  and #1 IC12354__bplcon3_2_A(BRDNTRAN, n_IC12353__bplcon3_2_G_1_Q, ENBPLCN3); // IC12354__bplcon3_2.A @(-1328.42,-177.8)
  and #1 IC12354__bplcon3_3_A(BRDRBLNK, n_IC12353__bplcon3_3_G_1_Q, ENBPLCN3); // IC12354__bplcon3_3.A @(-1328.42,-177.8)
  latch_d IC12355__bplcon0_1_G_1(.d(D6in), .c(cBPLCON0), .q(SHRES)); // IC12355__bplcon0_1.G$1 @(-1353.82,-276.86)
  latch_d IC12355__bplcon0_2_G_1(.d(D8in), .c(cBPLCON0), .q(GAUD)); // IC12355__bplcon0_2.G$1 @(-1353.82,-276.86)
  latch_d IC12355__bplcon0_3_G_1(.d(D9in), .c(cBPLCON0), .q(COLOR)); // IC12355__bplcon0_3.G$1 @(-1353.82,-276.86)
  latch_d IC12355__bplcon0_4_G_1(.d(D10in), .c(cBPLCON0), .q(DPF)); // IC12355__bplcon0_4.G$1 @(-1353.82,-276.86)
  latch_d IC12355__bplcon0_5_G_1(.d(D11in), .c(cBPLCON0), .q(HAM)); // IC12355__bplcon0_5.G$1 @(-1353.82,-276.86)
  latch_d IC12355__bplcon0_6_G_1(.d(D12in), .c(cBPLCON0), .q(BPUC0)); // IC12355__bplcon0_6.G$1 @(-1353.82,-276.86)
  latch_d IC12355__bplcon0_7_G_1(.d(D13in), .c(cBPLCON0), .q(BPUC1)); // IC12355__bplcon0_7.G$1 @(-1353.82,-276.86)
  latch_d IC12355__bplcon0_8_G_1(.d(D14in), .c(cBPLCON0), .q(BPUC2)); // IC12355__bplcon0_8.G$1 @(-1353.82,-276.86)
  latch_d IC12355__bplcon0_9_G_1(.d(D15in), .c(cBPLCON0), .q(n_HRES_raw)); // IC12355__bplcon0_9.G$1 @(-1353.82,-276.86) (pin relabelled, see fixups)
  latch_d IC12356__bplcon2_1_G_1(.d(D1in), .c(cBPLCON2), .q(n_PF1P1_true)); // IC12356__bplcon2_1.G$1 @(-711.2,-233.68) (pin relabelled, see fixups)
  latch_d IC12356__bplcon2_10_G_1(.d(D12in), .c(cBPLCON2), .q(n_ZDPSEL0_true)); // IC12356__bplcon2_10.G$1 @(-711.2,-233.68) (pin relabelled, see fixups)
  latch_d IC12356__bplcon2_11_G_1(.d(D13in), .c(cBPLCON2), .q(n_ZDPSEL1_true)); // IC12356__bplcon2_11.G$1 @(-711.2,-233.68) (pin relabelled, see fixups)
  latch_d IC12356__bplcon2_12_G_1(.d(D14in), .c(cBPLCON2), .q(n_ZDPSEL2_true)); // IC12356__bplcon2_12.G$1 @(-711.2,-233.68) (pin relabelled, see fixups)
  latch_d IC12356__bplcon2_2_G_1(.d(D2in), .c(cBPLCON2), .q(n_PF1P2_true)); // IC12356__bplcon2_2.G$1 @(-711.2,-233.68) (pin relabelled, see fixups)
  latch_d IC12356__bplcon2_3_G_1(.d(D3in), .c(cBPLCON2), .q(n_PF2P0_true)); // IC12356__bplcon2_3.G$1 @(-711.2,-233.68) (pin relabelled, see fixups)
  latch_d IC12356__bplcon2_4_G_1(.d(D4in), .c(cBPLCON2), .q(n_PF2P1_true)); // IC12356__bplcon2_4.G$1 @(-711.2,-233.68) (pin relabelled, see fixups)
  latch_d IC12356__bplcon2_5_G_1(.d(D5in), .c(cBPLCON2), .q(n_PF2P2_true)); // IC12356__bplcon2_5.G$1 @(-711.2,-233.68) (pin relabelled, see fixups)
  latch_d IC12356__bplcon2_6_G_1(.d(D6in), .c(cBPLCON2), .q(n_PF2PRI_true)); // IC12356__bplcon2_6.G$1 @(-711.2,-233.68) (pin relabelled, see fixups)
  latch_d IC12356__bplcon2_7_G_1(.d(D9in), .c(cBPLCON2), .q(n_KILLEHB_true)); // IC12356__bplcon2_7.G$1 @(-711.2,-233.68) (pin relabelled, see fixups)
  latch_d IC12356__bplcon2_8_G_1(.d(D10in), .c(cBPLCON2), .q(n_ZDCTEN_true)); // IC12356__bplcon2_8.G$1 @(-711.2,-233.68) (pin relabelled, see fixups)
  latch_d IC12356__bplcon2_9_G_1(.d(D11in), .c(cBPLCON2), .q(n_ZDBPEN_true)); // IC12356__bplcon2_9.G$1 @(-711.2,-233.68) (pin relabelled, see fixups)
  latch_d IC12357__clxcon_m_1_G_1(.d(D7in), .c(cCLXCON), .q(n_IC12357__clxcon_m_1_G_1_Q)); // IC12357__clxcon_m_1.G$1 @(-828.04,-243.84)
  latch_d IC12357__clxcon_m_2_G_1(.d(D8in), .c(cCLXCON), .q(n_IC12357__clxcon_m_2_G_1_Q)); // IC12357__clxcon_m_2.G$1 @(-828.04,-243.84)
  latch_d IC12357__clxcon_m_3_G_1(.d(D9in), .c(cCLXCON), .q(n_IC12357__clxcon_m_3_G_1_Q)); // IC12357__clxcon_m_3.G$1 @(-828.04,-243.84)
  latch_d IC12357__clxcon_m_4_G_1(.d(D10in), .c(cCLXCON), .q(n_IC12357__clxcon_m_4_G_1_Q)); // IC12357__clxcon_m_4.G$1 @(-828.04,-243.84)
  latch_d IC12357__clxcon_m_5_G_1(.d(D11in), .c(cCLXCON), .q(n_IC12357__clxcon_m_5_G_1_Q)); // IC12357__clxcon_m_5.G$1 @(-828.04,-243.84)
  latch_d IC12358__clxcon_m_1_G_1(.d(n_IC12357__clxcon_m_1_G_1_Q), .c(C7M2), .q(ENBP2)); // IC12358__clxcon_m_1.G$1 @(-810.26,-243.84)
  latch_d IC12358__clxcon_m_2_G_1(.d(n_IC12357__clxcon_m_2_G_1_Q), .c(C7M2), .q(ENBP3)); // IC12358__clxcon_m_2.G$1 @(-810.26,-243.84)
  latch_d IC12358__clxcon_m_3_G_1(.d(n_IC12357__clxcon_m_3_G_1_Q), .c(C7M2), .q(ENBP4)); // IC12358__clxcon_m_3.G$1 @(-810.26,-243.84)
  latch_d IC12358__clxcon_m_4_G_1(.d(n_IC12357__clxcon_m_4_G_1_Q), .c(C7M2), .q(ENBP5)); // IC12358__clxcon_m_4.G$1 @(-810.26,-243.84)
  latch_d IC12358__clxcon_m_5_G_1(.d(n_IC12357__clxcon_m_5_G_1_Q), .c(C7M2), .q(ENBP6)); // IC12358__clxcon_m_5.G$1 @(-810.26,-243.84)
  latch_d IC12359__clxcon_l_1_G_1(.d(D1in), .c(cCLXCON), .q(n_IC12359__clxcon_l_1_G_1_Q)); // IC12359__clxcon_l_1.G$1 @(-828.04,-121.92)
  latch_d IC12359__clxcon_l_2_G_1(.d(D2in), .c(cCLXCON), .q(n_IC12359__clxcon_l_2_G_1_Q)); // IC12359__clxcon_l_2.G$1 @(-828.04,-121.92)
  latch_d IC12359__clxcon_l_3_G_1(.d(D3in), .c(cCLXCON), .q(n_IC12359__clxcon_l_3_G_1_Q)); // IC12359__clxcon_l_3.G$1 @(-828.04,-121.92)
  latch_d IC12359__clxcon_l_4_G_1(.d(D4in), .c(cCLXCON), .q(n_IC12359__clxcon_l_4_G_1_Q)); // IC12359__clxcon_l_4.G$1 @(-828.04,-121.92)
  latch_d IC12359__clxcon_l_5_G_1(.d(D5in), .c(cCLXCON), .q(n_IC12359__clxcon_l_5_G_1_Q)); // IC12359__clxcon_l_5.G$1 @(-828.04,-121.92)
  latch_d IC12360__clxcon_l_1_G_1(.d(n_IC12359__clxcon_l_1_G_1_Q), .c(C7M2), .q(n_IC12360__clxcon_l_1_G_1_Q)); // IC12360__clxcon_l_1.G$1 @(-810.26,-121.92)
  latch_d IC12360__clxcon_l_2_G_1(.d(n_IC12359__clxcon_l_2_G_1_Q), .c(C7M2), .q(n_IC12360__clxcon_l_2_G_1_Q)); // IC12360__clxcon_l_2.G$1 @(-810.26,-121.92)
  latch_d IC12360__clxcon_l_3_G_1(.d(n_IC12359__clxcon_l_3_G_1_Q), .c(C7M2), .q(n_IC12360__clxcon_l_3_G_1_Q)); // IC12360__clxcon_l_3.G$1 @(-810.26,-121.92)
  latch_d IC12360__clxcon_l_4_G_1(.d(n_IC12359__clxcon_l_4_G_1_Q), .c(C7M2), .q(n_IC12360__clxcon_l_4_G_1_Q)); // IC12360__clxcon_l_4.G$1 @(-810.26,-121.92)
  latch_d IC12360__clxcon_l_5_G_1(.d(n_IC12359__clxcon_l_5_G_1_Q), .c(C7M2), .q(n_IC12360__clxcon_l_5_G_1_Q)); // IC12360__clxcon_l_5.G$1 @(-810.26,-121.92)
  latch_d IC12361__clxcon_h_1_G_1(.d(D13in), .c(cCLXCON), .q(n_IC12361__clxcon_h_1_G_1_Q)); // IC12361__clxcon_h_1.G$1 @(-828.04,-322.58)
  latch_d IC12361__clxcon_h_2_G_1(.d(D14in), .c(cCLXCON), .q(n_IC12361__clxcon_h_2_G_1_Q)); // IC12361__clxcon_h_2.G$1 @(-828.04,-322.58)
  latch_d IC12361__clxcon_h_3_G_1(.d(D15in), .c(cCLXCON), .q(n_IC12361__clxcon_h_3_G_1_Q)); // IC12361__clxcon_h_3.G$1 @(-828.04,-322.58)
  latch_d IC12362__clxcon_h_1_G_1(.d(n_IC12361__clxcon_h_1_G_1_Q), .c(C7M2), .q(S3E)); // IC12362__clxcon_h_1.G$1 @(-810.26,-322.58)
  latch_d IC12362__clxcon_h_2_G_1(.d(n_IC12361__clxcon_h_2_G_1_Q), .c(C7M2), .q(S5E)); // IC12362__clxcon_h_2.G$1 @(-810.26,-322.58)
  latch_d IC12362__clxcon_h_3_G_1(.d(n_IC12361__clxcon_h_3_G_1_Q), .c(C7M2), .q(S7E)); // IC12362__clxcon_h_3.G$1 @(-810.26,-322.58)
  latch_d IC12366__bpl1_c0_1_G_1(.d(D12in), .c(cBPL1DAT), .q(n_IC12366__bpl1_c0_1_G_1_Q)); // IC12366__bpl1_c0_1.G$1 @(-1666.24,-469.9)
  latch_d IC12366__bpl1_c0_2_G_1(.d(D8in), .c(cBPL1DAT), .q(n_IC12366__bpl1_c0_2_G_1_Q)); // IC12366__bpl1_c0_2.G$1 @(-1666.24,-469.9)
  latch_d IC12366__bpl1_c0_3_G_1(.d(D4in), .c(cBPL1DAT), .q(n_IC12366__bpl1_c0_3_G_1_Q)); // IC12366__bpl1_c0_3.G$1 @(-1666.24,-469.9)
  latch_d IC12367__bpl1_c0_1_G_1(.d(n_IC12366__bpl1_c0_1_G_1_Q), .c(BPL_LDAT), .q(n_IC12367__bpl1_c0_1_G_1_Q)); // IC12367__bpl1_c0_1.G$1 @(-1648.46,-469.9)
  latch_d IC12367__bpl1_c0_2_G_1(.d(n_IC12366__bpl1_c0_2_G_1_Q), .c(BPL_LDAT), .q(n_IC12367__bpl1_c0_2_G_1_Q)); // IC12367__bpl1_c0_2.G$1 @(-1648.46,-469.9)
  latch_d IC12367__bpl1_c0_3_G_1(.d(n_IC12366__bpl1_c0_3_G_1_Q), .c(BPL_LDAT), .q(n_IC12367__bpl1_c0_3_G_1_Q)); // IC12367__bpl1_c0_3.G$1 @(-1648.46,-469.9)
  tranif1 IC12368__bpl1_c0_1_C(n_IC12367__bpl1_c0_1_G_1_Q, n_IC12368__bpl1_c0_1_C_P_2, BPL1_LD); // IC12368__bpl1_c0_1.C @(-1620.52,-480.06)
  tranif1 IC12368__bpl1_c0_2_C(n_IC12367__bpl1_c0_2_G_1_Q, n_IC12368__bpl1_c0_2_C_P_2, BPL1_LD); // IC12368__bpl1_c0_2.C @(-1620.52,-480.06)
  tranif1 IC12368__bpl1_c0_3_C(n_IC12367__bpl1_c0_3_G_1_Q, n_IC12368__bpl1_c0_3_C_P_2, BPL1_LD); // IC12368__bpl1_c0_3.C @(-1620.52,-480.06)
  bufif1 (strong0, pull1) IC12369__bpl1_c0_1_C(n_IC12368__bpl1_c0_1_C_P_2, n_IC12369__bpl1_c0_1_C_P_1, BPL5_SH); // IC12369__bpl1_c0_1.C @(-1600.2,-480.06)
  bufif1 (strong0, pull1) IC12369__bpl1_c0_2_C(n_IC12368__bpl1_c0_2_C_P_2, n_IC12369__bpl1_c0_2_C_P_1, BPL5_SH); // IC12369__bpl1_c0_2.C @(-1600.2,-480.06)
  bufif1 (strong0, pull1) IC12369__bpl1_c0_3_C(n_IC12368__bpl1_c0_3_C_P_2, n_IC12369__bpl1_c0_3_C_P_1, BPL5_SH); // IC12369__bpl1_c0_3.C @(-1600.2,-480.06)
  bufif1 (strong0, pull1) IC12370__bpl1_c0_1_C(n_IC12368__bpl1_c0_1_C_P_2, n_IC12370__bpl1_c0_1_C_P_1, BPL3_SH); // IC12370__bpl1_c0_1.C @(-1579.88,-480.06)
  bufif1 (strong0, pull1) IC12370__bpl1_c0_2_C(n_IC12368__bpl1_c0_2_C_P_2, n_IC12370__bpl1_c0_2_C_P_1, BPL3_SH); // IC12370__bpl1_c0_2.C @(-1579.88,-480.06)
  bufif1 (strong0, pull1) IC12370__bpl1_c0_3_C(n_IC12368__bpl1_c0_3_C_P_2, n_IC12370__bpl1_c0_3_C_P_1, BPL3_SH); // IC12370__bpl1_c0_3.C @(-1579.88,-480.06)
  bufif1 (strong0, pull1) IC12371__bpl1_c0_1_C(n_IC12368__bpl1_c0_1_C_P_2, n_IC12371__bpl1_c0_1_C_P_1, BPL1_SH); // IC12371__bpl1_c0_1.C @(-1559.56,-480.06)
  bufif1 (strong0, pull1) IC12371__bpl1_c0_2_C(n_IC12368__bpl1_c0_2_C_P_2, n_IC12371__bpl1_c0_2_C_P_1, BPL1_SH); // IC12371__bpl1_c0_2.C @(-1559.56,-480.06)
  bufif1 (strong0, pull1) IC12371__bpl1_c0_3_C(n_IC12368__bpl1_c0_3_C_P_2, n_IC12371__bpl1_c0_3_C_P_1, BPL1_SH); // IC12371__bpl1_c0_3.C @(-1559.56,-480.06)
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
  bufif1 (strong0, pull1) IC12377__bpl1_c1_1_C(n_IC12376__bpl1_c1_1_C_P_2, B1_Q12, BPL5_SH); // IC12377__bpl1_c1_1.C @(-1445.26,-480.06)
  bufif1 (strong0, pull1) IC12377__bpl1_c1_2_C(n_IC12376__bpl1_c1_2_C_P_2, n_IC12371__bpl1_c0_1_C_P_1, BPL5_SH); // IC12377__bpl1_c1_2.C @(-1445.26,-480.06)
  bufif1 (strong0, pull1) IC12377__bpl1_c1_3_C(n_IC12376__bpl1_c1_3_C_P_2, n_IC12371__bpl1_c0_2_C_P_1, BPL5_SH); // IC12377__bpl1_c1_3.C @(-1445.26,-480.06)
  bufif1 (strong0, pull1) IC12378__bpl1_c1_1_C(n_IC12376__bpl1_c1_1_C_P_2, n_IC12369__bpl1_c0_1_C_P_1, BPL3_SH); // IC12378__bpl1_c1_1.C @(-1424.94,-480.06)
  bufif1 (strong0, pull1) IC12378__bpl1_c1_2_C(n_IC12376__bpl1_c1_2_C_P_2, n_IC12369__bpl1_c0_2_C_P_1, BPL3_SH); // IC12378__bpl1_c1_2.C @(-1424.94,-480.06)
  bufif1 (strong0, pull1) IC12378__bpl1_c1_3_C(n_IC12376__bpl1_c1_3_C_P_2, n_IC12369__bpl1_c0_3_C_P_1, BPL3_SH); // IC12378__bpl1_c1_3.C @(-1424.94,-480.06)
  bufif1 (strong0, pull1) IC12379__bpl1_c1_1_C(n_IC12376__bpl1_c1_1_C_P_2, n_IC12379__bpl1_c1_1_C_P_1, BPL1_SH); // IC12379__bpl1_c1_1.C @(-1404.62,-480.06)
  bufif1 (strong0, pull1) IC12379__bpl1_c1_2_C(n_IC12376__bpl1_c1_2_C_P_2, n_IC12379__bpl1_c1_2_C_P_1, BPL1_SH); // IC12379__bpl1_c1_2.C @(-1404.62,-480.06)
  bufif1 (strong0, pull1) IC12379__bpl1_c1_3_C(n_IC12376__bpl1_c1_3_C_P_2, n_IC12379__bpl1_c1_3_C_P_1, BPL1_SH); // IC12379__bpl1_c1_3.C @(-1404.62,-480.06)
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
  bufif1 (strong0, pull1) IC12385__bpl1_c2_1_C(n_IC12384__bpl1_c2_1_C_P_2, B1_Q13, BPL5_SH); // IC12385__bpl1_c2_1.C @(-1290.32,-480.06)
  bufif1 (strong0, pull1) IC12385__bpl1_c2_2_C(n_IC12384__bpl1_c2_2_C_P_2, n_IC12379__bpl1_c1_1_C_P_1, BPL5_SH); // IC12385__bpl1_c2_2.C @(-1290.32,-480.06)
  bufif1 (strong0, pull1) IC12385__bpl1_c2_3_C(n_IC12384__bpl1_c2_3_C_P_2, n_IC12379__bpl1_c1_2_C_P_1, BPL5_SH); // IC12385__bpl1_c2_3.C @(-1290.32,-480.06)
  bufif1 (strong0, pull1) IC12386__bpl1_c2_1_C(n_IC12384__bpl1_c2_1_C_P_2, B1_Q12, BPL3_SH); // IC12386__bpl1_c2_1.C @(-1270,-480.06)
  bufif1 (strong0, pull1) IC12386__bpl1_c2_2_C(n_IC12384__bpl1_c2_2_C_P_2, n_IC12371__bpl1_c0_1_C_P_1, BPL3_SH); // IC12386__bpl1_c2_2.C @(-1270,-480.06)
  bufif1 (strong0, pull1) IC12386__bpl1_c2_3_C(n_IC12384__bpl1_c2_3_C_P_2, n_IC12371__bpl1_c0_2_C_P_1, BPL3_SH); // IC12386__bpl1_c2_3.C @(-1270,-480.06)
  bufif1 (strong0, pull1) IC12387__bpl1_c2_1_C(n_IC12384__bpl1_c2_1_C_P_2, n_IC12370__bpl1_c0_1_C_P_1, BPL1_SH); // IC12387__bpl1_c2_1.C @(-1249.68,-480.06)
  bufif1 (strong0, pull1) IC12387__bpl1_c2_2_C(n_IC12384__bpl1_c2_2_C_P_2, n_IC12370__bpl1_c0_2_C_P_1, BPL1_SH); // IC12387__bpl1_c2_2.C @(-1249.68,-480.06)
  bufif1 (strong0, pull1) IC12387__bpl1_c2_3_C(n_IC12384__bpl1_c2_3_C_P_2, n_IC12370__bpl1_c0_3_C_P_1, BPL1_SH); // IC12387__bpl1_c2_3.C @(-1249.68,-480.06)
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
  bufif1 (strong0, pull1) IC12393__bpl1_c3_1_C(n_IC12392__bpl1_c3_1_C_P_2, B1_Q14, BPL5_SH); // IC12393__bpl1_c3_1.C @(-1135.38,-480.06)
  bufif1 (strong0, pull1) IC12393__bpl1_c3_2_C(n_IC12392__bpl1_c3_2_C_P_2, n_IC12370__bpl1_c0_1_C_P_1, BPL5_SH); // IC12393__bpl1_c3_2.C @(-1135.38,-480.06)
  bufif1 (strong0, pull1) IC12393__bpl1_c3_3_C(n_IC12392__bpl1_c3_3_C_P_2, n_IC12370__bpl1_c0_2_C_P_1, BPL5_SH); // IC12393__bpl1_c3_3.C @(-1135.38,-480.06)
  bufif1 (strong0, pull1) IC12394__bpl1_c3_1_C(n_IC12392__bpl1_c3_1_C_P_2, B1_Q13, BPL3_SH); // IC12394__bpl1_c3_1.C @(-1115.06,-480.06)
  bufif1 (strong0, pull1) IC12394__bpl1_c3_2_C(n_IC12392__bpl1_c3_2_C_P_2, n_IC12379__bpl1_c1_1_C_P_1, BPL3_SH); // IC12394__bpl1_c3_2.C @(-1115.06,-480.06)
  bufif1 (strong0, pull1) IC12394__bpl1_c3_3_C(n_IC12392__bpl1_c3_3_C_P_2, n_IC12379__bpl1_c1_2_C_P_1, BPL3_SH); // IC12394__bpl1_c3_3.C @(-1115.06,-480.06)
  bufif1 (strong0, pull1) IC12395__bpl1_c3_1_C(n_IC12392__bpl1_c3_1_C_P_2, n_IC12369__bpl1_c0_1_C_P_1, BPL1_SH); // IC12395__bpl1_c3_1.C @(-1094.74,-480.06)
  bufif1 (strong0, pull1) IC12395__bpl1_c3_2_C(n_IC12392__bpl1_c3_2_C_P_2, n_IC12369__bpl1_c0_2_C_P_1, BPL1_SH); // IC12395__bpl1_c3_2.C @(-1094.74,-480.06)
  bufif1 (strong0, pull1) IC12395__bpl1_c3_3_C(n_IC12392__bpl1_c3_3_C_P_2, n_IC12369__bpl1_c0_3_C_P_1, BPL1_SH); // IC12395__bpl1_c3_3.C @(-1094.74,-480.06)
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
  bufif1 (strong0, pull1) IC12401__bpl4_c0_1_C(n_IC12400__bpl4_c0_1_C_P_2, n_IC12401__bpl4_c0_1_C_P_1, BPL6_SH); // IC12401__bpl4_c0_1.C @(-76.2,-457.2)
  bufif1 (strong0, pull1) IC12401__bpl4_c0_2_C(n_IC12400__bpl4_c0_2_C_P_2, n_IC12401__bpl4_c0_2_C_P_1, BPL6_SH); // IC12401__bpl4_c0_2.C @(-76.2,-457.2)
  bufif1 (strong0, pull1) IC12401__bpl4_c0_3_C(n_IC12400__bpl4_c0_3_C_P_2, n_IC12401__bpl4_c0_3_C_P_1, BPL6_SH); // IC12401__bpl4_c0_3.C @(-76.2,-457.2)
  bufif1 (strong0, pull1) IC12401__bpl4_c0_4_C(n_IC12400__bpl4_c0_4_C_P_2, n_IC12401__bpl4_c0_4_C_P_1, BPL6_SH); // IC12401__bpl4_c0_4.C @(-76.2,-457.2)
  bufif1 (strong0, pull1) IC12401__bpl4_c0_5_C(n_IC12400__bpl4_c0_5_C_P_2, n_IC12401__bpl4_c0_5_C_P_1, BPL6_SH); // IC12401__bpl4_c0_5.C @(-76.2,-457.2)
  bufif1 (strong0, pull1) IC12401__bpl4_c0_6_C(n_IC12400__bpl4_c0_6_C_P_2, n_IC12401__bpl4_c0_6_C_P_1, BPL6_SH); // IC12401__bpl4_c0_6.C @(-76.2,-457.2)
  bufif1 (strong0, pull1) IC12401__bpl4_c0_7_C(n_IC12400__bpl4_c0_7_C_P_2, n_IC12401__bpl4_c0_7_C_P_1, BPL6_SH); // IC12401__bpl4_c0_7.C @(-76.2,-457.2)
  bufif1 (strong0, pull1) IC12402__bpl4_c0_1_C(n_IC12400__bpl4_c0_1_C_P_2, n_IC12402__bpl4_c0_1_C_P_1, BPL4_SH); // IC12402__bpl4_c0_1.C @(-55.88,-457.2)
  bufif1 (strong0, pull1) IC12402__bpl4_c0_2_C(n_IC12400__bpl4_c0_2_C_P_2, n_IC12402__bpl4_c0_2_C_P_1, BPL4_SH); // IC12402__bpl4_c0_2.C @(-55.88,-457.2)
  bufif1 (strong0, pull1) IC12402__bpl4_c0_3_C(n_IC12400__bpl4_c0_3_C_P_2, n_IC12402__bpl4_c0_3_C_P_1, BPL4_SH); // IC12402__bpl4_c0_3.C @(-55.88,-457.2)
  bufif1 (strong0, pull1) IC12402__bpl4_c0_4_C(n_IC12400__bpl4_c0_4_C_P_2, n_IC12402__bpl4_c0_4_C_P_1, BPL4_SH); // IC12402__bpl4_c0_4.C @(-55.88,-457.2)
  bufif1 (strong0, pull1) IC12402__bpl4_c0_5_C(n_IC12400__bpl4_c0_5_C_P_2, n_IC12402__bpl4_c0_5_C_P_1, BPL4_SH); // IC12402__bpl4_c0_5.C @(-55.88,-457.2)
  bufif1 (strong0, pull1) IC12402__bpl4_c0_6_C(n_IC12400__bpl4_c0_6_C_P_2, n_IC12402__bpl4_c0_6_C_P_1, BPL4_SH); // IC12402__bpl4_c0_6.C @(-55.88,-457.2)
  bufif1 (strong0, pull1) IC12402__bpl4_c0_7_C(n_IC12400__bpl4_c0_7_C_P_2, n_IC12402__bpl4_c0_7_C_P_1, BPL4_SH); // IC12402__bpl4_c0_7.C @(-55.88,-457.2)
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
  bufif1 (strong0, pull1) IC12408__bpl4_c1_1_C(n_IC12407__bpl4_c1_1_C_P_2, B4_Q14, BPL6_SH); // IC12408__bpl4_c1_1.C @(58.42,-457.2)
  bufif1 (strong0, pull1) IC12408__bpl4_c1_2_C(n_IC12407__bpl4_c1_2_C_P_2, n_IC12402__bpl4_c0_1_C_P_1, BPL6_SH); // IC12408__bpl4_c1_2.C @(58.42,-457.2)
  bufif1 (strong0, pull1) IC12408__bpl4_c1_3_C(n_IC12407__bpl4_c1_3_C_P_2, n_IC12402__bpl4_c0_2_C_P_1, BPL6_SH); // IC12408__bpl4_c1_3.C @(58.42,-457.2)
  bufif1 (strong0, pull1) IC12408__bpl4_c1_4_C(n_IC12407__bpl4_c1_4_C_P_2, n_IC12402__bpl4_c0_3_C_P_1, BPL6_SH); // IC12408__bpl4_c1_4.C @(58.42,-457.2)
  bufif1 (strong0, pull1) IC12408__bpl4_c1_5_C(n_IC12407__bpl4_c1_5_C_P_2, n_IC12402__bpl4_c0_4_C_P_1, BPL6_SH); // IC12408__bpl4_c1_5.C @(58.42,-457.2)
  bufif1 (strong0, pull1) IC12408__bpl4_c1_6_C(n_IC12407__bpl4_c1_6_C_P_2, n_IC12402__bpl4_c0_5_C_P_1, BPL6_SH); // IC12408__bpl4_c1_6.C @(58.42,-457.2)
  bufif1 (strong0, pull1) IC12408__bpl4_c1_7_C(n_IC12407__bpl4_c1_7_C_P_2, n_IC12402__bpl4_c0_6_C_P_1, BPL6_SH); // IC12408__bpl4_c1_7.C @(58.42,-457.2)
  bufif1 (strong0, pull1) IC12409__bpl4_c1_1_C(n_IC12407__bpl4_c1_1_C_P_2, n_IC12401__bpl4_c0_1_C_P_1, BPL4_SH); // IC12409__bpl4_c1_1.C @(78.74,-457.2)
  bufif1 (strong0, pull1) IC12409__bpl4_c1_2_C(n_IC12407__bpl4_c1_2_C_P_2, n_IC12401__bpl4_c0_2_C_P_1, BPL4_SH); // IC12409__bpl4_c1_2.C @(78.74,-457.2)
  bufif1 (strong0, pull1) IC12409__bpl4_c1_3_C(n_IC12407__bpl4_c1_3_C_P_2, n_IC12401__bpl4_c0_3_C_P_1, BPL4_SH); // IC12409__bpl4_c1_3.C @(78.74,-457.2)
  bufif1 (strong0, pull1) IC12409__bpl4_c1_4_C(n_IC12407__bpl4_c1_4_C_P_2, n_IC12401__bpl4_c0_4_C_P_1, BPL4_SH); // IC12409__bpl4_c1_4.C @(78.74,-457.2)
  bufif1 (strong0, pull1) IC12409__bpl4_c1_5_C(n_IC12407__bpl4_c1_5_C_P_2, n_IC12401__bpl4_c0_5_C_P_1, BPL4_SH); // IC12409__bpl4_c1_5.C @(78.74,-457.2)
  bufif1 (strong0, pull1) IC12409__bpl4_c1_6_C(n_IC12407__bpl4_c1_6_C_P_2, n_IC12401__bpl4_c0_6_C_P_1, BPL4_SH); // IC12409__bpl4_c1_6.C @(78.74,-457.2)
  bufif1 (strong0, pull1) IC12409__bpl4_c1_7_C(n_IC12407__bpl4_c1_7_C_P_2, n_IC12401__bpl4_c0_7_C_P_1, BPL4_SH); // IC12409__bpl4_c1_7.C @(78.74,-457.2)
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
  bufif1 (strong0, pull1) IC12415__bpl6dat_1_C(n_IC12414__bpl6dat_1_C_P_2, n_IC12415__bpl6dat_1_C_P_2, BPL6_SH); // IC12415__bpl6dat_1.C @(332.74,-447.04)
  bufif1 (strong0, pull1) IC12415__bpl6dat_10_C(n_IC12414__bpl6dat_10_C_P_2, n_IC12415__bpl6dat_10_C_P_2, BPL6_SH); // IC12415__bpl6dat_10.C @(332.74,-447.04)
  bufif1 (strong0, pull1) IC12415__bpl6dat_11_C(n_IC12414__bpl6dat_11_C_P_2, n_IC12415__bpl6dat_11_C_P_2, BPL6_SH); // IC12415__bpl6dat_11.C @(332.74,-447.04)
  bufif1 (strong0, pull1) IC12415__bpl6dat_12_C(n_IC12414__bpl6dat_12_C_P_2, n_IC12415__bpl6dat_12_C_P_2, BPL6_SH); // IC12415__bpl6dat_12.C @(332.74,-447.04)
  bufif1 (strong0, pull1) IC12415__bpl6dat_13_C(n_IC12414__bpl6dat_13_C_P_2, n_IC12415__bpl6dat_13_C_P_2, BPL6_SH); // IC12415__bpl6dat_13.C @(332.74,-447.04)
  bufif1 (strong0, pull1) IC12415__bpl6dat_14_C(n_IC12414__bpl6dat_14_C_P_2, n_IC12415__bpl6dat_14_C_P_2, BPL6_SH); // IC12415__bpl6dat_14.C @(332.74,-447.04)
  bufif1 (strong0, pull1) IC12415__bpl6dat_15_C(n_IC12414__bpl6dat_15_C_P_2, n_IC12415__bpl6dat_15_C_P_2, BPL6_SH); // IC12415__bpl6dat_15.C @(332.74,-447.04)
  bufif1 (strong0, pull1) IC12415__bpl6dat_2_C(n_IC12414__bpl6dat_2_C_P_2, n_IC12415__bpl6dat_2_C_P_2, BPL6_SH); // IC12415__bpl6dat_2.C @(332.74,-447.04)
  bufif1 (strong0, pull1) IC12415__bpl6dat_3_C(n_IC12414__bpl6dat_3_C_P_2, n_IC12415__bpl6dat_3_C_P_2, BPL6_SH); // IC12415__bpl6dat_3.C @(332.74,-447.04)
  bufif1 (strong0, pull1) IC12415__bpl6dat_4_C(n_IC12414__bpl6dat_4_C_P_2, n_IC12415__bpl6dat_4_C_P_2, BPL6_SH); // IC12415__bpl6dat_4.C @(332.74,-447.04)
  bufif1 (strong0, pull1) IC12415__bpl6dat_5_C(n_IC12414__bpl6dat_5_C_P_2, n_IC12415__bpl6dat_5_C_P_2, BPL6_SH); // IC12415__bpl6dat_5.C @(332.74,-447.04)
  bufif1 (strong0, pull1) IC12415__bpl6dat_6_C(n_IC12414__bpl6dat_6_C_P_2, n_IC12415__bpl6dat_6_C_P_2, BPL6_SH); // IC12415__bpl6dat_6.C @(332.74,-447.04)
  bufif1 (strong0, pull1) IC12415__bpl6dat_7_C(n_IC12414__bpl6dat_7_C_P_2, n_IC12415__bpl6dat_7_C_P_2, BPL6_SH); // IC12415__bpl6dat_7.C @(332.74,-447.04)
  bufif1 (strong0, pull1) IC12415__bpl6dat_8_C(n_IC12414__bpl6dat_8_C_P_2, n_IC12415__bpl6dat_8_C_P_2, BPL6_SH); // IC12415__bpl6dat_8.C @(332.74,-447.04)
  bufif1 (strong0, pull1) IC12415__bpl6dat_9_C(n_IC12414__bpl6dat_9_C_P_2, n_IC12415__bpl6dat_9_C_P_2, BPL6_SH); // IC12415__bpl6dat_9.C @(332.74,-447.04)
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
  xor #1 IC12419__clxcon_l_1_A(MVBP2, n_IC12360__clxcon_l_1_G_1_Q, B2_Q15); // IC12419__clxcon_l_1.A @(-789.94,-127)
  xor #1 IC12419__clxcon_l_2_A(MVBP3, n_IC12360__clxcon_l_2_G_1_Q, B3_Q15); // IC12419__clxcon_l_2.A @(-789.94,-127)
  xor #1 IC12419__clxcon_l_3_A(MVBP4, n_IC12360__clxcon_l_3_G_1_Q, B4_Q15); // IC12419__clxcon_l_3.A @(-789.94,-127)
  xor #1 IC12419__clxcon_l_4_A(MVBP5, n_IC12360__clxcon_l_4_G_1_Q, B5_Q15); // IC12419__clxcon_l_4.A @(-789.94,-127)
  xor #1 IC12419__clxcon_l_5_A(MVBP6, n_IC12360__clxcon_l_5_G_1_Q, B6_Q15); // IC12419__clxcon_l_5.A @(-789.94,-127)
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
  latch_d IC12456__spr4data_1_G_1(.d(n_IC12456__spr4data_1_G_1_D), .c(C7M1), .q(n_IC12456__spr4data_1_G_1_Q)); // IC12456__spr4data_1.G$1 @(-510.54,233.68)
  latch_d IC12456__spr4data_10_G_1(.d(n_IC12456__spr4data_10_G_1_D), .c(C7M1), .q(n_IC12456__spr4data_10_G_1_Q)); // IC12456__spr4data_10.G$1 @(-510.54,233.68)
  latch_d IC12456__spr4data_11_G_1(.d(n_IC12456__spr4data_11_G_1_D), .c(C7M1), .q(n_IC12456__spr4data_11_G_1_Q)); // IC12456__spr4data_11.G$1 @(-510.54,233.68)
  latch_d IC12456__spr4data_12_G_1(.d(n_IC12456__spr4data_12_G_1_D), .c(C7M1), .q(n_IC12456__spr4data_12_G_1_Q)); // IC12456__spr4data_12.G$1 @(-510.54,233.68)
  latch_d IC12456__spr4data_13_G_1(.d(n_IC12456__spr4data_13_G_1_D), .c(C7M1), .q(n_IC12456__spr4data_13_G_1_Q)); // IC12456__spr4data_13.G$1 @(-510.54,233.68)
  latch_d IC12456__spr4data_14_G_1(.d(n_IC12456__spr4data_14_G_1_D), .c(C7M1), .q(n_IC12456__spr4data_14_G_1_Q)); // IC12456__spr4data_14.G$1 @(-510.54,233.68)
  latch_d IC12456__spr4data_15_G_1(.d(n_IC12456__spr4data_15_G_1_D), .c(C7M1), .q(n_IC12456__spr4data_15_G_1_Q)); // IC12456__spr4data_15.G$1 @(-510.54,233.68)
  latch_d IC12456__spr4data_2_G_1(.d(n_IC12456__spr4data_2_G_1_D), .c(C7M1), .q(n_IC12456__spr4data_2_G_1_Q)); // IC12456__spr4data_2.G$1 @(-510.54,233.68)
  latch_d IC12456__spr4data_3_G_1(.d(n_IC12456__spr4data_3_G_1_D), .c(C7M1), .q(n_IC12456__spr4data_3_G_1_Q)); // IC12456__spr4data_3.G$1 @(-510.54,233.68)
  latch_d IC12456__spr4data_4_G_1(.d(n_IC12456__spr4data_4_G_1_D), .c(C7M1), .q(n_IC12456__spr4data_4_G_1_Q)); // IC12456__spr4data_4.G$1 @(-510.54,233.68)
  latch_d IC12456__spr4data_5_G_1(.d(n_IC12456__spr4data_5_G_1_D), .c(C7M1), .q(n_IC12456__spr4data_5_G_1_Q)); // IC12456__spr4data_5.G$1 @(-510.54,233.68)
  latch_d IC12456__spr4data_6_G_1(.d(n_IC12456__spr4data_6_G_1_D), .c(C7M1), .q(n_IC12456__spr4data_6_G_1_Q)); // IC12456__spr4data_6.G$1 @(-510.54,233.68)
  latch_d IC12456__spr4data_7_G_1(.d(n_IC12456__spr4data_7_G_1_D), .c(C7M1), .q(n_IC12456__spr4data_7_G_1_Q)); // IC12456__spr4data_7.G$1 @(-510.54,233.68)
  latch_d IC12456__spr4data_8_G_1(.d(n_IC12456__spr4data_8_G_1_D), .c(C7M1), .q(n_IC12456__spr4data_8_G_1_Q)); // IC12456__spr4data_8.G$1 @(-510.54,233.68)
  latch_d IC12456__spr4data_9_G_1(.d(n_IC12456__spr4data_9_G_1_D), .c(C7M1), .q(n_IC12456__spr4data_9_G_1_Q)); // IC12456__spr4data_9.G$1 @(-510.54,233.68)
  latch_d IC12457__spr4data_1_G_1(.d(n_IC12456__spr4data_1_G_1_Q), .c(C7M2), .q(n_IC12457__spr4data_1_G_1_Q)); // IC12457__spr4data_1.G$1 @(-510.54,215.9)
  latch_d IC12457__spr4data_10_G_1(.d(n_IC12456__spr4data_10_G_1_Q), .c(C7M2), .q(n_IC12457__spr4data_10_G_1_Q)); // IC12457__spr4data_10.G$1 @(-510.54,215.9)
  latch_d IC12457__spr4data_11_G_1(.d(n_IC12456__spr4data_11_G_1_Q), .c(C7M2), .q(n_IC12457__spr4data_11_G_1_Q)); // IC12457__spr4data_11.G$1 @(-510.54,215.9)
  latch_d IC12457__spr4data_12_G_1(.d(n_IC12456__spr4data_12_G_1_Q), .c(C7M2), .q(n_IC12457__spr4data_12_G_1_Q)); // IC12457__spr4data_12.G$1 @(-510.54,215.9)
  latch_d IC12457__spr4data_13_G_1(.d(n_IC12456__spr4data_13_G_1_Q), .c(C7M2), .q(n_IC12457__spr4data_13_G_1_Q)); // IC12457__spr4data_13.G$1 @(-510.54,215.9)
  latch_d IC12457__spr4data_14_G_1(.d(n_IC12456__spr4data_14_G_1_Q), .c(C7M2), .q(n_IC12457__spr4data_14_G_1_Q)); // IC12457__spr4data_14.G$1 @(-510.54,215.9)
  latch_d IC12457__spr4data_15_G_1(.d(n_IC12456__spr4data_15_G_1_Q), .c(C7M2), .q(S4_A15)); // IC12457__spr4data_15.G$1 @(-510.54,215.9)
  latch_d IC12457__spr4data_2_G_1(.d(n_IC12456__spr4data_2_G_1_Q), .c(C7M2), .q(n_IC12457__spr4data_2_G_1_Q)); // IC12457__spr4data_2.G$1 @(-510.54,215.9)
  latch_d IC12457__spr4data_3_G_1(.d(n_IC12456__spr4data_3_G_1_Q), .c(C7M2), .q(n_IC12457__spr4data_3_G_1_Q)); // IC12457__spr4data_3.G$1 @(-510.54,215.9)
  latch_d IC12457__spr4data_4_G_1(.d(n_IC12456__spr4data_4_G_1_Q), .c(C7M2), .q(n_IC12457__spr4data_4_G_1_Q)); // IC12457__spr4data_4.G$1 @(-510.54,215.9)
  latch_d IC12457__spr4data_5_G_1(.d(n_IC12456__spr4data_5_G_1_Q), .c(C7M2), .q(n_IC12457__spr4data_5_G_1_Q)); // IC12457__spr4data_5.G$1 @(-510.54,215.9)
  latch_d IC12457__spr4data_6_G_1(.d(n_IC12456__spr4data_6_G_1_Q), .c(C7M2), .q(n_IC12457__spr4data_6_G_1_Q)); // IC12457__spr4data_6.G$1 @(-510.54,215.9)
  latch_d IC12457__spr4data_7_G_1(.d(n_IC12456__spr4data_7_G_1_Q), .c(C7M2), .q(n_IC12457__spr4data_7_G_1_Q)); // IC12457__spr4data_7.G$1 @(-510.54,215.9)
  latch_d IC12457__spr4data_8_G_1(.d(n_IC12456__spr4data_8_G_1_Q), .c(C7M2), .q(n_IC12457__spr4data_8_G_1_Q)); // IC12457__spr4data_8.G$1 @(-510.54,215.9)
  latch_d IC12457__spr4data_9_G_1(.d(n_IC12456__spr4data_9_G_1_Q), .c(C7M2), .q(n_IC12457__spr4data_9_G_1_Q)); // IC12457__spr4data_9.G$1 @(-510.54,215.9)
  latch_d IC12458__spr4data_1_G_1(.d(D1in), .c(cSPR4DATA), .q(n_IC12458__spr4data_1_G_1_Q)); // IC12458__spr4data_1.G$1 @(-525.78,269.24)
  latch_d IC12458__spr4data_10_G_1(.d(D10in), .c(cSPR4DATA), .q(n_IC12458__spr4data_10_G_1_Q)); // IC12458__spr4data_10.G$1 @(-525.78,269.24)
  latch_d IC12458__spr4data_11_G_1(.d(D11in), .c(cSPR4DATA), .q(n_IC12458__spr4data_11_G_1_Q)); // IC12458__spr4data_11.G$1 @(-525.78,269.24)
  latch_d IC12458__spr4data_12_G_1(.d(D12in), .c(cSPR4DATA), .q(n_IC12458__spr4data_12_G_1_Q)); // IC12458__spr4data_12.G$1 @(-525.78,269.24)
  latch_d IC12458__spr4data_13_G_1(.d(D13in), .c(cSPR4DATA), .q(n_IC12458__spr4data_13_G_1_Q)); // IC12458__spr4data_13.G$1 @(-525.78,269.24)
  latch_d IC12458__spr4data_14_G_1(.d(D14in), .c(cSPR4DATA), .q(n_IC12458__spr4data_14_G_1_Q)); // IC12458__spr4data_14.G$1 @(-525.78,269.24)
  latch_d IC12458__spr4data_15_G_1(.d(D15in), .c(cSPR4DATA), .q(n_IC12458__spr4data_15_G_1_Q)); // IC12458__spr4data_15.G$1 @(-525.78,269.24)
  latch_d IC12458__spr4data_2_G_1(.d(D2in), .c(cSPR4DATA), .q(n_IC12458__spr4data_2_G_1_Q)); // IC12458__spr4data_2.G$1 @(-525.78,269.24)
  latch_d IC12458__spr4data_3_G_1(.d(D3in), .c(cSPR4DATA), .q(n_IC12458__spr4data_3_G_1_Q)); // IC12458__spr4data_3.G$1 @(-525.78,269.24)
  latch_d IC12458__spr4data_4_G_1(.d(D4in), .c(cSPR4DATA), .q(n_IC12458__spr4data_4_G_1_Q)); // IC12458__spr4data_4.G$1 @(-525.78,269.24)
  latch_d IC12458__spr4data_5_G_1(.d(D5in), .c(cSPR4DATA), .q(n_IC12458__spr4data_5_G_1_Q)); // IC12458__spr4data_5.G$1 @(-525.78,269.24)
  latch_d IC12458__spr4data_6_G_1(.d(D6in), .c(cSPR4DATA), .q(n_IC12458__spr4data_6_G_1_Q)); // IC12458__spr4data_6.G$1 @(-525.78,269.24)
  latch_d IC12458__spr4data_7_G_1(.d(D7in), .c(cSPR4DATA), .q(n_IC12458__spr4data_7_G_1_Q)); // IC12458__spr4data_7.G$1 @(-525.78,269.24)
  latch_d IC12458__spr4data_8_G_1(.d(D8in), .c(cSPR4DATA), .q(n_IC12458__spr4data_8_G_1_Q)); // IC12458__spr4data_8.G$1 @(-525.78,269.24)
  latch_d IC12458__spr4data_9_G_1(.d(D9in), .c(cSPR4DATA), .q(n_IC12458__spr4data_9_G_1_Q)); // IC12458__spr4data_9.G$1 @(-525.78,269.24)
  tranif0 IC12459__spr4data_1_nc(n_IC12456__spr4data_1_G_1_D, n_IC12457_G_1_Q, is_SPR4); // IC12459__spr4data_1.G$1 @(-513.08,254) SPDT
  tranif1 IC12459__spr4data_1_no(n_IC12456__spr4data_1_G_1_D, n_IC12458__spr4data_1_G_1_Q, is_SPR4);
  tranif0 IC12459__spr4data_10_nc(n_IC12456__spr4data_10_G_1_D, n_IC12457__spr4data_9_G_1_Q, is_SPR4); // IC12459__spr4data_10.G$1 @(-513.08,254) SPDT
  tranif1 IC12459__spr4data_10_no(n_IC12456__spr4data_10_G_1_D, n_IC12458__spr4data_10_G_1_Q, is_SPR4);
  tranif0 IC12459__spr4data_11_nc(n_IC12456__spr4data_11_G_1_D, n_IC12457__spr4data_10_G_1_Q, is_SPR4); // IC12459__spr4data_11.G$1 @(-513.08,254) SPDT
  tranif1 IC12459__spr4data_11_no(n_IC12456__spr4data_11_G_1_D, n_IC12458__spr4data_11_G_1_Q, is_SPR4);
  tranif0 IC12459__spr4data_12_nc(n_IC12456__spr4data_12_G_1_D, n_IC12457__spr4data_11_G_1_Q, is_SPR4); // IC12459__spr4data_12.G$1 @(-513.08,254) SPDT
  tranif1 IC12459__spr4data_12_no(n_IC12456__spr4data_12_G_1_D, n_IC12458__spr4data_12_G_1_Q, is_SPR4);
  tranif0 IC12459__spr4data_13_nc(n_IC12456__spr4data_13_G_1_D, n_IC12457__spr4data_12_G_1_Q, is_SPR4); // IC12459__spr4data_13.G$1 @(-513.08,254) SPDT
  tranif1 IC12459__spr4data_13_no(n_IC12456__spr4data_13_G_1_D, n_IC12458__spr4data_13_G_1_Q, is_SPR4);
  tranif0 IC12459__spr4data_14_nc(n_IC12456__spr4data_14_G_1_D, n_IC12457__spr4data_13_G_1_Q, is_SPR4); // IC12459__spr4data_14.G$1 @(-513.08,254) SPDT
  tranif1 IC12459__spr4data_14_no(n_IC12456__spr4data_14_G_1_D, n_IC12458__spr4data_14_G_1_Q, is_SPR4);
  tranif0 IC12459__spr4data_15_nc(n_IC12456__spr4data_15_G_1_D, n_IC12457__spr4data_14_G_1_Q, is_SPR4); // IC12459__spr4data_15.G$1 @(-513.08,254) SPDT
  tranif1 IC12459__spr4data_15_no(n_IC12456__spr4data_15_G_1_D, n_IC12458__spr4data_15_G_1_Q, is_SPR4);
  tranif0 IC12459__spr4data_2_nc(n_IC12456__spr4data_2_G_1_D, n_IC12457__spr4data_1_G_1_Q, is_SPR4); // IC12459__spr4data_2.G$1 @(-513.08,254) SPDT
  tranif1 IC12459__spr4data_2_no(n_IC12456__spr4data_2_G_1_D, n_IC12458__spr4data_2_G_1_Q, is_SPR4);
  tranif0 IC12459__spr4data_3_nc(n_IC12456__spr4data_3_G_1_D, n_IC12457__spr4data_2_G_1_Q, is_SPR4); // IC12459__spr4data_3.G$1 @(-513.08,254) SPDT
  tranif1 IC12459__spr4data_3_no(n_IC12456__spr4data_3_G_1_D, n_IC12458__spr4data_3_G_1_Q, is_SPR4);
  tranif0 IC12459__spr4data_4_nc(n_IC12456__spr4data_4_G_1_D, n_IC12457__spr4data_3_G_1_Q, is_SPR4); // IC12459__spr4data_4.G$1 @(-513.08,254) SPDT
  tranif1 IC12459__spr4data_4_no(n_IC12456__spr4data_4_G_1_D, n_IC12458__spr4data_4_G_1_Q, is_SPR4);
  tranif0 IC12459__spr4data_5_nc(n_IC12456__spr4data_5_G_1_D, n_IC12457__spr4data_4_G_1_Q, is_SPR4); // IC12459__spr4data_5.G$1 @(-513.08,254) SPDT
  tranif1 IC12459__spr4data_5_no(n_IC12456__spr4data_5_G_1_D, n_IC12458__spr4data_5_G_1_Q, is_SPR4);
  tranif0 IC12459__spr4data_6_nc(n_IC12456__spr4data_6_G_1_D, n_IC12457__spr4data_5_G_1_Q, is_SPR4); // IC12459__spr4data_6.G$1 @(-513.08,254) SPDT
  tranif1 IC12459__spr4data_6_no(n_IC12456__spr4data_6_G_1_D, n_IC12458__spr4data_6_G_1_Q, is_SPR4);
  tranif0 IC12459__spr4data_7_nc(n_IC12456__spr4data_7_G_1_D, n_IC12457__spr4data_6_G_1_Q, is_SPR4); // IC12459__spr4data_7.G$1 @(-513.08,254) SPDT
  tranif1 IC12459__spr4data_7_no(n_IC12456__spr4data_7_G_1_D, n_IC12458__spr4data_7_G_1_Q, is_SPR4);
  tranif0 IC12459__spr4data_8_nc(n_IC12456__spr4data_8_G_1_D, n_IC12457__spr4data_7_G_1_Q, is_SPR4); // IC12459__spr4data_8.G$1 @(-513.08,254) SPDT
  tranif1 IC12459__spr4data_8_no(n_IC12456__spr4data_8_G_1_D, n_IC12458__spr4data_8_G_1_Q, is_SPR4);
  tranif0 IC12459__spr4data_9_nc(n_IC12456__spr4data_9_G_1_D, n_IC12457__spr4data_8_G_1_Q, is_SPR4); // IC12459__spr4data_9.G$1 @(-513.08,254) SPDT
  tranif1 IC12459__spr4data_9_no(n_IC12456__spr4data_9_G_1_D, n_IC12458__spr4data_9_G_1_Q, is_SPR4);
  latch_d IC12460__spr4datb_1_G_1(.d(n_IC12460__spr4datb_1_G_1_D), .c(C7M1), .q(n_IC12460__spr4datb_1_G_1_Q)); // IC12460__spr4datb_1.G$1 @(-429.26,233.68)
  latch_d IC12460__spr4datb_10_G_1(.d(n_IC12460__spr4datb_10_G_1_D), .c(C7M1), .q(n_IC12460__spr4datb_10_G_1_Q)); // IC12460__spr4datb_10.G$1 @(-429.26,233.68)
  latch_d IC12460__spr4datb_11_G_1(.d(n_IC12460__spr4datb_11_G_1_D), .c(C7M1), .q(n_IC12460__spr4datb_11_G_1_Q)); // IC12460__spr4datb_11.G$1 @(-429.26,233.68)
  latch_d IC12460__spr4datb_12_G_1(.d(n_IC12460__spr4datb_12_G_1_D), .c(C7M1), .q(n_IC12460__spr4datb_12_G_1_Q)); // IC12460__spr4datb_12.G$1 @(-429.26,233.68)
  latch_d IC12460__spr4datb_13_G_1(.d(n_IC12460__spr4datb_13_G_1_D), .c(C7M1), .q(n_IC12460__spr4datb_13_G_1_Q)); // IC12460__spr4datb_13.G$1 @(-429.26,233.68)
  latch_d IC12460__spr4datb_14_G_1(.d(n_IC12460__spr4datb_14_G_1_D), .c(C7M1), .q(n_IC12460__spr4datb_14_G_1_Q)); // IC12460__spr4datb_14.G$1 @(-429.26,233.68)
  latch_d IC12460__spr4datb_15_G_1(.d(n_IC12460__spr4datb_15_G_1_D), .c(C7M1), .q(n_IC12460__spr4datb_15_G_1_Q)); // IC12460__spr4datb_15.G$1 @(-429.26,233.68)
  latch_d IC12460__spr4datb_2_G_1(.d(n_IC12460__spr4datb_2_G_1_D), .c(C7M1), .q(n_IC12460__spr4datb_2_G_1_Q)); // IC12460__spr4datb_2.G$1 @(-429.26,233.68)
  latch_d IC12460__spr4datb_3_G_1(.d(n_IC12460__spr4datb_3_G_1_D), .c(C7M1), .q(n_IC12460__spr4datb_3_G_1_Q)); // IC12460__spr4datb_3.G$1 @(-429.26,233.68)
  latch_d IC12460__spr4datb_4_G_1(.d(n_IC12460__spr4datb_4_G_1_D), .c(C7M1), .q(n_IC12460__spr4datb_4_G_1_Q)); // IC12460__spr4datb_4.G$1 @(-429.26,233.68)
  latch_d IC12460__spr4datb_5_G_1(.d(n_IC12460__spr4datb_5_G_1_D), .c(C7M1), .q(n_IC12460__spr4datb_5_G_1_Q)); // IC12460__spr4datb_5.G$1 @(-429.26,233.68)
  latch_d IC12460__spr4datb_6_G_1(.d(n_IC12460__spr4datb_6_G_1_D), .c(C7M1), .q(n_IC12460__spr4datb_6_G_1_Q)); // IC12460__spr4datb_6.G$1 @(-429.26,233.68)
  latch_d IC12460__spr4datb_7_G_1(.d(n_IC12460__spr4datb_7_G_1_D), .c(C7M1), .q(n_IC12460__spr4datb_7_G_1_Q)); // IC12460__spr4datb_7.G$1 @(-429.26,233.68)
  latch_d IC12460__spr4datb_8_G_1(.d(n_IC12460__spr4datb_8_G_1_D), .c(C7M1), .q(n_IC12460__spr4datb_8_G_1_Q)); // IC12460__spr4datb_8.G$1 @(-429.26,233.68)
  latch_d IC12460__spr4datb_9_G_1(.d(n_IC12460__spr4datb_9_G_1_D), .c(C7M1), .q(n_IC12460__spr4datb_9_G_1_Q)); // IC12460__spr4datb_9.G$1 @(-429.26,233.68)
  latch_d IC12461__spr4datb_1_G_1(.d(n_IC12460__spr4datb_1_G_1_Q), .c(C7M2), .q(n_IC12461__spr4datb_1_G_1_Q)); // IC12461__spr4datb_1.G$1 @(-429.26,215.9)
  latch_d IC12461__spr4datb_10_G_1(.d(n_IC12460__spr4datb_10_G_1_Q), .c(C7M2), .q(n_IC12461__spr4datb_10_G_1_Q)); // IC12461__spr4datb_10.G$1 @(-429.26,215.9)
  latch_d IC12461__spr4datb_11_G_1(.d(n_IC12460__spr4datb_11_G_1_Q), .c(C7M2), .q(n_IC12461__spr4datb_11_G_1_Q)); // IC12461__spr4datb_11.G$1 @(-429.26,215.9)
  latch_d IC12461__spr4datb_12_G_1(.d(n_IC12460__spr4datb_12_G_1_Q), .c(C7M2), .q(n_IC12461__spr4datb_12_G_1_Q)); // IC12461__spr4datb_12.G$1 @(-429.26,215.9)
  latch_d IC12461__spr4datb_13_G_1(.d(n_IC12460__spr4datb_13_G_1_Q), .c(C7M2), .q(n_IC12461__spr4datb_13_G_1_Q)); // IC12461__spr4datb_13.G$1 @(-429.26,215.9)
  latch_d IC12461__spr4datb_14_G_1(.d(n_IC12460__spr4datb_14_G_1_Q), .c(C7M2), .q(n_IC12461__spr4datb_14_G_1_Q)); // IC12461__spr4datb_14.G$1 @(-429.26,215.9)
  latch_d IC12461__spr4datb_15_G_1(.d(n_IC12460__spr4datb_15_G_1_Q), .c(C7M2), .q(S4_B15)); // IC12461__spr4datb_15.G$1 @(-429.26,215.9)
  latch_d IC12461__spr4datb_2_G_1(.d(n_IC12460__spr4datb_2_G_1_Q), .c(C7M2), .q(n_IC12461__spr4datb_2_G_1_Q)); // IC12461__spr4datb_2.G$1 @(-429.26,215.9)
  latch_d IC12461__spr4datb_3_G_1(.d(n_IC12460__spr4datb_3_G_1_Q), .c(C7M2), .q(n_IC12461__spr4datb_3_G_1_Q)); // IC12461__spr4datb_3.G$1 @(-429.26,215.9)
  latch_d IC12461__spr4datb_4_G_1(.d(n_IC12460__spr4datb_4_G_1_Q), .c(C7M2), .q(n_IC12461__spr4datb_4_G_1_Q)); // IC12461__spr4datb_4.G$1 @(-429.26,215.9)
  latch_d IC12461__spr4datb_5_G_1(.d(n_IC12460__spr4datb_5_G_1_Q), .c(C7M2), .q(n_IC12461__spr4datb_5_G_1_Q)); // IC12461__spr4datb_5.G$1 @(-429.26,215.9)
  latch_d IC12461__spr4datb_6_G_1(.d(n_IC12460__spr4datb_6_G_1_Q), .c(C7M2), .q(n_IC12461__spr4datb_6_G_1_Q)); // IC12461__spr4datb_6.G$1 @(-429.26,215.9)
  latch_d IC12461__spr4datb_7_G_1(.d(n_IC12460__spr4datb_7_G_1_Q), .c(C7M2), .q(n_IC12461__spr4datb_7_G_1_Q)); // IC12461__spr4datb_7.G$1 @(-429.26,215.9)
  latch_d IC12461__spr4datb_8_G_1(.d(n_IC12460__spr4datb_8_G_1_Q), .c(C7M2), .q(n_IC12461__spr4datb_8_G_1_Q)); // IC12461__spr4datb_8.G$1 @(-429.26,215.9)
  latch_d IC12461__spr4datb_9_G_1(.d(n_IC12460__spr4datb_9_G_1_Q), .c(C7M2), .q(n_IC12461__spr4datb_9_G_1_Q)); // IC12461__spr4datb_9.G$1 @(-429.26,215.9)
  latch_d IC12462__spr4datb_1_G_1(.d(D1in), .c(cSPR4DATB), .q(n_IC12462__spr4datb_1_G_1_Q)); // IC12462__spr4datb_1.G$1 @(-444.5,269.24)
  latch_d IC12462__spr4datb_10_G_1(.d(D10in), .c(cSPR4DATB), .q(n_IC12462__spr4datb_10_G_1_Q)); // IC12462__spr4datb_10.G$1 @(-444.5,269.24)
  latch_d IC12462__spr4datb_11_G_1(.d(D11in), .c(cSPR4DATB), .q(n_IC12462__spr4datb_11_G_1_Q)); // IC12462__spr4datb_11.G$1 @(-444.5,269.24)
  latch_d IC12462__spr4datb_12_G_1(.d(D12in), .c(cSPR4DATB), .q(n_IC12462__spr4datb_12_G_1_Q)); // IC12462__spr4datb_12.G$1 @(-444.5,269.24)
  latch_d IC12462__spr4datb_13_G_1(.d(D13in), .c(cSPR4DATB), .q(n_IC12462__spr4datb_13_G_1_Q)); // IC12462__spr4datb_13.G$1 @(-444.5,269.24)
  latch_d IC12462__spr4datb_14_G_1(.d(D14in), .c(cSPR4DATB), .q(n_IC12462__spr4datb_14_G_1_Q)); // IC12462__spr4datb_14.G$1 @(-444.5,269.24)
  latch_d IC12462__spr4datb_15_G_1(.d(D15in), .c(cSPR4DATB), .q(n_IC12462__spr4datb_15_G_1_Q)); // IC12462__spr4datb_15.G$1 @(-444.5,269.24)
  latch_d IC12462__spr4datb_2_G_1(.d(D2in), .c(cSPR4DATB), .q(n_IC12462__spr4datb_2_G_1_Q)); // IC12462__spr4datb_2.G$1 @(-444.5,269.24)
  latch_d IC12462__spr4datb_3_G_1(.d(D3in), .c(cSPR4DATB), .q(n_IC12462__spr4datb_3_G_1_Q)); // IC12462__spr4datb_3.G$1 @(-444.5,269.24)
  latch_d IC12462__spr4datb_4_G_1(.d(D4in), .c(cSPR4DATB), .q(n_IC12462__spr4datb_4_G_1_Q)); // IC12462__spr4datb_4.G$1 @(-444.5,269.24)
  latch_d IC12462__spr4datb_5_G_1(.d(D5in), .c(cSPR4DATB), .q(n_IC12462__spr4datb_5_G_1_Q)); // IC12462__spr4datb_5.G$1 @(-444.5,269.24)
  latch_d IC12462__spr4datb_6_G_1(.d(D6in), .c(cSPR4DATB), .q(n_IC12462__spr4datb_6_G_1_Q)); // IC12462__spr4datb_6.G$1 @(-444.5,269.24)
  latch_d IC12462__spr4datb_7_G_1(.d(D7in), .c(cSPR4DATB), .q(n_IC12462__spr4datb_7_G_1_Q)); // IC12462__spr4datb_7.G$1 @(-444.5,269.24)
  latch_d IC12462__spr4datb_8_G_1(.d(D8in), .c(cSPR4DATB), .q(n_IC12462__spr4datb_8_G_1_Q)); // IC12462__spr4datb_8.G$1 @(-444.5,269.24)
  latch_d IC12462__spr4datb_9_G_1(.d(D9in), .c(cSPR4DATB), .q(n_IC12462__spr4datb_9_G_1_Q)); // IC12462__spr4datb_9.G$1 @(-444.5,269.24)
  tranif0 IC12463__spr4datb_1_nc(n_IC12460__spr4datb_1_G_1_D, n_IC12461_G_1_Q, is_SPR4); // IC12463__spr4datb_1.G$1 @(-431.8,254) SPDT
  tranif1 IC12463__spr4datb_1_no(n_IC12460__spr4datb_1_G_1_D, n_IC12462__spr4datb_1_G_1_Q, is_SPR4);
  tranif0 IC12463__spr4datb_10_nc(n_IC12460__spr4datb_10_G_1_D, n_IC12461__spr4datb_9_G_1_Q, is_SPR4); // IC12463__spr4datb_10.G$1 @(-431.8,254) SPDT
  tranif1 IC12463__spr4datb_10_no(n_IC12460__spr4datb_10_G_1_D, n_IC12462__spr4datb_10_G_1_Q, is_SPR4);
  tranif0 IC12463__spr4datb_11_nc(n_IC12460__spr4datb_11_G_1_D, n_IC12461__spr4datb_10_G_1_Q, is_SPR4); // IC12463__spr4datb_11.G$1 @(-431.8,254) SPDT
  tranif1 IC12463__spr4datb_11_no(n_IC12460__spr4datb_11_G_1_D, n_IC12462__spr4datb_11_G_1_Q, is_SPR4);
  tranif0 IC12463__spr4datb_12_nc(n_IC12460__spr4datb_12_G_1_D, n_IC12461__spr4datb_11_G_1_Q, is_SPR4); // IC12463__spr4datb_12.G$1 @(-431.8,254) SPDT
  tranif1 IC12463__spr4datb_12_no(n_IC12460__spr4datb_12_G_1_D, n_IC12462__spr4datb_12_G_1_Q, is_SPR4);
  tranif0 IC12463__spr4datb_13_nc(n_IC12460__spr4datb_13_G_1_D, n_IC12461__spr4datb_12_G_1_Q, is_SPR4); // IC12463__spr4datb_13.G$1 @(-431.8,254) SPDT
  tranif1 IC12463__spr4datb_13_no(n_IC12460__spr4datb_13_G_1_D, n_IC12462__spr4datb_13_G_1_Q, is_SPR4);
  tranif0 IC12463__spr4datb_14_nc(n_IC12460__spr4datb_14_G_1_D, n_IC12461__spr4datb_13_G_1_Q, is_SPR4); // IC12463__spr4datb_14.G$1 @(-431.8,254) SPDT
  tranif1 IC12463__spr4datb_14_no(n_IC12460__spr4datb_14_G_1_D, n_IC12462__spr4datb_14_G_1_Q, is_SPR4);
  tranif0 IC12463__spr4datb_15_nc(n_IC12460__spr4datb_15_G_1_D, n_IC12461__spr4datb_14_G_1_Q, is_SPR4); // IC12463__spr4datb_15.G$1 @(-431.8,254) SPDT
  tranif1 IC12463__spr4datb_15_no(n_IC12460__spr4datb_15_G_1_D, n_IC12462__spr4datb_15_G_1_Q, is_SPR4);
  tranif0 IC12463__spr4datb_2_nc(n_IC12460__spr4datb_2_G_1_D, n_IC12461__spr4datb_1_G_1_Q, is_SPR4); // IC12463__spr4datb_2.G$1 @(-431.8,254) SPDT
  tranif1 IC12463__spr4datb_2_no(n_IC12460__spr4datb_2_G_1_D, n_IC12462__spr4datb_2_G_1_Q, is_SPR4);
  tranif0 IC12463__spr4datb_3_nc(n_IC12460__spr4datb_3_G_1_D, n_IC12461__spr4datb_2_G_1_Q, is_SPR4); // IC12463__spr4datb_3.G$1 @(-431.8,254) SPDT
  tranif1 IC12463__spr4datb_3_no(n_IC12460__spr4datb_3_G_1_D, n_IC12462__spr4datb_3_G_1_Q, is_SPR4);
  tranif0 IC12463__spr4datb_4_nc(n_IC12460__spr4datb_4_G_1_D, n_IC12461__spr4datb_3_G_1_Q, is_SPR4); // IC12463__spr4datb_4.G$1 @(-431.8,254) SPDT
  tranif1 IC12463__spr4datb_4_no(n_IC12460__spr4datb_4_G_1_D, n_IC12462__spr4datb_4_G_1_Q, is_SPR4);
  tranif0 IC12463__spr4datb_5_nc(n_IC12460__spr4datb_5_G_1_D, n_IC12461__spr4datb_4_G_1_Q, is_SPR4); // IC12463__spr4datb_5.G$1 @(-431.8,254) SPDT
  tranif1 IC12463__spr4datb_5_no(n_IC12460__spr4datb_5_G_1_D, n_IC12462__spr4datb_5_G_1_Q, is_SPR4);
  tranif0 IC12463__spr4datb_6_nc(n_IC12460__spr4datb_6_G_1_D, n_IC12461__spr4datb_5_G_1_Q, is_SPR4); // IC12463__spr4datb_6.G$1 @(-431.8,254) SPDT
  tranif1 IC12463__spr4datb_6_no(n_IC12460__spr4datb_6_G_1_D, n_IC12462__spr4datb_6_G_1_Q, is_SPR4);
  tranif0 IC12463__spr4datb_7_nc(n_IC12460__spr4datb_7_G_1_D, n_IC12461__spr4datb_6_G_1_Q, is_SPR4); // IC12463__spr4datb_7.G$1 @(-431.8,254) SPDT
  tranif1 IC12463__spr4datb_7_no(n_IC12460__spr4datb_7_G_1_D, n_IC12462__spr4datb_7_G_1_Q, is_SPR4);
  tranif0 IC12463__spr4datb_8_nc(n_IC12460__spr4datb_8_G_1_D, n_IC12461__spr4datb_7_G_1_Q, is_SPR4); // IC12463__spr4datb_8.G$1 @(-431.8,254) SPDT
  tranif1 IC12463__spr4datb_8_no(n_IC12460__spr4datb_8_G_1_D, n_IC12462__spr4datb_8_G_1_Q, is_SPR4);
  tranif0 IC12463__spr4datb_9_nc(n_IC12460__spr4datb_9_G_1_D, n_IC12461__spr4datb_8_G_1_Q, is_SPR4); // IC12463__spr4datb_9.G$1 @(-431.8,254) SPDT
  tranif1 IC12463__spr4datb_9_no(n_IC12460__spr4datb_9_G_1_D, n_IC12462__spr4datb_9_G_1_Q, is_SPR4);
  tranif0 IC12464__sprsel_1_nc(S0_BG, S0_B14, S0C4); // IC12464__sprsel_1.G$1 @(238.76,58.42) SPDT
  tranif1 IC12464__sprsel_1_no(S0_BG, S0_B15, S0C4);
  tranif0 IC12464__sprsel_2_nc(S1_BG, S1_B14, S1C4); // IC12464__sprsel_2.G$1 @(238.76,58.42) SPDT
  tranif1 IC12464__sprsel_2_no(S1_BG, S1_B15, S1C4);
  tranif0 IC12464__sprsel_3_nc(S2_BG, S2_B14, S2C4); // IC12464__sprsel_3.G$1 @(238.76,58.42) SPDT
  tranif1 IC12464__sprsel_3_no(S2_BG, S2_B15, S2C4);
  latch_d IC12465__sprsel_1_G_1(.d(S0_B14), .c(C7M1), .q(n_IC12465__sprsel_1_G_1_Q)); // IC12465__sprsel_1.G$1 @(193.04,33.02)
  latch_d IC12465__sprsel_2_G_1(.d(S1_B14), .c(C7M1), .q(n_IC12465__sprsel_2_G_1_Q)); // IC12465__sprsel_2.G$1 @(193.04,33.02)
  latch_d IC12465__sprsel_3_G_1(.d(S2_B14), .c(C7M1), .q(n_IC12465__sprsel_3_G_1_Q)); // IC12465__sprsel_3.G$1 @(193.04,33.02)
  latch_d IC12466__sprsel_1_G_1(.d(n_IC12465__sprsel_1_G_1_Q), .c(C7M2), .q(n_IC12466__sprsel_1_G_1_Q)); // IC12466__sprsel_1.G$1 @(210.82,33.02)
  latch_d IC12466__sprsel_2_G_1(.d(n_IC12465__sprsel_2_G_1_Q), .c(C7M2), .q(n_IC12466__sprsel_2_G_1_Q)); // IC12466__sprsel_2.G$1 @(210.82,33.02)
  latch_d IC12466__sprsel_3_G_1(.d(n_IC12465__sprsel_3_G_1_Q), .c(C7M2), .q(n_IC12466__sprsel_3_G_1_Q)); // IC12466__sprsel_3.G$1 @(210.82,33.02)
  tranif0 IC12467__sprsel_1_nc(S0_BF, S0_B15, S0C4); // IC12467__sprsel_1.G$1 @(238.76,33.02) SPDT
  tranif1 IC12467__sprsel_1_no(S0_BF, n_IC12466__sprsel_1_G_1_Q, S0C4);
  tranif0 IC12467__sprsel_2_nc(S1_BF, S1_B15, S1C4); // IC12467__sprsel_2.G$1 @(238.76,33.02) SPDT
  tranif1 IC12467__sprsel_2_no(S1_BF, n_IC12466__sprsel_2_G_1_Q, S1C4);
  tranif0 IC12467__sprsel_3_nc(S2_BF, S2_B15, S2C4); // IC12467__sprsel_3.G$1 @(238.76,33.02) SPDT
  tranif1 IC12467__sprsel_3_no(S2_BF, n_IC12466__sprsel_3_G_1_Q, S2C4);
  tranif0 IC12468__sprsel_1_nc(S0_AG, S0_A14, S0C4); // IC12468__sprsel_1.G$1 @(238.76,104.14) SPDT
  tranif1 IC12468__sprsel_1_no(S0_AG, S0_A15, S0C4);
  tranif0 IC12468__sprsel_2_nc(S1_AG, S1_A14, S1C4); // IC12468__sprsel_2.G$1 @(238.76,104.14) SPDT
  tranif1 IC12468__sprsel_2_no(S1_AG, S1_A15, S1C4);
  tranif0 IC12468__sprsel_3_nc(S2_AG, S2_A14, S2C4); // IC12468__sprsel_3.G$1 @(238.76,104.14) SPDT
  tranif1 IC12468__sprsel_3_no(S2_AG, S2_A15, S2C4);
  latch_d IC12469__sprsel_1_G_1(.d(S0_A14), .c(C7M1), .q(n_IC12469__sprsel_1_G_1_Q)); // IC12469__sprsel_1.G$1 @(193.04,78.74)
  latch_d IC12469__sprsel_2_G_1(.d(S1_A14), .c(C7M1), .q(n_IC12469__sprsel_2_G_1_Q)); // IC12469__sprsel_2.G$1 @(193.04,78.74)
  latch_d IC12469__sprsel_3_G_1(.d(S2_A14), .c(C7M1), .q(n_IC12469__sprsel_3_G_1_Q)); // IC12469__sprsel_3.G$1 @(193.04,78.74)
  latch_d IC12470__sprsel_1_G_1(.d(n_IC12469__sprsel_1_G_1_Q), .c(C7M2), .q(n_IC12470__sprsel_1_G_1_Q)); // IC12470__sprsel_1.G$1 @(210.82,78.74)
  latch_d IC12470__sprsel_2_G_1(.d(n_IC12469__sprsel_2_G_1_Q), .c(C7M2), .q(n_IC12470__sprsel_2_G_1_Q)); // IC12470__sprsel_2.G$1 @(210.82,78.74)
  latch_d IC12470__sprsel_3_G_1(.d(n_IC12469__sprsel_3_G_1_Q), .c(C7M2), .q(n_IC12470__sprsel_3_G_1_Q)); // IC12470__sprsel_3.G$1 @(210.82,78.74)
  tranif0 IC12471__sprsel_1_nc(S0_AF, S0_A15, S0C4); // IC12471__sprsel_1.G$1 @(238.76,78.74) SPDT
  tranif1 IC12471__sprsel_1_no(S0_AF, n_IC12470__sprsel_1_G_1_Q, S0C4);
  tranif0 IC12471__sprsel_2_nc(S1_AF, S1_A15, S1C4); // IC12471__sprsel_2.G$1 @(238.76,78.74) SPDT
  tranif1 IC12471__sprsel_2_no(S1_AF, n_IC12470__sprsel_2_G_1_Q, S1C4);
  tranif0 IC12471__sprsel_3_nc(S2_AF, S2_A15, S2C4); // IC12471__sprsel_3.G$1 @(238.76,78.74) SPDT
  tranif1 IC12471__sprsel_3_no(S2_AF, n_IC12470__sprsel_3_G_1_Q, S2C4);
  or #1 IC12486__sprsel_1_B(n_IC12486__sprsel_1_B_O, S0_AF, S0_BF); // IC12486__sprsel_1.B @(254,91.44)
  or #1 IC12486__sprsel_2_B(n_IC12486__sprsel_2_B_O, S1_AF, S1_BF); // IC12486__sprsel_2.B @(254,91.44)
  or #1 IC12486__sprsel_3_B(n_IC12486_D_I1, S2_AF, S2_BF); // IC12486__sprsel_3.B @(254,91.44)
  assign #1 isSPR0 = n_IC12429__spr0pos_1_C_O ? 1'b0 : 1'bz; // IC12498__spr0pos_1.A @(-228.6,815.34) 74*05 open-drain
  assign #1 isSPR0 = n_IC12429__spr0pos_2_C_O ? 1'b0 : 1'bz; // IC12498__spr0pos_2.A @(-228.6,815.34) 74*05 open-drain
  assign #1 isSPR0 = n_IC12429__spr0pos_3_C_O ? 1'b0 : 1'bz; // IC12498__spr0pos_3.A @(-228.6,815.34) 74*05 open-drain
  assign #1 isSPR0 = n_IC12429__spr0pos_4_C_O ? 1'b0 : 1'bz; // IC12498__spr0pos_4.A @(-228.6,815.34) 74*05 open-drain
  assign #1 isSPR0 = n_IC12429__spr0pos_5_C_O ? 1'b0 : 1'bz; // IC12498__spr0pos_5.A @(-228.6,815.34) 74*05 open-drain
  assign #1 isSPR0 = n_IC12429__spr0pos_6_C_O ? 1'b0 : 1'bz; // IC12498__spr0pos_6.A @(-228.6,815.34) 74*05 open-drain
  assign #1 isSPR0 = n_IC12429__spr0pos_7_C_O ? 1'b0 : 1'bz; // IC12498__spr0pos_7.A @(-228.6,815.34) 74*05 open-drain
  xor #1 IC12516__hcmp_stop_1_A(n_IC12516__hcmp_stop_1_A_O, n_IC12516__hcmp_stop_1_A_I0, H1); // IC12516__hcmp_stop_1.A @(-906.78,368.3)
  xor #1 IC12516__hcmp_stop_2_A(n_IC12516__hcmp_stop_2_A_O, n_IC12516__hcmp_stop_2_A_I0, H2); // IC12516__hcmp_stop_2.A @(-906.78,368.3)
  xor #1 IC12516__hcmp_stop_3_A(n_IC12516__hcmp_stop_3_A_O, n_IC12516__hcmp_stop_3_A_I0, H3); // IC12516__hcmp_stop_3.A @(-906.78,368.3)
  xor #1 IC12516__hcmp_stop_4_A(n_IC12516__hcmp_stop_4_A_O, n_IC12516__hcmp_stop_4_A_I0, H4); // IC12516__hcmp_stop_4.A @(-906.78,368.3)
  xor #1 IC12516__hcmp_stop_5_A(n_IC12516__hcmp_stop_5_A_O, n_IC12516__hcmp_stop_5_A_I0, H5); // IC12516__hcmp_stop_5.A @(-906.78,368.3)
  xor #1 IC12516__hcmp_stop_6_A(n_IC12516__hcmp_stop_6_A_O, n_IC12516__hcmp_stop_6_A_I0, H6); // IC12516__hcmp_stop_6.A @(-906.78,368.3)
  xor #1 IC12516__hcmp_stop_7_A(n_IC12516__hcmp_stop_7_A_O, n_IC12516__hcmp_stop_7_A_I0, H7); // IC12516__hcmp_stop_7.A @(-906.78,368.3)
  latch_d IC12517__hcmp_stop_1_G_1(.d(D1in), .c(cSTRHOR), .q(n_IC12516__hcmp_stop_1_A_I0)); // IC12517__hcmp_stop_1.G$1 @(-929.64,368.3)
  latch_d IC12517__hcmp_stop_2_G_1(.d(D2in), .c(cSTRHOR), .q(n_IC12516__hcmp_stop_2_A_I0)); // IC12517__hcmp_stop_2.G$1 @(-929.64,368.3)
  latch_d IC12517__hcmp_stop_3_G_1(.d(D3in), .c(cSTRHOR), .q(n_IC12516__hcmp_stop_3_A_I0)); // IC12517__hcmp_stop_3.G$1 @(-929.64,368.3)
  latch_d IC12517__hcmp_stop_4_G_1(.d(D4in), .c(cSTRHOR), .q(n_IC12516__hcmp_stop_4_A_I0)); // IC12517__hcmp_stop_4.G$1 @(-929.64,368.3)
  latch_d IC12517__hcmp_stop_5_G_1(.d(D5in), .c(cSTRHOR), .q(n_IC12516__hcmp_stop_5_A_I0)); // IC12517__hcmp_stop_5.G$1 @(-929.64,368.3)
  latch_d IC12517__hcmp_stop_6_G_1(.d(D6in), .c(cSTRHOR), .q(n_IC12516__hcmp_stop_6_A_I0)); // IC12517__hcmp_stop_6.G$1 @(-929.64,368.3)
  latch_d IC12517__hcmp_stop_7_G_1(.d(D7in), .c(cSTRHOR), .q(n_IC12516__hcmp_stop_7_A_I0)); // IC12517__hcmp_stop_7.G$1 @(-929.64,368.3)
  xor #1 IC12522__hcmp_strt_1_A(n_IC12522__hcmp_strt_1_A_O, n_IC12522__hcmp_strt_1_A_I0, H1); // IC12522__hcmp_strt_1.A @(-1031.24,368.3)
  xor #1 IC12522__hcmp_strt_2_A(n_IC12522__hcmp_strt_2_A_O, n_IC12522__hcmp_strt_2_A_I0, H2); // IC12522__hcmp_strt_2.A @(-1031.24,368.3)
  xor #1 IC12522__hcmp_strt_3_A(n_IC12522__hcmp_strt_3_A_O, n_IC12522__hcmp_strt_3_A_I0, H3); // IC12522__hcmp_strt_3.A @(-1031.24,368.3)
  xor #1 IC12522__hcmp_strt_4_A(n_IC12522__hcmp_strt_4_A_O, n_IC12522__hcmp_strt_4_A_I0, H4); // IC12522__hcmp_strt_4.A @(-1031.24,368.3)
  xor #1 IC12522__hcmp_strt_5_A(n_IC12522__hcmp_strt_5_A_O, n_IC12522__hcmp_strt_5_A_I0, H5); // IC12522__hcmp_strt_5.A @(-1031.24,368.3)
  xor #1 IC12522__hcmp_strt_6_A(n_IC12522__hcmp_strt_6_A_O, n_IC12522__hcmp_strt_6_A_I0, H6); // IC12522__hcmp_strt_6.A @(-1031.24,368.3)
  xor #1 IC12522__hcmp_strt_7_A(n_IC12522__hcmp_strt_7_A_O, n_IC12522__hcmp_strt_7_A_I0, H7); // IC12522__hcmp_strt_7.A @(-1031.24,368.3)
  latch_d IC12523__hcmp_strt_1_G_1(.d(D1in), .c(cDIWSTRT), .q(n_IC12522__hcmp_strt_1_A_I0)); // IC12523__hcmp_strt_1.G$1 @(-1054.1,368.3)
  latch_d IC12523__hcmp_strt_2_G_1(.d(D2in), .c(cDIWSTRT), .q(n_IC12522__hcmp_strt_2_A_I0)); // IC12523__hcmp_strt_2.G$1 @(-1054.1,368.3)
  latch_d IC12523__hcmp_strt_3_G_1(.d(D3in), .c(cDIWSTRT), .q(n_IC12522__hcmp_strt_3_A_I0)); // IC12523__hcmp_strt_3.G$1 @(-1054.1,368.3)
  latch_d IC12523__hcmp_strt_4_G_1(.d(D4in), .c(cDIWSTRT), .q(n_IC12522__hcmp_strt_4_A_I0)); // IC12523__hcmp_strt_4.G$1 @(-1054.1,368.3)
  latch_d IC12523__hcmp_strt_5_G_1(.d(D5in), .c(cDIWSTRT), .q(n_IC12522__hcmp_strt_5_A_I0)); // IC12523__hcmp_strt_5.G$1 @(-1054.1,368.3)
  latch_d IC12523__hcmp_strt_6_G_1(.d(D6in), .c(cDIWSTRT), .q(n_IC12522__hcmp_strt_6_A_I0)); // IC12523__hcmp_strt_6.G$1 @(-1054.1,368.3)
  latch_d IC12523__hcmp_strt_7_G_1(.d(D7in), .c(cDIWSTRT), .q(n_IC12522__hcmp_strt_7_A_I0)); // IC12523__hcmp_strt_7.G$1 @(-1054.1,368.3)
  tranif1 IC12569__hcount_1_C(D2in, n_IC12569__hcount_1_C_P_2, HC_LD); // IC12569__hcount_1.C @(-1300.48,363.22)
  tranif1 IC12569__hcount_2_C(D3in, n_IC12569__hcount_2_C_P_2, HC_LD); // IC12569__hcount_2.C @(-1300.48,363.22)
  tranif1 IC12569__hcount_3_C(D4in, n_IC12569__hcount_3_C_P_2, HC_LD); // IC12569__hcount_3.C @(-1300.48,363.22)
  tranif1 IC12569__hcount_4_C(D5in, n_IC12569__hcount_4_C_P_2, HC_LD); // IC12569__hcount_4.C @(-1300.48,363.22)
  tranif1 IC12569__hcount_5_C(D6in, n_IC12569__hcount_5_C_P_2, HC_LD); // IC12569__hcount_5.C @(-1300.48,363.22)
  tranif1 IC12569__hcount_6_C(D7in, n_IC12569__hcount_6_C_P_2, HC_LD); // IC12569__hcount_6.C @(-1300.48,363.22)
  tranif1 IC12570__hcount_1_C(n_IC12569__hcount_1_C_P_2, n_IC12562__hcount_1_B_O, HC_CNT); // IC12570__hcount_1.C @(-1275.08,373.38)
  tranif1 IC12570__hcount_2_C(n_IC12569__hcount_2_C_P_2, n_IC12562__hcount_2_B_O, HC_CNT); // IC12570__hcount_2.C @(-1275.08,373.38)
  tranif1 IC12570__hcount_3_C(n_IC12569__hcount_3_C_P_2, n_IC12562__hcount_3_B_O, HC_CNT); // IC12570__hcount_3.C @(-1275.08,373.38)
  tranif1 IC12570__hcount_4_C(n_IC12569__hcount_4_C_P_2, n_IC12562__hcount_4_B_O, HC_CNT); // IC12570__hcount_4.C @(-1275.08,373.38)
  tranif1 IC12570__hcount_5_C(n_IC12569__hcount_5_C_P_2, n_IC12562__hcount_5_B_O, HC_CNT); // IC12570__hcount_5.C @(-1275.08,373.38)
  tranif1 IC12570__hcount_6_C(n_IC12569__hcount_6_C_P_2, n_IC12562__hcount_6_B_O, HC_CNT); // IC12570__hcount_6.C @(-1275.08,373.38)
  tranif1 IC12571__hcount_1_C(n_IC12569__hcount_1_C_P_2, gnd, HC_CLR); // IC12571__hcount_1.C @(-1270,347.98)
  tranif1 IC12571__hcount_2_C(n_IC12569__hcount_2_C_P_2, gnd, HC_CLR); // IC12571__hcount_2.C @(-1270,347.98)
  tranif1 IC12571__hcount_3_C(n_IC12569__hcount_3_C_P_2, gnd, HC_CLR); // IC12571__hcount_3.C @(-1270,347.98)
  tranif1 IC12571__hcount_4_C(n_IC12569__hcount_4_C_P_2, gnd, HC_CLR); // IC12571__hcount_4.C @(-1270,347.98)
  tranif1 IC12571__hcount_5_C(n_IC12569__hcount_5_C_P_2, gnd, HC_CLR); // IC12571__hcount_5.C @(-1270,347.98)
  tranif1 IC12571__hcount_6_C(n_IC12569__hcount_6_C_P_2, gnd, HC_CLR); // IC12571__hcount_6.C @(-1270,347.98)
  latch_d IC12572__hcount_1_G_1(.d(n_IC12569__hcount_1_C_P_2), .c(C7M1), .q(n_IC12572__hcount_1_G_1_Q)); // IC12572__hcount_1.G$1 @(-1247.14,363.22)
  latch_d IC12572__hcount_2_G_1(.d(n_IC12569__hcount_2_C_P_2), .c(C7M1), .q(n_IC12572__hcount_2_G_1_Q)); // IC12572__hcount_2.G$1 @(-1247.14,363.22)
  latch_d IC12572__hcount_3_G_1(.d(n_IC12569__hcount_3_C_P_2), .c(C7M1), .q(n_IC12572__hcount_3_G_1_Q)); // IC12572__hcount_3.G$1 @(-1247.14,363.22)
  latch_d IC12572__hcount_4_G_1(.d(n_IC12569__hcount_4_C_P_2), .c(C7M1), .q(n_IC12572__hcount_4_G_1_Q)); // IC12572__hcount_4.G$1 @(-1247.14,363.22)
  latch_d IC12572__hcount_5_G_1(.d(n_IC12569__hcount_5_C_P_2), .c(C7M1), .q(n_IC12572__hcount_5_G_1_Q)); // IC12572__hcount_5.G$1 @(-1247.14,363.22)
  latch_d IC12572__hcount_6_G_1(.d(n_IC12569__hcount_6_C_P_2), .c(C7M1), .q(n_IC12572__hcount_6_G_1_Q)); // IC12572__hcount_6.G$1 @(-1247.14,363.22)
  latch_d IC12573__hcount_1_G_1(.d(n_IC12572__hcount_1_G_1_Q), .c(C7M2), .q(n_IC12562__hcount_1_B_I0)); // IC12573__hcount_1.G$1 @(-1229.36,363.22)
  latch_d IC12573__hcount_2_G_1(.d(n_IC12572__hcount_2_G_1_Q), .c(C7M2), .q(n_IC12562__hcount_2_B_I0)); // IC12573__hcount_2.G$1 @(-1229.36,363.22)
  latch_d IC12573__hcount_3_G_1(.d(n_IC12572__hcount_3_G_1_Q), .c(C7M2), .q(n_IC12562__hcount_3_B_I0)); // IC12573__hcount_3.G$1 @(-1229.36,363.22)
  latch_d IC12573__hcount_4_G_1(.d(n_IC12572__hcount_4_G_1_Q), .c(C7M2), .q(n_IC12562__hcount_4_B_I0)); // IC12573__hcount_4.G$1 @(-1229.36,363.22)
  latch_d IC12573__hcount_5_G_1(.d(n_IC12572__hcount_5_G_1_Q), .c(C7M2), .q(n_IC12562__hcount_5_B_I0)); // IC12573__hcount_5.G$1 @(-1229.36,363.22)
  latch_d IC12573__hcount_6_G_1(.d(n_IC12572__hcount_6_G_1_Q), .c(C7M2), .q(n_IC12562__hcount_6_B_I0)); // IC12573__hcount_6.G$1 @(-1229.36,363.22)
  assign #1 isDWSTRT = n_IC12522__hcmp_strt_1_A_O ? 1'b0 : 1'bz; // IC12588__hcmp_strt_1.A @(-1008.38,368.3) 74*05 open-drain
  assign #1 isDWSTRT = n_IC12522__hcmp_strt_2_A_O ? 1'b0 : 1'bz; // IC12588__hcmp_strt_2.A @(-1008.38,368.3) 74*05 open-drain
  assign #1 isDWSTRT = n_IC12522__hcmp_strt_3_A_O ? 1'b0 : 1'bz; // IC12588__hcmp_strt_3.A @(-1008.38,368.3) 74*05 open-drain
  assign #1 isDWSTRT = n_IC12522__hcmp_strt_4_A_O ? 1'b0 : 1'bz; // IC12588__hcmp_strt_4.A @(-1008.38,368.3) 74*05 open-drain
  assign #1 isDWSTRT = n_IC12522__hcmp_strt_5_A_O ? 1'b0 : 1'bz; // IC12588__hcmp_strt_5.A @(-1008.38,368.3) 74*05 open-drain
  assign #1 isDWSTRT = n_IC12522__hcmp_strt_6_A_O ? 1'b0 : 1'bz; // IC12588__hcmp_strt_6.A @(-1008.38,368.3) 74*05 open-drain
  assign #1 isDWSTRT = n_IC12522__hcmp_strt_7_A_O ? 1'b0 : 1'bz; // IC12588__hcmp_strt_7.A @(-1008.38,368.3) 74*05 open-drain
  assign #1 isSTRHOR = n_IC12516__hcmp_stop_1_A_O ? 1'b0 : 1'bz; // IC12589__hcmp_stop_1.A @(-883.92,368.3) 74*05 open-drain
  assign #1 isSTRHOR = n_IC12516__hcmp_stop_2_A_O ? 1'b0 : 1'bz; // IC12589__hcmp_stop_2.A @(-883.92,368.3) 74*05 open-drain
  assign #1 isSTRHOR = n_IC12516__hcmp_stop_3_A_O ? 1'b0 : 1'bz; // IC12589__hcmp_stop_3.A @(-883.92,368.3) 74*05 open-drain
  assign #1 isSTRHOR = n_IC12516__hcmp_stop_4_A_O ? 1'b0 : 1'bz; // IC12589__hcmp_stop_4.A @(-883.92,368.3) 74*05 open-drain
  assign #1 isSTRHOR = n_IC12516__hcmp_stop_5_A_O ? 1'b0 : 1'bz; // IC12589__hcmp_stop_5.A @(-883.92,368.3) 74*05 open-drain
  assign #1 isSTRHOR = n_IC12516__hcmp_stop_6_A_O ? 1'b0 : 1'bz; // IC12589__hcmp_stop_6.A @(-883.92,368.3) 74*05 open-drain
  assign #1 isSTRHOR = n_IC12516__hcmp_stop_7_A_O ? 1'b0 : 1'bz; // IC12589__hcmp_stop_7.A @(-883.92,368.3) 74*05 open-drain
  not #1 IC12590__joyenc_1_C(n_IC12590__joyenc_1_C_O, M0HB); // IC12590__joyenc_1.C @(-1551.94,744.22)
  not #1 IC12590__joyenc_2_C(n_IC12590__joyenc_2_C_O, M1VB); // IC12590__joyenc_2.C @(-1551.94,744.22)
  not #1 IC12590__joyenc_3_C(n_IC12590__joyenc_3_C_O, M1HB); // IC12590__joyenc_3.C @(-1551.94,744.22)
  and #1 IC12591__joyenc_1_C(M0HEDGA, M0HA, n_IC12590__joyenc_1_C_O); // IC12591__joyenc_1.C @(-1529.08,746.76)
  and #1 IC12591__joyenc_2_C(M1VEDGA, M1VA, n_IC12590__joyenc_2_C_O); // IC12591__joyenc_2.C @(-1529.08,746.76)
  and #1 IC12591__joyenc_3_C(M1HEDGA, M1HA, n_IC12590__joyenc_3_C_O); // IC12591__joyenc_3.C @(-1529.08,746.76)
  nor #1 IC12592__joyenc_1_A(M0HLOW, M0HA, M0HB); // IC12592__joyenc_1.A @(-1529.08,721.36)
  nor #1 IC12592__joyenc_2_A(M1VLOW, M1VA, M1VB); // IC12592__joyenc_2.A @(-1529.08,721.36)
  nor #1 IC12592__joyenc_3_A(M1HLOW, M1HA, M1HB); // IC12592__joyenc_3.A @(-1529.08,721.36)
  xor #1 IC12593__joyenc_1_A(M0HSTEP, M0HB, M0HA); // IC12593__joyenc_1.A @(-1529.08,706.12)
  xor #1 IC12593__joyenc_2_A(M1VSTEP, M1VB, M1VA); // IC12593__joyenc_2.A @(-1529.08,706.12)
  xor #1 IC12593__joyenc_3_A(M1HSTEP, M1HB, M1HA); // IC12593__joyenc_3.A @(-1529.08,706.12)
  not #1 IC12669__joysmp_1_A(n_IC12669__joysmp_1_A_O, n_IC12669__joysmp_1_A_I); // IC12669__joysmp_1.A @(-1701.8,711.2)
  not #1 IC12669__joysmp_1_C(n_IC12669__joysmp_1_C_O, n_IC12669__joysmp_1_C_I); // IC12669__joysmp_1.C @(-1701.8,690.88)
  not #1 IC12669__joysmp_2_A(n_IC12669__joysmp_2_A_O, n_IC12669__joysmp_2_A_I); // IC12669__joysmp_2.A @(-1701.8,711.2)
  not #1 IC12669__joysmp_2_C(n_IC12669__joysmp_2_C_O, n_IC12669__joysmp_2_C_I); // IC12669__joysmp_2.C @(-1701.8,690.88)
  not #1 IC12669__joysmp_3_A(n_IC12669__joysmp_3_A_O, n_IC12669__joysmp_3_A_I); // IC12669__joysmp_3.A @(-1701.8,711.2)
  not #1 IC12669__joysmp_3_C(n_IC12669__joysmp_3_C_O, n_IC12669__joysmp_3_C_I); // IC12669__joysmp_3.C @(-1701.8,690.88)
  latch_d IC12670__joysmp_1_G_1(.d(n_IC12669__joysmp_1_C_O), .c(n_IC12670_G_1_C), .q(n_IC12670__joysmp_1_G_1_Q)); // IC12670__joysmp_1.G$1 @(-1681.48,688.34)
  latch_d IC12670__joysmp_2_G_1(.d(n_IC12669__joysmp_2_C_O), .c(n_IC12670_G_1_C), .q(n_IC12670__joysmp_2_G_1_Q)); // IC12670__joysmp_2.G$1 @(-1681.48,688.34)
  latch_d IC12670__joysmp_3_G_1(.d(n_IC12669__joysmp_3_C_O), .c(n_IC12670_G_1_C), .q(n_IC12670__joysmp_3_G_1_Q)); // IC12670__joysmp_3.G$1 @(-1681.48,688.34)
  latch_d IC12671__joysmp_1_G_1(.d(n_IC12669__joysmp_1_A_O), .c(n_IC12670_G_1_C), .q(n_IC12671__joysmp_1_G_1_Q)); // IC12671__joysmp_1.G$1 @(-1681.48,708.66)
  latch_d IC12671__joysmp_2_G_1(.d(n_IC12669__joysmp_2_A_O), .c(n_IC12670_G_1_C), .q(n_IC12671__joysmp_2_G_1_Q)); // IC12671__joysmp_2.G$1 @(-1681.48,708.66)
  latch_d IC12671__joysmp_3_G_1(.d(n_IC12669__joysmp_3_A_O), .c(n_IC12670_G_1_C), .q(n_IC12671__joysmp_3_G_1_Q)); // IC12671__joysmp_3.G$1 @(-1681.48,708.66)
  latch_d IC12672__joysmp_1_G_1(.d(M0H), .c(n_IC12668_C_O), .q(n_IC12669__joysmp_1_C_I)); // IC12672__joysmp_1.G$1 @(-1737.36,693.42)
  latch_d IC12672__joysmp_2_G_1(.d(M1V), .c(n_IC12668_C_O), .q(n_IC12669__joysmp_2_C_I)); // IC12672__joysmp_2.G$1 @(-1737.36,693.42)
  latch_d IC12672__joysmp_3_G_1(.d(M1H), .c(n_IC12668_C_O), .q(n_IC12669__joysmp_3_C_I)); // IC12672__joysmp_3.G$1 @(-1737.36,693.42)
  latch_d IC12673__joysmp_1_G_1(.d(M0H), .c(n_IC12668_B_O), .q(n_IC12669__joysmp_1_A_I)); // IC12673__joysmp_1.G$1 @(-1722.12,713.74)
  latch_d IC12673__joysmp_2_G_1(.d(M1V), .c(n_IC12668_B_O), .q(n_IC12669__joysmp_2_A_I)); // IC12673__joysmp_2.G$1 @(-1722.12,713.74)
  latch_d IC12673__joysmp_3_G_1(.d(M1H), .c(n_IC12668_B_O), .q(n_IC12669__joysmp_3_A_I)); // IC12673__joysmp_3.G$1 @(-1722.12,713.74)
  latch_d IC12675__joysmp_1_G_1(.d(n_IC12671__joysmp_1_G_1_Q), .c(CAS2), .q(n_IC12675__joysmp_1_G_1_Q)); // IC12675__joysmp_1.G$1 @(-1661.16,713.74)
  latch_d IC12675__joysmp_2_G_1(.d(n_IC12671__joysmp_2_G_1_Q), .c(CAS2), .q(n_IC12675__joysmp_2_G_1_Q)); // IC12675__joysmp_2.G$1 @(-1661.16,713.74)
  latch_d IC12675__joysmp_3_G_1(.d(n_IC12671__joysmp_3_G_1_Q), .c(CAS2), .q(n_IC12675__joysmp_3_G_1_Q)); // IC12675__joysmp_3.G$1 @(-1661.16,713.74)
  latch_d IC12676__joysmp_1_G_1(.d(n_IC12670__joysmp_1_G_1_Q), .c(CAS2), .q(n_IC12676__joysmp_1_G_1_Q)); // IC12676__joysmp_1.G$1 @(-1661.16,693.42)
  latch_d IC12676__joysmp_2_G_1(.d(n_IC12670__joysmp_2_G_1_Q), .c(CAS2), .q(n_IC12676__joysmp_2_G_1_Q)); // IC12676__joysmp_2.G$1 @(-1661.16,693.42)
  latch_d IC12676__joysmp_3_G_1(.d(n_IC12670__joysmp_3_G_1_Q), .c(CAS2), .q(n_IC12676__joysmp_3_G_1_Q)); // IC12676__joysmp_3.G$1 @(-1661.16,693.42)
  latch_d IC12677__joysmp_1_G_1(.d(n_IC12675__joysmp_1_G_1_Q), .c(CAS1), .q(n_IC12677__joysmp_1_G_1_Q)); // IC12677__joysmp_1.G$1 @(-1643.38,708.66)
  latch_d IC12677__joysmp_2_G_1(.d(n_IC12675__joysmp_2_G_1_Q), .c(CAS1), .q(n_IC12677__joysmp_2_G_1_Q)); // IC12677__joysmp_2.G$1 @(-1643.38,708.66)
  latch_d IC12677__joysmp_3_G_1(.d(n_IC12675__joysmp_3_G_1_Q), .c(CAS1), .q(n_IC12677__joysmp_3_G_1_Q)); // IC12677__joysmp_3.G$1 @(-1643.38,708.66)
  latch_d IC12678__joysmp_1_G_1(.d(n_IC12676__joysmp_1_G_1_Q), .c(CAS1), .q(n_IC12678__joysmp_1_G_1_Q)); // IC12678__joysmp_1.G$1 @(-1643.38,688.34)
  latch_d IC12678__joysmp_2_G_1(.d(n_IC12676__joysmp_2_G_1_Q), .c(CAS1), .q(n_IC12678__joysmp_2_G_1_Q)); // IC12678__joysmp_2.G$1 @(-1643.38,688.34)
  latch_d IC12678__joysmp_3_G_1(.d(n_IC12676__joysmp_3_G_1_Q), .c(CAS1), .q(n_IC12678__joysmp_3_G_1_Q)); // IC12678__joysmp_3.G$1 @(-1643.38,688.34)
  latch_d IC12679__joysmp_1_G_1(.d(n_IC12677__joysmp_1_G_1_Q), .c(CAS2), .q(n_IC12679__joysmp_1_G_1_Q)); // IC12679__joysmp_1.G$1 @(-1623.06,713.74)
  latch_d IC12679__joysmp_2_G_1(.d(n_IC12677__joysmp_2_G_1_Q), .c(CAS2), .q(n_IC12679__joysmp_2_G_1_Q)); // IC12679__joysmp_2.G$1 @(-1623.06,713.74)
  latch_d IC12679__joysmp_3_G_1(.d(n_IC12677__joysmp_3_G_1_Q), .c(CAS2), .q(n_IC12679__joysmp_3_G_1_Q)); // IC12679__joysmp_3.G$1 @(-1623.06,713.74)
  latch_d IC12680__joysmp_1_G_1(.d(n_IC12678__joysmp_1_G_1_Q), .c(CAS2), .q(n_IC12680__joysmp_1_G_1_Q)); // IC12680__joysmp_1.G$1 @(-1623.06,693.42)
  latch_d IC12680__joysmp_2_G_1(.d(n_IC12678__joysmp_2_G_1_Q), .c(CAS2), .q(n_IC12680__joysmp_2_G_1_Q)); // IC12680__joysmp_2.G$1 @(-1623.06,693.42)
  latch_d IC12680__joysmp_3_G_1(.d(n_IC12678__joysmp_3_G_1_Q), .c(CAS2), .q(n_IC12680__joysmp_3_G_1_Q)); // IC12680__joysmp_3.G$1 @(-1623.06,693.42)
  latch_d IC12681__joysmp_1_G_1(.d(n_IC12679__joysmp_1_G_1_Q), .c(CAS1), .q(M0HA)); // IC12681__joysmp_1.G$1 @(-1605.28,708.66)
  latch_d IC12681__joysmp_2_G_1(.d(n_IC12679__joysmp_2_G_1_Q), .c(CAS1), .q(M1VA)); // IC12681__joysmp_2.G$1 @(-1605.28,708.66)
  latch_d IC12681__joysmp_3_G_1(.d(n_IC12679__joysmp_3_G_1_Q), .c(CAS1), .q(M1HA)); // IC12681__joysmp_3.G$1 @(-1605.28,708.66)
  latch_d IC12682__joysmp_1_G_1(.d(n_IC12680__joysmp_1_G_1_Q), .c(CAS1), .q(M0HB)); // IC12682__joysmp_1.G$1 @(-1605.28,688.34)
  latch_d IC12682__joysmp_2_G_1(.d(n_IC12680__joysmp_2_G_1_Q), .c(CAS1), .q(M1VB)); // IC12682__joysmp_2.G$1 @(-1605.28,688.34)
  latch_d IC12682__joysmp_3_G_1(.d(n_IC12680__joysmp_3_G_1_Q), .c(CAS1), .q(M1HB)); // IC12682__joysmp_3.G$1 @(-1605.28,688.34)
  not #1 IC12708__rga_1_A(n_IC12708__rga_1_A_O, RGA2); // IC12708__rga_1.A @(-1849.12,157.48)
  not #1 IC12708__rga_1_B(RGA2__1, RGA2_n); // IC12708__rga_1.B @(-1805.94,157.48)
  not #1 IC12708__rga_2_A(n_IC12708__rga_2_A_O, RGA3); // IC12708__rga_2.A @(-1849.12,157.48)
  not #1 IC12708__rga_2_B(RGA3__1, RGA3_n); // IC12708__rga_2.B @(-1805.94,157.48)
  not #1 IC12708__rga_3_A(n_IC12708__rga_3_A_O, RGA4); // IC12708__rga_3.A @(-1849.12,157.48)
  not #1 IC12708__rga_3_B(RGA4__1, RGA4_n); // IC12708__rga_3.B @(-1805.94,157.48)
  not #1 IC12708__rga_4_A(n_IC12708__rga_4_A_O, RGA5); // IC12708__rga_4.A @(-1849.12,157.48)
  not #1 IC12708__rga_4_B(RGA5__1, RGA5_n); // IC12708__rga_4.B @(-1805.94,157.48)
  not #1 IC12708__rga_5_A(n_IC12708__rga_5_A_O, RGA6); // IC12708__rga_5.A @(-1849.12,157.48)
  not #1 IC12708__rga_5_B(RGA6__1, RGA6_n); // IC12708__rga_5.B @(-1805.94,157.48)
  not #1 IC12708__rga_6_A(n_IC12708__rga_6_A_O, RGA7); // IC12708__rga_6.A @(-1849.12,157.48)
  not #1 IC12708__rga_6_B(RGA7__1, RGA7_n); // IC12708__rga_6.B @(-1805.94,157.48)
  not #1 IC12708__rga_7_A(n_IC12708__rga_7_A_O, RGA8); // IC12708__rga_7.A @(-1849.12,157.48)
  not #1 IC12708__rga_7_B(RGA8__1, RGA8_n); // IC12708__rga_7.B @(-1805.94,157.48)
  latch_d IC12709__rga_1_G_1(.d(n_IC12708__rga_1_A_O), .c(NOCAS), .q(RGA2_n)); // IC12709__rga_1.G$1 @(-1828.8,160.02)
  latch_d IC12709__rga_2_G_1(.d(n_IC12708__rga_2_A_O), .c(NOCAS), .q(RGA3_n)); // IC12709__rga_2.G$1 @(-1828.8,160.02)
  latch_d IC12709__rga_3_G_1(.d(n_IC12708__rga_3_A_O), .c(NOCAS), .q(RGA4_n)); // IC12709__rga_3.G$1 @(-1828.8,160.02)
  latch_d IC12709__rga_4_G_1(.d(n_IC12708__rga_4_A_O), .c(NOCAS), .q(RGA5_n)); // IC12709__rga_4.G$1 @(-1828.8,160.02)
  latch_d IC12709__rga_5_G_1(.d(n_IC12708__rga_5_A_O), .c(NOCAS), .q(RGA6_n)); // IC12709__rga_5.G$1 @(-1828.8,160.02)
  latch_d IC12709__rga_6_G_1(.d(n_IC12708__rga_6_A_O), .c(NOCAS), .q(RGA7_n)); // IC12709__rga_6.G$1 @(-1828.8,160.02)
  latch_d IC12709__rga_7_G_1(.d(n_IC12708__rga_7_A_O), .c(NOCAS), .q(RGA8_n)); // IC12709__rga_7.G$1 @(-1828.8,160.02)
  bufif0 #1 IC12710__dbus_1_B(D1, D1out, OED_n); // IC12710__dbus_1.B @(-1846.58,-147.32) 74125 (OE#)
  bufif0 #1 IC12710__dbus_10_B(D10, D10out, OED_n); // IC12710__dbus_10.B @(-1846.58,-147.32) 74125 (OE#)
  bufif0 #1 IC12710__dbus_11_B(D11, D11out, OED_n); // IC12710__dbus_11.B @(-1846.58,-147.32) 74125 (OE#)
  bufif0 #1 IC12710__dbus_12_B(D12, D12out, OED_n); // IC12710__dbus_12.B @(-1846.58,-147.32) 74125 (OE#)
  bufif0 #1 IC12710__dbus_13_B(D13, D13out, OED_n); // IC12710__dbus_13.B @(-1846.58,-147.32) 74125 (OE#)
  bufif0 #1 IC12710__dbus_14_B(D14, D14out, OED_n); // IC12710__dbus_14.B @(-1846.58,-147.32) 74125 (OE#)
  bufif0 #1 IC12710__dbus_15_B(D15, D15out, OED_n); // IC12710__dbus_15.B @(-1846.58,-147.32) 74125 (OE#)
  bufif0 #1 IC12710__dbus_2_B(D2, D2out, OED_n); // IC12710__dbus_2.B @(-1846.58,-147.32) 74125 (OE#)
  bufif0 #1 IC12710__dbus_3_B(D3, D3out, OED_n); // IC12710__dbus_3.B @(-1846.58,-147.32) 74125 (OE#)
  bufif0 #1 IC12710__dbus_4_B(D4, D4out, OED_n); // IC12710__dbus_4.B @(-1846.58,-147.32) 74125 (OE#)
  bufif0 #1 IC12710__dbus_5_B(D5, D5out, OED_n); // IC12710__dbus_5.B @(-1846.58,-147.32) 74125 (OE#)
  bufif0 #1 IC12710__dbus_6_B(D6, D6out, OED_n); // IC12710__dbus_6.B @(-1846.58,-147.32) 74125 (OE#)
  bufif0 #1 IC12710__dbus_7_B(D7, D7out, OED_n); // IC12710__dbus_7.B @(-1846.58,-147.32) 74125 (OE#)
  bufif0 #1 IC12710__dbus_8_B(D8, D8out, OED_n); // IC12710__dbus_8.B @(-1846.58,-147.32) 74125 (OE#)
  bufif0 #1 IC12710__dbus_9_B(D9, D9out, OED_n); // IC12710__dbus_9.B @(-1846.58,-147.32) 74125 (OE#)
  not #6 IC12711__dbus_1_A(D1in, n_IC12711__dbus_1_A_I); // IC12711__dbus_1.A @(-1750.06,-134.62)
  not #1 IC12711__dbus_1_B(n_IC12711__dbus_1_B_O, D1); // IC12711__dbus_1.B @(-1831.34,-134.62)
  not #1 IC12711__dbus_1_C(n_IC12711__dbus_1_C_O, n_IC12711__dbus_1_B_O); // IC12711__dbus_1.C @(-1811.02,-134.62)
  not #1 IC12711__dbus_1_D(n_IC12711__dbus_1_D_O, n_IC12711__dbus_1_C_O); // IC12711__dbus_1.D @(-1790.7,-134.62)
  not #6 IC12711__dbus_10_A(D10in, n_IC12711__dbus_10_A_I); // IC12711__dbus_10.A @(-1750.06,-134.62)
  not #1 IC12711__dbus_10_B(n_IC12711__dbus_10_B_O, D10); // IC12711__dbus_10.B @(-1831.34,-134.62)
  not #1 IC12711__dbus_10_C(n_IC12711__dbus_10_C_O, n_IC12711__dbus_10_B_O); // IC12711__dbus_10.C @(-1811.02,-134.62)
  not #1 IC12711__dbus_10_D(n_IC12711__dbus_10_D_O, n_IC12711__dbus_10_C_O); // IC12711__dbus_10.D @(-1790.7,-134.62)
  not #6 IC12711__dbus_11_A(D11in, n_IC12711__dbus_11_A_I); // IC12711__dbus_11.A @(-1750.06,-134.62)
  not #1 IC12711__dbus_11_B(n_IC12711__dbus_11_B_O, D11); // IC12711__dbus_11.B @(-1831.34,-134.62)
  not #1 IC12711__dbus_11_C(n_IC12711__dbus_11_C_O, n_IC12711__dbus_11_B_O); // IC12711__dbus_11.C @(-1811.02,-134.62)
  not #1 IC12711__dbus_11_D(n_IC12711__dbus_11_D_O, n_IC12711__dbus_11_C_O); // IC12711__dbus_11.D @(-1790.7,-134.62)
  not #6 IC12711__dbus_12_A(D12in, n_IC12711__dbus_12_A_I); // IC12711__dbus_12.A @(-1750.06,-134.62)
  not #1 IC12711__dbus_12_B(n_IC12711__dbus_12_B_O, D12); // IC12711__dbus_12.B @(-1831.34,-134.62)
  not #1 IC12711__dbus_12_C(n_IC12711__dbus_12_C_O, n_IC12711__dbus_12_B_O); // IC12711__dbus_12.C @(-1811.02,-134.62)
  not #1 IC12711__dbus_12_D(n_IC12711__dbus_12_D_O, n_IC12711__dbus_12_C_O); // IC12711__dbus_12.D @(-1790.7,-134.62)
  not #6 IC12711__dbus_13_A(D13in, n_IC12711__dbus_13_A_I); // IC12711__dbus_13.A @(-1750.06,-134.62)
  not #1 IC12711__dbus_13_B(n_IC12711__dbus_13_B_O, D13); // IC12711__dbus_13.B @(-1831.34,-134.62)
  not #1 IC12711__dbus_13_C(n_IC12711__dbus_13_C_O, n_IC12711__dbus_13_B_O); // IC12711__dbus_13.C @(-1811.02,-134.62)
  not #1 IC12711__dbus_13_D(n_IC12711__dbus_13_D_O, n_IC12711__dbus_13_C_O); // IC12711__dbus_13.D @(-1790.7,-134.62)
  not #6 IC12711__dbus_14_A(D14in, n_IC12711__dbus_14_A_I); // IC12711__dbus_14.A @(-1750.06,-134.62)
  not #1 IC12711__dbus_14_B(n_IC12711__dbus_14_B_O, D14); // IC12711__dbus_14.B @(-1831.34,-134.62)
  not #1 IC12711__dbus_14_C(n_IC12711__dbus_14_C_O, n_IC12711__dbus_14_B_O); // IC12711__dbus_14.C @(-1811.02,-134.62)
  not #1 IC12711__dbus_14_D(n_IC12711__dbus_14_D_O, n_IC12711__dbus_14_C_O); // IC12711__dbus_14.D @(-1790.7,-134.62)
  not #6 IC12711__dbus_15_A(D15in, n_IC12711__dbus_15_A_I); // IC12711__dbus_15.A @(-1750.06,-134.62)
  not #1 IC12711__dbus_15_B(n_IC12711__dbus_15_B_O, D15); // IC12711__dbus_15.B @(-1831.34,-134.62)
  not #1 IC12711__dbus_15_C(n_IC12711__dbus_15_C_O, n_IC12711__dbus_15_B_O); // IC12711__dbus_15.C @(-1811.02,-134.62)
  not #1 IC12711__dbus_15_D(n_IC12711__dbus_15_D_O, n_IC12711__dbus_15_C_O); // IC12711__dbus_15.D @(-1790.7,-134.62)
  not #6 IC12711__dbus_2_A(D2in, n_IC12711__dbus_2_A_I); // IC12711__dbus_2.A @(-1750.06,-134.62)
  not #1 IC12711__dbus_2_B(n_IC12711__dbus_2_B_O, D2); // IC12711__dbus_2.B @(-1831.34,-134.62)
  not #1 IC12711__dbus_2_C(n_IC12711__dbus_2_C_O, n_IC12711__dbus_2_B_O); // IC12711__dbus_2.C @(-1811.02,-134.62)
  not #1 IC12711__dbus_2_D(n_IC12711__dbus_2_D_O, n_IC12711__dbus_2_C_O); // IC12711__dbus_2.D @(-1790.7,-134.62)
  not #6 IC12711__dbus_3_A(D3in, n_IC12711__dbus_3_A_I); // IC12711__dbus_3.A @(-1750.06,-134.62)
  not #1 IC12711__dbus_3_B(n_IC12711__dbus_3_B_O, D3); // IC12711__dbus_3.B @(-1831.34,-134.62)
  not #1 IC12711__dbus_3_C(n_IC12711__dbus_3_C_O, n_IC12711__dbus_3_B_O); // IC12711__dbus_3.C @(-1811.02,-134.62)
  not #1 IC12711__dbus_3_D(n_IC12711__dbus_3_D_O, n_IC12711__dbus_3_C_O); // IC12711__dbus_3.D @(-1790.7,-134.62)
  not #6 IC12711__dbus_4_A(D4in, n_IC12711__dbus_4_A_I); // IC12711__dbus_4.A @(-1750.06,-134.62)
  not #1 IC12711__dbus_4_B(n_IC12711__dbus_4_B_O, D4); // IC12711__dbus_4.B @(-1831.34,-134.62)
  not #1 IC12711__dbus_4_C(n_IC12711__dbus_4_C_O, n_IC12711__dbus_4_B_O); // IC12711__dbus_4.C @(-1811.02,-134.62)
  not #1 IC12711__dbus_4_D(n_IC12711__dbus_4_D_O, n_IC12711__dbus_4_C_O); // IC12711__dbus_4.D @(-1790.7,-134.62)
  not #6 IC12711__dbus_5_A(D5in, n_IC12711__dbus_5_A_I); // IC12711__dbus_5.A @(-1750.06,-134.62)
  not #1 IC12711__dbus_5_B(n_IC12711__dbus_5_B_O, D5); // IC12711__dbus_5.B @(-1831.34,-134.62)
  not #1 IC12711__dbus_5_C(n_IC12711__dbus_5_C_O, n_IC12711__dbus_5_B_O); // IC12711__dbus_5.C @(-1811.02,-134.62)
  not #1 IC12711__dbus_5_D(n_IC12711__dbus_5_D_O, n_IC12711__dbus_5_C_O); // IC12711__dbus_5.D @(-1790.7,-134.62)
  not #6 IC12711__dbus_6_A(D6in, n_IC12711__dbus_6_A_I); // IC12711__dbus_6.A @(-1750.06,-134.62)
  not #1 IC12711__dbus_6_B(n_IC12711__dbus_6_B_O, D6); // IC12711__dbus_6.B @(-1831.34,-134.62)
  not #1 IC12711__dbus_6_C(n_IC12711__dbus_6_C_O, n_IC12711__dbus_6_B_O); // IC12711__dbus_6.C @(-1811.02,-134.62)
  not #1 IC12711__dbus_6_D(n_IC12711__dbus_6_D_O, n_IC12711__dbus_6_C_O); // IC12711__dbus_6.D @(-1790.7,-134.62)
  not #6 IC12711__dbus_7_A(D7in, n_IC12711__dbus_7_A_I); // IC12711__dbus_7.A @(-1750.06,-134.62)
  not #1 IC12711__dbus_7_B(n_IC12711__dbus_7_B_O, D7); // IC12711__dbus_7.B @(-1831.34,-134.62)
  not #1 IC12711__dbus_7_C(n_IC12711__dbus_7_C_O, n_IC12711__dbus_7_B_O); // IC12711__dbus_7.C @(-1811.02,-134.62)
  not #1 IC12711__dbus_7_D(n_IC12711__dbus_7_D_O, n_IC12711__dbus_7_C_O); // IC12711__dbus_7.D @(-1790.7,-134.62)
  not #6 IC12711__dbus_8_A(D8in, n_IC12711__dbus_8_A_I); // IC12711__dbus_8.A @(-1750.06,-134.62)
  not #1 IC12711__dbus_8_B(n_IC12711__dbus_8_B_O, D8); // IC12711__dbus_8.B @(-1831.34,-134.62)
  not #1 IC12711__dbus_8_C(n_IC12711__dbus_8_C_O, n_IC12711__dbus_8_B_O); // IC12711__dbus_8.C @(-1811.02,-134.62)
  not #1 IC12711__dbus_8_D(n_IC12711__dbus_8_D_O, n_IC12711__dbus_8_C_O); // IC12711__dbus_8.D @(-1790.7,-134.62)
  not #6 IC12711__dbus_9_A(D9in, n_IC12711__dbus_9_A_I); // IC12711__dbus_9.A @(-1750.06,-134.62)
  not #1 IC12711__dbus_9_B(n_IC12711__dbus_9_B_O, D9); // IC12711__dbus_9.B @(-1831.34,-134.62)
  not #1 IC12711__dbus_9_C(n_IC12711__dbus_9_C_O, n_IC12711__dbus_9_B_O); // IC12711__dbus_9.C @(-1811.02,-134.62)
  not #1 IC12711__dbus_9_D(n_IC12711__dbus_9_D_O, n_IC12711__dbus_9_C_O); // IC12711__dbus_9.D @(-1790.7,-134.62)
  latch_d IC12712__dbus_1_G_1(.d(n_IC12711__dbus_1_D_O), .c(CASIN), .q(n_IC12711__dbus_1_A_I)); // IC12712__dbus_1.G$1 @(-1770.38,-132.08)
  latch_d IC12712__dbus_10_G_1(.d(n_IC12711__dbus_10_D_O), .c(CASIN), .q(n_IC12711__dbus_10_A_I)); // IC12712__dbus_10.G$1 @(-1770.38,-132.08)
  latch_d IC12712__dbus_11_G_1(.d(n_IC12711__dbus_11_D_O), .c(CASIN), .q(n_IC12711__dbus_11_A_I)); // IC12712__dbus_11.G$1 @(-1770.38,-132.08)
  latch_d IC12712__dbus_12_G_1(.d(n_IC12711__dbus_12_D_O), .c(CASIN), .q(n_IC12711__dbus_12_A_I)); // IC12712__dbus_12.G$1 @(-1770.38,-132.08)
  latch_d IC12712__dbus_13_G_1(.d(n_IC12711__dbus_13_D_O), .c(CASIN), .q(n_IC12711__dbus_13_A_I)); // IC12712__dbus_13.G$1 @(-1770.38,-132.08)
  latch_d IC12712__dbus_14_G_1(.d(n_IC12711__dbus_14_D_O), .c(CASIN), .q(n_IC12711__dbus_14_A_I)); // IC12712__dbus_14.G$1 @(-1770.38,-132.08)
  latch_d IC12712__dbus_15_G_1(.d(n_IC12711__dbus_15_D_O), .c(CASIN), .q(n_IC12711__dbus_15_A_I)); // IC12712__dbus_15.G$1 @(-1770.38,-132.08)
  latch_d IC12712__dbus_2_G_1(.d(n_IC12711__dbus_2_D_O), .c(CASIN), .q(n_IC12711__dbus_2_A_I)); // IC12712__dbus_2.G$1 @(-1770.38,-132.08)
  latch_d IC12712__dbus_3_G_1(.d(n_IC12711__dbus_3_D_O), .c(CASIN), .q(n_IC12711__dbus_3_A_I)); // IC12712__dbus_3.G$1 @(-1770.38,-132.08)
  latch_d IC12712__dbus_4_G_1(.d(n_IC12711__dbus_4_D_O), .c(CASIN), .q(n_IC12711__dbus_4_A_I)); // IC12712__dbus_4.G$1 @(-1770.38,-132.08)
  latch_d IC12712__dbus_5_G_1(.d(n_IC12711__dbus_5_D_O), .c(CASIN), .q(n_IC12711__dbus_5_A_I)); // IC12712__dbus_5.G$1 @(-1770.38,-132.08)
  latch_d IC12712__dbus_6_G_1(.d(n_IC12711__dbus_6_D_O), .c(CASIN), .q(n_IC12711__dbus_6_A_I)); // IC12712__dbus_6.G$1 @(-1770.38,-132.08)
  latch_d IC12712__dbus_7_G_1(.d(n_IC12711__dbus_7_D_O), .c(CASIN), .q(n_IC12711__dbus_7_A_I)); // IC12712__dbus_7.G$1 @(-1770.38,-132.08)
  latch_d IC12712__dbus_8_G_1(.d(n_IC12711__dbus_8_D_O), .c(CASIN), .q(n_IC12711__dbus_8_A_I)); // IC12712__dbus_8.G$1 @(-1770.38,-132.08)
  latch_d IC12712__dbus_9_G_1(.d(n_IC12711__dbus_9_D_O), .c(CASIN), .q(n_IC12711__dbus_9_A_I)); // IC12712__dbus_9.G$1 @(-1770.38,-132.08)
  // decoder matrices (plain circles): column pulled low while row is high
  tranif1 mx0(HCMP1, gnd, H8); // @(-772.16,452.12)
  tranif1 mx1(HCMP2, gnd, H8); // @(-762.0,452.12)
  tranif1 mx2(HCMP3, gnd, H8); // @(-751.84,452.12)
  tranif1 mx3(HCMP4, gnd, H8); // @(-741.68,452.12)
  tranif1 mx4(HCMP1, gnd, H7); // @(-772.16,429.26)
  tranif1 mx5(HCMP2, gnd, H7); // @(-762.0,429.26)
  tranif1 mx6(HCMP3, gnd, H7); // @(-751.84,429.26)
  tranif1 mx7(HCMP4, gnd, H7); // @(-741.68,429.26)
  tranif1 mx8(HCMP1, gnd, H6_n); // @(-772.16,396.24)
  tranif1 mx9(HCMP2, gnd, H6_n); // @(-762.0,396.24)
  tranif1 mx10(HCMP3, gnd, H6); // @(-751.84,406.4)
  tranif1 mx11(HCMP4, gnd, H6_n); // @(-741.68,396.24)
  tranif1 mx12(HCMP1, gnd, H5); // @(-772.16,383.54)
  tranif1 mx13(HCMP2, gnd, H5); // @(-762.0,373.38) (row relabelled, see fixups)
  tranif1 mx14(HCMP3, gnd, H5); // @(-751.84,373.38) (row relabelled, see fixups)
  tranif1 mx15(HCMP4, gnd, H5); // @(-741.68,373.38) (row relabelled, see fixups)
  tranif1 mx16(HCMP1, gnd, H4); // @(-772.16,360.68)
  tranif1 mx17(HCMP2, gnd, H4_n); // @(-762.0,350.52)
  tranif1 mx18(HCMP3, gnd, H4_n); // @(-751.84,350.52)
  tranif1 mx19(HCMP4, gnd, H4_n); // @(-741.68,350.52)
  tranif1 mx20(HCMP4, gnd, H3_n); // @(-741.68,327.66)
  tranif1 mx21(HCMP1, gnd, H3); // @(-772.16,337.82)
  tranif1 mx22(HCMP2, gnd, H3); // @(-762.0,337.82)
  tranif1 mx23(HCMP3, gnd, H3); // @(-751.84,337.82)
  tranif1 mx24(HCMP1, gnd, H2); // @(-772.16,314.96)
  tranif1 mx25(HCMP2, gnd, H2); // @(-762.0,314.96)
  tranif1 mx26(HCMP3, gnd, H2); // @(-751.84,314.96)
  tranif1 mx27(HCMP4, gnd, H2_n); // @(-741.68,304.8)
  tranif1 mx28(HCMP1, gnd, H1); // @(-772.16,292.1)
  tranif1 mx29(HCMP2, gnd, H1_n); // @(-762.0,281.94)
  tranif1 mx30(HCMP3, gnd, H1); // @(-751.84,292.1)
  tranif1 mx31(HCMP4, gnd, H1); // @(-741.68,292.1)
  tranif1 mx32(HCMP4, gnd, H0_n); // @(-741.68,259.08)
  tranif1 mx33(HCMP3, gnd, H0); // @(-751.84,269.24)
  tranif1 mx34(HCMP2, gnd, H0); // @(-762.0,269.24)
  tranif1 mx35(HCMP1, gnd, H0); // @(-772.16,269.24)
  tranif1 mx36(BPLCON0, gnd, RGA4__1); // @(83.82,-177.8)
  tranif1 mx37(BPLCON0, gnd, RGA3__1); // @(83.82,-200.66)
  tranif1 mx38(BPLCON0, gnd, RGA2__1); // @(83.82,-223.52)
  tranif1 mx39(BPLCON0, gnd, RGA1__1); // @(83.82,-246.38)
  tranif1 mx40(BPLCON0, gnd, RGA8_n); // @(83.82,-93.98)
  tranif1 mx41(BPLCON0, gnd, RGA7__1); // @(83.82,-106.68)
  tranif1 mx42(BPLCON0, gnd, RGA6__1); // @(83.82,-129.54)
  tranif1 mx43(BPLCON0, gnd, RGA5__1); // @(83.82,-152.4)
  tranif1 mx44(BPL6DAT, gnd, RGA4_n); // @(109.22,-187.96)
  tranif1 mx45(BPL6DAT, gnd, RGA3_n); // @(109.22,-210.82)
  tranif1 mx46(BPL6DAT, gnd, RGA2__1); // @(109.22,-223.52)
  tranif1 mx47(BPL6DAT, gnd, RGA1_n); // @(109.22,-256.54)
  tranif1 mx48(BPL6DAT, gnd, RGA8_n); // @(109.22,-93.98)
  tranif1 mx49(BPL6DAT, gnd, RGA7__1); // @(109.22,-106.68)
  tranif1 mx50(BPL6DAT, gnd, RGA6__1); // @(109.22,-129.54)
  tranif1 mx51(BPL6DAT, gnd, RGA5__1); // @(109.22,-152.4)
  tranif1 mx52(BPL5DAT, gnd, RGA4_n); // @(134.62,-187.96)
  tranif1 mx53(BPL5DAT, gnd, RGA3_n); // @(134.62,-210.82)
  tranif1 mx54(BPL5DAT, gnd, RGA2__1); // @(134.62,-223.52)
  tranif1 mx55(BPL5DAT, gnd, RGA1__1); // @(134.62,-246.38)
  tranif1 mx56(BPL5DAT, gnd, RGA8_n); // @(134.62,-93.98)
  tranif1 mx57(BPL5DAT, gnd, RGA7__1); // @(134.62,-106.68)
  tranif1 mx58(BPL5DAT, gnd, RGA6__1); // @(134.62,-129.54)
  tranif1 mx59(BPL5DAT, gnd, RGA5__1); // @(134.62,-152.4)
  tranif1 mx60(BPL4DAT, gnd, RGA4_n); // @(160.02,-187.96)
  tranif1 mx61(BPL4DAT, gnd, RGA3__1); // @(160.02,-200.66)
  tranif1 mx62(BPL4DAT, gnd, RGA2_n); // @(160.02,-233.68)
  tranif1 mx63(BPL4DAT, gnd, RGA1_n); // @(160.02,-256.54)
  tranif1 mx64(BPL4DAT, gnd, RGA8_n); // @(160.02,-93.98)
  tranif1 mx65(BPL4DAT, gnd, RGA7__1); // @(160.02,-106.68)
  tranif1 mx66(BPL4DAT, gnd, RGA6__1); // @(160.02,-129.54)
  tranif1 mx67(BPL4DAT, gnd, RGA5__1); // @(160.02,-152.4)
  tranif1 mx68(BPLCON2, gnd, RGA4__1); // @(185.42,-177.8)
  tranif1 mx69(BPLCON2, gnd, RGA3__1); // @(185.42,-200.66)
  tranif1 mx70(BPLCON2, gnd, RGA2_n); // @(185.42,-233.68)
  tranif1 mx71(BPLCON2, gnd, RGA1__1); // @(185.42,-246.38)
  tranif1 mx72(BPLCON2, gnd, RGA8_n); // @(185.42,-93.98)
  tranif1 mx73(BPLCON2, gnd, RGA7__1); // @(185.42,-106.68)
  tranif1 mx74(BPLCON2, gnd, RGA6__1); // @(185.42,-129.54)
  tranif1 mx75(BPLCON2, gnd, RGA5__1); // @(185.42,-152.4)
  tranif1 mx76(BPLCON3, gnd, RGA4__1); // @(213.36,-177.8)
  tranif1 mx77(BPLCON3, gnd, RGA3__1); // @(213.36,-200.66)
  tranif1 mx78(BPLCON3, gnd, RGA2_n); // @(213.36,-233.68)
  tranif1 mx79(BPLCON3, gnd, RGA1_n); // @(213.36,-256.54)
  tranif1 mx80(BPLCON3, gnd, RGA8_n); // @(213.36,-93.98)
  tranif1 mx81(BPLCON3, gnd, RGA7__1); // @(213.36,-106.68)
  tranif1 mx82(BPLCON3, gnd, RGA6__1); // @(213.36,-129.54)
  tranif1 mx83(BPLCON3, gnd, RGA5__1); // @(213.36,-152.4)
  tranif1 mx84(CLXCON, gnd, RGA4_n); // @(241.3,-187.96)
  tranif1 mx85(CLXCON, gnd, RGA3_n); // @(241.3,-210.82)
  tranif1 mx86(CLXCON, gnd, RGA2__1); // @(241.3,-223.52)
  tranif1 mx87(CLXCON, gnd, RGA1__1); // @(241.3,-246.38)
  tranif1 mx88(CLXCON, gnd, RGA8__1); // @(241.3,-83.82)
  tranif1 mx89(CLXCON, gnd, RGA7_n); // @(241.3,-116.84)
  tranif1 mx90(CLXCON, gnd, RGA6__1); // @(241.3,-129.54)
  tranif1 mx91(CLXCON, gnd, RGA5__1); // @(241.3,-152.4)
  tranif1 mx92(BPL3DAT, gnd, RGA4_n); // @(269.24,-187.96)
  tranif1 mx93(BPL3DAT, gnd, RGA3__1); // @(269.24,-200.66)
  tranif1 mx94(BPL3DAT, gnd, RGA2_n); // @(269.24,-233.68)
  tranif1 mx95(BPL3DAT, gnd, RGA1__1); // @(269.24,-246.38)
  tranif1 mx96(BPL3DAT, gnd, RGA8_n); // @(269.24,-93.98)
  tranif1 mx97(BPL3DAT, gnd, RGA7__1); // @(269.24,-106.68)
  tranif1 mx98(BPL3DAT, gnd, RGA6__1); // @(269.24,-129.54)
  tranif1 mx99(BPL3DAT, gnd, RGA5__1); // @(269.24,-152.4)
  tranif1 mx100(BPL2DAT, gnd, RGA4_n); // @(297.18,-187.96)
  tranif1 mx101(BPL2DAT, gnd, RGA3__1); // @(297.18,-200.66)
  tranif1 mx102(BPL2DAT, gnd, RGA2__1); // @(297.18,-223.52)
  tranif1 mx103(BPL2DAT, gnd, RGA1_n); // @(297.18,-256.54)
  tranif1 mx104(BPL2DAT, gnd, RGA8_n); // @(297.18,-93.98)
  tranif1 mx105(BPL2DAT, gnd, RGA7__1); // @(297.18,-106.68)
  tranif1 mx106(BPL2DAT, gnd, RGA6__1); // @(297.18,-129.54)
  tranif1 mx107(BPL2DAT, gnd, RGA5__1); // @(297.18,-152.4)
  tranif1 mx108(BPL1DAT, gnd, RGA4_n); // @(325.12,-187.96)
  tranif1 mx109(BPL1DAT, gnd, RGA3__1); // @(325.12,-200.66)
  tranif1 mx110(BPL1DAT, gnd, RGA2__1); // @(325.12,-223.52)
  tranif1 mx111(BPL1DAT, gnd, RGA1__1); // @(325.12,-246.38)
  tranif1 mx112(BPL1DAT, gnd, RGA8_n); // @(325.12,-93.98)
  tranif1 mx113(BPL1DAT, gnd, RGA7__1); // @(325.12,-106.68)
  tranif1 mx114(BPL1DAT, gnd, RGA6__1); // @(325.12,-129.54)
  tranif1 mx115(BPL1DAT, gnd, RGA5__1); // @(325.12,-152.4)
  tranif1 mx116(DENISEID, gnd, RGA4_n); // @(-533.4,-251.46)
  tranif1 mx117(DENISEID, gnd, RGA3_n); // @(-533.4,-274.32)
  tranif1 mx118(DENISEID, gnd, RGA2_n); // @(-533.4,-297.18)
  tranif1 mx119(DENISEID, gnd, RGA1__1); // @(-533.4,-309.88)
  tranif1 mx120(DENISEID, gnd, RGA8__1); // @(-533.4,-147.32)
  tranif1 mx121(DENISEID, gnd, RGA7__1); // @(-533.4,-170.18)
  tranif1 mx122(DENISEID, gnd, RGA6_n); // @(-533.4,-203.2)
  tranif1 mx123(DENISEID, gnd, RGA5_n); // @(-533.4,-226.06)
  tranif1 mx124(CLXDAT, gnd, RGA4__1); // @(-523.24,-241.3)
  tranif1 mx125(CLXDAT, gnd, RGA3_n); // @(-523.24,-274.32)
  tranif1 mx126(CLXDAT, gnd, RGA2_n); // @(-523.24,-297.18)
  tranif1 mx127(CLXDAT, gnd, RGA1_n); // @(-523.24,-320.04)
  tranif1 mx128(CLXDAT, gnd, RGA8__1); // @(-523.24,-147.32)
  tranif1 mx129(CLXDAT, gnd, RGA7__1); // @(-523.24,-170.18)
  tranif1 mx130(CLXDAT, gnd, RGA6__1); // @(-523.24,-193.04)
  tranif1 mx131(CLXDAT, gnd, RGA5__1); // @(-523.24,-215.9)
  tranif1 mx132(JOY0DAT, gnd, RGA4__1); // @(-513.08,-241.3)
  tranif1 mx133(JOY0DAT, gnd, RGA3_n); // @(-513.08,-274.32)
  tranif1 mx134(JOY0DAT, gnd, RGA2__1); // @(-513.08,-287.02)
  tranif1 mx135(JOY0DAT, gnd, RGA1_n); // @(-513.08,-320.04)
  tranif1 mx136(JOY0DAT, gnd, RGA8__1); // @(-513.08,-147.32)
  tranif1 mx137(JOY0DAT, gnd, RGA7__1); // @(-513.08,-170.18)
  tranif1 mx138(JOY0DAT, gnd, RGA6__1); // @(-513.08,-193.04)
  tranif1 mx139(JOY0DAT, gnd, RGA5__1); // @(-513.08,-215.9)
  tranif1 mx140(VHPOSW, gnd, RGA4__1); // @(-502.92,-241.3)
  tranif1 mx141(VHPOSW, gnd, RGA3_n); // @(-502.92,-274.32)
  tranif1 mx142(VHPOSW, gnd, RGA2_n); // @(-502.92,-297.18)
  tranif1 mx143(VHPOSW, gnd, RGA1__1); // @(-502.92,-309.88)
  tranif1 mx144(VHPOSW, gnd, RGA8__1); // @(-502.92,-147.32)
  tranif1 mx145(VHPOSW, gnd, RGA7__1); // @(-502.92,-170.18)
  tranif1 mx146(VHPOSW, gnd, RGA6__1); // @(-502.92,-193.04)
  tranif1 mx147(VHPOSW, gnd, RGA5_n); // @(-502.92,-226.06)
  tranif1 mx148(STRLONG, gnd, RGA4_n); // @(-492.76,-251.46)
  tranif1 mx149(STRLONG, gnd, RGA3_n); // @(-492.76,-274.32)
  tranif1 mx150(STRLONG, gnd, RGA2_n); // @(-492.76,-297.18)
  tranif1 mx151(STRLONG, gnd, RGA1_n); // @(-492.76,-320.04)
  tranif1 mx152(STRLONG, gnd, RGA8__1); // @(-492.76,-147.32)
  tranif1 mx153(STRLONG, gnd, RGA7__1); // @(-492.76,-170.18)
  tranif1 mx154(STRLONG, gnd, RGA6__1); // @(-492.76,-193.04)
  tranif1 mx155(STRLONG, gnd, RGA5_n); // @(-492.76,-226.06)
  tranif1 mx156(JOYTEST, gnd, RGA4_n); // @(-477.52,-251.46)
  tranif1 mx157(JOYTEST, gnd, RGA3__1); // @(-477.52,-264.16)
  tranif1 mx158(JOYTEST, gnd, RGA2_n); // @(-477.52,-297.18)
  tranif1 mx159(JOYTEST, gnd, RGA1_n); // @(-477.52,-320.04)
  tranif1 mx160(JOYTEST, gnd, RGA8__1); // @(-477.52,-147.32)
  tranif1 mx161(JOYTEST, gnd, RGA7__1); // @(-477.52,-170.18)
  tranif1 mx162(JOYTEST, gnd, RGA6__1); // @(-477.52,-193.04)
  tranif1 mx163(JOYTEST, gnd, RGA5_n); // @(-477.52,-226.06)
  tranif1 mx164(DIWSTRT, gnd, RGA4__1); // @(-467.36,-241.3)
  tranif1 mx165(DIWSTRT, gnd, RGA3_n); // @(-467.36,-274.32)
  tranif1 mx166(DIWSTRT, gnd, RGA2_n); // @(-467.36,-297.18)
  tranif1 mx167(DIWSTRT, gnd, RGA1_n); // @(-467.36,-320.04)
  tranif1 mx168(DIWSTRT, gnd, RGA8__1); // @(-467.36,-147.32)
  tranif1 mx169(DIWSTRT, gnd, RGA7_n); // @(-467.36,-180.34)
  tranif1 mx170(DIWSTRT, gnd, RGA6__1); // @(-467.36,-193.04)
  tranif1 mx171(DIWSTRT, gnd, RGA5__1); // @(-467.36,-215.9)
  tranif1 mx172(JOY1DAT, gnd, RGA4__1); // @(-457.2,-241.3)
  tranif1 mx173(JOY1DAT, gnd, RGA3_n); // @(-457.2,-274.32)
  tranif1 mx174(JOY1DAT, gnd, RGA2_n); // @(-457.2,-297.18)
  tranif1 mx175(JOY1DAT, gnd, RGA1__1); // @(-457.2,-309.88)
  tranif1 mx176(JOY1DAT, gnd, RGA8__1); // @(-457.2,-147.32)
  tranif1 mx177(JOY1DAT, gnd, RGA7__1); // @(-457.2,-170.18)
  tranif1 mx178(JOY1DAT, gnd, RGA6__1); // @(-457.2,-193.04)
  tranif1 mx179(JOY1DAT, gnd, RGA5__1); // @(-457.2,-215.9)
  tranif1 mx180(STRHOR, gnd, RGA4_n); // @(-447.04,-251.46)
  tranif1 mx181(STRHOR, gnd, RGA3_n); // @(-447.04,-274.32)
  tranif1 mx182(STRHOR, gnd, RGA2_n); // @(-447.04,-297.18)
  tranif1 mx183(STRHOR, gnd, RGA1__1); // @(-447.04,-309.88)
  tranif1 mx184(STRHOR, gnd, RGA8__1); // @(-447.04,-147.32)
  tranif1 mx185(STRHOR, gnd, RGA7__1); // @(-447.04,-170.18)
  tranif1 mx186(STRHOR, gnd, RGA6__1); // @(-447.04,-193.04)
  tranif1 mx187(STRHOR, gnd, RGA5_n); // @(-447.04,-226.06)
  tranif1 mx188(DIWSTOP, gnd, RGA4_n); // @(-436.88,-251.46)
  tranif1 mx189(DIWSTOP, gnd, RGA3__1); // @(-436.88,-264.16)
  tranif1 mx190(DIWSTOP, gnd, RGA2__1); // @(-436.88,-287.02)
  tranif1 mx191(DIWSTOP, gnd, RGA1__1); // @(-436.88,-309.88)
  tranif1 mx192(DIWSTOP, gnd, RGA8__1); // @(-436.88,-147.32)
  tranif1 mx193(DIWSTOP, gnd, RGA7_n); // @(-436.88,-180.34)
  tranif1 mx194(DIWSTOP, gnd, RGA6__1); // @(-436.88,-193.04)
  tranif1 mx195(DIWSTOP, gnd, RGA5__1); // @(-436.88,-215.9)
  tranif1 mx196(STREQU, gnd, RGA4_n); // @(-426.72,-251.46)
  tranif1 mx197(STREQU, gnd, RGA3_n); // @(-426.72,-274.32)
  tranif1 mx198(STREQU, gnd, RGA2__1); // @(-426.72,-287.02)
  tranif1 mx199(STREQU, gnd, RGA1__1); // @(-426.72,-309.88)
  tranif1 mx200(STREQU, gnd, RGA7__1); // @(-426.72,-170.18)
  tranif1 mx201(STREQU, gnd, RGA6__1); // @(-426.72,-193.04)
  tranif1 mx202(STREQU, gnd, RGA8__1); // @(-426.72,-147.32)
  tranif1 mx203(STREQU, gnd, RGA5_n); // @(-426.72,-226.06)
  tranif1 mx204(STRVBL, gnd, RGA4_n); // @(-411.48,-251.46)
  tranif1 mx205(STRVBL, gnd, RGA3_n); // @(-411.48,-274.32)
  tranif1 mx206(STRVBL, gnd, RGA2__1); // @(-411.48,-287.02)
  tranif1 mx207(STRVBL, gnd, RGA1_n); // @(-411.48,-320.04)
  tranif1 mx208(STRVBL, gnd, RGA8__1); // @(-411.48,-147.32)
  tranif1 mx209(STRVBL, gnd, RGA7__1); // @(-411.48,-170.18)
  tranif1 mx210(STRVBL, gnd, RGA6__1); // @(-411.48,-193.04)
  tranif1 mx211(STRVBL, gnd, RGA5_n); // @(-411.48,-226.06)
  tranif1 mx212(BPL1DAT, gnd, RGA4_n); // @(-401.32,-251.46)
  tranif1 mx213(BPL1DAT, gnd, RGA3__1); // @(-401.32,-264.16)
  tranif1 mx214(BPL1DAT, gnd, RGA2__1); // @(-401.32,-287.02)
  tranif1 mx215(BPL1DAT, gnd, RGA1__1); // @(-401.32,-309.88)
  tranif1 mx216(BPL1DAT, gnd, RGA8_n); // @(-401.32,-157.48)
  tranif1 mx217(BPL1DAT, gnd, RGA7__1); // @(-401.32,-170.18)
  tranif1 mx218(BPL1DAT, gnd, RGA6__1); // @(-401.32,-193.04)
  tranif1 mx219(BPL1DAT, gnd, RGA5__1); // @(-401.32,-215.9)
  tranif1 mx220(BPLCON1, gnd, RGA4__1); // @(-391.16,-241.3)
  tranif1 mx221(BPLCON1, gnd, RGA3__1); // @(-391.16,-264.16)
  tranif1 mx222(BPLCON1, gnd, RGA2__1); // @(-391.16,-287.02)
  tranif1 mx223(BPLCON1, gnd, RGA1_n); // @(-391.16,-320.04)
  tranif1 mx224(BPLCON1, gnd, RGA8_n); // @(-391.16,-157.48)
  tranif1 mx225(BPLCON1, gnd, RGA7__1); // @(-391.16,-170.18)
  tranif1 mx226(BPLCON1, gnd, RGA6__1); // @(-391.16,-193.04)
  tranif1 mx227(BPLCON1, gnd, RGA5__1); // @(-391.16,-215.9)
  tranif1 mx228(SPR7DATB, gnd, RGA4_n); // @(-381.0,-251.46)
  tranif1 mx229(SPR7DATB, gnd, RGA3_n); // @(-381.0,-274.32)
  tranif1 mx230(SPR7DATB, gnd, RGA2_n); // @(-381.0,-297.18)
  tranif1 mx231(SPR7DATB, gnd, RGA1_n); // @(-381.0,-320.04)
  tranif1 mx232(SPR7DATB, gnd, RGA8_n); // @(-381.0,-157.48)
  tranif1 mx233(SPR7DATB, gnd, RGA7__1); // @(-381.0,-170.18)
  tranif1 mx234(SPR7DATB, gnd, RGA6_n); // @(-381.0,-203.2)
  tranif1 mx235(SPR7DATB, gnd, RGA5_n); // @(-381.0,-226.06)
  tranif1 mx236(SPR7CTL, gnd, RGA4_n); // @(-370.84,-251.46)
  tranif1 mx237(SPR7CTL, gnd, RGA3_n); // @(-370.84,-274.32)
  tranif1 mx238(SPR7CTL, gnd, RGA2__1); // @(-370.84,-287.02)
  tranif1 mx239(SPR7CTL, gnd, RGA1_n); // @(-370.84,-320.04)
  tranif1 mx240(SPR7CTL, gnd, RGA8_n); // @(-370.84,-157.48)
  tranif1 mx241(SPR7CTL, gnd, RGA7__1); // @(-370.84,-170.18)
  tranif1 mx242(SPR7CTL, gnd, RGA6_n); // @(-370.84,-203.2)
  tranif1 mx243(SPR7CTL, gnd, RGA5_n); // @(-370.84,-226.06)
  tranif1 mx244(SPR7DATA, gnd, RGA4_n); // @(-360.68,-251.46)
  tranif1 mx245(SPR7DATA, gnd, RGA3_n); // @(-360.68,-274.32)
  tranif1 mx246(SPR7DATA, gnd, RGA2_n); // @(-360.68,-297.18)
  tranif1 mx247(SPR7DATA, gnd, RGA1__1); // @(-360.68,-309.88)
  tranif1 mx248(SPR7DATA, gnd, RGA8_n); // @(-360.68,-157.48)
  tranif1 mx249(SPR7DATA, gnd, RGA7__1); // @(-360.68,-170.18)
  tranif1 mx250(SPR7DATA, gnd, RGA6_n); // @(-360.68,-203.2)
  tranif1 mx251(SPR7DATA, gnd, RGA5_n); // @(-360.68,-226.06)
  tranif1 mx252(SPR7POS, gnd, RGA4_n); // @(-350.52,-251.46)
  tranif1 mx253(SPR7POS, gnd, RGA3_n); // @(-350.52,-274.32)
  tranif1 mx254(SPR7POS, gnd, RGA2__1); // @(-350.52,-287.02)
  tranif1 mx255(SPR7POS, gnd, RGA1__1); // @(-350.52,-309.88)
  tranif1 mx256(SPR7POS, gnd, RGA8_n); // @(-350.52,-157.48)
  tranif1 mx257(SPR7POS, gnd, RGA7__1); // @(-350.52,-170.18)
  tranif1 mx258(SPR7POS, gnd, RGA6_n); // @(-350.52,-203.2)
  tranif1 mx259(SPR7POS, gnd, RGA5_n); // @(-350.52,-226.06)
  tranif1 mx260(SPR6DATB, gnd, RGA4_n); // @(-335.28,-251.46)
  tranif1 mx261(SPR6POS, gnd, RGA4_n); // @(-325.12,-251.46)
  tranif1 mx262(SPR6DATA, gnd, RGA4_n); // @(-314.96,-251.46)
  tranif1 mx263(SPR6CTL, gnd, RGA4_n); // @(-304.8,-251.46)
  tranif1 mx264(SPR6DATB, gnd, RGA3__1); // @(-335.28,-264.16)
  tranif1 mx265(SPR6POS, gnd, RGA3__1); // @(-325.12,-264.16)
  tranif1 mx266(SPR6DATA, gnd, RGA3__1); // @(-314.96,-264.16)
  tranif1 mx267(SPR6CTL, gnd, RGA3__1); // @(-304.8,-264.16)
  tranif1 mx268(SPR6DATB, gnd, RGA2_n); // @(-335.28,-297.18)
  tranif1 mx269(SPR6DATB, gnd, RGA1_n); // @(-335.28,-320.04)
  tranif1 mx270(SPR6DATB, gnd, RGA8_n); // @(-335.28,-157.48)
  tranif1 mx271(SPR6DATB, gnd, RGA7__1); // @(-335.28,-170.18)
  tranif1 mx272(SPR6DATB, gnd, RGA6_n); // @(-335.28,-203.2)
  tranif1 mx273(SPR6DATB, gnd, RGA5_n); // @(-335.28,-226.06)
  tranif1 mx274(SPR6POS, gnd, RGA2__1); // @(-325.12,-287.02)
  tranif1 mx275(SPR6POS, gnd, RGA1__1); // @(-325.12,-309.88)
  tranif1 mx276(SPR6POS, gnd, RGA8_n); // @(-325.12,-157.48)
  tranif1 mx277(SPR6POS, gnd, RGA7__1); // @(-325.12,-170.18)
  tranif1 mx278(SPR6POS, gnd, RGA6_n); // @(-325.12,-203.2)
  tranif1 mx279(SPR6POS, gnd, RGA5_n); // @(-325.12,-226.06)
  tranif1 mx280(SPR6DATA, gnd, RGA2_n); // @(-314.96,-297.18)
  tranif1 mx281(SPR6DATA, gnd, RGA1__1); // @(-314.96,-309.88)
  tranif1 mx282(SPR6DATA, gnd, RGA8_n); // @(-314.96,-157.48)
  tranif1 mx283(SPR6DATA, gnd, RGA7__1); // @(-314.96,-170.18)
  tranif1 mx284(SPR6DATA, gnd, RGA6_n); // @(-314.96,-203.2)
  tranif1 mx285(SPR6DATA, gnd, RGA5_n); // @(-314.96,-226.06)
  tranif1 mx286(SPR6CTL, gnd, RGA2__1); // @(-304.8,-287.02)
  tranif1 mx287(SPR6CTL, gnd, RGA1_n); // @(-304.8,-320.04)
  tranif1 mx288(SPR6CTL, gnd, RGA8_n); // @(-304.8,-157.48)
  tranif1 mx289(SPR6CTL, gnd, RGA7__1); // @(-304.8,-170.18)
  tranif1 mx290(SPR6CTL, gnd, RGA6_n); // @(-304.8,-203.2)
  tranif1 mx291(SPR6CTL, gnd, RGA5_n); // @(-304.8,-226.06)
  tranif1 mx292(SPR5DATB, gnd, RGA4__1); // @(-289.56,-241.3)
  tranif1 mx293(SPR5DATB, gnd, RGA3_n); // @(-289.56,-274.32)
  tranif1 mx294(SPR5DATB, gnd, RGA2_n); // @(-289.56,-297.18)
  tranif1 mx295(SPR5DATB, gnd, RGA1_n); // @(-289.56,-320.04)
  tranif1 mx296(SPR5DATB, gnd, RGA8_n); // @(-289.56,-157.48)
  tranif1 mx297(SPR5DATB, gnd, RGA7__1); // @(-289.56,-170.18)
  tranif1 mx298(SPR5DATB, gnd, RGA6_n); // @(-289.56,-203.2)
  tranif1 mx299(SPR5DATB, gnd, RGA5_n); // @(-289.56,-226.06)
  tranif1 mx300(SPR5CTL, gnd, RGA4__1); // @(-279.4,-241.3)
  tranif1 mx301(SPR5CTL, gnd, RGA3_n); // @(-279.4,-274.32)
  tranif1 mx302(SPR5CTL, gnd, RGA2__1); // @(-279.4,-287.02)
  tranif1 mx303(SPR5CTL, gnd, RGA1_n); // @(-279.4,-320.04)
  tranif1 mx304(SPR5CTL, gnd, RGA8_n); // @(-279.4,-157.48)
  tranif1 mx305(SPR5CTL, gnd, RGA7__1); // @(-279.4,-170.18)
  tranif1 mx306(SPR5CTL, gnd, RGA6_n); // @(-279.4,-203.2)
  tranif1 mx307(SPR5CTL, gnd, RGA5_n); // @(-279.4,-226.06)
  tranif1 mx308(SPR5DATA, gnd, RGA4__1); // @(-269.24,-241.3)
  tranif1 mx309(SPR5DATA, gnd, RGA3_n); // @(-269.24,-274.32)
  tranif1 mx310(SPR5DATA, gnd, RGA2_n); // @(-269.24,-297.18)
  tranif1 mx311(SPR5DATA, gnd, RGA1__1); // @(-269.24,-309.88)
  tranif1 mx312(SPR5DATA, gnd, RGA8_n); // @(-269.24,-157.48)
  tranif1 mx313(SPR5DATA, gnd, RGA7__1); // @(-269.24,-170.18)
  tranif1 mx314(SPR5DATA, gnd, RGA6_n); // @(-269.24,-203.2)
  tranif1 mx315(SPR5DATA, gnd, RGA5_n); // @(-269.24,-226.06)
  tranif1 mx316(SPR5POS, gnd, RGA4__1); // @(-259.08,-241.3)
  tranif1 mx317(SPR5POS, gnd, RGA3_n); // @(-259.08,-274.32)
  tranif1 mx318(SPR5POS, gnd, RGA2__1); // @(-259.08,-287.02)
  tranif1 mx319(SPR5POS, gnd, RGA1__1); // @(-259.08,-309.88)
  tranif1 mx320(SPR5POS, gnd, RGA8_n); // @(-259.08,-157.48)
  tranif1 mx321(SPR5POS, gnd, RGA7__1); // @(-259.08,-170.18)
  tranif1 mx322(SPR5POS, gnd, RGA6_n); // @(-259.08,-203.2)
  tranif1 mx323(SPR5POS, gnd, RGA5_n); // @(-259.08,-226.06)
  tranif1 mx324(SPR4DATB, gnd, RGA4__1); // @(-243.84,-241.3)
  tranif1 mx325(SPR4DATB, gnd, RGA3__1); // @(-243.84,-264.16)
  tranif1 mx326(SPR4DATB, gnd, RGA2_n); // @(-243.84,-297.18)
  tranif1 mx327(SPR4DATB, gnd, RGA1_n); // @(-243.84,-320.04)
  tranif1 mx328(SPR4DATB, gnd, RGA8_n); // @(-243.84,-157.48)
  tranif1 mx329(SPR4DATB, gnd, RGA7__1); // @(-243.84,-170.18)
  tranif1 mx330(SPR4DATB, gnd, RGA6_n); // @(-243.84,-203.2)
  tranif1 mx331(SPR4DATB, gnd, RGA5_n); // @(-243.84,-226.06)
  tranif1 mx332(SPR4POS, gnd, RGA4__1); // @(-233.68,-241.3)
  tranif1 mx333(SPR4POS, gnd, RGA3__1); // @(-233.68,-264.16)
  tranif1 mx334(SPR4POS, gnd, RGA2__1); // @(-233.68,-287.02)
  tranif1 mx335(SPR4POS, gnd, RGA1__1); // @(-233.68,-309.88)
  tranif1 mx336(SPR4POS, gnd, RGA8_n); // @(-233.68,-157.48)
  tranif1 mx337(SPR4POS, gnd, RGA7__1); // @(-233.68,-170.18)
  tranif1 mx338(SPR4POS, gnd, RGA6_n); // @(-233.68,-203.2)
  tranif1 mx339(SPR4POS, gnd, RGA5_n); // @(-233.68,-226.06)
  tranif1 mx340(SPR4DATA, gnd, RGA4__1); // @(-223.52,-241.3)
  tranif1 mx341(SPR4DATA, gnd, RGA3__1); // @(-223.52,-264.16)
  tranif1 mx342(SPR4DATA, gnd, RGA2_n); // @(-223.52,-297.18)
  tranif1 mx343(SPR4DATA, gnd, RGA1__1); // @(-223.52,-309.88)
  tranif1 mx344(SPR4DATA, gnd, RGA8_n); // @(-223.52,-157.48)
  tranif1 mx345(SPR4DATA, gnd, RGA7__1); // @(-223.52,-170.18)
  tranif1 mx346(SPR4DATA, gnd, RGA6_n); // @(-223.52,-203.2)
  tranif1 mx347(SPR4DATA, gnd, RGA5_n); // @(-223.52,-226.06)
  tranif1 mx348(SPR4CTL, gnd, RGA4__1); // @(-213.36,-241.3)
  tranif1 mx349(SPR4CTL, gnd, RGA3__1); // @(-213.36,-264.16)
  tranif1 mx350(SPR4CTL, gnd, RGA2__1); // @(-213.36,-287.02)
  tranif1 mx351(SPR4CTL, gnd, RGA1_n); // @(-213.36,-320.04)
  tranif1 mx352(SPR4CTL, gnd, RGA8_n); // @(-213.36,-157.48)
  tranif1 mx353(SPR4CTL, gnd, RGA7__1); // @(-213.36,-170.18)
  tranif1 mx354(SPR4CTL, gnd, RGA6_n); // @(-213.36,-203.2)
  tranif1 mx355(SPR4CTL, gnd, RGA5_n); // @(-213.36,-226.06)
  tranif1 mx356(SPR3DATB, gnd, RGA4_n); // @(-198.12,-251.46)
  tranif1 mx357(SPR3DATB, gnd, RGA3_n); // @(-198.12,-274.32)
  tranif1 mx358(SPR3DATB, gnd, RGA2_n); // @(-198.12,-297.18)
  tranif1 mx359(SPR3DATB, gnd, RGA1_n); // @(-198.12,-320.04)
  tranif1 mx360(SPR3DATB, gnd, RGA8_n); // @(-198.12,-157.48)
  tranif1 mx361(SPR3DATB, gnd, RGA7__1); // @(-198.12,-170.18)
  tranif1 mx362(SPR3DATB, gnd, RGA6_n); // @(-198.12,-203.2)
  tranif1 mx363(SPR3DATB, gnd, RGA5__1); // @(-198.12,-215.9)
  tranif1 mx364(SPR3CTL, gnd, RGA4_n); // @(-187.96,-251.46)
  tranif1 mx365(SPR3CTL, gnd, RGA3_n); // @(-187.96,-274.32)
  tranif1 mx366(SPR3CTL, gnd, RGA2__1); // @(-187.96,-287.02)
  tranif1 mx367(SPR3CTL, gnd, RGA1_n); // @(-187.96,-320.04)
  tranif1 mx368(SPR3CTL, gnd, RGA8_n); // @(-187.96,-157.48)
  tranif1 mx369(SPR3CTL, gnd, RGA7__1); // @(-187.96,-170.18)
  tranif1 mx370(SPR3CTL, gnd, RGA6_n); // @(-187.96,-203.2)
  tranif1 mx371(SPR3CTL, gnd, RGA5__1); // @(-187.96,-215.9)
  tranif1 mx372(SPR3DATA, gnd, RGA4_n); // @(-177.8,-251.46)
  tranif1 mx373(SPR3DATA, gnd, RGA3_n); // @(-177.8,-274.32)
  tranif1 mx374(SPR3DATA, gnd, RGA2_n); // @(-177.8,-297.18)
  tranif1 mx375(SPR3DATA, gnd, RGA1__1); // @(-177.8,-309.88)
  tranif1 mx376(SPR3DATA, gnd, RGA8_n); // @(-177.8,-157.48)
  tranif1 mx377(SPR3DATA, gnd, RGA7__1); // @(-177.8,-170.18)
  tranif1 mx378(SPR3DATA, gnd, RGA6_n); // @(-177.8,-203.2)
  tranif1 mx379(SPR3DATA, gnd, RGA5__1); // @(-177.8,-215.9)
  tranif1 mx380(SPR3POS, gnd, RGA4_n); // @(-167.64,-251.46)
  tranif1 mx381(SPR3POS, gnd, RGA3_n); // @(-167.64,-274.32)
  tranif1 mx382(SPR3POS, gnd, RGA2__1); // @(-167.64,-287.02)
  tranif1 mx383(SPR3POS, gnd, RGA1__1); // @(-167.64,-309.88)
  tranif1 mx384(SPR3POS, gnd, RGA8_n); // @(-167.64,-157.48)
  tranif1 mx385(SPR3POS, gnd, RGA7__1); // @(-167.64,-170.18)
  tranif1 mx386(SPR3POS, gnd, RGA6_n); // @(-167.64,-203.2)
  tranif1 mx387(SPR3POS, gnd, RGA5__1); // @(-167.64,-215.9)
  tranif1 mx388(SPR2DATB, gnd, RGA4_n); // @(-152.4,-251.46)
  tranif1 mx389(SPR2DATB, gnd, RGA3__1); // @(-152.4,-264.16)
  tranif1 mx390(SPR2DATB, gnd, RGA2_n); // @(-152.4,-297.18)
  tranif1 mx391(SPR2DATB, gnd, RGA1_n); // @(-152.4,-320.04)
  tranif1 mx392(SPR2DATB, gnd, RGA8_n); // @(-152.4,-157.48)
  tranif1 mx393(SPR2DATB, gnd, RGA7__1); // @(-152.4,-170.18)
  tranif1 mx394(SPR2DATB, gnd, RGA6_n); // @(-152.4,-203.2)
  tranif1 mx395(SPR2DATB, gnd, RGA5__1); // @(-152.4,-215.9)
  tranif1 mx396(SPR2POS, gnd, RGA4_n); // @(-142.24,-251.46)
  tranif1 mx397(SPR2POS, gnd, RGA3__1); // @(-142.24,-264.16)
  tranif1 mx398(SPR2POS, gnd, RGA2__1); // @(-142.24,-287.02)
  tranif1 mx399(SPR2POS, gnd, RGA1__1); // @(-142.24,-309.88)
  tranif1 mx400(SPR2POS, gnd, RGA8_n); // @(-142.24,-157.48)
  tranif1 mx401(SPR2POS, gnd, RGA7__1); // @(-142.24,-170.18)
  tranif1 mx402(SPR2POS, gnd, RGA6_n); // @(-142.24,-203.2)
  tranif1 mx403(SPR2POS, gnd, RGA5__1); // @(-142.24,-215.9)
  tranif1 mx404(SPR2DATA, gnd, RGA4_n); // @(-132.08,-251.46)
  tranif1 mx405(SPR2DATA, gnd, RGA3__1); // @(-132.08,-264.16)
  tranif1 mx406(SPR2DATA, gnd, RGA2_n); // @(-132.08,-297.18)
  tranif1 mx407(SPR2DATA, gnd, RGA1__1); // @(-132.08,-309.88)
  tranif1 mx408(SPR2DATA, gnd, RGA8_n); // @(-132.08,-157.48)
  tranif1 mx409(SPR2DATA, gnd, RGA7__1); // @(-132.08,-170.18)
  tranif1 mx410(SPR2DATA, gnd, RGA6_n); // @(-132.08,-203.2)
  tranif1 mx411(SPR2DATA, gnd, RGA5__1); // @(-132.08,-215.9)
  tranif1 mx412(SPR2CTL, gnd, RGA4_n); // @(-121.92,-251.46)
  tranif1 mx413(SPR2CTL, gnd, RGA3__1); // @(-121.92,-264.16)
  tranif1 mx414(SPR2CTL, gnd, RGA2__1); // @(-121.92,-287.02)
  tranif1 mx415(SPR2CTL, gnd, RGA1_n); // @(-121.92,-320.04)
  tranif1 mx416(SPR2CTL, gnd, RGA8_n); // @(-121.92,-157.48)
  tranif1 mx417(SPR2CTL, gnd, RGA7__1); // @(-121.92,-170.18)
  tranif1 mx418(SPR2CTL, gnd, RGA6_n); // @(-121.92,-203.2)
  tranif1 mx419(SPR2CTL, gnd, RGA5__1); // @(-121.92,-215.9)
  tranif1 mx420(SPR1DATB, gnd, RGA4__1); // @(-106.68,-241.3)
  tranif1 mx421(SPR1DATB, gnd, RGA3_n); // @(-106.68,-274.32)
  tranif1 mx422(SPR1DATB, gnd, RGA2_n); // @(-106.68,-297.18)
  tranif1 mx423(SPR1DATB, gnd, RGA1_n); // @(-106.68,-320.04)
  tranif1 mx424(SPR1DATB, gnd, RGA8_n); // @(-106.68,-157.48)
  tranif1 mx425(SPR1DATB, gnd, RGA7__1); // @(-106.68,-170.18)
  tranif1 mx426(SPR1DATB, gnd, RGA6_n); // @(-106.68,-203.2)
  tranif1 mx427(SPR1DATB, gnd, RGA5__1); // @(-106.68,-215.9)
  tranif1 mx428(SPR1CTL, gnd, RGA4__1); // @(-96.52,-241.3)
  tranif1 mx429(SPR1CTL, gnd, RGA3_n); // @(-96.52,-274.32)
  tranif1 mx430(SPR1CTL, gnd, RGA2__1); // @(-96.52,-287.02)
  tranif1 mx431(SPR1CTL, gnd, RGA1_n); // @(-96.52,-320.04)
  tranif1 mx432(SPR1CTL, gnd, RGA8_n); // @(-96.52,-157.48)
  tranif1 mx433(SPR1CTL, gnd, RGA7__1); // @(-96.52,-170.18)
  tranif1 mx434(SPR1CTL, gnd, RGA6_n); // @(-96.52,-203.2)
  tranif1 mx435(SPR1CTL, gnd, RGA5__1); // @(-96.52,-215.9)
  tranif1 mx436(SPR1DATA, gnd, RGA4__1); // @(-86.36,-241.3)
  tranif1 mx437(SPR1POS, gnd, RGA4__1); // @(-76.2,-241.3)
  tranif1 mx438(SPR1DATA, gnd, RGA3_n); // @(-86.36,-274.32)
  tranif1 mx439(SPR1POS, gnd, RGA3_n); // @(-76.2,-274.32)
  tranif1 mx440(SPR1DATA, gnd, RGA2_n); // @(-86.36,-297.18)
  tranif1 mx441(SPR1DATA, gnd, RGA1__1); // @(-86.36,-309.88)
  tranif1 mx442(SPR1DATA, gnd, RGA8_n); // @(-86.36,-157.48)
  tranif1 mx443(SPR1DATA, gnd, RGA7__1); // @(-86.36,-170.18)
  tranif1 mx444(SPR1DATA, gnd, RGA6_n); // @(-86.36,-203.2)
  tranif1 mx445(SPR1DATA, gnd, RGA5__1); // @(-86.36,-215.9)
  tranif1 mx446(SPR1POS, gnd, RGA2__1); // @(-76.2,-287.02)
  tranif1 mx447(SPR1POS, gnd, RGA1__1); // @(-76.2,-309.88)
  tranif1 mx448(SPR1POS, gnd, RGA8_n); // @(-76.2,-157.48)
  tranif1 mx449(SPR1POS, gnd, RGA7__1); // @(-76.2,-170.18)
  tranif1 mx450(SPR1POS, gnd, RGA6_n); // @(-76.2,-203.2)
  tranif1 mx451(SPR1POS, gnd, RGA5__1); // @(-76.2,-215.9)
  tranif1 mx452(SPR0DATB, gnd, RGA4__1); // @(-60.96,-241.3)
  tranif1 mx453(SPR0DATB, gnd, RGA3__1); // @(-60.96,-264.16)
  tranif1 mx454(SPR0DATB, gnd, RGA2_n); // @(-60.96,-297.18)
  tranif1 mx455(SPR0DATB, gnd, RGA1_n); // @(-60.96,-320.04)
  tranif1 mx456(SPR0DATB, gnd, RGA8_n); // @(-60.96,-157.48)
  tranif1 mx457(SPR0DATB, gnd, RGA7__1); // @(-60.96,-170.18)
  tranif1 mx458(SPR0DATB, gnd, RGA6_n); // @(-60.96,-203.2)
  tranif1 mx459(SPR0DATB, gnd, RGA5__1); // @(-60.96,-215.9)
  tranif1 mx460(SPR0POS, gnd, RGA4__1); // @(-50.8,-241.3)
  tranif1 mx461(SPR0POS, gnd, RGA3__1); // @(-50.8,-264.16)
  tranif1 mx462(SPR0POS, gnd, RGA2__1); // @(-50.8,-287.02)
  tranif1 mx463(SPR0POS, gnd, RGA1__1); // @(-50.8,-309.88)
  tranif1 mx464(SPR0POS, gnd, RGA8_n); // @(-50.8,-157.48)
  tranif1 mx465(SPR0POS, gnd, RGA7__1); // @(-50.8,-170.18)
  tranif1 mx466(SPR0POS, gnd, RGA6_n); // @(-50.8,-203.2)
  tranif1 mx467(SPR0POS, gnd, RGA5__1); // @(-50.8,-215.9)
  tranif1 mx468(SPR0DATA, gnd, RGA4__1); // @(-40.64,-241.3)
  tranif1 mx469(SPR0DATA, gnd, RGA3__1); // @(-40.64,-264.16)
  tranif1 mx470(SPR0DATA, gnd, RGA2_n); // @(-40.64,-297.18)
  tranif1 mx471(SPR0DATA, gnd, RGA1__1); // @(-40.64,-309.88)
  tranif1 mx472(SPR0DATA, gnd, RGA8_n); // @(-40.64,-157.48)
  tranif1 mx473(SPR0DATA, gnd, RGA7__1); // @(-40.64,-170.18)
  tranif1 mx474(SPR0DATA, gnd, RGA6_n); // @(-40.64,-203.2)
  tranif1 mx475(SPR0DATA, gnd, RGA5__1); // @(-40.64,-215.9)
  tranif1 mx476(SPR0CTL, gnd, RGA4__1); // @(-30.48,-241.3)
  tranif1 mx477(SPR0CTL, gnd, RGA3__1); // @(-30.48,-264.16)
  tranif1 mx478(SPR0CTL, gnd, RGA2__1); // @(-30.48,-287.02)
  tranif1 mx479(SPR0CTL, gnd, RGA1_n); // @(-30.48,-320.04)
  tranif1 mx480(SPR0CTL, gnd, RGA8_n); // @(-30.48,-157.48)
  tranif1 mx481(SPR0CTL, gnd, RGA7__1); // @(-30.48,-170.18)
  tranif1 mx482(SPR0CTL, gnd, RGA6_n); // @(-30.48,-203.2)
  tranif1 mx483(SPR0CTL, gnd, RGA5__1); // @(-30.48,-215.9)
  tranif1 mx484(DIWHIGH, gnd, RGA4__1); // @(-20.32,-241.3)
  tranif1 mx485(DIWHIGH, gnd, RGA3__1); // @(-20.32,-264.16)
  tranif1 mx486(DIWHIGH, gnd, RGA2_n); // @(-20.32,-297.18)
  tranif1 mx487(DIWHIGH, gnd, RGA1__1); // @(-20.32,-309.88)
  tranif1 mx488(DIWHIGH, gnd, RGA8_n); // @(-20.32,-157.48)
  tranif1 mx489(DIWHIGH, gnd, RGA7_n); // @(-20.32,-180.34)
  tranif1 mx490(DIWHIGH, gnd, RGA6_n); // @(-20.32,-203.2)
  tranif1 mx491(DIWHIGH, gnd, RGA5_n); // @(-20.32,-226.06)
  // hand-drawn multiplexers (input 0 = top circle)
  mux8 hm0(n_8IQ3, ZDPSEL2, ZDPSEL1, ZDPSEL0, gnd, gnd, B6Q15, B5Q15, B4Q15, B3Q15, B2Q15, B1Q15); // @(764.54,160.02)
  mux8 hm1(n_8IQ2, ZDPSEL2, ZDPSEL1, ZDPSEL0, gnd, gnd, gnd, gnd, B4Q14, B3Q14, B2Q14, B1Q14); // @(764.54,203.20)
  mux8 hm2(n_8IQ1, ZDPSEL2, ZDPSEL1, ZDPSEL0, gnd, gnd, gnd, gnd, gnd, gnd, B2Q13, B1Q13); // @(764.54,246.38)
  mux8 hm3(n_8IQ0, ZDPSEL2, ZDPSEL1, ZDPSEL0, gnd, gnd, gnd, gnd, gnd, gnd, B2Q12, B1Q12); // @(764.54,289.56)
  mux4 hm4(n_9OQ0, CBL4, ZDCLKEN, gnd, gnd, vcc, gnd); // @(1245.87,-378.46)
  mux4 hm5(n_9OQ1, CBL4, ZDCLKEN, S_HRES, vcc, gnd, vcc); // @(1245.87,-325.12) (inputs reordered, see fixups)
  mux4 hm6(n_9OQ3, CBL4, ZDCLKEN, S_HRE3_n, gnd, gnd, gnd); // @(1245.87,-297.18)
  mux4 hm7(n_9OQ2, CBL4, ZDCLKEN, n_IC11565_D_O, gnd, gnd, gnd); // @(1245.87,-266.70)
  // 9h colour output per gun (gen/blk_9h_gun.v, from detail sheet 78)
  c9h_gun u9h_R(.C7M1(C7M1), .C7M10(C7M10), .C7M2(C7M2), .C7M20(C7M20), .CBL4_n(CBL4_n), .CDAC1(CDAC1), .CDAC2(CDAC2), .CNS0(CNS0), .CNS1(CNS1), .CNS2(CNS2), .CNS3(CNS3), .LCN(LCN), .LSTR(LSTR), .MR0(MR0), .MR1(MR1), .MR2(MR2), .MR3(MR3), .NR0(NR0), .NR1(NR1), .NR2(NR2), .NR3(NR3), .R0(R0), .R0A(), .R0B(), .R0out(), .R1(R1), .R2(R2), .R3(R3), .SR0(SR0), .SR1(SR1), .SR2(SR2), .SR3(SR3), .S_HRE3_n(S_HRE3_n), .S_HRES1(S_HRES), .S_HRES_n(S_HRES_n), .XC0(XC0), .XC1(XC1), .XC2(XC2), .XC3(XC3), .n_9IQ1(n_9IQ1), .n_9NQ3(n_9NQ3)); // @(1600,-294.64)
  c9h_gun u9h_G(.C7M1(C7M1), .C7M10(C7M10), .C7M2(C7M2), .C7M20(C7M20), .CBL4_n(CBL4_n), .CDAC1(CDAC1), .CDAC2(CDAC2), .CNS0(CNS0), .CNS1(CNS1), .CNS2(CNS2), .CNS3(CNS3), .LCN(LCN), .LSTR(LSTR), .MR0(MG0), .MR1(MG1), .MR2(MG2), .MR3(MG3), .NR0(NG0), .NR1(NG1), .NR2(NG2), .NR3(NG3), .R0(G0), .R0A(), .R0B(), .R0out(), .R1(G1), .R2(G2), .R3(G3), .SR0(SG0), .SR1(SG1), .SR2(SG2), .SR3(SG3), .S_HRE3_n(S_HRE3_n), .S_HRES1(S_HRES), .S_HRES_n(S_HRES_n), .XC0(XC0), .XC1(XC1), .XC2(XC2), .XC3(XC3), .n_9IQ1(n_9KQ1), .n_9NQ3(n_IC11572_G_1_Q)); // @(1600,-490.22)
  c9h_gun u9h_B(.C7M1(C7M1), .C7M10(C7M10), .C7M2(C7M2), .C7M20(C7M20), .CBL4_n(CBL4_n), .CDAC1(CDAC1), .CDAC2(CDAC2), .CNS0(CNS0), .CNS1(CNS1), .CNS2(CNS2), .CNS3(CNS3), .LCN(LCN), .LSTR(LSTR), .MR0(MB0), .MR1(MB1), .MR2(MB2), .MR3(MB3), .NR0(NB0), .NR1(NB1), .NR2(NB2), .NR3(NB3), .R0(B0), .R0A(), .R0B(), .R0out(), .R1(B1), .R2(B2), .R3(B3), .SR0(SB0), .SR1(SB1), .SR2(SB2), .SR3(SB3), .S_HRE3_n(S_HRE3_n), .S_HRES1(S_HRES), .S_HRES_n(S_HRES_n), .XC0(XC0), .XC1(XC1), .XC2(XC2), .XC3(XC3), .n_9IQ1(n_9JQ1), .n_9NQ3(n_IC11569_G_1_Q)); // @(1600,-685.80)
  // colour RAM black boxes (lib/colour_ram.v)
  colour_ram #(1) ram_N(.CK1(CK1), .C7M1(C7M1), .C7M2(C7M2), .RGA8(RGA8__1), .RGA7(RGA7__1), .RGA6(RGA6__1), .RGA5(RGA5__1), .RGA4(RGA4__1), .RGA3(RGA3__1), .RGA2(RGA2__1), .RGA1(RGA1__1), .D({D15in, D14in, D13in, D12in, D11in, D10in, D9in, D8in, D7in, D6in, D5in, D4in, D3in, D2in, D1in, D0in}), .A3(CNA3), .A2(CNA2), .A1(CNA1), .A0(CNA0), .b0_pre(n_IC13268_G_1_D), .B1(NB1), .B2(NB2), .B3(NB3), .G0(NG0), .G1(NG1), .G2(NG2), .G3(NG3), .R0(NR0), .R1(NR1), .R2(NR2), .R3(NR3), .T2(NT2), .T1(NT1)); // @(1060,700)
  colour_ram #(0) ram_S(.CK1(CK1), .C7M1(C7M1), .C7M2(C7M2), .RGA8(RGA8__1), .RGA7(RGA7__1), .RGA6(RGA6__1), .RGA5(RGA5__1), .RGA4(RGA4__1), .RGA3(RGA3__1), .RGA2(RGA2__1), .RGA1(RGA1__1), .D({D15in, D14in, D13in, D12in, D11in, D10in, D9in, D8in, D7in, D6in, D5in, D4in, D3in, D2in, D1in, D0in}), .A3(CSA3), .A2(CSA2), .A1(CSA1), .A0(CSA0), .b0_pre(n_IC13266_G_1_D), .B1(SB1), .B2(SB2), .B3(SB3), .G0(SG0), .G1(SG1), .G2(SG2), .G3(SG3), .R0(SR0), .R1(SR1), .R2(SR2), .R3(SR3), .T2(ST2), .T1(ST1)); // @(1060,700)
  colour_ram #(0) ram_M(.CK1(CK1), .C7M1(C7M1), .C7M2(C7M2), .RGA8(RGA8__1), .RGA7(RGA7__1), .RGA6(RGA6__1), .RGA5(RGA5__1), .RGA4(RGA4__1), .RGA3(RGA3__1), .RGA2(RGA2__1), .RGA1(RGA1__1), .D({D15in, D14in, D13in, D12in, D11in, D10in, D9in, D8in, D7in, D6in, D5in, D4in, D3in, D2in, D1in, D0in}), .A3(CMA3), .A2(CMA2), .A1(CMA1), .A0(CMA0), .b0_pre(n_IC13267_G_1_D), .B1(MB1), .B2(MB2), .B3(MB3), .G0(MG0), .G1(MG1), .G2(MG2), .G3(MG3), .R0(MR0), .R1(MR1), .R2(MR2), .R3(MR3), .T2(MT2), .T1(MT1)); // @(1060,700)
  // PATCH horizontal counter carry chain (replace_spec.HCOUNT_*): not as drawn
  assign #1 n_IC12562__hcount_1_B_O = n_IC12562__hcount_1_B_I0 ^ (n_IC12560_C_I1 & n_IC12560_C_I0 & n_IC12562_B_I0); // @(-1214.12,365.92)
  assign #1 n_IC12562__hcount_2_B_O = n_IC12562__hcount_2_B_I0 ^ (n_IC12560_C_I1 & n_IC12560_C_I0 & n_IC12562_B_I0 & n_IC12562__hcount_1_B_I0); // @(-1214.12,355.92)
  assign #1 n_IC12562__hcount_3_B_O = n_IC12562__hcount_3_B_I0 ^ (n_IC12560_C_I1 & n_IC12560_C_I0 & n_IC12562_B_I0 & n_IC12562__hcount_1_B_I0 & n_IC12562__hcount_2_B_I0); // @(-1214.12,345.92)
  assign #1 n_IC12562__hcount_4_B_O = n_IC12562__hcount_4_B_I0 ^ (n_IC12560_C_I1 & n_IC12560_C_I0 & n_IC12562_B_I0 & n_IC12562__hcount_1_B_I0 & n_IC12562__hcount_2_B_I0 & n_IC12562__hcount_3_B_I0); // @(-1214.12,335.92)
  assign #1 n_IC12562__hcount_5_B_O = n_IC12562__hcount_5_B_I0 ^ (n_IC12560_C_I1 & n_IC12560_C_I0 & n_IC12562_B_I0 & n_IC12562__hcount_1_B_I0 & n_IC12562__hcount_2_B_I0 & n_IC12562__hcount_3_B_I0 & n_IC12562__hcount_4_B_I0); // @(-1214.12,325.92)
  assign #1 n_IC12562__hcount_6_B_O = n_IC12562__hcount_6_B_I0 ^ (n_IC12560_C_I1 & n_IC12560_C_I0 & n_IC12562_B_I0 & n_IC12562__hcount_1_B_I0 & n_IC12562__hcount_2_B_I0 & n_IC12562__hcount_3_B_I0 & n_IC12562__hcount_4_B_I0 & n_IC12562__hcount_5_B_I0); // @(-1214.12,315.92)
  // PATCH HAM B6 control: C7M2 stage missing from the drawing (fixups.HAM_B6_LATCH)
  latch_d fx_ham_b6(.d(n_IC11568_G_1_D), .c(C7M2), .q(n_HAM_B6_C7M2)); // @(975.36,-500.38)
  pullup(JOY1DAT); // PATCH decoder column pull-up not drawn (fixups.MISSING_PULLUPS)
  pullup(D15out); // PATCH decoder column pull-up not drawn (fixups.MISSING_PULLUPS)
  // PATCH BPLCON2 latch outputs inverted (fixups.BPLCON2_INVERTED)
  not #1 fx_inv_PF1P0(PF1P0, n_PF1P0_true);
  not #1 fx_inv_PF1P1(PF1P1, n_PF1P1_true);
  not #1 fx_inv_ZDPSEL0(ZDPSEL0, n_ZDPSEL0_true);
  not #1 fx_inv_ZDPSEL1(ZDPSEL1, n_ZDPSEL1_true);
  not #1 fx_inv_ZDPSEL2(ZDPSEL2, n_ZDPSEL2_true);
  not #1 fx_inv_PF1P2(PF1P2, n_PF1P2_true);
  not #1 fx_inv_PF2P0(PF2P0, n_PF2P0_true);
  not #1 fx_inv_PF2P1(PF2P1, n_PF2P1_true);
  not #1 fx_inv_PF2P2(PF2P2, n_PF2P2_true);
  not #1 fx_inv_PF2PRI(PF2PRI, n_PF2PRI_true);
  not #1 fx_inv_KILLEHB(KILLEHB, n_KILLEHB_true);
  not #1 fx_inv_ZDCTEN(ZDCTEN, n_ZDCTEN_true);
  not #1 fx_inv_ZDBPEN(ZDBPEN, n_ZDBPEN_true);
  // PATCH HIRES+SHRES: SHRES wins, HIRES is gated by ~SHRES at the latch (fixups.HRES_GATED)
  assign #1 HRES = n_HRES_raw & ~SHRES;
  // PATCH lores N-bank playfield bits only when the playfield is in front (fixups.CNI_GATE)
  assign #1 n_CNI_EN = HS_RES_n & n_8H_Q2; // @(706.12,715)
  // PATCH clock generator: inverter missing in front of C7M1/C7M2/CK1/CK2 (fixups.C7M_INV)
  not #1 fx_c7m_inv(n_C7M_inv, n_IC12723_F_I);
  // PATCH SHRES priority: second pixel lanes only for p2/p3, PF2P for p0 (fixups.P23_LANES, P0_PF2P)
  assign #1 n_P23_none = ~(n_IC11966_A_O | n_IC11966_B_O);
  assign #1 n_P23_no45 = ~(n_IC11966_B_O);
  assign #1 n_8FQ1 = n_8FQ1_raw | S_HRES;
  // sprites 1-7 (gen/blk_sprite.v, copies of sprite 0; see replace_spec.SPRITE_BLOCKS)
  spr_ctl uspr_ctl1(.C7M2(C7M2), .CAS2(CAS2), .D0in(D0in), .D1in(D1in), .D2in(D2in), .D3in(D3in), .D4in(D4in), .D5in(D5in), .D6in(D6in), .D7in(D7in), .H0(H0), .H1(H1), .H2(H2), .H3(H3), .H4(H4), .H5(H5), .H6(H6), .H7(H7), .H8(H8), .cSPR0CTL(cSPR1CTL), .cSPR0DATA(cSPR1DATA), .cSPR0POS(cSPR1POS), .isSPR0(isSPR1), .is_SPR0(is_SPR1));
  spr_data uspr_data1(.C7M1(C7M1), .C7M2(C7M2), .D0in(D0in), .D10in(D10in), .D11in(D11in), .D12in(D12in), .D13in(D13in), .D14in(D14in), .D15in(D15in), .D1in(D1in), .D2in(D2in), .D3in(D3in), .D4in(D4in), .D5in(D5in), .D6in(D6in), .D7in(D7in), .D8in(D8in), .D9in(D9in), .S0_A14(S1_A14), .S0_A15(S1_A15), .S0_B14(S1_B14), .S0_B15(S1_B15), .S_HRES(S_HRES), .cSPR0DATA(cSPR1DATA), .cSPR0DATB(cSPR1DATB), .is_SPR0(is_SPR1));
  spr_ctl uspr_ctl2(.C7M2(C7M2), .CAS2(CAS2), .D0in(D0in), .D1in(D1in), .D2in(D2in), .D3in(D3in), .D4in(D4in), .D5in(D5in), .D6in(D6in), .D7in(D7in), .H0(H0), .H1(H1), .H2(H2), .H3(H3), .H4(H4), .H5(H5), .H6(H6), .H7(H7), .H8(H8), .cSPR0CTL(cSPR2CTL), .cSPR0DATA(cSPR2DATA), .cSPR0POS(cSPR2POS), .isSPR0(isSPR2), .is_SPR0(is_SPR2));
  spr_data uspr_data2(.C7M1(C7M1), .C7M2(C7M2), .D0in(D0in), .D10in(D10in), .D11in(D11in), .D12in(D12in), .D13in(D13in), .D14in(D14in), .D15in(D15in), .D1in(D1in), .D2in(D2in), .D3in(D3in), .D4in(D4in), .D5in(D5in), .D6in(D6in), .D7in(D7in), .D8in(D8in), .D9in(D9in), .S0_A14(S2_A14), .S0_A15(S2_A15), .S0_B14(S2_B14), .S0_B15(S2_B15), .S_HRES(S_HRES), .cSPR0DATA(cSPR2DATA), .cSPR0DATB(cSPR2DATB), .is_SPR0(is_SPR2));
  spr_ctl uspr_ctl3(.C7M2(C7M2), .CAS2(CAS2), .D0in(D0in), .D1in(D1in), .D2in(D2in), .D3in(D3in), .D4in(D4in), .D5in(D5in), .D6in(D6in), .D7in(D7in), .H0(H0), .H1(H1), .H2(H2), .H3(H3), .H4(H4), .H5(H5), .H6(H6), .H7(H7), .H8(H8), .cSPR0CTL(cSPR3CTL), .cSPR0DATA(cSPR3DATA), .cSPR0POS(cSPR3POS), .isSPR0(isSPR3), .is_SPR0(is_SPR3));
  spr_data uspr_data3(.C7M1(C7M1), .C7M2(C7M2), .D0in(D0in), .D10in(D10in), .D11in(D11in), .D12in(D12in), .D13in(D13in), .D14in(D14in), .D15in(D15in), .D1in(D1in), .D2in(D2in), .D3in(D3in), .D4in(D4in), .D5in(D5in), .D6in(D6in), .D7in(D7in), .D8in(D8in), .D9in(D9in), .S0_A14(S3_A14), .S0_A15(S3_A15), .S0_B14(S3_B14), .S0_B15(S3_B15), .S_HRES(S_HRES), .cSPR0DATA(cSPR3DATA), .cSPR0DATB(cSPR3DATB), .is_SPR0(is_SPR3));
  spr_ctl uspr_ctl4(.C7M2(C7M2), .CAS2(CAS2), .D0in(D0in), .D1in(D1in), .D2in(D2in), .D3in(D3in), .D4in(D4in), .D5in(D5in), .D6in(D6in), .D7in(D7in), .H0(H0), .H1(H1), .H2(H2), .H3(H3), .H4(H4), .H5(H5), .H6(H6), .H7(H7), .H8(H8), .cSPR0CTL(cSPR4CTL), .cSPR0DATA(cSPR4DATA), .cSPR0POS(cSPR4POS), .isSPR0(isSPR4), .is_SPR0(is_SPR4));
  spr_ctl uspr_ctl5(.C7M2(C7M2), .CAS2(CAS2), .D0in(D0in), .D1in(D1in), .D2in(D2in), .D3in(D3in), .D4in(D4in), .D5in(D5in), .D6in(D6in), .D7in(D7in), .H0(H0), .H1(H1), .H2(H2), .H3(H3), .H4(H4), .H5(H5), .H6(H6), .H7(H7), .H8(H8), .cSPR0CTL(cSPR5CTL), .cSPR0DATA(cSPR5DATA), .cSPR0POS(cSPR5POS), .isSPR0(isSPR5), .is_SPR0(is_SPR5));
  spr_data uspr_data5(.C7M1(C7M1), .C7M2(C7M2), .D0in(D0in), .D10in(D10in), .D11in(D11in), .D12in(D12in), .D13in(D13in), .D14in(D14in), .D15in(D15in), .D1in(D1in), .D2in(D2in), .D3in(D3in), .D4in(D4in), .D5in(D5in), .D6in(D6in), .D7in(D7in), .D8in(D8in), .D9in(D9in), .S0_A14(), .S0_A15(S5_A15), .S0_B14(), .S0_B15(S5_B15), .S_HRES(gnd), .cSPR0DATA(cSPR5DATA), .cSPR0DATB(cSPR5DATB), .is_SPR0(is_SPR5));
  spr_ctl uspr_ctl6(.C7M2(C7M2), .CAS2(CAS2), .D0in(D0in), .D1in(D1in), .D2in(D2in), .D3in(D3in), .D4in(D4in), .D5in(D5in), .D6in(D6in), .D7in(D7in), .H0(H0), .H1(H1), .H2(H2), .H3(H3), .H4(H4), .H5(H5), .H6(H6), .H7(H7), .H8(H8), .cSPR0CTL(cSPR6CTL), .cSPR0DATA(cSPR6DATA), .cSPR0POS(cSPR6POS), .isSPR0(isSPR6), .is_SPR0(is_SPR6));
  spr_data uspr_data6(.C7M1(C7M1), .C7M2(C7M2), .D0in(D0in), .D10in(D10in), .D11in(D11in), .D12in(D12in), .D13in(D13in), .D14in(D14in), .D15in(D15in), .D1in(D1in), .D2in(D2in), .D3in(D3in), .D4in(D4in), .D5in(D5in), .D6in(D6in), .D7in(D7in), .D8in(D8in), .D9in(D9in), .S0_A14(), .S0_A15(S6_A15), .S0_B14(), .S0_B15(S6_B15), .S_HRES(gnd), .cSPR0DATA(cSPR6DATA), .cSPR0DATB(cSPR6DATB), .is_SPR0(is_SPR6));
  spr_ctl uspr_ctl7(.C7M2(C7M2), .CAS2(CAS2), .D0in(D0in), .D1in(D1in), .D2in(D2in), .D3in(D3in), .D4in(D4in), .D5in(D5in), .D6in(D6in), .D7in(D7in), .H0(H0), .H1(H1), .H2(H2), .H3(H3), .H4(H4), .H5(H5), .H6(H6), .H7(H7), .H8(H8), .cSPR0CTL(cSPR7CTL), .cSPR0DATA(cSPR7DATA), .cSPR0POS(cSPR7POS), .isSPR0(isSPR7), .is_SPR0(is_SPR7));
  spr_data uspr_data7(.C7M1(C7M1), .C7M2(C7M2), .D0in(D0in), .D10in(D10in), .D11in(D11in), .D12in(D12in), .D13in(D13in), .D14in(D14in), .D15in(D15in), .D1in(D1in), .D2in(D2in), .D3in(D3in), .D4in(D4in), .D5in(D5in), .D6in(D6in), .D7in(D7in), .D8in(D8in), .D9in(D9in), .S0_A14(), .S0_A15(S7_A15), .S0_B14(), .S0_B15(S7_B15), .S_HRES(gnd), .cSPR0DATA(cSPR7DATA), .cSPR0DATB(cSPR7DATB), .is_SPR0(is_SPR7));
  // PATCH sprite register clockogators (only cSPR0DATA/B drawn: R3334/R3335)
  tranif1 cg_cSPR0POS_ck(CK1, cSPR0POS, g_cSPR0POS);
  tranif1 cg_cSPR0POS_dis(cSPR0POS, gnd, CK2);
  bootstrap cg_cSPR0POS_bs(.d(SPR0POS), .clk(CK1), .q(g_cSPR0POS));
  keeper kcg_cSPR0POS(cSPR0POS);
  tranif1 cg_cSPR0CTL_ck(CK1, cSPR0CTL, g_cSPR0CTL);
  tranif1 cg_cSPR0CTL_dis(cSPR0CTL, gnd, CK2);
  bootstrap cg_cSPR0CTL_bs(.d(SPR0CTL), .clk(CK1), .q(g_cSPR0CTL));
  keeper kcg_cSPR0CTL(cSPR0CTL);
  tranif1 cg_cSPR1POS_ck(CK1, cSPR1POS, g_cSPR1POS);
  tranif1 cg_cSPR1POS_dis(cSPR1POS, gnd, CK2);
  bootstrap cg_cSPR1POS_bs(.d(SPR1POS), .clk(CK1), .q(g_cSPR1POS));
  keeper kcg_cSPR1POS(cSPR1POS);
  tranif1 cg_cSPR1CTL_ck(CK1, cSPR1CTL, g_cSPR1CTL);
  tranif1 cg_cSPR1CTL_dis(cSPR1CTL, gnd, CK2);
  bootstrap cg_cSPR1CTL_bs(.d(SPR1CTL), .clk(CK1), .q(g_cSPR1CTL));
  keeper kcg_cSPR1CTL(cSPR1CTL);
  tranif1 cg_cSPR1DATA_ck(CK1, cSPR1DATA, g_cSPR1DATA);
  tranif1 cg_cSPR1DATA_dis(cSPR1DATA, gnd, CK2);
  bootstrap cg_cSPR1DATA_bs(.d(SPR1DATA), .clk(CK1), .q(g_cSPR1DATA));
  keeper kcg_cSPR1DATA(cSPR1DATA);
  tranif1 cg_cSPR1DATB_ck(CK1, cSPR1DATB, g_cSPR1DATB);
  tranif1 cg_cSPR1DATB_dis(cSPR1DATB, gnd, CK2);
  bootstrap cg_cSPR1DATB_bs(.d(SPR1DATB), .clk(CK1), .q(g_cSPR1DATB));
  keeper kcg_cSPR1DATB(cSPR1DATB);
  tranif1 cg_cSPR2POS_ck(CK1, cSPR2POS, g_cSPR2POS);
  tranif1 cg_cSPR2POS_dis(cSPR2POS, gnd, CK2);
  bootstrap cg_cSPR2POS_bs(.d(SPR2POS), .clk(CK1), .q(g_cSPR2POS));
  keeper kcg_cSPR2POS(cSPR2POS);
  tranif1 cg_cSPR2CTL_ck(CK1, cSPR2CTL, g_cSPR2CTL);
  tranif1 cg_cSPR2CTL_dis(cSPR2CTL, gnd, CK2);
  bootstrap cg_cSPR2CTL_bs(.d(SPR2CTL), .clk(CK1), .q(g_cSPR2CTL));
  keeper kcg_cSPR2CTL(cSPR2CTL);
  tranif1 cg_cSPR2DATA_ck(CK1, cSPR2DATA, g_cSPR2DATA);
  tranif1 cg_cSPR2DATA_dis(cSPR2DATA, gnd, CK2);
  bootstrap cg_cSPR2DATA_bs(.d(SPR2DATA), .clk(CK1), .q(g_cSPR2DATA));
  keeper kcg_cSPR2DATA(cSPR2DATA);
  tranif1 cg_cSPR2DATB_ck(CK1, cSPR2DATB, g_cSPR2DATB);
  tranif1 cg_cSPR2DATB_dis(cSPR2DATB, gnd, CK2);
  bootstrap cg_cSPR2DATB_bs(.d(SPR2DATB), .clk(CK1), .q(g_cSPR2DATB));
  keeper kcg_cSPR2DATB(cSPR2DATB);
  tranif1 cg_cSPR3POS_ck(CK1, cSPR3POS, g_cSPR3POS);
  tranif1 cg_cSPR3POS_dis(cSPR3POS, gnd, CK2);
  bootstrap cg_cSPR3POS_bs(.d(SPR3POS), .clk(CK1), .q(g_cSPR3POS));
  keeper kcg_cSPR3POS(cSPR3POS);
  tranif1 cg_cSPR3CTL_ck(CK1, cSPR3CTL, g_cSPR3CTL);
  tranif1 cg_cSPR3CTL_dis(cSPR3CTL, gnd, CK2);
  bootstrap cg_cSPR3CTL_bs(.d(SPR3CTL), .clk(CK1), .q(g_cSPR3CTL));
  keeper kcg_cSPR3CTL(cSPR3CTL);
  tranif1 cg_cSPR3DATA_ck(CK1, cSPR3DATA, g_cSPR3DATA);
  tranif1 cg_cSPR3DATA_dis(cSPR3DATA, gnd, CK2);
  bootstrap cg_cSPR3DATA_bs(.d(SPR3DATA), .clk(CK1), .q(g_cSPR3DATA));
  keeper kcg_cSPR3DATA(cSPR3DATA);
  tranif1 cg_cSPR3DATB_ck(CK1, cSPR3DATB, g_cSPR3DATB);
  tranif1 cg_cSPR3DATB_dis(cSPR3DATB, gnd, CK2);
  bootstrap cg_cSPR3DATB_bs(.d(SPR3DATB), .clk(CK1), .q(g_cSPR3DATB));
  keeper kcg_cSPR3DATB(cSPR3DATB);
  tranif1 cg_cSPR4POS_ck(CK1, cSPR4POS, g_cSPR4POS);
  tranif1 cg_cSPR4POS_dis(cSPR4POS, gnd, CK2);
  bootstrap cg_cSPR4POS_bs(.d(SPR4POS), .clk(CK1), .q(g_cSPR4POS));
  keeper kcg_cSPR4POS(cSPR4POS);
  tranif1 cg_cSPR4CTL_ck(CK1, cSPR4CTL, g_cSPR4CTL);
  tranif1 cg_cSPR4CTL_dis(cSPR4CTL, gnd, CK2);
  bootstrap cg_cSPR4CTL_bs(.d(SPR4CTL), .clk(CK1), .q(g_cSPR4CTL));
  keeper kcg_cSPR4CTL(cSPR4CTL);
  tranif1 cg_cSPR4DATA_ck(CK1, cSPR4DATA, g_cSPR4DATA);
  tranif1 cg_cSPR4DATA_dis(cSPR4DATA, gnd, CK2);
  bootstrap cg_cSPR4DATA_bs(.d(SPR4DATA), .clk(CK1), .q(g_cSPR4DATA));
  keeper kcg_cSPR4DATA(cSPR4DATA);
  tranif1 cg_cSPR4DATB_ck(CK1, cSPR4DATB, g_cSPR4DATB);
  tranif1 cg_cSPR4DATB_dis(cSPR4DATB, gnd, CK2);
  bootstrap cg_cSPR4DATB_bs(.d(SPR4DATB), .clk(CK1), .q(g_cSPR4DATB));
  keeper kcg_cSPR4DATB(cSPR4DATB);
  tranif1 cg_cSPR5POS_ck(CK1, cSPR5POS, g_cSPR5POS);
  tranif1 cg_cSPR5POS_dis(cSPR5POS, gnd, CK2);
  bootstrap cg_cSPR5POS_bs(.d(SPR5POS), .clk(CK1), .q(g_cSPR5POS));
  keeper kcg_cSPR5POS(cSPR5POS);
  tranif1 cg_cSPR5CTL_ck(CK1, cSPR5CTL, g_cSPR5CTL);
  tranif1 cg_cSPR5CTL_dis(cSPR5CTL, gnd, CK2);
  bootstrap cg_cSPR5CTL_bs(.d(SPR5CTL), .clk(CK1), .q(g_cSPR5CTL));
  keeper kcg_cSPR5CTL(cSPR5CTL);
  tranif1 cg_cSPR5DATA_ck(CK1, cSPR5DATA, g_cSPR5DATA);
  tranif1 cg_cSPR5DATA_dis(cSPR5DATA, gnd, CK2);
  bootstrap cg_cSPR5DATA_bs(.d(SPR5DATA), .clk(CK1), .q(g_cSPR5DATA));
  keeper kcg_cSPR5DATA(cSPR5DATA);
  tranif1 cg_cSPR5DATB_ck(CK1, cSPR5DATB, g_cSPR5DATB);
  tranif1 cg_cSPR5DATB_dis(cSPR5DATB, gnd, CK2);
  bootstrap cg_cSPR5DATB_bs(.d(SPR5DATB), .clk(CK1), .q(g_cSPR5DATB));
  keeper kcg_cSPR5DATB(cSPR5DATB);
  tranif1 cg_cSPR6POS_ck(CK1, cSPR6POS, g_cSPR6POS);
  tranif1 cg_cSPR6POS_dis(cSPR6POS, gnd, CK2);
  bootstrap cg_cSPR6POS_bs(.d(SPR6POS), .clk(CK1), .q(g_cSPR6POS));
  keeper kcg_cSPR6POS(cSPR6POS);
  tranif1 cg_cSPR6CTL_ck(CK1, cSPR6CTL, g_cSPR6CTL);
  tranif1 cg_cSPR6CTL_dis(cSPR6CTL, gnd, CK2);
  bootstrap cg_cSPR6CTL_bs(.d(SPR6CTL), .clk(CK1), .q(g_cSPR6CTL));
  keeper kcg_cSPR6CTL(cSPR6CTL);
  tranif1 cg_cSPR6DATA_ck(CK1, cSPR6DATA, g_cSPR6DATA);
  tranif1 cg_cSPR6DATA_dis(cSPR6DATA, gnd, CK2);
  bootstrap cg_cSPR6DATA_bs(.d(SPR6DATA), .clk(CK1), .q(g_cSPR6DATA));
  keeper kcg_cSPR6DATA(cSPR6DATA);
  tranif1 cg_cSPR6DATB_ck(CK1, cSPR6DATB, g_cSPR6DATB);
  tranif1 cg_cSPR6DATB_dis(cSPR6DATB, gnd, CK2);
  bootstrap cg_cSPR6DATB_bs(.d(SPR6DATB), .clk(CK1), .q(g_cSPR6DATB));
  keeper kcg_cSPR6DATB(cSPR6DATB);
  tranif1 cg_cSPR7POS_ck(CK1, cSPR7POS, g_cSPR7POS);
  tranif1 cg_cSPR7POS_dis(cSPR7POS, gnd, CK2);
  bootstrap cg_cSPR7POS_bs(.d(SPR7POS), .clk(CK1), .q(g_cSPR7POS));
  keeper kcg_cSPR7POS(cSPR7POS);
  tranif1 cg_cSPR7CTL_ck(CK1, cSPR7CTL, g_cSPR7CTL);
  tranif1 cg_cSPR7CTL_dis(cSPR7CTL, gnd, CK2);
  bootstrap cg_cSPR7CTL_bs(.d(SPR7CTL), .clk(CK1), .q(g_cSPR7CTL));
  keeper kcg_cSPR7CTL(cSPR7CTL);
  tranif1 cg_cSPR7DATA_ck(CK1, cSPR7DATA, g_cSPR7DATA);
  tranif1 cg_cSPR7DATA_dis(cSPR7DATA, gnd, CK2);
  bootstrap cg_cSPR7DATA_bs(.d(SPR7DATA), .clk(CK1), .q(g_cSPR7DATA));
  keeper kcg_cSPR7DATA(cSPR7DATA);
  tranif1 cg_cSPR7DATB_ck(CK1, cSPR7DATB, g_cSPR7DATB);
  tranif1 cg_cSPR7DATB_dis(cSPR7DATB, gnd, CK2);
  bootstrap cg_cSPR7DATB_bs(.d(SPR7DATB), .clk(CK1), .q(g_cSPR7DATB));
  keeper kcg_cSPR7DATB(cSPR7DATB);
  // joystick counters (gen/blk_joy.v; see replace_spec.JOY_*)
  joy_cell_a ujoy1_b4(.CAS1(CAS1), .CAS2(CAS2), .CASIN(CASIN), .Cout2_m(Cout4_m), .Cout2_p(Cout4_p), .D2in(D4in), .D2out(D4out), .JCW(JCW), .JOY1DAT(JOY1DAT), .dec_n(Cout3_m_n), .inc_n(Cout3_p_n));
  joy_cell_b ujoy1_b5(.CAS1(CAS1), .CAS2(CAS2), .CASIN(CASIN), .Cout2_m(Cout4_m), .Cout2_p(Cout4_p), .Cout3_m_n(Cout5_m_n), .Cout3_p_n(Cout5_p_n), .D3in(D5in), .D3out(D5out), .JCW(JCW), .JOY1DAT(JOY1DAT));
  joy_cell_a ujoy1_b6(.CAS1(CAS1), .CAS2(CAS2), .CASIN(CASIN), .Cout2_m(Cout6_m), .Cout2_p(Cout6_p), .D2in(D6in), .D2out(D6out), .JCW(JCW), .JOY1DAT(JOY1DAT), .dec_n(Cout5_m_n), .inc_n(Cout5_p_n));
  joy_cell_b ujoy1_b7(.CAS1(CAS1), .CAS2(CAS2), .CASIN(CASIN), .Cout2_m(Cout6_m), .Cout2_p(Cout6_p), .Cout3_m_n(Cout7_m_n), .Cout3_p_n(Cout7_p_n), .D3in(D7in), .D3out(D7out), .JCW(JCW), .JOY1DAT(JOY1DAT));
  joy_cell_a ujoy1_b12(.CAS1(CAS1), .CAS2(CAS2), .CASIN(CASIN), .Cout2_m(Cout12_m), .Cout2_p(Cout12_p), .D2in(D12in), .D2out(D12out), .JCW(JCW), .JOY1DAT(JOY1DAT), .dec_n(Cout3_m_n__1), .inc_n(Cout3_p_n__1));
  joy_cell_b ujoy1_b13(.CAS1(CAS1), .CAS2(CAS2), .CASIN(CASIN), .Cout2_m(Cout12_m), .Cout2_p(Cout12_p), .Cout3_m_n(Cout13_m_n), .Cout3_p_n(Cout13_p_n), .D3in(D13in), .D3out(D13out), .JCW(JCW), .JOY1DAT(JOY1DAT));
  joy_cell_a ujoy1_b14(.CAS1(CAS1), .CAS2(CAS2), .CASIN(CASIN), .Cout2_m(Cout14_m), .Cout2_p(Cout14_p), .D2in(D14in), .D2out(D14out), .JCW(JCW), .JOY1DAT(JOY1DAT), .dec_n(Cout13_m_n), .inc_n(Cout13_p_n));
  joy_cell_b ujoy1_b15(.CAS1(CAS1), .CAS2(CAS2), .CASIN(CASIN), .Cout2_m(Cout14_m), .Cout2_p(Cout14_p), .Cout3_m_n(Cout15_m_n), .Cout3_p_n(Cout15_p_n), .D3in(D15in), .D3out(D15out), .JCW(JCW), .JOY1DAT(JOY1DAT));
  joy_lo ujoy0_lo(.CAS1(CAS1), .CAS2(CAS2), .CASIN(CASIN), .Cout2_m(j0_Cout2_m), .Cout2_m__1(j0_Cout2_m__1), .Cout2_p(j0_Cout2_p), .Cout2_p__1(j0_Cout2_p__1), .Cout3_m_n(j0_Cout3_m_n), .Cout3_m_n__1(j0_Cout3_m_n__1), .Cout3_p_n(j0_Cout3_p_n), .Cout3_p_n__1(j0_Cout3_p_n__1), .D0out(D0out), .D10in(D10in), .D10out(D10out), .D11in(D11in), .D11out(D11out), .D1out(D1out), .D2in(D2in), .D2out(D2out), .D3in(D3in), .D3out(D3out), .D8out(D8out), .D9out(D9out), .JCW(JCW), .JOY1DAT(JOY0DAT), .M1HA(M0HA), .M1HEDGA(M0HEDGA), .M1HLOW(M0HLOW), .M1HSTEP(M0HSTEP), .M1VA(M0VA), .M1VEDGA(M0VEDGA), .M1VLOW(M0VLOW), .M1VSTEP(M0VSTEP), .dec_n(j0_dec_n), .dec_n__1(j0_dec_n__1), .inc_n(j0_inc_n), .inc_n__1(j0_inc_n__1));
  joy_cell_a ujoy0_b4(.CAS1(CAS1), .CAS2(CAS2), .CASIN(CASIN), .Cout2_m(j0_Cout4_m), .Cout2_p(j0_Cout4_p), .D2in(D4in), .D2out(D4out), .JCW(JCW), .JOY1DAT(JOY0DAT), .dec_n(j0_Cout3_m_n), .inc_n(j0_Cout3_p_n));
  joy_cell_b ujoy0_b5(.CAS1(CAS1), .CAS2(CAS2), .CASIN(CASIN), .Cout2_m(j0_Cout4_m), .Cout2_p(j0_Cout4_p), .Cout3_m_n(j0_Cout5_m_n), .Cout3_p_n(j0_Cout5_p_n), .D3in(D5in), .D3out(D5out), .JCW(JCW), .JOY1DAT(JOY0DAT));
  joy_cell_a ujoy0_b6(.CAS1(CAS1), .CAS2(CAS2), .CASIN(CASIN), .Cout2_m(j0_Cout6_m), .Cout2_p(j0_Cout6_p), .D2in(D6in), .D2out(D6out), .JCW(JCW), .JOY1DAT(JOY0DAT), .dec_n(j0_Cout5_m_n), .inc_n(j0_Cout5_p_n));
  joy_cell_b ujoy0_b7(.CAS1(CAS1), .CAS2(CAS2), .CASIN(CASIN), .Cout2_m(j0_Cout6_m), .Cout2_p(j0_Cout6_p), .Cout3_m_n(j0_Cout7_m_n), .Cout3_p_n(j0_Cout7_p_n), .D3in(D7in), .D3out(D7out), .JCW(JCW), .JOY1DAT(JOY0DAT));
  joy_cell_a ujoy0_b12(.CAS1(CAS1), .CAS2(CAS2), .CASIN(CASIN), .Cout2_m(j0_Cout12_m), .Cout2_p(j0_Cout12_p), .D2in(D12in), .D2out(D12out), .JCW(JCW), .JOY1DAT(JOY0DAT), .dec_n(j0_Cout3_m_n__1), .inc_n(j0_Cout3_p_n__1));
  joy_cell_b ujoy0_b13(.CAS1(CAS1), .CAS2(CAS2), .CASIN(CASIN), .Cout2_m(j0_Cout12_m), .Cout2_p(j0_Cout12_p), .Cout3_m_n(j0_Cout13_m_n), .Cout3_p_n(j0_Cout13_p_n), .D3in(D13in), .D3out(D13out), .JCW(JCW), .JOY1DAT(JOY0DAT));
  joy_cell_a ujoy0_b14(.CAS1(CAS1), .CAS2(CAS2), .CASIN(CASIN), .Cout2_m(j0_Cout14_m), .Cout2_p(j0_Cout14_p), .D2in(D14in), .D2out(D14out), .JCW(JCW), .JOY1DAT(JOY0DAT), .dec_n(j0_Cout13_m_n), .inc_n(j0_Cout13_p_n));
  joy_cell_b ujoy0_b15(.CAS1(CAS1), .CAS2(CAS2), .CASIN(CASIN), .Cout2_m(j0_Cout14_m), .Cout2_p(j0_Cout14_p), .Cout3_m_n(j0_Cout15_m_n), .Cout3_p_n(j0_Cout15_p_n), .D3in(D15in), .D3out(D15out), .JCW(JCW), .JOY1DAT(JOY0DAT));
  // CLXDAT rows 1-14 (gen/blk_clx.v, copies of row 0; see replace_spec.CLX_ROWS)
  clx_cell uclx1(.MBPA(S10C), .MBPB(MBPB), .CB2(CB2), .CLX_CLR(CLX_CLR), .CASIN(CASIN), .CLXDAT(CLXDAT), .D0out(D1out));
  clx_cell uclx2(.MBPA(S32C), .MBPB(MBPB), .CB2(CB2), .CLX_CLR(CLX_CLR), .CASIN(CASIN), .CLXDAT(CLXDAT), .D0out(D2out));
  clx_cell uclx3(.MBPA(S54C), .MBPB(MBPB), .CB2(CB2), .CLX_CLR(CLX_CLR), .CASIN(CASIN), .CLXDAT(CLXDAT), .D0out(D3out));
  clx_cell uclx4(.MBPA(S76C), .MBPB(MBPB), .CB2(CB2), .CLX_CLR(CLX_CLR), .CASIN(CASIN), .CLXDAT(CLXDAT), .D0out(D4out));
  clx_cell uclx5(.MBPA(S10C), .MBPB(MBPA), .CB2(CB2), .CLX_CLR(CLX_CLR), .CASIN(CASIN), .CLXDAT(CLXDAT), .D0out(D5out));
  clx_cell uclx6(.MBPA(S32C), .MBPB(MBPA), .CB2(CB2), .CLX_CLR(CLX_CLR), .CASIN(CASIN), .CLXDAT(CLXDAT), .D0out(D6out));
  clx_cell uclx7(.MBPA(S54C), .MBPB(MBPA), .CB2(CB2), .CLX_CLR(CLX_CLR), .CASIN(CASIN), .CLXDAT(CLXDAT), .D0out(D7out));
  clx_cell uclx8(.MBPA(S76C), .MBPB(MBPA), .CB2(CB2), .CLX_CLR(CLX_CLR), .CASIN(CASIN), .CLXDAT(CLXDAT), .D0out(D8out));
  clx_cell uclx9(.MBPA(S10C), .MBPB(S32C), .CB2(CB2), .CLX_CLR(CLX_CLR), .CASIN(CASIN), .CLXDAT(CLXDAT), .D0out(D9out));
  clx_cell uclx10(.MBPA(S10C), .MBPB(S54C), .CB2(CB2), .CLX_CLR(CLX_CLR), .CASIN(CASIN), .CLXDAT(CLXDAT), .D0out(D10out));
  clx_cell uclx11(.MBPA(S10C), .MBPB(S76C), .CB2(CB2), .CLX_CLR(CLX_CLR), .CASIN(CASIN), .CLXDAT(CLXDAT), .D0out(D11out));
  clx_cell uclx12(.MBPA(S32C), .MBPB(S54C), .CB2(CB2), .CLX_CLR(CLX_CLR), .CASIN(CASIN), .CLXDAT(CLXDAT), .D0out(D12out));
  clx_cell uclx13(.MBPA(S32C), .MBPB(S76C), .CB2(CB2), .CLX_CLR(CLX_CLR), .CASIN(CASIN), .CLXDAT(CLXDAT), .D0out(D13out));
  clx_cell uclx14(.MBPA(S54C), .MBPB(S76C), .CB2(CB2), .CLX_CLR(CLX_CLR), .CASIN(CASIN), .CLXDAT(CLXDAT), .D0out(D14out));
  keeper k_APFP0(APFP0);
  keeper k_APFP1(APFP1);
  keeper k_APFP2(APFP2);
  keeper k_BPFP0(BPFP0);
  keeper k_BPFP1(BPFP1);
  keeper k_BPFP2(BPFP2);
  keeper k_BPL1_LD(BPL1_LD);
  keeper k_BPL1_SH(BPL1_SH);
  keeper k_BPL2_LD(BPL2_LD);
  keeper k_BPL2_SH(BPL2_SH);
  keeper k_BPL3_LD(BPL3_LD);
  keeper k_BPL3_SH(BPL3_SH);
  keeper k_BPL4_LD(BPL4_LD);
  keeper k_BPL4_SH(BPL4_SH);
  keeper k_BPL5_LD(BPL5_LD);
  keeper k_BPL5_SH(BPL5_SH);
  keeper k_BPL6_LD(BPL6_LD);
  keeper k_BPL6_SH(BPL6_SH);
  keeper k_C_MA0(C_MA0);
  keeper k_C_MA1(C_MA1);
  keeper k_C_MA2(C_MA2);
  keeper k_C_MA3(C_MA3);
  keeper k_C_SA0(C_SA0);
  keeper k_C_SA1(C_SA1);
  keeper k_C_SA2(C_SA2);
  keeper k_C_SA3(C_SA3);
  keeper k_HCMP1(HCMP1);
  keeper k_HCMP2(HCMP2);
  keeper k_S0_AF(S0_AF);
  keeper k_S0_AG(S0_AG);
  keeper k_S0_BF(S0_BF);
  keeper k_S0_BG(S0_BG);
  keeper k_S1_AF(S1_AF);
  keeper k_S1_AG(S1_AG);
  keeper k_S1_BF(S1_BF);
  keeper k_S1_BG(S1_BG);
  keeper k_S2_AF(S2_AF);
  keeper k_S2_AG(S2_AG);
  keeper k_S2_BF(S2_BF);
  keeper k_S2_BG(S2_BG);
  keeper k_S3_AF(S3_AF);
  keeper k_S3_AG(S3_AG);
  keeper k_S3_BF(S3_BF);
  keeper k_S3_BG(S3_BG);
  keeper k_SA4(SA4);
  keeper k_SA5(SA5);
  keeper k_SA6(SA6);
  keeper k_SA7(SA7);
  keeper k_SB4(SB4);
  keeper k_SB5(SB5);
  keeper k_SB6(SB6);
  keeper k_SB7(SB7);
  keeper k_cBPL1DAT(cBPL1DAT);
  keeper k_cBPL2DAT(cBPL2DAT);
  keeper k_cBPL3DAT(cBPL3DAT);
  keeper k_cBPL4DAT(cBPL4DAT);
  keeper k_cBPL5DAT(cBPL5DAT);
  keeper k_cBPL6DAT(cBPL6DAT);
  keeper k_cBPLCON0(cBPLCON0);
  keeper k_cBPLCON1(cBPLCON1);
  keeper k_cBPLCON2(cBPLCON2);
  keeper k_cBPLCON3(cBPLCON3);
  keeper k_cCLXCON(cCLXCON);
  keeper k_cDIWHIGH(cDIWHIGH);
  keeper k_cDIWSTOP(cDIWSTOP);
  keeper k_cDIWSTRT(cDIWSTRT);
  keeper k_cJOYTEST(cJOYTEST);
  keeper k_cSPR0DATA(cSPR0DATA);
  keeper k_cSPR0DATB(cSPR0DATB);
  keeper k_cSTREQU(cSTREQU);
  keeper k_cSTRHOR(cSTRHOR);
  keeper k_cSTRVBL(cSTRVBL);
  keeper k_n_C24_G_1_2(n_C24_G_1_2);
  keeper k_n_C25_G_1_2(n_C25_G_1_2);
  keeper k_n_C26_G_1_2(n_C26_G_1_2);
  keeper k_n_C27_G_1_2(n_C27_G_1_2);
  keeper k_n_IC11189_G_1_D(n_IC11189_G_1_D);
  keeper k_n_IC11516_C_P_1(n_IC11516_C_P_1);
  keeper k_n_IC11518_C_P_1(n_IC11518_C_P_1);
  keeper k_n_IC11520_C_P_2(n_IC11520_C_P_2);
  keeper k_n_IC11522_C_P_1(n_IC11522_C_P_1);
  keeper k_n_IC11524_C_P_2(n_IC11524_C_P_2);
  keeper k_n_IC11527_C_P_1(n_IC11527_C_P_1);
  keeper k_n_IC11528_C_P_2(n_IC11528_C_P_2);
  keeper k_n_IC11530_C_P_2(n_IC11530_C_P_2);
  keeper k_n_IC11546_G_1_D(n_IC11546_G_1_D);
  keeper k_n_IC11547_G_1_D(n_IC11547_G_1_D);
  keeper k_n_IC11548_G_1_D(n_IC11548_G_1_D);
  keeper k_n_IC11549_G_1_D(n_IC11549_G_1_D);
  keeper k_n_IC11801_G_1_D(n_IC11801_G_1_D);
  keeper k_n_IC11802_G_1_D(n_IC11802_G_1_D);
  keeper k_n_IC11945_A_I0(n_IC11945_A_I0);
  keeper k_n_IC11945_B_I1(n_IC11945_B_I1);
  keeper k_n_IC11945_C_I0(n_IC11945_C_I0);
  keeper k_n_IC11945_D_I1(n_IC11945_D_I1);
  keeper k_n_IC11946_G_1_Q(n_IC11946_G_1_Q);
  keeper k_n_IC11947_G_1_Q(n_IC11947_G_1_Q);
  keeper k_n_IC11948_G_1_Q(n_IC11948_G_1_Q);
  keeper k_n_IC11949_G_1_Q(n_IC11949_G_1_Q);
  keeper k_n_IC12056_B_I1(n_IC12056_B_I1);
  keeper k_n_IC12056_D_I1(n_IC12056_D_I1);
  keeper k_n_IC12073_A_I0(n_IC12073_A_I0);
  keeper k_n_IC12073_B_I0(n_IC12073_B_I0);
  keeper k_n_IC12103_G_1_Q(n_IC12103_G_1_Q);
  keeper k_n_IC12111_G_1_Q(n_IC12111_G_1_Q);
  keeper k_n_IC12112_G_1_Q(n_IC12112_G_1_Q);
  keeper k_n_IC12113_G_1_Q(n_IC12113_G_1_Q);
  keeper k_n_IC12114_G_1_Q(n_IC12114_G_1_Q);
  keeper k_n_IC12115_G_1_Q(n_IC12115_G_1_Q);
  keeper k_n_IC12116_G_1_Q(n_IC12116_G_1_Q);
  keeper k_n_IC12117_G_1_Q(n_IC12117_G_1_Q);
  keeper k_n_IC12229_B_I1(n_IC12229_B_I1);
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
  keeper k_n_IC12456_G_1_D(n_IC12456_G_1_D);
  keeper k_n_IC12456__spr4data_10_G_1_D(n_IC12456__spr4data_10_G_1_D);
  keeper k_n_IC12456__spr4data_11_G_1_D(n_IC12456__spr4data_11_G_1_D);
  keeper k_n_IC12456__spr4data_12_G_1_D(n_IC12456__spr4data_12_G_1_D);
  keeper k_n_IC12456__spr4data_13_G_1_D(n_IC12456__spr4data_13_G_1_D);
  keeper k_n_IC12456__spr4data_14_G_1_D(n_IC12456__spr4data_14_G_1_D);
  keeper k_n_IC12456__spr4data_15_G_1_D(n_IC12456__spr4data_15_G_1_D);
  keeper k_n_IC12456__spr4data_1_G_1_D(n_IC12456__spr4data_1_G_1_D);
  keeper k_n_IC12456__spr4data_2_G_1_D(n_IC12456__spr4data_2_G_1_D);
  keeper k_n_IC12456__spr4data_3_G_1_D(n_IC12456__spr4data_3_G_1_D);
  keeper k_n_IC12456__spr4data_4_G_1_D(n_IC12456__spr4data_4_G_1_D);
  keeper k_n_IC12456__spr4data_5_G_1_D(n_IC12456__spr4data_5_G_1_D);
  keeper k_n_IC12456__spr4data_6_G_1_D(n_IC12456__spr4data_6_G_1_D);
  keeper k_n_IC12456__spr4data_7_G_1_D(n_IC12456__spr4data_7_G_1_D);
  keeper k_n_IC12456__spr4data_8_G_1_D(n_IC12456__spr4data_8_G_1_D);
  keeper k_n_IC12456__spr4data_9_G_1_D(n_IC12456__spr4data_9_G_1_D);
  keeper k_n_IC12460_G_1_D(n_IC12460_G_1_D);
  keeper k_n_IC12460__spr4datb_10_G_1_D(n_IC12460__spr4datb_10_G_1_D);
  keeper k_n_IC12460__spr4datb_11_G_1_D(n_IC12460__spr4datb_11_G_1_D);
  keeper k_n_IC12460__spr4datb_12_G_1_D(n_IC12460__spr4datb_12_G_1_D);
  keeper k_n_IC12460__spr4datb_13_G_1_D(n_IC12460__spr4datb_13_G_1_D);
  keeper k_n_IC12460__spr4datb_14_G_1_D(n_IC12460__spr4datb_14_G_1_D);
  keeper k_n_IC12460__spr4datb_15_G_1_D(n_IC12460__spr4datb_15_G_1_D);
  keeper k_n_IC12460__spr4datb_1_G_1_D(n_IC12460__spr4datb_1_G_1_D);
  keeper k_n_IC12460__spr4datb_2_G_1_D(n_IC12460__spr4datb_2_G_1_D);
  keeper k_n_IC12460__spr4datb_3_G_1_D(n_IC12460__spr4datb_3_G_1_D);
  keeper k_n_IC12460__spr4datb_4_G_1_D(n_IC12460__spr4datb_4_G_1_D);
  keeper k_n_IC12460__spr4datb_5_G_1_D(n_IC12460__spr4datb_5_G_1_D);
  keeper k_n_IC12460__spr4datb_6_G_1_D(n_IC12460__spr4datb_6_G_1_D);
  keeper k_n_IC12460__spr4datb_7_G_1_D(n_IC12460__spr4datb_7_G_1_D);
  keeper k_n_IC12460__spr4datb_8_G_1_D(n_IC12460__spr4datb_8_G_1_D);
  keeper k_n_IC12460__spr4datb_9_G_1_D(n_IC12460__spr4datb_9_G_1_D);
  keeper k_n_IC12526_C_P_1(n_IC12526_C_P_1);
  keeper k_n_IC12527_C_P_1(n_IC12527_C_P_1);
  keeper k_n_IC12564_C_P_2(n_IC12564_C_P_2);
  keeper k_n_IC12569_C_P_2(n_IC12569_C_P_2);
  keeper k_n_IC12569__hcount_1_C_P_2(n_IC12569__hcount_1_C_P_2);
  keeper k_n_IC12569__hcount_2_C_P_2(n_IC12569__hcount_2_C_P_2);
  keeper k_n_IC12569__hcount_3_C_P_2(n_IC12569__hcount_3_C_P_2);
  keeper k_n_IC12569__hcount_4_C_P_2(n_IC12569__hcount_4_C_P_2);
  keeper k_n_IC12569__hcount_5_C_P_2(n_IC12569__hcount_5_C_P_2);
  keeper k_n_IC12569__hcount_6_C_P_2(n_IC12569__hcount_6_C_P_2);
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
  keeper k_n_IC12665_C_P_2(n_IC12665_C_P_2);
  keeper k_n_IC12717_G_1_D(n_IC12717_G_1_D);
  keeper k_n_IC8532_G_1_Q(n_IC8532_G_1_Q);
endmodule
