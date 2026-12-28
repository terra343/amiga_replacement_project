// Generated from 8373r4_0_cheatsheet_first_pass.sch sheet 1 by decap/tools.  Do not edit.
`timescale 1ns/100ps
`default_nettype none
module clx_cell(
  inout wire CASIN,
  inout wire CB2,
  inout wire CLXDAT,
  inout wire CLX_CLR,
  inout wire D0out,
  inout wire MBPA,
  inout wire MBPB
);
  supply1 vcc;
  supply0 gnd;
  wire n_IC12663_A_I0;
  wire n_IC12663_A_I1;
  wire n_IC12663_A_O;
  wire n_IC12664_A_O;
  wire n_IC12665_C_P_2;
  nor #1 IC12663_A(n_IC12663_A_O, n_IC12663_A_I0, n_IC12663_A_I1); // IC12663.A @(271.78,756.92)
  nor #1 IC12663_B(n_IC12663_A_I1, n_IC12663_A_O, CLX_CLR); // IC12663.B @(271.78,731.52)
  assign #1 n_IC12664_A_O = n_IC12663_A_O ? 1'b0 : 1'bz; // IC12664.A @(299.72,756.92) 74*05 open-drain
  tranif1 IC12665_C(n_IC12664_A_O, n_IC12665_C_P_2, CASIN); // IC12665.C @(322.58,759.46)
  tranif1 IC12666_C(n_IC12665_C_P_2, D0out, CLXDAT); // IC12666.C @(345.44,759.46)
  and #2 IC12683_A(n_IC12663_A_I0, MBPA, CB2, MBPB); // IC12683.A @(238.76,759.46)
  keeper k_D0out(D0out);
  keeper k_n_IC12665_C_P_2(n_IC12665_C_P_2);
endmodule
