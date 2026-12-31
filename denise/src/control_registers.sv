// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright 2026 Renee Cousins, The Buffee project
//
// BPLCON0 to BPLCON3. See control_t in dn_pkg.sv for what the bits do.

module control_registers (
    input  logic             clk,
    input  dn_pkg::bus_t     regs,
    output dn_pkg::control_t ctrl
  );

  logic [15:0] con0 = '0;
  logic  [7:0] con1 = '0;
  logic [14:0] con2 = '0;
  logic  [5:0] con3 = '0;

  always_ff @(posedge clk) if (regs.write) begin
    case (regs.addr)
      dn_pkg::BPLCON0: con0 <= regs.data;
      dn_pkg::BPLCON1: con1 <= regs.data[7:0];
      dn_pkg::BPLCON2: con2 <= regs.data[14:0];
      dn_pkg::BPLCON3: con3 <= regs.data[5:0];
      default: ;
    endcase
  end

  // BPLCON3 is new in ECS and ignored until software sets ECSENA, 
  // so that old software which scribbles over it still works.
  logic ecsena;
  assign ecsena = con0[0];

  assign ctrl.hires    = con0[15] & ~con0[6];
  assign ctrl.shres    = con0[6];
  assign ctrl.bpu      = con0[14:12];
  assign ctrl.ham      = con0[11];
  assign ctrl.dpf      = con0[10];
  assign ctrl.color    = con0[9];
  assign ctrl.gaud     = con0[8];

  assign ctrl.pf2h     = con1[7:4];
  assign ctrl.pf1h     = con1[3:0];

  assign ctrl.zdbpsel  = con2[14:12];
  assign ctrl.zdbpen   = con2[11];
  assign ctrl.zdcten   = con2[10];
  assign ctrl.killehb  = con2[9];
  assign ctrl.pf2pri   = con2[6];
  assign ctrl.pf2p     = con2[5:3];
  assign ctrl.pf1p     = con2[2:0];

  assign ctrl.brdrblnk = con3[5] & ecsena;
  assign ctrl.brdntran = con3[4] & ecsena;
  assign ctrl.zdclken  = con3[2] & ecsena;
  assign ctrl.extblken = con3[0] & ecsena;

endmodule
