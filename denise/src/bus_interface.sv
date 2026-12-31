// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright 2026 Renee Cousins, The Buffee project
//
// The register bus. Agnus puts a register address on RGA while CCK is high,
// and the data follows on DB in the next low half of CCK. Nothing says 
// whether anyone means a write: every slot carries some address, $1FE when
// idle, and each block picks out its own.
//
//   step        13 14 15  0  1  2  3  4  5  6  7  8  9 10 11 12 13 14 15
//                 _____________________                           ______
//   CCK pin    __/                     \_________________________/      
//                      ______________
//   RGA pin    -------[__ A _________]----------------------------------
//                              _________________________________________
//   address    ---------------[__ A ____________________________________
//                                                        ______
//   DB pin     -----------------------------------------[_ D __]--------
//   regs.write                                             ^
//   rams.write                                                ^
//
// Registers built from flip-flops take the data straight from the pins (regs).
// Registers that live in block RAM get the same write one clock later, from a copy (rams).

module bus_interface (
    input  logic            clk,
    input  dn_pkg::timing_t t,

    input  logic [8:1]      rga,
    input  logic [15:0]     db_in,
    output logic [15:0]     db_out,
    output logic            db_drive,     // a register of ours is being read

    output dn_pkg::bus_t    regs,
    output dn_pkg::bus_t    rams,

    input  logic [15:0]     joy0dat,
    input  logic [15:0]     joy1dat,
    input  logic [14:0]     clxdat
  );

  logic [8:1]  address = '1;
  logic [15:0] data    = '0;

  always_ff @(posedge clk) begin
    if (!t.second && t.slot == 3'd1) address <= rga;
    if (regs.write)                  data    <= db_in;
  end

  assign regs.addr  = {address, 1'b0};
  assign regs.data  = db_in;
  assign regs.write = t.second && t.mid;

  assign rams.addr  = {address, 1'b0};
  assign rams.data  = data;
  assign rams.write = t.second && t.slot == 3'd4;

  // Reads. A bit nobody pulls low reads 1: that is bit 15 of CLXDAT and most of DENISEID, whose
  // $FFFC means "ECS Denise".
  always_comb begin
    db_drive = 1'b1;
    case (regs.addr)
      dn_pkg::JOY0DAT:  db_out = joy0dat;
      dn_pkg::JOY1DAT:  db_out = joy1dat;
      dn_pkg::CLXDAT:   db_out = {1'b1, clxdat};
      dn_pkg::DENISEID: db_out = 16'hFFFC;
      default: begin
        db_out   = 16'hFFFC;
        db_drive = 1'b0;
      end
    endcase
  end

endmodule
