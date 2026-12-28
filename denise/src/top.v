// Copyright 2011, 2012 Frederic Requin
// Copyright 2024, 2025 Renee Cousins, The Buffee project, Inc
//
// See README.md for details

module top(
    // Denise pins (8362R8 / 8373R4)
    input         M1H,
    input         M0H,

    input   [8:1] RGA,


    output  [3:0] RED,
    output  [3:0] GRN,
    output  [3:0] BLU,

    output        BURST_n, // Composite colour burst
    output        ZD_n,    // Transparency signal (genlock)

    input         CSYNC_n, // pin 32: 8373 CBL# (Agnus CSY pin; composite blank with BEAMCON0 CSBLANK)
    input         CDAC_n,
    input         C7M,
    input         CCK,

    input         M0V,
    input         M1V,

    inout  [15:0] DB
  );

  wire clk_56m;
  
  wire ccki;
  wire cckqi;
  wire c7mi;
  wire cdaci;
  wire c14i;
  wire c28i;
  wire cck_e;
  wire cckq_e;
  wire c7m_e;
  wire cdac_e;
  wire c14m_e;

  clock clock(
    .c7m(C7M),
    .cck(CCK),

    .c56m(clk_56m),

    .ccki(ccki),
    .cckqi(cckqi),
    .c7mi(c7mi),
    .cdaci(cdaci),
    .c14i(c14i),
    .c28i(c28i),
    
    .cck_e(cck_e),
    .cckq_e(cckq_e),
    .c7m_e(c7m_e),
    .cdac_e(cdac_e),
    .c14m_e(c14m_e)
  );  
  
  // ================================================
  // Clock Domain Crossing
  // ================================================

  wire [15:0] w_dbo_d;
  wire [15:0] w_dbo_d_en;

  // The 56 MHz clock is locked to C7M and its phase to CCK (clock.v), so the
  // bus is synchronous: denise takes RGA and D straight from the pins, once per
  // CCK, in the middle of the time Agnus holds them.
  wire  [8:1] w_rga = RGA;
  wire [15:0] w_dbi = DB;

  // The chip takes CBL# at the rise of C7M; denise reads it seven clocks later
  reg [6:0] r_cbl = 7'h7f;
  always @(posedge clk_56m) r_cbl <= {r_cbl[5:0], CSYNC_n};

  // Reads: like the chip, drive D only while the CCK pin is low
  genvar gi;
  generate for (gi = 0; gi < 16; gi = gi + 1) begin : g_db
    assign DB[gi] = (w_dbo_d_en[gi] & ~CCK) ? w_dbo_d[gi] : 1'bz;
  end endgenerate

  // Video output (to Amber)
  wire [3:0] w_red;
  wire [3:0] w_green;
  wire [3:0] w_blue;
  wire       w_zd;
  wire       w_burst;

  denise #(
      // Config
      .cfg_ecs(1'b1),
      .cfg_a1k(1'b0)
  ) denise (
      // Clock (actual)
      .clk(clk_56m),

      // Clock levels
      .cck(ccki),
      .cckq(cckqi),
      .c7m(c7mi),
      .cdac(cdaci),
      .c14m(c14i),
      .c28m(c28i),    

      // Clock edges
      .cck_e(cck_e),
      .cckq_e(cckq_e),
      .cdac_e(cdac_e),
      .c7m_e(c7m_e),
      .c14m_e(c14m_e),

      // Mouse/Joystick
      .m0h(M0H),
      .m0v(M0V),
      .m1h(M1H),
      .m1v(M1V),

      // External blank (8373 CBL#, pin 32), used when BPLCON3 EXTBLKEN is set
      .cbl_n(r_cbl[6]),

      // Bus Input/Output
      .rga(w_rga),
      .db_in(w_dbi),
      .db_out(w_dbo_d),
      .db_oen(w_dbo_d_en),

      // Video Output
      .red(w_red),
      .green(w_green),
      .blue(w_blue),
      .zd(w_zd),
      .burst(w_burst)
  );

  assign RED = w_red;
  assign GRN = w_green;
  assign BLU = w_blue;
  assign ZD_n = w_zd;
  assign BURST_n = ~w_burst;   // denise.burst is active high (8373: BST# = ~(BURST & COLOR))

endmodule
