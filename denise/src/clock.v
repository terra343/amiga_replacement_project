`timescale 1ps/1ps

//      ,ad8888ba,   88           ,ad8888ba,      ,ad8888ba,   88      a8P   
//     d8"'    `"8b  88          d8"'    `"8b    d8"'    `"8b  88    ,88'    
//    d8'            88         d8'        `8b  d8'            88  ,88"      
//    88             88         88          88  88             88,d88'       
//    88             88         88          88  88             8888"88,      
//    Y8,            88         Y8,        ,8P  Y8,            88P   Y8b     
//     Y8a.    .a8P  88          Y8a.    .a8P    Y8a.    .a8P  88     "88,   
//      `"Y8888Y"'   88888888888  `"Y8888Y"'      `"Y8888Y"'   88       Y8b  

module clock(
    input  c7m,   // C7M pin, PLL reference
    input  cck,   // CCK pin, sets the phase

    output c56m,  // 56 MHz: the only real clock

    output ccki,  // levels, 16 steps per CCK, see the
    output cckqi, // waveforms at the end
    output c7mi,  // 
    output cdaci, // 
    output c14i,  // 
    output c28i,  // 

    output cck_e, // one c56m wide enables, each before
    output cckq_e,// an edge of its level
    output c7m_e, // 
    output cdac_e,// 
    output c14m_e // 
  );

  //////////////////////////////////////////////////////
  // PLL that generates 56 MHz clock from 7 MHz       //
  //                                                  //
  // Note that the iCE40HX specification states that  //
  // the minimum PLL speed is ~10MHz, the actual      //
  // lower bound is closer to 4.125MHz. The actual    //
  // constraint is that the internal Fvco sits        //
  // between 533 and 1066MHz.                         //
  //                                                  //
  //////////////////////////////////////////////////////

  //wire c56m;

  `ifdef SIM
  reg c56m = 0;
  always #8.928 c56m = ~c56m; // example 56MHz
  `else
  /* verilator lint_off UNDRIVEN */
  /* verilator lint_off PINMISSING */
  SB_PLL40_CORE #(
      .FEEDBACK_PATH("SIMPLE"),
      .DIVR(4'b0000),
      .DIVF(7'b1111111), // x128
      .DIVQ(3'b100),     // /16 = x8
      .FILTER_RANGE(3'b001)
  ) pll_inst (
      .REFERENCECLK (c7m),
      .PLLOUTGLOBAL (c56m),
      .RESETB       (1'b1),
      .BYPASS       (1'b0)
  );
  /* verilator lint_on UNDRIVEN */
  /* verilator lint_on PINMISSING */
  `endif

  //////////////////////////////////////////////////////
  // Phase lock to the CCK pin                        //
  //                                                  //
  // The PLL can start on any of the 16 edges in a    //
  // CCK, so the count is set from the pin.  A rise   //
  // of the pin is seen here three edges later, and   //
  // that has to be phase 12.  Then, in ticks of      //
  // 17.6 ns after the pin edge (u = 0..1 is where    //
  // the PLL put its edges, fixed after lock):        //
  //                                                  //
  //   phase 14   RGA taken       4+u after the rise  //
  //   phase 8    D taken         6+u after the fall  //
  //              (Agnus holds it from 5.2 to 8)      //
  //   phase 0/8  joystick mux    6+u after rise/fall //
  //                                                  //
  // The pin may move across a clock edge, so one     //
  // phase late is accepted too.  Four bad rises in a //
  // row, and the count is set again.                 //
  //////////////////////////////////////////////////////
  reg [2:0] cck_sr = 3'b000;
  reg [1:0] misses = 2'd3;                    // not locked: take the first rise
  reg [3:0] phase = 4'd0;
  wire cck_up = cck_sr[1] & ~cck_sr[2];
  wire in_step = (phase == 4'd12) | (phase == 4'd13);
  wire resync = cck_up & ~in_step & (misses == 2'd3);
  always @(posedge c56m) begin
      cck_sr <= {cck_sr[1:0], cck};
      if (cck_up) misses <= (in_step | resync) ? 2'd0 : misses + 2'd1;
      phase <= resync ? 4'd13 : phase + 4'd1;
  end

  // The internal clocks below are regenerated from the phase.
  // They are not the pins: the CCK pin rises 2+u ticks before
  // the end of phase 12 and falls the same before the end of
  // phase 4, so ccki leads it.
  //          _   _   _   _   _   _   _   _ 
  // c28i  |_| |_| |_| |_| |_| |_| |_| |_| |  phase[0]
  //            ___     ___     ___     ___ 
  // c14i  |___|   |___|   |___|   |___|   |  phase[1]
  //                _______         _______ 
  // c7mi  |_______|       |_______|       |  phase[2]
  //                        _______________ 
  // ccki  |_______________|               |  phase[3]
  //
  //        0 1 2 3 4 5 6 7 8 9 A B C D E F   phase (hex)

  // ================================================
  // Internal "clock aliases"
  // Use for latches ONLY, do not use as clocks
  // ================================================
  assign ccki  = (phase[3]);
  assign cckqi = (phase[3:0] > 4'h3) && (phase[3:0] < 4'hC);
  assign c7mi  = (phase[2]);
  assign cdaci = (phase[2:0] > 3'h1) && (phase[2:0] < 6'h6);
  assign c14i  = (phase[1]);
  assign c28i  = (phase[0]);

  // ================================================
  // Frequency-equivalent strobes
  // Use for conditionals ONLY, do not use as clocks
  // ================================================
  assign cck_e  = (phase[2:0] == 3'd0);
  assign cckq_e = (phase[2:0] == 3'd4);
  assign c7m_e  = (phase[1:0] == 2'd0);
  assign cdac_e = (phase[1:0] == 2'd2);
  assign c14m_e = (phase[0]   == 1'd0);

endmodule
