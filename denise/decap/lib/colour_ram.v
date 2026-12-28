// Behavioural model of one colour RAM bank (cheat-sheet black boxes 9a/9b
// read decoders, 9e/9f arrays, 9c write gates, 3f write decoders, 9d read
// buffer).  Timing as drawn: read address latched on C7M2 outside, word line
// latched on C7M1 ("*16"), read buffer latched on C7M2.  Write: the write
// gate is a clockogator like the register strobes, i.e. active in CK1.
//
// Write decode follows the Amiga register map ($180+2n): bank select BANK
// (0: COLOR00-15, 1: COLOR16-31) on RGA5, word on RGA4..1.  The cheat sheet
// draws the 74238 with RGA4 on A and RGA5 on G2A#, and 3f decoders with only
// RGA1..3, which cannot address 16 words per bank: taken as a drafting slip.
//
// Stored bits: D0..3 = B, D4..7 = G, D8..11 = R, D14 -> T2, D15 -> T1
// (pin order of the boxes).  b0_pre is the bit B0 before the read buffer,
// whose bit-0 latch is drawn on the cheat sheet.
`timescale 1ns/100ps
module colour_ram #(parameter BANK = 0) (
  input  wire CK1, C7M1, C7M2,
  input  wire RGA8, RGA7, RGA6, RGA5, RGA4, RGA3, RGA2, RGA1,
  input  wire [15:0] D,
  input  wire A3, A2, A1, A0,
  output wire b0_pre,
  output wire B1, B2, B3, G0, G1, G2, G3, R0, R1, R2, R3, T2, T1
);
  reg [13:0] mem [0:15];
  integer i;
  initial for (i = 0; i < 16; i = i + 1) mem[i] = 14'h0;
  wire we = CK1 === 1'b1 && {RGA8, RGA7, RGA6} === 3'b110 && RGA5 === BANK[0];
  always @* if (we) mem[{RGA4, RGA3, RGA2, RGA1}] <= #1 {D[15], D[14], D[11:0]};
  reg [3:0] wl = 4'h0;
  always @* if (C7M1 === 1'b1) wl <= #1 {A3, A2, A1, A0};
  wire [13:0] word = mem[wl];
  reg [13:0] q = 14'h0;
  always @* if (C7M2 === 1'b1) q <= #1 word;
  assign #1 b0_pre = word[0];
  assign {T1, T2, R3, R2, R1, R0, G3, G2, G1, G0, B3, B2, B1} = q[13:1];
endmodule
