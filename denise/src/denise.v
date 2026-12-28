// Copyright 2011, 2012 Frederic Requin
// Copyright 2024, 2025 Renee Cousins, The Buffee project, Inc
//  
// See README.md for details

module denise #(
    // Configuration
    parameter cfg_aga = 1'b0,  // Enable AGA-specific features
    parameter cfg_ecs = 1'b1,  // Enable ECS-specific features
    parameter cfg_a1k = 1'b0   // Normal mode(0), A1000 mode(1)
  ) (
    // Main clock
    input clk,        // Master clock, 56 MHz (8 per C7M)

    // Internal "clock aliases"
    input cck,        // CCK clock
    input cckq,       // CCK quadrature clock
    input c7m,        // 7MHz clock
    input cdac,       // 7MHz quadrature clock
    input c14m,       // 14MHz clock
    input c28m,       // 28MHz clock

    // Clock edges (enables, one 56 MHz clock wide)
    input cck_e,   // CCK edge
    input cckq_e,  // CCKQ edge
    input cdac_e,  // CDAC edge
    input c7m_e,
    input c14m_e,

    // Mouse/Joystick
    input m0h,
    input m0v,
    input m1h,
    input m1v,

    // External blank (8373 CBL# pad, active low), used when BPLCON3 EXTBLKEN is set
    input cbl_n,

    // Busses
    input  [ 8:1] rga,     // RGA bus
    input  [15:0] db_in,   // Data bus input
    output [15:0] db_out,  // Data bus output
    output [15:0] db_oen,  // Data bus output enable, per bit

    // Video output
    output     [3:0] red,      // Red component output
    output     [3:0] green,    // Green component output
    output     [3:0] blue,     // Blue component output
    output           zd,       // Genlock
    output           burst     // Composite color burst
  );

  // Commodore loved puns; WEN is *when* we ought to do one of two things
  // from the external bus world (wen1 is only used by the older pipeline below)
  reg wen1, wen2;
  always @(posedge clk) begin
    if (c7m_e && !c7m) begin
      wen1 <=  cck;
      wen2 <= ~cck;
    end
  end
  
  // JOYxDAT registers
  reg [15:0] r_JOY0DAT;
  reg [15:0] r_JOY1DAT;
  wire [15:0] r_db_in = db_in;   // good from 50 ns before CCK rises: used straight from the pins at the write edge
  reg [8:1] r_rga_in;

  // JOYTEST loads all four counters with the data on the bus
  quad m0v_quad(clk, cck, cck_e, w_wregs_joyw_en, r_db_in[15:8], m0v, r_JOY0DAT[15:8]);
  quad m0h_quad(clk, cck, cck_e, w_wregs_joyw_en, r_db_in[7:0] , m0h, r_JOY0DAT[7:0] );
  quad m1v_quad(clk, cck, cck_e, w_wregs_joyw_en, r_db_in[15:8], m1v, r_JOY1DAT[15:8]);
  quad m1h_quad(clk, cck, cck_e, w_wregs_joyw_en, r_db_in[7:0] , m1h, r_JOY1DAT[7:0] );

  // CLXCON register
  reg   [3:0] r_ENSP;
  reg   [5:0] r_ENBP;
  reg   [5:0] r_MVBP;

  // CLXDAT register
  reg  [14:0] r_CLXDAT;
  wire [14:0] w_CLXDAT;
  wire [14:0] w_clxdat_rd;   // what a CLXDAT read returns

  // BPLCON0 register
  reg         r_HIRES;  // High resolution (640*200/640*400 interlace)
  reg   [3:0] r_BPU;    // Bit plane use code 0000-1000
  reg         r_HOMOD;  // Hold and modify mode
  reg         r_DBLPF;  // Double playfield (PFI=odd FP2= even bit planes)
  reg         r_COLOR;  // Enables color burst output signal
  reg         r_GAUD;   // Genlock audio enable
  reg         r_UHRES;  // Enables the UHRES pointers (for 1k*1k) 
  reg         r_SHRES;  // Super hi-res mode (35ns pixel width)
  reg         r_BYPASS; // Bypass color table and 8 bit wide data appear on R(7:0)
  reg         r_ECSENA; // When low (default), select bits in BPLCON3 are disabled

  // BPLCON1 register
  reg   [3:0] r_PF1H;
  reg   [3:0] r_PF2H;

  // BPLCON2 register
  reg   [2:0] r_ZDBPSEL;    // Bitplane Key
  reg         r_ZDBPEN;     // Use Bitplane Key
  reg         r_ZDCTEN;     // Use Color Key
  reg         r_KILLEHB;    // Kill halfbrite  
  reg         r_PF2PRI;     // Flip Playfield priority
  reg   [2:0] r_PF2P;       // Playfield 2 priority vs sprites
  reg   [2:0] r_PF1P;       // Playfield 1 priority vs sprites

  // BPLCON3 register
  reg   [2:0] r_SPR_RES;
  reg         r_BRDRBLNK;
  reg         r_BRDNTRAN;
  reg         r_EXTBLKEN;       // BPLCON3 bit 0: blank from the CBL# pin
  reg         r_ZDCLKEN;        // BPLCON3 bit 2: ZD carries a 14 MHz clock

  // BPLDAT registers
  reg   [15:0] r_BPLxDAT [0:5]; // Register written to by DMA
  reg   [15:0] r_BPLxTMP [0:5]; // Load into temporary when BPL 1 written (older pipeline)
  reg   [19:0] r_BPLxSHF [0:5]; // Load into shifters when HPOS=PFxH, extra bits for LOL (older pipeline)

  // COLORxx registers
  reg   [11:0] r_COLORxx_lo [0:15]; // COLOR00-COLOR15
  reg   [11:0] r_COLORxx_hi [0:15]; // COLOR16-COLOR31
  reg          r_COLOR_KEY  [0:31];
  reg          r_COLOR_KEY2 [0:31]; // bit 14: the second genlock key bit, used by SHRES p2/p3

  // DIWSTRT, DIWSTOP and DIWHIGH (DIsplay Window) regisers
  reg    [8:0] r_HDIWSTRT;
  reg    [8:0] r_HDIWSTOP;
  reg          r_h8strt, r_h8stop; // the DIWHIGH H8 bits alone

  // HBSTRT, HBSTOP (Horizontal Blank) registers
  reg   [10:0] r_HBSTRT;
  reg   [10:0] r_HBSTOP;

  // Sprite Registers  
  reg          r_SPRxATT  [0:7];
  reg    [3:0] r_SPRC4;          // 8373 SPRxCTL bit 4, sprites 0-3 only (S0C4-S3C4)
  reg   [10:0] r_SPRxHPOS [0:7];
  reg   [15:0] r_SPRxDATA [0:7];
  reg   [15:0] r_SPRxDATB [0:7];

  // Internal ECS Registers
  // wire        c28m = cck_e | cckq_e | cdac_e;
  reg [10:0]  r_rhpos;                  // hpos counter in shres pixels (older pipeline; ecs8373.v has its own)

  wire [8:0]  r_hpos   = r_rhpos[10:2]; // horizontal position counter (lores pixels)
  reg  [8:0]  r_hnet   = 9'd1;          // the 8373's H, for the DIW compares
  wire [1:0]  r_shhpos = r_rhpos[1:0];  // hires and superhires position counter

  reg         r_armed   [0:7];
  reg         r_enabled [0:7];
  reg         r_vblank;         // in vertical blank
  reg         r_vblank_p;       // previous sample of vblank 
  reg         r_hblank;         // in horizontal blank
  reg         r_cblank;         // in either blank
  // reg         r_hwin_ena;       // horizontal window
  reg         r_longstr = 1'b0;      // 8373 LONGSTR: STRLONG seen (until STRHOR, STREQU or STRVBL)
  reg         r_lstr = 1'b0;      // 8373 LSTR: LONGSTR taken in blank; output 1 lp later
  
  // Reads are combinational from the latched RGA; top.v drives the pins while CCK is low
  assign db_out = w_rregs_joy0_en ? r_JOY0DAT        :
                  w_rregs_joy1_en ? r_JOY1DAT        :
                  w_rregs_clx_en  ? {1'b1, w_clxdat_rd} :   // bit 15 has no source in the chip, reads 1
                                    16'hFFFC;           // DENISEID: only D0/D1 are pulled low

  // Any read enables all 16 pads (8373 RD -> OED_n). The OCS Denise has no DENISEID and leaves D alone.
  assign db_oen = {16{w_rregs_joy0_en | w_rregs_joy1_en | w_rregs_clx_en | (w_rregs_id_en & cfg_ecs)}};

  //  888888ba,                                              88            8888888ba    ,ad888ba,        db         
  //  88    `"8b                                             88            88     "8b  d8"'   `"8b      d88b        
  //  88      `8b                                            88            88     ,8P d8'              d8'`8b       
  //  88       88  ,adPPYba,  ,adPPYba,  ,adPPYba,   ,adPPYb,88  ,adPPYba, 88aaaaa8P' 88              d8'  `8b      
  //  88       88 a8P_____88 a8"     "" a8"     "8a a8"    `Y88 a8P_____88 88"""88'   88     88888   d8YaaaaY8b     
  //  88       8P 8PP""""""" 8b         8b       d8 8b       88 8PP""""""" 88   `8b   Y8,       88  d8""""""""8b    
  //  88    .a8P  "8b,   ,aa "8a,   ,aa "8a,   ,a8" "8a,   ,d88 "8b,   ,aa 88    `8b   Y8a.   .a88 d8'        `8b   
  //  888888Y"'    `"Ybbd8"'  `"Ybbd8"'  `"YbbdP"'   `"8bbdP"Y8  `"Ybbd8"' 88     `8b   `"Y8888P" d8'          `8b  
                                           
  // Comparators
  wire w_rregs_joy0_en  = (r_rga_in[8:1] == 8'b0_0000_101);  // JOYxDAT  : $00A
  wire w_rregs_joy1_en  = (r_rga_in[8:1] == 8'b0_0000_110);  // JOYxDAT  : $00C
  wire w_rregs_clx_en   = (r_rga_in[8:1] == 8'b0_0000_111);  // CLXDAT   : $00E
  wire w_rregs_id_en    = (r_rga_in[8:1] == 8'b0_0111_110);  // DENISEID : $07C
  wire w_wregs_hpos_en  = (r_rga_in[8:1] == 8'b0_0010_110);  // VHPOSW   : $02C
  wire w_wregs_joyw_en  = (r_rga_in[8:1] == 8'b0_0011_011);  // JOYTEST  : $036
  wire w_wregs_str_en   = (r_rga_in[8:3] == 6'b000111);      // Strobes  : $038 - $03E
                                                             // $038 STREQU
                                                             // $03A STRVBL
                                                             // $03C STRHOR
                                                             // $03E STRLONG
  // H counter clear (8373 HC_CLR): STREQU, STRVBL, STRHOR. STRLONG only sets LONGSTR (Agnus sends
  // it in the line's second refresh slot, after the STRHOR in the first).
  wire w_hclr = w_wregs_str_en && (r_rga_in[2:1] != 2'b11);

  wire w_wregs_diwb_en  = (r_rga_in[8:1] == 8'b0_1000_111);  // DIWSTRT  : $08E
  wire w_wregs_diwe_en  = (r_rga_in[8:1] == 8'b0_1001_000);  // DIWSTOP  : $090
  wire w_wregs_clxc_en  = (r_rga_in[8:1] == 8'b0_1001_100);  // CLXCON   : $098
  wire w_wregs_ctl_en   = (r_rga_in[8:3] == 6'b100000);      // BPLCONx  : $100 - $106
  wire w_wregs_bpl_en   = (r_rga_in[8:4] == 5'b10001);       // BPLDAT   : $110 - $11E
  wire w_wregs_bpl_load = (r_rga_in[8:1] == 8'b1_0001_000);  // BPLDAT   : $110
  wire w_wregs_spr_en   = (r_rga_in[8:6] == 3'b101);         // Sprites  : $140 - $17E
  wire w_wregs_clut_en  = (r_rga_in[8:6] == 3'b110);         // Color    : $180 - $1BE
  wire w_wregs_diwh_en  = (r_rga_in[8:1] == 8'b1_1110_010);  // DIWHIGH  : $1E4

  localparam [2:0] CLW_DLY = 3'd4;
  reg  [2:0]  r_clw_cnt = 3'd0;
  reg  [4:0]  r_clw_a;
  reg  [13:0] r_clw_d;
  always @(posedge clk) begin
    
    // Latch RGA bits
    // RGA is good from 40 ns after CCK rises to 10 ns after it falls (Agnus 390544); phase 14 is
    // 4-5 ticks (56 MHz) after the rise, the write or read it selects is the next CCK low.
    if (cdac_e & cck & c7m) r_rga_in <= rga;

    // older pipeline: colour RAM writes land CLW_DLY 28 MHz ticks after the bus write (against the
    // pixels, see VID_DLY). ecs8373.v has its own colour RAM.
    if (c28m && r_clw_cnt != 3'd0) begin
      r_clw_cnt <= r_clw_cnt - 3'd1;
      if (r_clw_cnt == 3'd1) begin
        r_COLOR_KEY[r_clw_a]  <= r_clw_d[13];
        r_COLOR_KEY2[r_clw_a] <= r_clw_d[12];
        if (r_clw_a[4]) r_COLORxx_hi[r_clw_a[3:0]] <= r_clw_d[11:0];
        else            r_COLORxx_lo[r_clw_a[3:0]] <= r_clw_d[11:0];
      end
    end

    if (cck_e & cck) begin
      if (w_wregs_str_en) begin
        if ((r_rga_in[2:1] == 2'b11) && cfg_ecs) begin
          r_longstr <= 1'b1;
        end else begin
          // 8373 (IC12504): STREQU/STRVBL start vertical blank and STRHOR ends it (the line's
          // blank then ends at hblank end as usual). All three clear LONGSTR.
          if (r_rga_in[2:1] != 2'b11) begin
            r_vblank  <= !r_rga_in[2];
            r_longstr <= 1'b0;
          end
        end
      end 

      if (w_wregs_spr_en) begin
        case (r_rga_in[2:1])
          2'b00 : begin 
            // SPRxPOS register
            r_SPRxHPOS[r_rga_in[5:3]][10:3] <= r_db_in[7:0];
          end
          2'b01 : begin 
            // SPRxCTL register
            r_SPRxATT[r_rga_in[5:3]]       <= r_db_in[7];
            if (!r_rga_in[5]) r_SPRC4[r_rga_in[4:3]] <= r_db_in[4] && cfg_ecs && !cfg_aga;
            //  superhires position
            r_SPRxHPOS[r_rga_in[5:3]][1:0] <= r_db_in[4:3] & {2{cfg_aga}}; // AGA SH1/SH10 (the 8373 latches SH0 only)
            r_SPRxHPOS[r_rga_in[5:3]][2]   <= r_db_in[0];
            r_armed[r_rga_in[5:3]]         <= 0;
          end
          2'b10 : begin 
            // SPRxDATA register
            r_SPRxDATA[r_rga_in[5:3]]      <= r_db_in[15:0];
            r_armed[r_rga_in[5:3]]         <= 1;
          end
          2'b11 : begin 
            // SPRxDATB register
            r_SPRxDATB[r_rga_in[5:3]]      <= r_db_in[15:0];
          end
        endcase
      end

      if (w_wregs_clxc_en) begin
        r_ENSP   <= r_db_in[15:12];
        r_ENBP   <= r_db_in[11:6];
        r_MVBP   <= r_db_in[5:0];
      end

      if (w_wregs_ctl_en) begin
        case (r_rga_in[2:1])
        // BPLCON0
        2'b00 : begin
          r_HIRES    <= r_db_in[15] && !(r_db_in[6] && cfg_ecs); // HIRES+SHRES: SHRES wins (Lisa pfscmp: hires terms gated by ~shres)
          r_BPU      <= { r_db_in[4] && cfg_aga, r_db_in[14:12] };
          r_HOMOD    <= r_db_in[11];
          r_DBLPF    <= r_db_in[10];
          r_SHRES    <= r_db_in[6]     && cfg_ecs;
          r_ECSENA   <= r_db_in[0]     && cfg_ecs;
          r_GAUD     <= r_db_in[8];
          r_COLOR    <= r_db_in[9];
          end
        // BPLCON1
        2'b01 : begin
          r_PF1H     <= r_db_in[3:0]; // {r_db_in[11:10], r_db_in[3:0]}  <- AGA 64-pixel shifts
          r_PF2H     <= r_db_in[7:4]; // {r_db_in[15:14], r_db_in[7:4]}  <- AGA 64-pixel shifts
          end
        // BPLCON2
        2'b10 : begin
          r_ZDBPSEL  <= r_db_in[14:12] & {3{cfg_ecs}};
          r_ZDBPEN   <= r_db_in[11]    && cfg_ecs;
          r_ZDCTEN   <= r_db_in[10]    && cfg_ecs;
          r_KILLEHB  <= r_db_in[9]     && cfg_ecs;
          r_PF2PRI   <= r_db_in[6];
          r_PF2P     <= r_db_in[5:3];
          r_PF1P     <= r_db_in[2:0];
          end
        // BPLCON3
        2'b11 : begin
          r_SPR_RES  <= r_db_in[7:6]    & {2{cfg_aga}}; // the 8373 has no SPRES latches
          r_BRDRBLNK <= r_db_in[5]     && cfg_ecs;
          r_BRDNTRAN <= r_db_in[4]     && cfg_ecs;
          r_ZDCLKEN  <= r_db_in[2]     && cfg_ecs;
          r_EXTBLKEN <= r_db_in[0]     && cfg_ecs;
          end
        endcase
      end

      if (w_wregs_clut_en) begin
        r_clw_a   <= r_rga_in[5:1];
        r_clw_d   <= {r_db_in[15:14], r_db_in[11:0]};
        r_clw_cnt <= CLW_DLY;
      end

      if (w_wregs_diwb_en) begin
        r_HBSTRT <= {r_db_in[7:0], r_db_in[10:8] & {3{cfg_ecs}}};
      end
      if (w_wregs_diwe_en) begin
        r_HBSTOP <= {r_db_in[7:0], r_db_in[10:8] & {3{cfg_ecs}}};
      end      

      // 8373 H8STR: a write to either DIWSTRT or DIWSTOP selects the OCS rule for both H8 bits
      // (start 0, stop 1) until the next DIWHIGH write
      if (w_wregs_diwb_en) begin
        r_HDIWSTRT <= {1'b0, r_db_in[7:0]};
        r_HDIWSTOP[8] <= 1'b1;
      end
      if (w_wregs_diwe_en) begin
        r_HDIWSTOP <= {1'b1, r_db_in[7:0]};
        r_HDIWSTRT[8] <= 1'b0;
      end
      if (w_wregs_diwh_en && cfg_ecs) begin
        r_h8strt <= r_db_in[5];
        r_h8stop <= r_db_in[13];
        r_HDIWSTRT[8] <= r_db_in[5];
        r_HDIWSTOP[8] <= r_db_in[13];
      end
    end
  end  

  // ------------------------------------------------------------------------------------------------
  // With cfg_aga = 0 the video path is ecs8373.v (instantiated at the end of this file). From here
  // down to that instance is the older pipeline, kept for the AGA work: it drives the pins only with
  // cfg_aga = 1 and is optimised away otherwise. Its *_DLY and MD_* values were fitted to the 8373
  // netlist when that still reset H to 0. The chip resets it to 2 (see ecs8373.v), so this pipeline is
  // still 2 lores pixels late against copper writes; to fix with the AGA work.
  // ------------------------------------------------------------------------------------------------

  //     ,ad8888ba,                                                                             
  //    d8"'    `"8b                                       ,d                                   
  //   d8'                                                 88                                   
  //   88             ,adPPYba,  88       88 8b,dPPYba,  MM88MMM  ,adPPYba, 8b,dPPYba, ,adPPYba,
  //   88            a8"     "8a 88       88 88P'   `"8a   88    a8P_____88 88P'   "Y8 I8[    ""
  //   Y8,           8b       d8 88       88 88       88   88    8PP""""""" 88          `"Y8ba, 
  //    Y8a.    .a8P "8a,   ,a8" "8a,   ,a88 88       88   88,   "8b,   ,aa 88         aa    ]8I
  //     `"Y8888Y"'   `"YbbdP"'   `"YbbdP'Y8 88       88   "Y888  `"Ybbd8"' 88         `"YbbdP"'

  // Verified inner workings
  //
  // HPOS AGA/ECS
  // [10:1] Counter 10-bit (on C14M)
  // [0]    14MHz Generated clock (C14M)
  // RESET: 10'b0000000100, H = 2 (the strobe below loads -4 lp instead, see there)
  //
  // OCS
  // [10:3] Counter 8-bit (on CCK)
  // [2]    Colour Clock (CCK)
  // [1:0]  N/A
  // RESET: 8'b00000001, H = 2
  
  // LOAD is always into HPOS [10:3]
  // RESET is triggered by one of STRHOR, STREQU or STRVBL.
  
  // Lie: Commodore HRM says VHPOS is Agnus only

  // Display enable (8373 CBD) = window AND "BPL1DAT written since blank started". It gates
  // bitplanes, sprites and the border. Both edges are lined up with the netlist: the window is
  // compared 1 lp early and "BPL1DAT seen" takes effect 7 SHRES ticks after the write, so in SHRES
  // on the group boundary (the chip latches CBD per C7M).
  reg r_vwin_ena_;
  reg r_hwin_ena_;
  localparam VWIN_DLY = 7;
  reg [VWIN_DLY:0] r_vwin_sr;
  wire r_hwin_ena = r_vwin_sr[VWIN_DLY] & r_hwin_ena_;
  // reg r_cburst;

  always @(posedge clk) begin
    r_rhpos[0] <= ~c14m;
    if (c14m_e && ~c14m) begin
      // Fitted to H = 0 in the second half of slot s+2 for a strobe in slot s, H = 1 at the start of
      // s+3 (the chip is 2 further on, see above). Loading -4 lp here (held through the strobe's CCK) lines H up from there on, so the
      // BPL1DAT arm meets the same H compare as in the chip (SHRES loaded 4 lp late otherwise).
      if (cck_e && cck && w_hclr)
        r_rhpos[10:1] <= 10'd1016;
      else if (cck_e && cck && w_wregs_hpos_en)
        r_rhpos[10:1] <= { db_in[7:0], 2'b00 };
      else
        r_rhpos[10:1] <= r_rhpos[10:1] + 1;
      // r_hnet: the chip's H (= r_hpos + 1), which keeps counting through the strobe's -4 lp
      // and wraps to 0 where r_hpos reaches 511, so a DIW compare at H $1C1-$1C5 still happens
      if (cck_e && cck && w_wregs_hpos_en)
        r_hnet <= { db_in[7:0], 1'b1 };
      else if (r_rhpos[1])
        r_hnet <= (r_hpos == 9'd510 && !(cck_e && cck && w_hclr)) ? 9'd0 : r_hnet + 9'd1;
    end
  end

  // Blank source (8373 n_IC12229_B_I1): STOPDIW, or with EXTBLKEN (latched on CAS1 as EBKE) the
  // CBL# pad through C7M latches (CBL1) and a 5-stage C7M10/20 shift (CBL2). Its rising edge
  // (1 C7M wide) clears "BPL1DAT seen", so in vertical blank (STOPDIW held) it is not cleared.
  localparam CBL_DLY = 7;     // lp from the pin (the 8373's 7 C7M stages: 2 latch pairs + CBL2's 5)
  localparam CBL_PH  = 2'd1;  // r_rhpos phase the pin is sampled at (first tick of the lp)
  reg r_ebke = 1'b0;          // EXTBLKEN as the source switch sees it, taken once per lp
  localparam BLKE_K  = 6;     // edge tap: puts the STOPDIW edge at H = $30
  reg [CBL_DLY-1:0] r_cbl_sr;
  reg [BLKE_K+4:0] r_blk_hist;
  // (LSTR takes one C7M stage out of the pad path, IC12719)
  wire w_blk_src  = r_ebke ? (r_lstr ? r_cbl_sr[CBL_DLY-2] : r_cbl_sr[CBL_DLY-1]) : r_hblank;
  wire w_blk_edge = r_blk_hist[BLKE_K] & ~r_blk_hist[BLKE_K+4];
  always @(posedge clk) begin
    if (c28m) begin
      if (r_rhpos[1:0] == CBL_PH) begin
        r_cbl_sr <= {r_cbl_sr[CBL_DLY-2:0], ~cbl_n};
        r_ebke <= r_EXTBLKEN && r_ECSENA;
      end
      r_blk_hist <= {r_blk_hist[BLKE_K+3:0], w_blk_src};
    end
  end

  // diwcmp
  always @(posedge clk) begin
    if (c28m) begin
      r_vwin_sr <= {r_vwin_sr[VWIN_DLY-1:0], r_vwin_ena_};
      if (w_blk_edge)                r_vwin_ena_ <= 1'b0; // 8373: cleared as blank starts
      else if (w_wregs_bpl_load)     r_vwin_ena_ <= 1'b1; // 8373: BPL1DAT only
      if (r_hnet == r_HDIWSTRT)      r_hwin_ena_ <= 1'b1;
      else if (r_hnet == r_HDIWSTOP) r_hwin_ena_ <= 1'b0;
    end
  end

  // blkcmp
  always @(posedge clk) begin
    if (c28m) begin
      // 8373: fixed decodes, blank from H = $30 to H = $7D (lores pixels); in vertical blank it
      // does not end. (HBSTRT/HBSTOP are AGA work in progress.)
      // (compared 2 lp early: this pipeline to the pins is 2 lp longer than the chip's)
      if (r_hpos == 9'h030 - 9'd2) r_hblank <= 1'b1;
      else if (r_hpos == 9'h07D - 9'd2 && !r_vblank) r_hblank <= 1'b0;
      if (cfg_aga) begin
        if (r_rhpos == r_HBSTRT) r_hblank <= 1'b1;
        if (r_hpos  == r_HBSTOP[8:0]) r_hblank <= 1'b0;
      end
    end
  end

  // brscmp
  reg r_bst_on, r_bst_off;
  always @(posedge clk) begin
    if (c28m) begin
      // colour burst window: 8373 HCMP1 (H = $040) sets, HCMP2 (H = $072) clears the VBLSTR latch
      r_bst_on <=  (r_hpos == 9'h040);        // Colour burst start
      r_bst_off <= (r_hpos == 9'h072);        // Colour burst stop

      r_vblank_p <= r_vblank;
      r_cblank   <= w_blk_src;

    end
  end

  // bstcmp
  // bwin: the H window; ben: set by STRVBL, cleared by STREQU (8373 VBLSTR latches). Flops with
  // the next state used at once, as the transparent latches they replace.
  reg r_bst_h = 1'b0, r_bst_v = 1'b0;
  wire w_bst_h = r_bst_off ? 1'b0 : r_bst_on ? 1'b1 : r_bst_h;
  wire w_bst_v  = (wen1 && w_wregs_str_en && r_rga_in[2:1] == 2'b00) ? 1'b0 :
              (wen1 && w_wregs_str_en && r_rga_in[2:1] == 2'b01) ? 1'b1 : r_bst_v;

  reg r_cburst;
  always @(posedge clk) begin
    r_bst_h   <= w_bst_h;
    r_bst_v    <= w_bst_v;
    r_cburst <= w_bst_h && w_bst_v && r_COLOR;   // burst active (8373 BURST & COLOR; the pin BST# is its inverse)
  end

  // Bitplane decoder (async)
  wire [7:0] r_bpl_ena =
    (r_BPU == 3'd0) ? 8'b00000000 :
    (r_BPU == 3'd1) ? 8'b00000001 :
    (r_BPU == 3'd2) ? 8'b00000011 :
    (r_BPU == 3'd3) ? 8'b00000111 :
    (r_BPU == 3'd4) ? 8'b00001111 :
    (r_BPU == 3'd5) ? 8'b00011111 :
    (r_BPU == 3'd6) ? 8'b00111111 :
    (r_BPU == 3'd7) ? 8'b01111111 :
                      8'b11111111 ; // 1xxx all 8bpp
   
  // BPLCON0 HIRES/SHRES as each stage sees it. In the 8373 S_HRES (BPLCON0 latched again on CAS1)
  // reaches every stage at once; this pipeline's stages sit at other pipeline depths, so each takes the mode
  // MD_x 28 MHz ticks late to switch on the same pixel as the chip's stage (a mid-line switch is
  // staggered over the pipeline, as in the chip).
`ifndef MD_PCLK
  `define MD_PCLK 0
`endif
`ifndef MD_DMASK
  `define MD_DMASK 0
`endif
`ifndef MD_SPR
  `define MD_SPR 0
`endif
`ifndef MD_VID
  `define MD_VID 0
`endif
`ifndef MD_PIX
  `define MD_PIX 0
`endif
`ifndef MD_OUT
  `define MD_OUT 0
`endif
  localparam MD_PCLK = `MD_PCLK, MD_DMASK = `MD_DMASK, MD_SPR = `MD_SPR, MD_VID = `MD_VID, MD_PIX = `MD_PIX, MD_OUT = `MD_OUT;
  reg  [31:0] r_mode_sr = 32'd0;   // {HIRES, SHRES} per 28 MHz tick, newest in [1:0]
  always @(posedge clk) if (c28m) r_mode_sr <= {r_mode_sr[29:0], r_HIRES, r_SHRES};
  wire [33:0] w_mode_all = {r_mode_sr, r_HIRES, r_SHRES};
  wire [1:0] w_md_pclk  = w_mode_all[2*MD_PCLK  +: 2];
  wire [1:0] w_md_dmask = w_mode_all[2*MD_DMASK +: 2];
  wire [1:0] w_md_spr   = w_mode_all[2*MD_SPR   +: 2];
  wire [1:0] w_md_vid   = w_mode_all[2*MD_VID   +: 2];
  wire [1:0] w_md_pix   = w_mode_all[2*MD_PIX   +: 2];
  wire [1:0] w_md_out   = w_mode_all[2*MD_OUT   +: 2];
  wire w_pixel_clk = (cck_e) || (cckq_e && (w_md_pclk[1] || w_md_pclk[0])) || (cdac_e && w_md_pclk[0]);
  // every SHRES pixel, on the same 56 MHz phase as w_pixel_clk (sprites can start on any SHRES pixel)
  wire w_shres_clk = cck_e || cckq_e || cdac_e;
  // the output stage's strobes, one 28 MHz tick (2 clk) later (see VID_DLY)
  reg  [1:0] r_pclk_d = 2'b00, r_cckq_d = 2'b00;
  always @(posedge clk) begin
    r_pclk_d <= {r_pclk_d[0], w_pixel_clk};
    r_cckq_d <= {r_cckq_d[0], cckq_e};
  end
  wire w_pixel_clk_o = r_pclk_d[1];
  wire w_cckq_o      = r_cckq_d[1];

  //    88888888ba  88                     88                                    
  //    88      "8b ""   ,d                88                                    
  //    88      ,8P      88                88                                    
  //    88aaaaaa8P' 88 MM88MMM 8b,dPPYba,  88 ,adPPYYba, 8b,dPPYba,   ,adPPYba,  
  //    88""""""8b, 88   88    88P'    "8a 88 ""     `Y8 88P'   `"8a a8P_____88  
  //    88      `8b 88   88    88       d8 88 ,adPPPPP88 88       88 8PP"""""""  
  //    88      a8P 88   88,   88b,   ,a8" 88 88,    ,88 88       88 "8b,   ,aa  
  //    88888888P"  88   "Y888 88`YbbdP"'  88 `"8bbdP"Y8 88       88  `"Ybbd8"'  
  //                           88                                                
  //                           88                                                
  
  // Bitplane Shifters

  // SHRES as the sprite 4-7 gate sees it (8373 S_HRES, BPLCON0 latched again on CAS1)
`ifndef SHRS_DLY_V
  `define SHRS_DLY_V 5
`endif
  localparam SHRS_DLY = `SHRS_DLY_V;  // 4-6 fit (s11_1)
  reg [SHRS_DLY:0] r_shres_sr = 0;
  always @(posedge clk) if (c28m) r_shres_sr <= {r_shres_sr[SHRS_DLY-1:0], r_SHRES};
  wire w_shres_s47 = r_shres_sr[SHRS_DLY-1];
  // 8373 shifter cells: the SHRES shift (BPL1/2_SH) reaches only planes 1/2 and the hires shift
  // (BPL3/4_SH) only planes 1-4, so in SHRES planes 3-6 and in hires planes 5/6 hold their word.
  // The SHRES shift follows S_HRES (CAS1), HRES and lores the BPLCON0 latch: a hires-to-SHRES write
  // shifts at the lores rate in between.
  wire w_sh_lores = ~w_shres_s47 && ~r_HIRES;
  wire w_bpl_shift = (w_shres_s47)
                  || (r_HIRES && (r_rhpos[0:0] == 1'b0))
                  || (w_sh_lores && (r_rhpos[1:0] == 2'b11));
  wire w_bpl_shift34 = (r_HIRES && (r_rhpos[0:0] == 1'b0)) || (w_sh_lores && (r_rhpos[1:0] == 2'b11));
  wire w_bpl_shift56 = w_sh_lores && (r_rhpos[1:0] == 2'b11);

  // BPLCON1 reaches the scroll compare PFH_DLY 28 MHz ticks after the write
  localparam PFH_DLY = 8;   // this hpos runs 1 lp ahead of the 8373's H; 8-11 are equivalent
  reg  [7:0] r_pfh_sr [1:PFH_DLY];
  integer i_pfh;
  wire [3:0] w_pf1h = r_pfh_sr[PFH_DLY][3:0];
  wire [3:0] w_pf2h = r_pfh_sr[PFH_DLY][7:4];
  reg  r_pf1_load;       // load BPL registers
  reg  r_pf2_load;       // load BPL registers
  // 8373: a BPL1DAT write arms the load compare one CCK after the write (latched on C7M1); a
  // compare in the lores pixel right after the write is missed
  localparam [1:0] TMP_DLY = 2'd3;
  reg [1:0]  r_tmp_dly = 0;
  reg [15:0] r_bpl1_pend;
  localparam [3:0] ARM_DLY = 4'd8;
  reg  [3:0] r_arm = 4'd0;

  wire [3:0] w_delaymask = (w_md_dmask[0]) ? 3 : (w_md_dmask[1]) ? 7 : 15;
  wire [4:0] w_lol_select = 5'd15;   // (long lines delay the output instead, see r_lstr)

  reg [5:0] w_bpl_bus0;
  reg [5:0] w_bpl_raw0;   // the same taps without the window gate (the 8373 ZDBPEN muxes)

  // SHRES (8373): the four pixels of a 7 MHz group are read from the plane 1/2 shifter taps at once,
  // as the group's first pixel reaches the tap. r_shr_grp = {p3,p2,p1,p0}, each {plane2,plane1}.
  // SHR_GRP is the r_rhpos[1:0] phase at which a group starts (playfield loads land on it).
  localparam [1:0] SHR_GRP = 2'd0;
  reg [7:0] r_shr_grp0;
  reg [1:0] r_shr_q0;      // quarter of the group whose pixel is on w_bpl_bus
  reg       r_shr_gbrd0;   // the group is border
  // the 8373 ZDBPEN muxes (hm0-3) per SHRES pixel: p0 B1-B6 Q15, p1 B1-B4 Q14, p2/p3 B1/B2 Q13/Q12,
  // raw shifter taps (no window gate). {p3[2:1], p2[2:1], p1[4:1], p0[6:1]}
  reg [13:0] r_shr_zg0;
  reg  [3:0] r_shr_zx0;   // SHRES held planes: {plane 6 Q15 (EHB), p1, p0 PF2 (4/6), p0 PF1 (3/5)}
  localparam [1:0] GBRD_PH = 2'd0;
  reg       r_brd10;       // border (not display enable), aligned with w_bpl_bus
  reg       r_blk10;       // blank, aligned with w_bpl_bus

  always @(posedge clk) begin
    if (cck_e & cck && w_wregs_bpl_en) begin
      case (r_rga_in[3:1])
        3'd0 : begin
          r_bpl1_pend <= r_db_in;
          r_tmp_dly <= TMP_DLY;
          r_arm <= ARM_DLY;  // the scroll compare is armed ARM_DLY 28 MHz ticks later
        end
        3'd1 : r_BPLxDAT[1] <= r_db_in;
        3'd2 : r_BPLxDAT[2] <= r_db_in;
        3'd3 : r_BPLxDAT[3] <= r_db_in;
        3'd4 : r_BPLxDAT[4] <= r_db_in;
        3'd5 : r_BPLxDAT[5] <= r_db_in;
        default:;
      endcase
    end

    // 8373: the words reach the load latches TMP_DLY 28 MHz ticks after the write, so a load still
    // pending from the previous BPL1DAT (late scroll compare) takes the previous words
    if (c28m && r_tmp_dly != 0) begin
      r_tmp_dly <= r_tmp_dly - 2'd1;
      if (r_tmp_dly == 2'd1) begin
        r_BPLxTMP[0] <= r_bpl1_pend;
        r_BPLxTMP[1] <= r_BPLxDAT[1];
        r_BPLxTMP[2] <= r_BPLxDAT[2];
        r_BPLxTMP[3] <= r_BPLxDAT[3];
        r_BPLxTMP[4] <= r_BPLxDAT[4];
        r_BPLxTMP[5] <= r_BPLxDAT[5];
      end
    end

    if (c28m) begin
      r_pfh_sr[1] <= {r_PF2H, r_PF1H};
      for (i_pfh = 2; i_pfh <= PFH_DLY; i_pfh = i_pfh + 1) r_pfh_sr[i_pfh] <= r_pfh_sr[i_pfh-1];
    end

    if (c28m && r_arm != 0) begin
      r_arm <= r_arm - 4'd1;
      if (r_arm == 4'd1) begin r_pf1_load <= 1; r_pf2_load <= 1; end
    end

    if (c28m) begin
      // The scroll compare ignores the masked bits on both sides (8373: hires uses PFxH[2:0],
      // SHRES PFxH[1:0]); comparing the full nibble never matched for hires scroll >= 8.
      if (r_pf1_load && ((r_hpos[3:0] & w_delaymask) == (w_pf1h & w_delaymask))) begin
        r_pf1_load <= 0;
        if (r_bpl_ena[0]) r_BPLxSHF[0] <= {r_BPLxSHF[0][18:15], r_BPLxTMP[0]};
        if (r_bpl_ena[2]) r_BPLxSHF[2] <= {r_BPLxSHF[2][18:15], r_BPLxTMP[2]};
        if (r_bpl_ena[4]) r_BPLxSHF[4] <= {r_BPLxSHF[4][18:15], r_BPLxTMP[4]};

      end else begin
        if (w_bpl_shift)   r_BPLxSHF[0] <= {r_BPLxSHF[0][18:0], 1'b0};
        if (w_bpl_shift34) r_BPLxSHF[2] <= {r_BPLxSHF[2][18:0], 1'b0};
        if (w_bpl_shift56) r_BPLxSHF[4] <= {r_BPLxSHF[4][18:0], 1'b0};
      end

      if (r_pf2_load && ((r_hpos[3:0] & w_delaymask) == (w_pf2h & w_delaymask))) begin
        r_pf2_load <= 0;
        if (r_bpl_ena[1]) r_BPLxSHF[1] <= {r_BPLxSHF[1][18:15], r_BPLxTMP[1]};
        if (r_bpl_ena[3]) r_BPLxSHF[3] <= {r_BPLxSHF[3][18:15], r_BPLxTMP[3]};
        if (r_bpl_ena[5]) r_BPLxSHF[5] <= {r_BPLxSHF[5][18:15], r_BPLxTMP[5]};

      end else begin
        if (w_bpl_shift)   r_BPLxSHF[1] <= {r_BPLxSHF[1][18:0], 1'b0};
        if (w_bpl_shift34) r_BPLxSHF[3] <= {r_BPLxSHF[3][18:0], 1'b0};
        if (w_bpl_shift56) r_BPLxSHF[5] <= {r_BPLxSHF[5][18:0], 1'b0};
      end

      // Bitplane Bus
      w_bpl_bus0 <= {
        r_BPLxSHF[5][w_lol_select], r_BPLxSHF[4][w_lol_select],
        r_BPLxSHF[3][w_lol_select], r_BPLxSHF[2][w_lol_select],
        r_BPLxSHF[1][w_lol_select], r_BPLxSHF[0][w_lol_select]
      } & {6{r_hwin_ena}};
      w_bpl_raw0 <= {
        r_BPLxSHF[5][w_lol_select], r_BPLxSHF[4][w_lol_select],
        r_BPLxSHF[3][w_lol_select], r_BPLxSHF[2][w_lol_select],
        r_BPLxSHF[1][w_lol_select], r_BPLxSHF[0][w_lol_select]
      };

      r_brd10 <= ~r_hwin_ena;
      r_blk10 <= r_cblank;
      r_shr_q0 <= (r_rhpos[1:0] == SHR_GRP) ? 2'd0 : r_shr_q0 + 2'd1;
      if (r_rhpos[1:0] == SHR_GRP)
        r_shr_grp0 <= {
          r_BPLxSHF[1][w_lol_select-3], r_BPLxSHF[0][w_lol_select-3],
          r_BPLxSHF[1][w_lol_select-2], r_BPLxSHF[0][w_lol_select-2],
          r_BPLxSHF[1][w_lol_select-1], r_BPLxSHF[0][w_lol_select-1],
          r_BPLxSHF[1][w_lol_select],   r_BPLxSHF[0][w_lol_select]
        } & {8{r_hwin_ena}};
      // the priority decode's "playfield present" for SHRES p0 is OR of planes 1-6 bit 15 and for
      // p1 of planes 1-4 bit 14 (8373 n_8F_T0/T2): planes 3-6, which do not shift in SHRES, count
      // with their held word (only if BPU loads them, i.e. BPU > 2, invalid for SHRES)
      if (r_rhpos[1:0] == SHR_GRP)
        r_shr_zx0 <= {r_BPLxSHF[5][w_lol_select],
                      r_BPLxSHF[3][w_lol_select-1] | r_BPLxSHF[2][w_lol_select-1],
                      r_BPLxSHF[5][w_lol_select] | r_BPLxSHF[3][w_lol_select],
                      r_BPLxSHF[4][w_lol_select] | r_BPLxSHF[2][w_lol_select]} & {4{r_hwin_ena}};
      if (r_rhpos[1:0] == GBRD_PH) r_shr_gbrd0 <= ~r_hwin_ena;
      if (r_rhpos[1:0] == SHR_GRP)
        r_shr_zg0 <= {
          r_BPLxSHF[1][w_lol_select-3], r_BPLxSHF[0][w_lol_select-3],
          r_BPLxSHF[1][w_lol_select-2], r_BPLxSHF[0][w_lol_select-2],
          r_BPLxSHF[3][w_lol_select-1], r_BPLxSHF[2][w_lol_select-1],
          r_BPLxSHF[1][w_lol_select-1], r_BPLxSHF[0][w_lol_select-1],
          r_BPLxSHF[5][w_lol_select], r_BPLxSHF[4][w_lol_select],
          r_BPLxSHF[3][w_lol_select], r_BPLxSHF[2][w_lol_select],
          r_BPLxSHF[1][w_lol_select], r_BPLxSHF[0][w_lol_select]
        };

    end
  end


  //     ad88888ba                         88                                  
  //    d8"     "8b                        ""   ,d                             
  //    Y8,                                     88                             
  //    `Y8aaaaa,   8b,dPPYba,  8b,dPPYba, 88 MM88MMM  ,adPPYba,               
  //      `"""""8b, 88P'    "8a 88P'   "Y8 88   88    a8P_____88               
  //            `8b 88       d8 88         88   88    8PP"""""""               
  //    Y8a     a8P 88b,   ,a8" 88         88   88,   "8b,   ,aa               
  //     "Y88888P"  88`YbbdP"'  88         88   "Y888  `"Ybbd8"'               
  //                88                                                         
  //                88                                                         

  // Sprite Shifters
  reg [19:0] r_SPRxSHFA [0:7];
  reg [19:0] r_SPRxSHFB [0:7];
  reg  [7:0] r_spr_lol  [0:7];

  wire w_SPR_SHRES = (r_SPR_RES == 2'b11);
  wire w_SPR_HIRES = (r_SPR_RES == 2'b10) || ((r_SPR_RES == 2'b00) && w_md_spr[0]);
  wire w_SPR_LORES = (r_SPR_RES == 2'b01) || ((r_SPR_RES == 2'b00) && ~w_md_spr[0]);

  reg [15:0] w_spr_bus0;
  reg [15:0] w_spr_cbus; // the bus collisions see: in SHRES sprites 4-7 still collide (8373)
`ifndef CLX_RAW
  `define CLX_RAW 1
`endif
  localparam CLX_RAW = `CLX_RAW;   // collisions see the sprites without the window gate (8373)
  reg  [7:0] w_spr_nxt0;  // the pixel after the one on w_spr_bus (SHRES pairs two hires pixels)
  reg [11:0] r_rhpos_lol;

  // 8373 S0C4-S3C4: the pixel taken is bit 14 one 7 MHz cycle earlier (outside SHRES: the same
  // bit as 15 except right after a load, which shows the stale bit), and in SHRES the pair is
  // (previous pixel, bit 15): the sprite is one hires pixel later
  reg  [1:0] r_c4s [0:3];  // {A, B}, sampled at each shift / load of the sprite
  wire [1:0] w_c4a [0:3];  // {A, B} shown as the first pixel
  wire [1:0] w_c4b [0:3];  // {A, B} shown as the SHRES second pixel
  genvar g_c4;
  generate for (g_c4 = 0; g_c4 < 4; g_c4 = g_c4 + 1) begin : g_sprc4
    assign w_c4a[g_c4] = r_SPRC4[g_c4] ? r_c4s[g_c4] : {r_SPRxSHFA[g_c4][15], r_SPRxSHFB[g_c4][15]};
    assign w_c4b[g_c4] = r_SPRC4[g_c4] ? {r_SPRxSHFA[g_c4][15], r_SPRxSHFB[g_c4][15]}
                                       : {r_SPRxSHFA[g_c4][14], r_SPRxSHFB[g_c4][14]};
  end endgenerate

  // 8373 SHRES: only sprites 0-3 have the paired (hires) shifters; 4-7 keep shifting at lores
  // speed, not shown but still colliding
  wire [7:0] w_spr_slow = {{4{w_md_spr[0] && (r_SPR_RES == 2'b00) && !cfg_aga}}, 4'b0000};

  // Lores sprites shift once per C7M, at the phase they started on: r_fph is the lp phase of a
  // free-running counter (r_rhpos[1] holds through a strobe's CCK, the 8373's pixel clock does not)
  reg        r_fph1 = 1'b0;
  reg  [1:0] r_fph_lol;
  reg  [1:0] r_sph [0:7];
  always @(posedge clk) if (c14m_e && ~c14m) r_fph1 <= ~r_fph1;
  integer i_spr;
  always @(posedge clk) begin
    // Sprites shift registers
    if (!c28m) begin
      // The 8373 starts a sprite at H == HSTART with no offset. +2 SHRES ticks lines the
      // registered start up with the playfield pipeline (checked against the netlist with the
      // vAmigaTS spralign replay). The shift phase below uses this same counter, so the first
      // sprite pixel is full width.
      // (on the chip's H, r_hnet, which also reaches $1C3-$1C5 before the strobe clears it)
      r_rhpos_lol <= {1'b0, {r_hnet, r_rhpos[1:0]} - 11'd2};
      r_fph_lol   <= {r_fph1, r_rhpos[0]} + 2'd2;
      for (i_spr = 0; i_spr < 8; i_spr = i_spr + 1) begin
        r_enabled[i_spr] <= r_armed[i_spr];
        if (r_enabled[i_spr] && (r_rhpos_lol == r_SPRxHPOS[i_spr])) begin
          r_sph[i_spr] <= r_fph_lol;
          r_SPRxSHFA[i_spr] <= r_SPRxDATA[i_spr];
          r_SPRxSHFB[i_spr] <= r_SPRxDATB[i_spr];
          if (i_spr < 4) r_c4s[i_spr[1:0]] <= w_md_spr[0] ? {r_SPRxSHFA[i_spr][15], r_SPRxSHFB[i_spr][15]}
                                                      : {r_SPRxSHFA[i_spr][14], r_SPRxSHFB[i_spr][14]};

        end else if((w_SPR_SHRES)
                 || (w_SPR_HIRES && !w_spr_slow[i_spr] && (r_rhpos_lol[0:0] == r_SPRxHPOS[i_spr][0:0]))
                 || ((w_SPR_LORES || w_spr_slow[i_spr]) && (r_fph_lol == r_sph[i_spr]))) begin
          
          r_SPRxSHFA[i_spr] <= {r_SPRxSHFA[i_spr][14:0], 1'b0};
          r_SPRxSHFB[i_spr] <= {r_SPRxSHFB[i_spr][14:0], 1'b0};
          if (i_spr < 4) r_c4s[i_spr[1:0]] <= w_md_spr[0] ? {r_SPRxSHFA[i_spr][15], r_SPRxSHFB[i_spr][15]}
                                                      : {r_SPRxSHFA[i_spr][14], r_SPRxSHFB[i_spr][14]};
        end
      end

      // Sprite Bus
      w_spr_bus0 <= {
        r_SPRxSHFA[7][15], r_SPRxSHFB[7][15],
        r_SPRxSHFA[6][15], r_SPRxSHFB[6][15],
        r_SPRxSHFA[5][15], r_SPRxSHFB[5][15],
        r_SPRxSHFA[4][15], r_SPRxSHFB[4][15],
        w_c4a[3], w_c4a[2], w_c4a[1], w_c4a[0]
      } & {16{r_hwin_ena}} & {{8{~w_shres_s47}}, 8'hff}; // SHRES: sprites 4-7 are not shown
      w_spr_cbus <= {
        r_SPRxSHFA[7][15], r_SPRxSHFB[7][15],
        r_SPRxSHFA[6][15], r_SPRxSHFB[6][15],
        r_SPRxSHFA[5][15], r_SPRxSHFB[5][15],
        r_SPRxSHFA[4][15], r_SPRxSHFB[4][15],
        w_c4a[3], w_c4a[2], w_c4a[1], w_c4a[0]
      } & {16{r_hwin_ena || CLX_RAW}};

      // the second-pixel lanes are the sprite 4-7 lanes (8373 SA4-7/SB4-7), switched to sprites
      // 0-3's other tap by S_HRES: around a switch they carry the other set
      w_spr_nxt0 <= (w_shres_s47 ? { w_c4b[3], w_c4b[2], w_c4b[1], w_c4b[0] }
                                 : { r_SPRxSHFA[7][15], r_SPRxSHFB[7][15], r_SPRxSHFA[6][15], r_SPRxSHFB[6][15],
                                     r_SPRxSHFA[5][15], r_SPRxSHFB[5][15], r_SPRxSHFA[4][15], r_SPRxSHFB[4][15] }) & {8{r_hwin_ena}};
    end
  end

  // Video delay: the pixel stage (planes, sprites, border/blank, SHRES group) ran ahead of the bus
  // compared with the 8373, so registers that act after it (mode, priority, colours, ZD, BRDRBLNK)
  // took effect late against the pixels. VID_DLY 28 MHz ticks line them up; the output stage's
  // pixel strobes (w_pixel_clk_o) run VID_DLY - 4 ticks later to keep their phase. Collisions use
  // stage 0.
  localparam VID_DLY = 5;
  localparam VID_W = 6 + 16 + 8 + 1 + 1 + 2 + 8 + 1 + 14 + 4 + 6;
  // hires: planes 5/6 (which hold their word, see w_bpl_shift56) reach only the first pixel of each
  // lores pixel (the 8373's second-pixel colour path takes Q14 of planes 1-4 only)
  localparam HP2_PH = 1'b0;
  wire [5:0] w_bpl_vid0 = (w_md_vid[1] && !w_md_vid[0] && r_rhpos[1] == HP2_PH) ? (w_bpl_bus0 & 6'b001111) : w_bpl_bus0;
  wire [VID_W-1:0] w_vid0 = {w_bpl_vid0, w_spr_bus0, w_spr_nxt0, r_brd10, r_blk10, r_shr_q0, r_shr_grp0, r_shr_gbrd0, r_shr_zg0, r_shr_zx0, w_bpl_raw0};
  reg  [VID_W-1:0] r_vid [1:VID_DLY];
  integer i_vid;
  always @(posedge clk) if (c28m) begin
    r_vid[1] <= w_vid0;
    for (i_vid = 2; i_vid <= VID_DLY; i_vid = i_vid + 1) r_vid[i_vid] <= r_vid[i_vid-1];
  end
  wire [5:0]  w_bpl_bus;
  wire [15:0] w_spr_bus;
  wire [7:0]  w_spr_nxt;
  wire        r_brd1, r_blk1, r_shr_gbrd;
  wire [1:0]  r_shr_q;
  wire [7:0]  r_shr_grp;
  wire [13:0] r_shr_zg;
  wire  [3:0] r_shr_zx;
  wire [5:0]  w_bpl_raw;
  assign {w_bpl_bus, w_spr_bus, w_spr_nxt, r_brd1, r_blk1, r_shr_q, r_shr_grp, r_shr_gbrd, r_shr_zg, r_shr_zx, w_bpl_raw} = r_vid[VID_DLY];

  //      ,ad8888ba,              88  88  88           88                          
  //     d8"'    `"8b             88  88  ""           ""                          
  //    d8'                       88  88                                           
  //    88             ,adPPYba,  88  88  88 ,adPPYba, 88  ,adPPYba,  8b,dPPYba,   
  //    88            a8"     "8a 88  88  88 I8[    "" 88 a8"     "8a 88P'   `"8a  
  //    Y8,           8b       d8 88  88  88  `"Y8ba,  88 8b       d8 88       88  
  //     Y8a.    .a8P "8a,   ,a8" 88  88  88 aa    ]8I 88 "8a,   ,a8" 88       88  
  //      `"Y8888Y"'   `"YbbdP"'  88  88  88 `"YbbdP"' 88  `"YbbdP"'  88       88  

  // 8373: one check per 7 MHz cycle (CB2 = CBD & C7M2) on the plane and sprite shifter outputs.
  // A plane mismatches when enabled (ENBP) and not equal to MVBP; "even" = planes 2/4/6 all match,
  // "odd" = planes 1/3/5 all match, and in single playfield the even planes must match too.
  // A sprite group is its even sprite, or its odd sprite when ENSP enables it.
  // 8373: the sprite group buses (S10C..S76C) and the plane compare (MBPA/MBPB) are C7M1 latches
  // of the raw (unwindowed) shifter outputs, so they hold the value from the end of the C7M1 half;
  // the window comes in only as CB2 = CBD & C7M2, level-sensitive through the C7M2 half. So: take
  // sprites and planes at CLXS_PH (the last step of C7M1), and set CLXDAT if CBD is on at either
  // step of C7M2 (CLXW_A, CLXW_B).
`ifndef CLXS_PH
  `define CLXS_PH 0
`endif
`ifndef CLXW_A
  `define CLXW_A 3
`endif
`ifndef CLXW_B
  `define CLXW_B 2
`endif
  localparam [1:0] CLXS_PH = `CLXS_PH, CLXW_A = `CLXW_A, CLXW_B = `CLXW_B;
  // CLXCON reaches the compare CLXC_DLY 28 MHz ticks after the write (this H runs ahead)
  localparam CLXC_DLY = 7;   // 4-10 fit (s11_7)
  reg [15:0] r_clxc_sr [1:CLXC_DLY];
  integer i_clxc;
  always @(posedge clk) if (c28m) begin
    r_clxc_sr[1] <= {r_ENSP, r_ENBP, r_MVBP};
    for (i_clxc = 2; i_clxc <= CLXC_DLY; i_clxc = i_clxc + 1) r_clxc_sr[i_clxc] <= r_clxc_sr[i_clxc-1];
  end
  wire [3:0] w_ensp = r_clxc_sr[CLXC_DLY][15:12];
  wire [5:0] w_enbp = r_clxc_sr[CLXC_DLY][11:6];
  wire [5:0] w_mvbp = r_clxc_sr[CLXC_DLY][5:0];
  reg  [15:0] r_clx_spr;  // the sprite bus held from CLXS_PH (8373 S10C..S76C)
  reg  [5:0]  r_clx_bpl;  // the raw planes held from CLXS_PH
  always @(posedge clk) if (c28m && r_rhpos[1:0] == CLXS_PH) begin
    r_clx_spr <= w_spr_cbus;
    r_clx_bpl <= w_bpl_raw0;
  end
  wire [5:0] w_bpl_mis  = (r_clx_bpl ^ w_mvbp) & w_enbp;
  wire       w_even_clx = ~(w_bpl_mis[1] | w_bpl_mis[3] | w_bpl_mis[5]);
  wire       w_odd_clx  = ~(w_bpl_mis[0] | w_bpl_mis[2] | w_bpl_mis[4]) & (w_even_clx | r_DBLPF);
  wire [3:0] w_spr_clx;
  genvar g_clx;
  generate for (g_clx = 0; g_clx < 4; g_clx = g_clx + 1) begin : g_clxgrp
    assign w_spr_clx[g_clx] = (|r_clx_spr[4*g_clx+1:4*g_clx]) | (w_ensp[g_clx] & (|r_clx_spr[4*g_clx+3:4*g_clx+2]));
  end endgenerate

  assign w_CLXDAT[14] = w_spr_clx[2] & w_spr_clx[3]; // Sprites #4 and #6
  assign w_CLXDAT[13] = w_spr_clx[1] & w_spr_clx[3]; // Sprites #2 and #6
  assign w_CLXDAT[12] = w_spr_clx[1] & w_spr_clx[2]; // Sprites #2 and #4
  assign w_CLXDAT[11] = w_spr_clx[0] & w_spr_clx[3]; // Sprites #0 and #6
  assign w_CLXDAT[10] = w_spr_clx[0] & w_spr_clx[2]; // Sprites #0 and #4
  assign w_CLXDAT[9]  = w_spr_clx[0] & w_spr_clx[1]; // Sprites #0 and #2
  assign w_CLXDAT[8]  = w_even_clx   & w_spr_clx[3]; // Even and Sprite #6
  assign w_CLXDAT[7]  = w_even_clx   & w_spr_clx[2]; // Even and Sprite #4
  assign w_CLXDAT[6]  = w_even_clx   & w_spr_clx[1]; // Even and Sprite #2
  assign w_CLXDAT[5]  = w_even_clx   & w_spr_clx[0]; // Even and Sprite #0
  assign w_CLXDAT[4]  = w_odd_clx    & w_spr_clx[3]; // Odd and Sprite #6
  assign w_CLXDAT[3]  = w_odd_clx    & w_spr_clx[2]; // Odd and Sprite #4
  assign w_CLXDAT[2]  = w_odd_clx    & w_spr_clx[1]; // Odd and Sprite #2
  assign w_CLXDAT[1]  = w_odd_clx    & w_spr_clx[0]; // Odd and Sprite #0
  assign w_CLXDAT[0]  = w_odd_clx    & w_even_clx;   // Odd and even playfields

  // CLXDAT clears when read (at the end of the read slot) and collects while the display is enabled
  // 8373: CLX_CLR is the CLXDAT read decode delayed 1.5 C7M and held one CCK; collisions found
  // while it is active are lost. Here: cleared at the end of the read slot and kept clear CLX_HOLD
  // more 28 MHz ticks (one CCK).
`ifndef CLX_HOLD_V
  `define CLX_HOLD_V 14
`endif
  localparam [4:0] CLX_HOLD = `CLX_HOLD_V;
  reg [4:0] r_clx_hold = 5'd0;
  always @(posedge clk) begin
    if (cck_e && cck && w_rregs_clx_en) begin
      r_CLXDAT <= 15'd0;
      r_clx_hold <= CLX_HOLD;
    end else if (c28m && r_clx_hold != 5'd0) begin
      r_CLXDAT <= 15'd0;
      r_clx_hold <= r_clx_hold - 5'd1;
    end else if (c28m && !r_brd10 && (r_rhpos[1:0] == CLXW_A || r_rhpos[1:0] == CLXW_B)) r_CLXDAT <= r_CLXDAT | w_CLXDAT;
  end

  //    88888888ba             88                        88                      
  //    88      "8b            ""                        ""   ,d                 
  //    88      ,8P                                           88                 
  //    88aaaaaa8P' 8b,dPPYba, 88  ,adPPYba,  8b,dPPYba, 88 MM88MMM 8b       d8  
  //    88""""""'   88P'   "Y8 88 a8"     "8a 88P'   "Y8 88   88    `8b     d8'  
  //    88          88         88 8b       d8 88         88   88     `8b   d8'   
  //    88          88         88 "8a,   ,a8" 88         88   88,     `8b,d8'    
  //    88          88         88  `"YbbdP"'  88         88   "Y888     Y88'     
  //                                                                    d8'      
  //                                                                   d8'         

  // Playfield visible
  reg [1:0] w_pf_vis;
  always @(*) begin
    // Playfields valid signal
    if (r_DBLPF) begin
      // Dual playfield mode
      w_pf_vis[0] = w_bpl_bus[0] | w_bpl_bus[2] | w_bpl_bus[4];
      w_pf_vis[1] = w_bpl_bus[1] | w_bpl_bus[3] | w_bpl_bus[5];
    end else begin
      // Single playfield mode
      w_pf_vis[0] = 1'b0;
      w_pf_vis[1] = |w_bpl_bus;
    end
  end

  // Playfield Composition
  reg [5:0] bpl_clut;
  reg       r_bpl_p5;    // plane 5 in the window (8373 B5Q15 & C_BD), with r_bpl_raw
  reg [5:0] r_bpl_raw;   // the plane taps behind bpl_clut, ungated, for ZDBPEN (8373 hm0 muxes B1-B6 Q15)
  always @(posedge clk) begin
    if (c28m) begin
      r_bpl_raw <= w_bpl_raw;
      r_bpl_p5  <= w_bpl_bus[4];
      if (r_DBLPF) begin
        // Dual playfield mode
        if (r_PF2PRI) begin
          // PF2 has priority
          case (w_pf_vis)
            2'b00   : bpl_clut <= 6'b000000;
            2'b01   : bpl_clut <= { 3'b000, w_bpl_bus[4], w_bpl_bus[2], w_bpl_bus[0] };
            default : bpl_clut <= { 3'b001, w_bpl_bus[5], w_bpl_bus[3], w_bpl_bus[1] };
          endcase
        end else begin
          // PF1 has priority
          case (w_pf_vis)
            2'b00   : bpl_clut <= 6'b000000;
            2'b10   : bpl_clut <= { 3'b001, w_bpl_bus[5], w_bpl_bus[3], w_bpl_bus[1] };
            default : bpl_clut <= { 3'b000, w_bpl_bus[4], w_bpl_bus[2], w_bpl_bus[0] };
          endcase
        end
      end else begin
        // Single playfield mode (the OCS/ECS invalid-PF2P "SWIV" colour comes from r_pf_front below)
        bpl_clut <= w_bpl_bus;
      end
    end
  end

  // Sprite Composition
  wire [2:0] spr_pri = {
    (|w_spr_bus[3:0])   ? 3'd0 :      // Sprites #0 and #1 => group #0
    (|w_spr_bus[7:4])   ? 3'd1 :      // Sprites #2 and #3 => group #1
    (|w_spr_bus[11:8])  ? 3'd2 :      // Sprites #4 and #5 => group #2
    (|w_spr_bus[15:12]) ? 3'd3 : 3'd7 // Sprites #6 and #7 => group #3
  };

  wire [1:0] spr_even = { w_spr_bus[{spr_pri[1:0], 2'b00}], w_spr_bus[{spr_pri[1:0], 2'b01}] };
  wire [1:0] spr_odd  = { w_spr_bus[{spr_pri[1:0], 2'b10}], w_spr_bus[{spr_pri[1:0], 2'b11}] };
  // SPRxCTL ATT reaches the colour select ATT_DLY 28 MHz ticks after the write (s23_1: 6-7 fit)
  localparam ATT_DLY = 6;
  reg  [7:0] r_att_sr [0:ATT_DLY];
  integer i_att;
  always @(*) for (i_att = 0; i_att < 8; i_att = i_att + 1) r_att_sr[0][i_att] = r_SPRxATT[i_att];
  always @(posedge clk) if (c28m) for (i_att = 1; i_att <= ATT_DLY; i_att = i_att + 1) r_att_sr[i_att] <= r_att_sr[i_att-1];
  wire [7:0] w_att = r_att_sr[ATT_DLY];
  wire       spr_att  = w_att[{spr_pri[1:0], 1'b1}] || (w_att[{spr_pri[1:0], 1'b0}] && cfg_aga); // 8373: odd ATT only

  reg  [3:0] spr_clut;
  reg        spr_vis;
  reg        r_pf_front; // 8373 n_8H_Q2: the playfield is in front (never for PFxP 5-7)
  // the lowest sprite group present; none present counts as group 4 (8373 priority decode)
  wire [2:0] w_spr_grp = spr_pri[2] ? 3'd4 : {1'b0, spr_pri[1:0]};
  // DPF: the front playfield is picked first (PF2PRI, else whichever is present) and only its PFxP
  // is compared (8373 APFP/BPFP selects); single playfield: PF2P
  // PF2PRI/PF2P/PF1P reach this decode LPF_DLY 28 MHz ticks after the write
`ifndef LPF_DLY_V
  `define LPF_DLY_V 6
`endif
  localparam LPF_DLY = `LPF_DLY_V;
  reg  [6:0] r_lpf_sr [0:LPF_DLY];
  integer i_lpf;
  always @(*) r_lpf_sr[0] = {r_PF2PRI, r_PF2P, r_PF1P};
  always @(posedge clk) if (c28m) for (i_lpf = 1; i_lpf <= LPF_DLY; i_lpf = i_lpf + 1) r_lpf_sr[i_lpf] <= r_lpf_sr[i_lpf-1];
  wire       w_l_pf2pri = r_lpf_sr[LPF_DLY][6];
  wire [2:0] w_l_pf2p   = r_lpf_sr[LPF_DLY][5:3];
  wire [2:0] w_l_pf1p   = r_lpf_sr[LPF_DLY][2:0];
  wire       w_pf2_is_front = w_l_pf2pri ? w_pf_vis[1] : !w_pf_vis[0];
  wire       w_pf_front = (r_DBLPF && !w_pf2_is_front) ? ((w_spr_grp >= w_l_pf1p) && w_pf_vis[0])
                                                       : ((w_spr_grp >= w_l_pf2p) && w_pf_vis[1]);
  reg        r_spr47;    // a pixel of sprites 4-7 is present (8373 n_8BTL)
  reg        r_spr_any;  // a sprite pixel is present, with spr_clut

  always @(posedge clk) begin
    if (c28m) begin
      // 8373 priority decode: a playfield is in front when the lowest sprite group present is
      // >= its PFxP (so never for PFxP >= 4)
      spr_vis    <= ~spr_pri[2] && ~w_pf_front;
      r_pf_front <= w_pf_front;
      r_spr47 <= |w_spr_bus[15:8];
      r_spr_any <= ~spr_pri[2];

           if (spr_att)   spr_clut <= { spr_odd, spr_even };      // Attached sprite
      else if (|spr_even) spr_clut <= { spr_pri[1:0], spr_even }; // Even sprite
      else                spr_clut <= { spr_pri[1:0], spr_odd };  // Odd sprite

    end
  end  

  //    88888888ba    ,ad8888ba,  88888888ba         ,ad8888ba,                                                        
  //    88      "8b  d8"'    `"8b 88      "8b       d8"'    `"8b                ,d                              ,d     
  //    88      ,8P d8'           88      ,8P      d8'        `8b               88                              88     
  //    88aaaaaa8P' 88            88aaaaaa8P'      88          88 88       88 MM88MMM 8b,dPPYba,  88       88 MM88MMM  
  //    88""""88'   88      88888 88""""""8b,      88          88 88       88   88    88P'    "8a 88       88   88     
  //    88    `8b   Y8,        88 88      `8b      Y8,        ,8P 88       88   88    88       d8 88       88   88     
  //    88     `8b   Y8a.    .a88 88      a8P       Y8a.    .a8P  "8a,   ,a88   88,   88b,   ,a8" "8a,   ,a88   88,    
  //    88      `8b   `"Y88888P"  88888888P"         `"Y8888Y"'    `"YbbdP'Y8   "Y888 88`YbbdP"'   `"YbbdP'Y8   "Y888  
  //                                                                                  88                               
  //                                                                                  88                               

  reg [11:0] r_clut_hi;
  reg [11:0] r_clut_lo;

  // SHRES (8373): per 7 MHz group the colour RAM's S port reads COLOR[{p2,p0}] and its M port
  // COLOR[{p3,p1}], each pixel ANDed with "its playfield is in front" (n_8H_Q*); the four pixels are
  // hi(S), hi(M), lo(S), lo(M), where hi() keeps bits 3:2 of each gun and lo() bits 1:0, each
  // doubled to 4 bits. A sprite pairs two hires pixels a, b into N = COLOR[16 + 4b + a]; a pixel
  // whose sprite is shown (CNS0-3: sprite present and its playfield not in front) shows hi(N) for
  // p0/p1 and lo(N) for p2/p3.
  reg  [3:0] r_shr_ni;     // N's colour index {b, a}, taken at the start of the group
  reg [11:0] r_shr_rgb;
  reg  [1:0] r_shr_q2;
  reg        r_brd2;      // border, aligned with bpl_clut
  reg        r_brd2_q;    // r_brd2, aligned with r_bpl_q
  reg        r_brd3;      // border, aligned with r_shr_rgb
  reg        r_brdb;      // border blank (BRDRBLNK), changing once per lores pixel
  // BRDRBLNK/ECSENA reach the blank chain BRDRB_DLY ticks after the write (8373 CBL3 path)
  localparam BRDRB_DLY = 4;
  reg  [BRDRB_DLY-1:0] r_brdrb_sr = 0;
  // BRDNTRAN/ECSENA reach the ZD gate (n_IC11943) BRDNT_DLY ticks after the write
  localparam BRDNT_DLY = 8;
  reg  [BRDNT_DLY-1:0] r_brdnt_sr = 0;
  wire w_brdntran = r_brdnt_sr[BRDNT_DLY-1];
  // ZDCLKEN (8373): the first SHRES slot of each hires pixel reads 0 (n_8JQ0/2 AND ~ZDCLKEN), the
  // second 1 (n_8JQ1/3 OR ZDCLKEN), border and all; GAUD still shows in the blank
  localparam ZDCLK_DLY = 1;
  reg  [ZDCLK_DLY:0] r_zdclk_sr = 0;
  wire w_zdclken = r_zdclk_sr[ZDCLK_DLY-1];
  reg  r_zdclk_q;     // the ZD clock level, taken per SHRES pixel with the output
  localparam [1:0] BRDB_PH = 2'd1;
  reg        r_blk2;      // blank, aligned with bpl_clut
  wire [7:0] w_shr_spa = w_spr_bus[7:0];
  // N = COLOR[16 + 4b + a]: a is the pixel of the lowest sprite (0-3) with a pixel in the pair's
  // first half, b that of the lowest with one in the second half, each chosen on its own (8373)
  wire [1:0] w_shr_na = (|w_shr_spa[1:0]) ? 2'd0 : (|w_shr_spa[3:2]) ? 2'd1 : (|w_shr_spa[5:4]) ? 2'd2 : 2'd3;
  wire [1:0] w_shr_nb = (|w_spr_nxt[1:0]) ? 2'd0 : (|w_spr_nxt[3:2]) ? 2'd1 : (|w_spr_nxt[5:4]) ? 2'd2 : 2'd3;
  // (a bus lane is {DATA bit, DATB bit}; the pixel value is {DATB, DATA})
  wire [1:0] w_shr_a  = { w_shr_spa[{w_shr_na, 1'b0}], w_shr_spa[{w_shr_na, 1'b1}] };
  wire [1:0] w_shr_b  = { w_spr_nxt[{w_shr_nb, 1'b0}], w_spr_nxt[{w_shr_nb, 1'b1}] };
  /* verilator lint_off UNUSEDSIGNAL */
  function [11:0] shr_hi; input [11:0] c;
    shr_hi = { c[11:10], c[11:10], c[7:6], c[7:6], c[3:2], c[3:2] };
  endfunction
  function [11:0] shr_lo; input [11:0] c;
    shr_lo = { c[9:8], c[9:8], c[5:4], c[5:4], c[1:0], c[1:0] };
  endfunction
  /* verilator lint_on UNUSEDSIGNAL */
  reg [11:0] r_rgb_out;
  reg [11:0] r_rgb_ham;      // the gun hold latch
  wire [11:0] w_pf_rgb;
  reg  [11:0] w_hold_nx;
  reg        r_zd_clut;
  reg        r_zd_clut_q;  // r_zd_clut registered with r_clut_lo/hi (the same pipeline stage as RGB)
  reg  [5:0] r_bpl_q;      // bpl_clut registered with r_clut_lo/hi
  reg        r_zd;
  // SHRES ZD per pixel of the group, aligned with r_shr_rgb: plane bit (ZDBPEN, planes 1/2 only) or
  // the colour key, which comes from the S/M ports' bit 15 for p0/p1 and bit 14 for p2/p3 (8373)
  reg  [7:0] r_shr_g2;     // r_shr_grp, registered with r_shr_S/M
  reg [13:0] r_shr_zg2;    // r_shr_zg, likewise
  reg  [3:0] r_shr_zx2;    // r_shr_zx, likewise
  reg        r_shr_gbrd2;  // r_shr_gbrd, registered with r_shr_g2
  reg        r_shr_zd;
  // ZDBPEN plane bit of this pixel (see r_shr_zg0); ZDBPSEL beyond a mux's inputs reads 0
  wire       w_shr_zp = (r_shr_q2 == 2'd0) ? (r_ZDBPSEL <= 3'd5 && r_shr_zg2[{1'b0, r_ZDBPSEL}])
                      : (r_shr_q2 == 2'd1) ? (r_ZDBPSEL <= 3'd3 && r_shr_zg2[4'd6 + {2'b00, r_ZDBPSEL[1:0]}])
                      : (r_shr_q2 == 2'd2) ? (r_ZDBPSEL <= 3'd1 && r_shr_zg2[4'd10 + {3'b000, r_ZDBPSEL[0]}])
                      :                      (r_ZDBPSEL <= 3'd1 && r_shr_zg2[4'd12 + {3'b000, r_ZDBPSEL[0]}]);
  // Per pixel k (8373 n_8JQ0-3): the background shows (no sprite, no playfield in front) or, under
  // ZDCTEN, the key of the colour shown. The key select of p1 is p2's sprite and that of p2 is p1's,
  // as wired in the netlist (n_IC11937 / n_IC11936).
  reg        r_shr_spa, r_shr_spb; // a sprite pixel (any) in the pair's first / second hires pixel
  reg  [2:0] r_shr_low;    // lowest SHRES priority group present (4: none)
  // 8373 priority in SHRES. The sprite groups are the pair's halves: 0 = sprites 0/1 first pixel,
  // 1 = sprites 2/3 first, 2 = sprites 0/1 second, 3 = sprites 2/3 second (SA4-SA7 carry the
  // second pixels). p0/p1 (n_8H_Q2/Q3) decode PFxP in 3 bits: in front when the lowest group present
  // is >= PFxP (none present counts as 4; never for 5-7). p2/p3 (n_8H_Q0/Q1) decode PF2P in 2
  // bits: in front for 0, for 1 when no group 0-2 is present, else when no sprite is.
  function shr_front3; input [2:0] pfp; input [2:0] low;
    shr_front3 = (pfp == 3'd0) || ((pfp <= 3'd4) && (low >= pfp));
  endfunction
  // PF1P/PF2P reach the SHRES priority decode SHR_PFP_DLY 28 MHz ticks after the write, and the
  // output stage (PFxP <= 4 check, KILLEHB) C2O_DLY ticks after it
  localparam SHR_PFP_DLY = 10;  // fits 8-12 (s11_3)
  localparam C2O_DLY = 6;       // fits 6 (s13_7: KILLEHB + PF2P 6 mid-line)
  reg  [5:0] r_shr_pfp_sr [1:SHR_PFP_DLY];
  reg  [6:0] r_c2o_sr [1:C2O_DLY];
  integer i_pfp;
  always @(posedge clk) if (c28m) begin
    r_c2o_sr[1] <= {r_KILLEHB, r_PF2P, r_PF1P};
    for (i_pfp = 2; i_pfp <= C2O_DLY; i_pfp = i_pfp + 1) r_c2o_sr[i_pfp] <= r_c2o_sr[i_pfp-1];
    r_shr_pfp_sr[1] <= {r_PF2P, r_PF1P};
    for (i_pfp = 2; i_pfp <= SHR_PFP_DLY; i_pfp = i_pfp + 1) r_shr_pfp_sr[i_pfp] <= r_shr_pfp_sr[i_pfp-1];
  end
  wire [2:0] w_shr_pf2p = r_shr_pfp_sr[SHR_PFP_DLY][5:3];
  wire [2:0] w_shr_pf1p = r_shr_pfp_sr[SHR_PFP_DLY][2:0];
  wire       w_killehb  = r_c2o_sr[C2O_DLY][6];
  wire [2:0] w_o_pf2p   = r_c2o_sr[C2O_DLY][5:3];
  wire [2:0] w_o_pf1p   = r_c2o_sr[C2O_DLY][2:0];
  wire       w_shr_f2 = shr_front3(w_shr_pf2p, r_shr_low);
  wire       w_shr_f1 = shr_front3(w_shr_pf1p, r_shr_low);
  wire       w_shr_fh = (w_shr_pf2p == 3'd0) || (w_shr_pf2p == 3'd1 ? (r_shr_low >= 3'd3) : (r_shr_low == 3'd4));
  wire [3:0] w_shr_spk = {r_shr_spb, r_shr_spb, r_shr_spa, r_shr_spa};
  wire [3:0] w_shr_pfs, w_shr_ss, w_shr_bg;
  wire [7:0] w_shr_m;      // the pixels, masked by w_shr_pfs
  genvar gk;
  generate for (gk = 0; gk < 4; gk = gk + 1) begin : g_shrzd
    wire [1:0] pk = r_shr_g2[2*gk +: 2];
    // 8373 SHRES priority: p0 compares PF1P only in DPF with PF1 present and PF2 absent (n_8FQ1:
    // PF2PRI is ignored in SHRES), p1 always PF2P (n_8FQ0 = 1), p2/p3 their own PF2P decode.
    // "Present" counts the held planes 3-6 (p0) and 3/4 bit 14 (p1)
    wire pf1p0 = pk[0] || r_shr_zx2[0];                 // p0: planes 1/3/5
    wire pf2p0 = pk[1] || r_shr_zx2[1];                 // p0: planes 2/4/6
    wire held  = (gk == 0) ? (r_shr_zx2[0] || r_shr_zx2[1]) : (gk == 1) ? r_shr_zx2[2] : 1'b0;
    wire front = (gk >= 2) ? w_shr_fh
               : (gk == 0 && r_DBLPF && pf1p0 && !pf2p0) ? w_shr_f1 : w_shr_f2;
    assign w_shr_pfs[gk] = ((|pk) || held) && front;
    assign w_shr_ss[gk]  = w_shr_spk[gk] && !w_shr_pfs[gk];
    assign w_shr_bg[gk]  = !w_shr_spk[gk] && !w_shr_pfs[gk];
    assign w_shr_m[2*gk +: 2] = pk & {2{w_shr_pfs[gk]}};
  end endgenerate
  wire [3:0] w_shr_si = {w_shr_m[5:4], w_shr_m[1:0]};
  wire [3:0] w_shr_mi = {w_shr_m[7:6], w_shr_m[3:2]};
  wire [11:0] w_shr_S = r_COLORxx_lo[w_shr_si];
  wire [11:0] w_shr_M = r_COLORxx_lo[w_shr_mi];
  wire [11:0] r_shr_N = r_COLORxx_hi[r_shr_ni];  // read with the S/M ports
  wire  [1:0] r_shr_NK = {r_COLOR_KEY[{1'b1, r_shr_ni}], r_COLOR_KEY2[{1'b1, r_shr_ni}]}; // {bit 15, bit 14}
  wire [1:0] r_shr_SK = {r_COLOR_KEY[{1'b0, w_shr_si}], r_COLOR_KEY2[{1'b0, w_shr_si}]};
  wire [1:0] r_shr_MK = {r_COLOR_KEY[{1'b0, w_shr_mi}], r_COLOR_KEY2[{1'b0, w_shr_mi}]};
  // 8373 CNS2 (the N port for p0) is also "colour 16-31": plane 5 in single playfield without HAM
  wire        w_shr_n5  = r_bpl_p5 && !r_HOMOD && !r_DBLPF;
  // EHB in SHRES (8373 LCN, per group): plane 6 Q15 (held: plane 6 does not shift in SHRES, and
  // BPU is not checked), not HAM, DPF or KILLEHB, no sprite shown at p0, inside the window. The
  // S path then takes each bit from the one above it: p0 = {0, X3}, p2 = {X2, Y1} per gun, X and Y
  // being p0's and p2's source (N or S). The M path (p1/p3) has no halve.
  wire        w_shr_ehb = r_shr_zx2[3] && !w_killehb && !r_HOMOD && !r_DBLPF && !w_shr_ss[0];
  // HAM in SHRES (8373 9N/9I in each gun): the S path's gun hold latch is loaded once per group
  // (7 MHz cycle). Planes 6/5 Q15 (held words) select load or modify, and the modify data is the
  // S colour address (8373 XC = CSA latched): {p2, p0} after the priority mask. The hold gives
  // p0 its bits 3:2 and p2 its bits 1:0. The M path (p1/p3) has no HAM.
  reg  [11:0] r_shr_hold;
  wire  [1:0] w_shr_hc = r_shr_zg2[5:4] & {2{~r_shr_gbrd2}};
  wire  [3:0] w_shr_hd = w_shr_si;   // 8373 XC = CSA, the S address
  reg  [11:0] w_shr_hnx;
  always @(*) begin
    w_shr_hnx = r_shr_hold;
    case (w_shr_hc)
      2'b00: w_shr_hnx = w_shr_S;
      2'b01: w_shr_hnx[3:0] = w_shr_hd;
      2'b10: w_shr_hnx[11:8] = w_shr_hd;
      2'b11: w_shr_hnx[7:4] = w_shr_hd;
    endcase
  end
  always @(posedge clk) if (c28m && r_shr_q2 == 2'd0) r_shr_hold <= w_shr_hnx;
  wire [11:0] w_shr_SH = !r_HOMOD ? w_shr_S : (r_shr_q2 == 2'd0) ? w_shr_hnx : r_shr_hold;
  wire [11:0] w_shr_X = (w_shr_ss[0] || w_shr_n5) ? r_shr_N : w_shr_SH;
  wire [11:0] w_shr_Y = w_shr_ss[2] ? r_shr_N : w_shr_SH;
  wire [11:0] w_shr_e0 = {1'b0, w_shr_X[11], 1'b0, w_shr_X[11], 1'b0, w_shr_X[7], 1'b0, w_shr_X[7], 1'b0, w_shr_X[3], 1'b0, w_shr_X[3]};
  wire [11:0] w_shr_e2 = {w_shr_X[10], w_shr_Y[9], w_shr_X[10], w_shr_Y[9], w_shr_X[6], w_shr_Y[5], w_shr_X[6], w_shr_Y[5],
                          w_shr_X[2], w_shr_Y[1], w_shr_X[2], w_shr_Y[1]};
  wire [11:0] w_shr_rgb = (w_shr_ehb && r_shr_q2 == 2'd0) ? w_shr_e0
                        : (w_shr_ehb && r_shr_q2 == 2'd2) ? w_shr_e2
                        : (w_shr_ss[r_shr_q2] || (r_shr_q2 == 2'd0 && w_shr_n5)) ? (r_shr_q2[1] ? shr_lo(r_shr_N) : shr_hi(r_shr_N))
                        : (r_shr_q2 == 2'd0) ? shr_hi(w_shr_SH)
                        : (r_shr_q2 == 2'd1) ? shr_hi(w_shr_M)
                        : (r_shr_q2 == 2'd2) ? shr_lo(w_shr_SH) : shr_lo(w_shr_M);
  wire       w_shr_zk = (r_shr_q2 == 2'd0) ? (w_shr_ss[0] ? r_shr_NK[1] : r_shr_SK[1])
                      : (r_shr_q2 == 2'd1) ? (w_shr_ss[2] ? r_shr_NK[1] : r_shr_MK[1])
                      : (r_shr_q2 == 2'd2) ? (w_shr_ss[1] ? r_shr_NK[0] : r_shr_SK[0])
                      :                      (w_shr_ss[3] ? r_shr_NK[0] : r_shr_MK[0]);
  // BRDNTRAN zeroes a border group's ZD (8373 n_IC11943 gates n_8JQ0-3)
  wire       w_shr_zd = !(r_shr_gbrd2 && w_brdntran)
                      && ((r_ZDBPEN && w_shr_zp)
                          || (r_ZDCTEN ? w_shr_zk : w_shr_bg[r_shr_q2]));

  // ZDBPEN: the selected plane's bit (planes 7/8 read 0), behind sprites too
  wire w_zd_bp = r_ZDBPEN && (r_ZDBPSEL[2:1] != 2'b11) && r_bpl_raw[r_ZDBPSEL];
  reg  r_zd_bp_q;
  // the playfield shown can be in front (8373 priority decode: PFxP <= 4)
  wire w_pfp_ok = (r_DBLPF && !bpl_clut[3]) ? (w_o_pf1p <= 3'd4) : (w_o_pf2p <= 3'd4);
  // the S-port address: in DPF the front playfield's colour only if it is in front (8373: with an
  // invalid PFxP it shows COLOR00 yet still hides the other playfield, the OCS/ECS "Running Man"
  // quirk WinUAE emulates)
  // the S/M colour addresses switch mode one C7M after the output stage (8373 SH_RES = S_HRES
  // latched C7M1): while they are still in SHRES the lores/hires path reads S = COLOR[{p2,p0}] for
  // the group's first hires pixel and M = COLOR[{p3,p1}] for the second
`ifndef MD_ADDR
  `define MD_ADDR 12
`endif
  localparam MD_ADDR = `MD_ADDR;
  wire       w_addr_shr = w_mode_all[2*MD_ADDR];
  wire [3:0] w_pf_idx = w_addr_shr ? (r_shr_q2[1] ? w_shr_mi : w_shr_si)
                      : (r_DBLPF && !r_pf_front) ? 4'd0 : bpl_clut[3:0];
  reg  [3:0] r_pf_idx_q;   // w_pf_idx registered with r_clut_lo (the M-port key of the second hires pixel)
  // ZDCTEN key (8373 n_8KQ): in lores the N-port key is taken whenever the raw plane-5 bit is set
  // (B5Q15 & ~HRES & ~S_HRES: no window, HAM or DPF gating), at the N address CNA = planes 1-4
  // gated by "playfield in front" (r_clut_hi); so in the border, or with an invalid PF2P, it is
  // COLOR16's key. Otherwise (hires too) the S-port key of the playfield colour.
  wire w_pf_key = (r_bpl_raw[4] && !w_md_pix[1]) ? r_COLOR_KEY[{1'b1, r_pf_front ? r_bpl_raw[3:0] : 4'd0}]
                                             : r_COLOR_KEY[{1'b0, w_pf_idx}];
  always @(*) begin
    // Lisa vdout: (ZDBPEN & plane[ZDBPSEL]) | (ZDCTEN ? colour key : pixel == 0)
    r_zd_clut = w_zd_bp
              | (r_ZDCTEN ? w_pf_key : ~((|bpl_clut) && w_pfp_ok));

  end

  reg r_blank_o;     // the pins are black (HAM included)
  reg [8:0] r_blk_zd; // r_blank_o's input, delayed for ZD and LSTR
  reg       r_zblank; // ZD shows GAUD
  reg       r_gaud_q; // GAUD, taken with the ZD output
  localparam ZDB_A = 1, ZDB_B = 3;
  localparam ZDH_K = 1;
  wire w_brd = w_md_out[0] ? r_brd3 : r_brd2;
  reg r_spr_vis_q;   // spr_vis registered with r_clut_hi, so the first sprite pixel is not the last index
  // 8373: the ZD key of the second hires pixel of a 7 MHz cycle (M port, n_8JQ1) is selected by
  // n_8G_Q0, which outside SHRES is n_8BTL, "one of sprites 4-7 is present", without the playfield
  // priority: then the key of the sprite colour (N port), else that of the playfield colour at the
  // M port (COLOR00-15), even where sprite 0-3 is shown.
  reg r_spr47_q, r_spr_key_q;
  always @(posedge clk) begin
    // Get both colour lookups
    // the N bank's address (8373 CNA) is the sprite index ORed with planes 1-4 (CNI), which is
    // HS_RES#-gated: in hires a playfield colour 16-31 (plane 5) reads COLOR16. CNI is also gated by
    // "playfield in front" (n_8H_Q2): with an invalid PF2P (5-7) and no sprite nothing is in front,
    // so a lores plane-5 pixel reads COLOR16 (the OCS/ECS "SWIV" quirk)
    // In hires the sprite index always reaches CNA (8373 n_8BE# = ~n_8H_Q2 | HRES | S_HRES), so a
    // plane-5 pixel (BPU 5/6, invalid in hires) shows COLOR[16 | sprite index] even behind the
    // playfield.
    r_clut_hi <= r_COLORxx_hi[(spr_vis || r_HOMOD) ? spr_clut : w_md_pix[1] ? (spr_clut & {4{r_spr_any}}) : !r_pf_front ? 4'd0 : bpl_clut[3:0]];
    r_spr_vis_q <= spr_vis;
    r_spr47_q <= r_spr47;
    r_spr_key_q <= r_COLOR_KEY[{1'b1, spr_clut}];
    r_clut_lo <= r_COLORxx_lo[w_pf_idx];
    r_zd_clut_q <= r_zd_clut;
    r_zd_bp_q   <= w_zd_bp;
    r_bpl_q     <= w_addr_shr ? {bpl_clut[5], 5'd0} : bpl_clut;
    r_pf_idx_q  <= w_pf_idx;
    r_brd2_q    <= r_brd2;

    if (c28m) begin
      r_brd2   <= r_brd1;
      // 8373: CBL3 = border AND BRDRBLNK (ECSENA), latched C7M1 into the blank chain
      r_brdrb_sr <= {r_brdrb_sr[BRDRB_DLY-2:0], r_BRDRBLNK && r_ECSENA};
      r_brdnt_sr <= {r_brdnt_sr[BRDNT_DLY-2:0], r_BRDNTRAN && r_ECSENA};
      r_zdclk_sr <= {r_zdclk_sr[ZDCLK_DLY-1:0], r_ZDCLKEN && r_ECSENA};
      if (r_rhpos[1:0] == BRDB_PH) r_brdb <= r_brd1 && r_brdrb_sr[BRDRB_DLY-1];
      r_blk2   <= r_blk1;
      r_shr_q2 <= r_shr_q;
      r_shr_rgb <= w_shr_rgb;   // one SHRES pixel later than bpl_clut, as in the 8373
      r_brd3    <= r_brd2;
      r_shr_g2 <= r_shr_grp;
      r_shr_zg2 <= r_shr_zg;
      r_shr_zx2 <= r_shr_zx;
      r_shr_gbrd2 <= r_shr_gbrd;
      r_shr_zd <= w_shr_zd;
      // sprite pair, taken at the start of the group (a on the bus, b the next pixel)
      if (r_shr_q == 2'd0) begin
        r_shr_ni <= {w_shr_b, w_shr_a};
        r_shr_spa <= |w_shr_spa;
        r_shr_spb <= |w_spr_nxt;
        r_shr_low <= (|w_shr_spa[3:0]) ? 3'd0 : (|w_shr_spa[7:4]) ? 3'd1
                   : (|w_spr_nxt[3:0]) ? 3'd2 : (|w_spr_nxt[7:4]) ? 3'd3 : 3'd4;
      end

    end

    // Finally select our pixels
    // Blank is black (ZD = GAUD, as Lisa vdout). BRDRBLNK (ECSENA) ORs the border, i.e. outside the
    // window or before the line's first BPL1DAT, into blank.
    // ZD switches to GAUD one lores pixel after the pins blank, at both ends (8373 netlist).
    if (w_shres_clk) begin
      r_blank_o <= r_blk2 || r_brdb;
      r_blk_zd  <= {r_blk_zd[7:0], r_blk2 || r_brdb};
    end
    // (2 and 4 SHRES pixels after the pins, taken when the ZD output updates: once per pixel)
    if (w_pixel_clk_o) r_zblank <= r_lstr ? (r_blk_zd[ZDB_A+4] & r_blk_zd[ZDB_B+4]) : (r_blk_zd[ZDB_A] & r_blk_zd[ZDB_B]);
    if (w_pixel_clk_o) r_gaud_q <= r_GAUD;   // GAUD through the ZD output mux (8373 n_IC11524)
    if (w_shres_clk) r_zdclk_q <= w_zdclken ? (ZDCLK_PH ? r_rhpos[0] : ~r_rhpos[0]) : 1'bx;
    // RGB
    // The gun hold latch (8373 9H): loads the playfield colour (S port) every pixel, or in HAM a
    // gun from the plane bits; it runs behind sprites and through blank. A sprite shows N.
    // In hires only the first pixel of a 7 MHz cycle takes the S path: the second (M port) has
    // no HAM and leaves the hold alone.
    if (w_pixel_clk_o && !w_md_out[0] && !(w_md_out[1] && w_cckq_o)) r_rgb_ham <= w_hold_nx;
    if (w_pixel_clk_o) begin
      if (w_md_out[0])
        r_rgb_out <= r_shr_rgb;
      else if (r_spr_vis_q)
        r_rgb_out <= r_clut_hi;
      else if (r_HOMOD && w_md_out[1] && w_cckq_o)
        r_rgb_out <= r_clut_lo;
      else
        r_rgb_out <= w_hold_nx;
    end

    // ZD follows the pixels through the blank too: the pins blank first and ZD switches to GAUD
    // (r_zblank) one lores pixel later. In that lores pixel only the first hires pixel's slot of the
    // 8373 ZD output mux fires; the second holds its value (ZDH_K: r_blk_zd tap of the hold).
    if (w_pixel_clk_o && !r_blk_zd[ZDH_K]) begin
      if (w_md_out[0])
        r_zd <= r_shr_zd;
      else if (w_md_out[1] && r_ZDCTEN && w_cckq_o)
        r_zd <= r_zd_bp_q | (r_spr47_q ? r_spr_key_q : r_COLOR_KEY[{1'b0, r_pf_idx_q}]);
      else if (r_spr_vis_q)
        r_zd <= r_zd_bp_q | (r_COLOR_KEY[{1'b1, spr_clut}] & r_ZDCTEN);
      else   // HAM too: ZD keys the S-port address (planes 1-4) like any pixel, modify or not
        r_zd <= r_zd_clut_q;
    end

    // ZD in an unblanked border: BRDNTRAN forces 0 (8373 n_IC11943 gates n_8JQ0-3); otherwise the
    // pixel path runs on the zeroed pixels (COLOR00's key under ZDCTEN; in SHRES bit 15 for p0/p1
    // and bit 14 for p2/p3)
    if (w_pixel_clk_o && !w_md_out[0] && r_brd2_q && w_brdntran)
      r_zd <= 1'b0;
  end

  // playfield colour (S port): EHB halves COLOR00-31 for plane 6 set
  assign w_pf_rgb = (r_bpl_q[5] && ~w_killehb)
                  ? (r_bpl_q[4] ? { 1'b0, r_clut_hi[11:9], 1'b0, r_clut_hi[7:5], 1'b0, r_clut_hi[3:1] }
                                : { 1'b0, r_clut_lo[11:9], 1'b0, r_clut_lo[7:5], 1'b0, r_clut_lo[3:1] })
                  : (r_bpl_q[4] ? r_clut_hi : r_clut_lo);
  always @(*) begin
    w_hold_nx = r_rgb_ham;
    if (!r_HOMOD) w_hold_nx = w_pf_rgb;
    else case (r_bpl_q[5:4])
      2'b00 : w_hold_nx       = r_clut_lo;      // select colour
      2'b01 : w_hold_nx[3:0]  = r_bpl_q[3:0];   // modify blue
      2'b10 : w_hold_nx[11:8] = r_bpl_q[3:0];   // modify red
      2'b11 : w_hold_nx[7:4]  = r_bpl_q[3:0];   // modify green
    endcase
  end

  // Long lines (8373 LSTR, IC8261/8262 in each gun and IC11553-11556 for ZD): the pixel data,
  // ZD clock included, goes through one more C7M stage, ahead of the blank gate. LSTR follows
  // LONGSTR only while CBL3 (blank to the pins) is set.
  localparam ZDCLK_PH = 1'b0;
  reg r_zdclk_on;
  localparam LSTR_K = 3;   // r_rgb_sr tap: 4 SHRES pixels = 1 lp
  reg [11:0] r_rgb_sr [0:LSTR_K];
  reg [LSTR_K:0] r_zdd_sr;
  wire w_zd_dat = r_zdclk_on ? r_zdclk_q : r_zd;
  integer i_ls;
  always @(posedge clk) begin
    if (w_shres_clk) begin
      r_rgb_sr[0] <= r_rgb_out;
      for (i_ls = 1; i_ls <= LSTR_K; i_ls = i_ls + 1) r_rgb_sr[i_ls] <= r_rgb_sr[i_ls-1];
      r_zdd_sr <= {r_zdd_sr[LSTR_K-1:0], w_zd_dat};
    end
    if (c28m && r_rhpos[1:0] == 2'd0 && (r_blk2 || r_brdb)) r_lstr <= r_longstr;
  end
  wire [11:0] w_rgb_px = r_lstr ? r_rgb_sr[LSTR_K] : r_rgb_out;

  // RGB output. With LSTR the blank (CBL4) also takes one more C7M stage (8373 IC11806).
  wire w_blank_px = r_lstr ? r_blk_zd[4] : r_blank_o;
  wire [11:0] w_aga_rgb = w_blank_px ? 12'h000 : w_rgb_px;
  always @(posedge clk) if (w_shres_clk) r_zdclk_on <= w_zdclken;
  // GAUD shows in blank only without ZDCLKEN (8373 hm4: CBL4 & ~ZDCLKEN selects GAUD); the ZD
  // clock runs through blank
  wire w_aga_zd  = (r_zblank && !r_zdclk_on) ? r_gaud_q : r_lstr ? r_zdd_sr[LSTR_K] : w_zd_dat;
  // With LSTR the burst also comes one lores pixel later (s23_0 r17, s23_6 r9: STRHOR + STRLONG)
  reg [LSTR_K:0] r_bst_sr;
  always @(posedge clk) if (w_shres_clk) r_bst_sr <= {r_bst_sr[LSTR_K-1:0], r_cburst};
  wire w_aga_burst = r_lstr ? r_bst_sr[LSTR_K] : r_cburst;

  // ECS: the 8373 video path as in the chip (ecs8373.v). The pipeline above is the AGA work in
  // progress and drives the pins only with cfg_aga.
  generate if (cfg_aga) begin : g_aga
    assign {red, green, blue} = w_aga_rgb;
    assign zd = w_aga_zd;
    assign burst = w_aga_burst;
    assign w_clxdat_rd = r_CLXDAT;
  end else begin : g_ecs
    wire [71:0]  w_sprh;
    wire [127:0] w_sprda, w_sprdb;
    wire [7:0]   w_spratt, w_sprarm;
    genvar gs;
    for (gs = 0; gs < 8; gs = gs + 1) begin : g_sprbus
      assign w_sprh[9*gs +: 9]    = r_SPRxHPOS[gs][10:2];
      assign w_sprda[16*gs +: 16] = r_SPRxDATA[gs];
      assign w_sprdb[16*gs +: 16] = r_SPRxDATB[gs];
      assign w_spratt[gs] = r_SPRxATT[gs];
      assign w_sprarm[gs] = r_armed[gs];
    end
    ecs8373 video (
      .clk(clk), .cck(cck), .c7m(c7m), .c7m_e(c7m_e), .c28m(c28m),
      .w_clr(w_hclr), .w_equ(w_wregs_str_en && r_rga_in[2:1] == 2'b00),
      .w_vbl(w_wregs_str_en && r_rga_in[2:1] == 2'b01), .w_hposw(w_wregs_hpos_en),
      .w_bpl1(w_wregs_bpl_load), .w_diw(w_wregs_diwb_en || w_wregs_diwe_en),
      .w_diwh(w_wregs_diwh_en && cfg_ecs), .w_clut(w_wregs_clut_en), .r_clx(w_rregs_clx_en),
      .clut_a(r_rga_in[5:1]), .db(r_db_in),
      .HIRES(r_HIRES), .SHRES(r_SHRES), .HAM(r_HOMOD), .DPF(r_DBLPF), .COLOR(r_COLOR), .GAUD(r_GAUD),
      .BPU(r_BPU[2:0]), .PF1H(r_PF1H), .PF2H(r_PF2H),
      .ZDBPSEL(r_ZDBPSEL), .ZDBPEN(r_ZDBPEN), .ZDCTEN(r_ZDCTEN), .KILLEHB(r_KILLEHB),
      .PF2PRI(r_PF2PRI), .PF1P(r_PF1P), .PF2P(r_PF2P),
      .BRDRBLNK(r_BRDRBLNK && r_ECSENA), .BRDNTRAN(r_BRDNTRAN && r_ECSENA),
      .ZDCLKEN(r_ZDCLKEN && r_ECSENA), .EXTBLKEN(r_EXTBLKEN && r_ECSENA),
      .CLXCON({r_ENSP, r_ENBP, r_MVBP}),
      .HSTRT({r_h8strt, r_HDIWSTRT[7:0]}), .HSTOP({r_h8stop, r_HDIWSTOP[7:0]}),
      .vblank(r_vblank), .longstr(r_longstr),
      .bpldat({r_BPLxDAT[5], r_BPLxDAT[4], r_BPLxDAT[3], r_BPLxDAT[2], r_BPLxDAT[1], r_bpl1_pend}),
      .sprh(w_sprh), .sprda(w_sprda), .sprdb(w_sprdb), .spratt(w_spratt), .sprarm(w_sprarm), .sprc4(r_SPRC4),
      .cbl_n(cbl_n),
      .red(red), .green(green), .blue(blue), .zd(zd), .burst(burst), .clxdat(w_clxdat_rd)
    );
  end endgenerate
endmodule
