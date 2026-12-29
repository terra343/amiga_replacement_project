// ECS Super Denise (8373R4) video path, built from the gate equations of the 6502.org decap
// (decap/gen/denise8373_sheet1.v; see decap/PIPELINE.md). Copyright 2026 Renee Cousins, The Buffee
// project, Inc
//
// The chip does its pixel work once per 7 MHz cycle, up to four pixels side by side, and only
// serialises at the pins. Its latches come in two kinds and each becomes one register here:
//
//    C7M2 half (c7m high)   T0 T1   L2 latches open; taken at lat2_en, the start of T2
//    C7M1 half (c7m low)    T2 T3   L1 latches open; taken at lat1_en, the start of the next T0
//
// Bus writes land at lat2_en (cck high), S_HRES (SHRES latched again on CAS1) changes at lat1_en. So
// what an L2 latch sees of a register is its value before a write in the same cycle, what an L1 latch
// sees is the value after it. All mode-switch behaviour follows from that; there are no tuned delays.
//
// The pixels of a cycle are called p0..p3. SHRES uses all four, hires p0 and p1, lores only p0.
// The colour RAM has three read ports: S (p0, p2) and M (p1, p3) for COLOR00-15, N for COLOR16-31.
//
// Names in the comments such as CBD, HC_CLR or n_8FQ1 are nets of the netlist. A _q suffix is the
// value held from before; where the chip has a transparent latch, the wire of the same name without
// the _q is the latch's output.

module ecs8373 (
    input              clk,        // master clock, 8 per 7 MHz cycle
    input              cck,
    input              c7m,
    input              c7m_e,
    input              c28m,

    // bus strobes, valid at the write edge (bus_wr), and the data
    input              w_clr,      // STREQU, STRVBL, STRHOR
    input              w_equ,      // STREQU
    input              w_vbl,      // STRVBL
    input              w_hposw,    // VHPOSW
    input              w_bpl1,     // BPL1DAT
    input              w_diw,      // DIWSTRT or DIWSTOP
    input              w_diwh,     // DIWHIGH
    input              w_clut,     // COLORxx
    input              r_clx,      // CLXDAT read
    input       [4:0]  clut_a,
    input      [15:0]  db,

    // registers
    input              HIRES, SHRES, HAM, DPF, COLOR, GAUD,
    input       [2:0]  BPU,
    input       [3:0]  PF1H, PF2H,
    input       [2:0]  ZDBPSEL,
    input              ZDBPEN, ZDCTEN, KILLEHB, PF2PRI,
    input       [2:0]  PF1P, PF2P,
    input              BRDRBLNK, BRDNTRAN, ZDCLKEN, EXTBLKEN,   // gated by ECSENA
    input      [15:0]  CLXCON,
    input       [8:0]  HSTRT, HSTOP,    // bit 8 from DIWHIGH
    input              vblank, longstr,
    input      [95:0]  bpldat,          // {BPL6DAT .. BPL1DAT}
    input      [71:0]  sprh,            // {SPR7 .. SPR0} HSTART
    input     [127:0]  sprda, sprdb,
    input       [7:0]  spratt, sprarm,
    input       [3:0]  sprc4,
    input              cbl_n,

    output reg  [3:0]  red, green, blue,
    output reg         zd,
    output reg         burst,
    output     [14:0]  clxdat
  );

  wire lat2_en = c7m_e && !c7m;
  wire lat1_en = c7m_e &&  c7m;
  wire bus_wr  = lat2_en && cck;

  reg half2 = 1'b0;   // C7M2 half (T0, T1)
  reg qtr   = 1'b0;   // second quarter of the half (T1, T3)
  always @(posedge clk) begin
    if (lat2_en || lat1_en) begin half2 <= lat1_en; qtr <= 1'b0; end
    else if (!c28m) qtr <= 1'b1;
  end

  // strobes held through the C7M1 half after the write edge (the chip's CK1-gated strobes)
  reg f_bpl1 = 1'b0, f_equ = 1'b0, f_vbl = 1'b0, f_clx = 1'b0;
  always @(posedge clk) begin
    if (lat2_en) begin
      f_bpl1 <= cck && w_bpl1; f_equ <= cck && w_equ; f_vbl <= cck && w_vbl; f_clx <= cck && r_clx;
    end else if (lat1_en) begin
      f_bpl1 <= 1'b0; f_equ <= 1'b0; f_vbl <= 1'b0; f_clx <= 1'b0;
    end
  end

  // S_HRES, and HS_RES: hires or SHRES
  reg shres_q = 1'b0;
  always @(posedge clk) if (lat1_en) shres_q <= SHRES;
  wire hs_res = HIRES | shres_q;

  // ---- H counter: H[0] is CCK, a strobe (HC_CLR) or VHPOSW (HC_LD) acts two cycles after the write
  reg [7:0] hc_cnt = 8'd0;
  reg       hc_lsb = 1'b0;
  reg [1:0] clr_dly = 2'b00, ld_dly = 2'b00;
  reg [7:0] ld_val;
  wire [8:0] hpos = {hc_cnt, hc_lsb};
  always @(posedge clk) if (lat2_en) begin
    hc_lsb  <= ~cck;
    clr_dly <= {clr_dly[0], cck && w_clr};
    ld_dly  <= {ld_dly[0],  cck && w_hposw};
    if (cck && w_hposw) ld_val <= db[7:0];
    if (ld_dly[1])       hc_cnt <= ld_val;
    // The strobe sets H to 2, not 0: in Lisa's horiz the cell loaded from D0 is the one HCNTS (set)
    // among HCNTR (reset), UAE starts at 1*2, and at 0 the A500+ showed sprites, window and bitplanes
    // 2 lores pixels late against copper colour changes (Planet Rocklobster's frame).
    else if (clr_dly[1]) hc_cnt <= `ifdef NETLIST_HC0 8'd0 `else 8'd1 `endif ;
    else if (hc_lsb)     hc_cnt <= hc_cnt + 8'd1;
  end

  // ---- blank: HCMP3/HCMP4 (H = $010 .. $05D, and it does not end in vertical blank) or, with
  // EXTBLKEN, the CBL# pad seven cycles later.  blk_pin is CBL3, what blanks the pins: it adds the
  // border when BRDRBLNK is set.  long_ln is LSTR.
  reg  blk_beg = 1'b0, blk_end = 1'b0, stop_q = 1'b0, ext_blk = 1'b0;
  reg  [7:1] cbl_sr = 7'd0;
  reg  lstr_q = 1'b0, blank_q = 1'b0, disp_q = 1'b0;
  wire stopdiw = blk_beg | (stop_q & ~(blk_end & ~vblank));
  wire blank   = ext_blk ? cbl_sr[7] : stopdiw;
  wire blk_pin = blank | (BRDRBLNK & ~disp_q);
  wire long_ln = blk_pin ? longstr : lstr_q;   // LONGSTR taken while blank (used in C7M1 only)
  always @(posedge clk) begin
    stop_q <= stopdiw;
    lstr_q <= long_ln;
    if (lat1_en) begin
      blk_beg <= (hpos == 9'h010);
      blk_end <= (hpos == 9'h05D);
      ext_blk <= EXTBLKEN;
      cbl_sr  <= {cbl_sr[6:2], long_ln ? ~cbl_n : cbl_sr[1], ~cbl_n};
      blank_q <= blank;
    end
  end

  // ---- display window and "BPL1DAT written since blank started": CBD
  reg  h8_ocs = 1'b0, h8_ocs_q = 1'b0;   // H8STR: DIWSTRT/DIWSTOP written after DIWHIGH, legacy H8
  reg  win_offq = 1'b1, no_bplq = 1'b1;
  wire win_beg = half2 && (hpos == {HSTRT[8] & ~h8_ocs_q, HSTRT[7:0]});
  wire win_end = half2 && (hpos == {HSTOP[8] |  h8_ocs_q, HSTOP[7:0]});
  wire win_off = !win_beg & (win_end | win_offq);   // 1: outside the window
  wire no_bpl  = !f_bpl1 & ((blank & ~blank_q) | no_bplq);
  wire disp_on = ~(win_off | no_bpl);
  always @(posedge clk) begin
    win_offq <= win_off;
    no_bplq  <= no_bpl;
    if (lat2_en) h8_ocs_q <= h8_ocs;
    if (bus_wr && w_diw)       h8_ocs <= 1'b1;
    else if (bus_wr && w_diwh) h8_ocs <= 1'b0;
  end

  // ---- colour burst: H = $040 .. $052 on lines after STRVBL (until STREQU)
  // burst1-3 are pipeline stages; a long line takes one more
  reg  bst_hq = 1'b0, bst_vq = 1'b0, burst1 = 1'b0, burst2 = 1'b0, burst3 = 1'b0;
  wire bst_h = !(half2 && hpos == 9'h052) & ((half2 && hpos == 9'h040) | bst_hq);
  wire bst_v = f_vbl | (bst_vq & ~f_equ);
  always @(posedge clk) begin
    bst_hq <= bst_h;
    bst_vq <= bst_v;
    if (lat1_en) begin
      burst1 <= bst_h & bst_v;
      burst2 <= long_ln ? burst1 : bst_h & bst_v;
    end
    if (lat2_en) burst3 <= burst2;   // the pad latch opens half a cycle before the next pixel
  end

  // ---- sprites: 0-3 shift 1 or (S_HRES) 2 per cycle, 4-7 shift 1.  prev_a/prev_b keep bit 14 of
  // the cycle before, for SPRxCTL bit 4 (half a lores pixel later, in SHRES)
  reg  [7:0]  spr_hit = 8'd0;
  reg  [15:0] spr_sha [0:7], spr_shb [0:7];
  reg  [3:0]  prev_a = 4'd0, prev_b = 4'd0;
  integer i, i0;
  initial for (i0 = 0; i0 < 8; i0 = i0 + 1) begin spr_sha[i0] = 16'd0; spr_shb[i0] = 16'd0; end
  always @(posedge clk) begin
    if (lat2_en) for (i = 0; i < 8; i = i + 1) spr_hit[i] <= sprarm[i] && (hpos == sprh[9*i +: 9]);
    if (lat1_en) for (i = 0; i < 8; i = i + 1) begin
      spr_sha[i] <= spr_hit[i]         ? sprda[16*i +: 16]
                  : (shres_q && i < 4) ? {spr_sha[i][13:0], 2'b00} : {spr_sha[i][14:0], 1'b0};
      spr_shb[i] <= spr_hit[i]         ? sprdb[16*i +: 16]
                  : (shres_q && i < 4) ? {spr_shb[i][13:0], 2'b00} : {spr_shb[i][14:0], 1'b0};
      if (i < 4) begin prev_a[i] <= spr_sha[i][14]; prev_b[i] <= spr_shb[i][14]; end
    end
  end
  // the eight lanes: 0-3 the first pixel, 4-7 sprites 4-7 or (S_HRES) the second pixel of 0-3
  reg  [7:0] lane_a, lane_b;
  reg  [7:4] lane47;
  integer j;
  always @* for (j = 0; j < 4; j = j + 1) begin
    lane_a[j] = sprc4[j] ? prev_a[j] : spr_sha[j][15];
    lane_b[j] = sprc4[j] ? prev_b[j] : spr_shb[j][15];
    lane_a[j+4] = !shres_q ? spr_sha[j+4][15] : sprc4[j] ? spr_sha[j][15] : spr_sha[j][14];
    lane_b[j+4] = !shres_q ? spr_shb[j+4][15] : sprc4[j] ? spr_shb[j][15] : spr_shb[j][14];
    lane47[j+4] = spr_sha[j+4][15] | spr_shb[j+4][15];
  end
  wire [7:0] lane_on = lane_a | lane_b;

  // ---- bitplanes: BPL1DAT arms each playfield, the scroll compare (pfN_eq) loads its planes.  Until
  // the next load planes 1/2 shift 4 per cycle in SHRES, 1-4 shift 2 in hires, all shift 1 in lores
  reg  pf1_arm = 1'b0, pf2_arm = 1'b0, pf1_armq = 1'b0, pf2_armq = 1'b0;
  reg  pf1_hit = 1'b0, pf2_hit = 1'b0, new_dat = 1'b0;
  wire pf1_eq = pf1_armq && (hpos[1:0] == PF1H[1:0]) && (shres_q || hpos[2] == PF1H[2])
                       && (hs_res || hpos[3] == PF1H[3]);
  wire pf2_eq = pf2_armq && (hpos[1:0] == PF2H[1:0]) && (shres_q || hpos[2] == PF2H[2])
                       && (hs_res || hpos[3] == PF2H[3]);
  reg  [6:1] bpl_ld = 6'd0;
  reg  [2:1] shift4 = 2'd0, shift2 = 2'd0, shift1 = 2'd0;   // [1] planes 1/3/5, [2] planes 2/4/6
  reg  [15:0] bpl_tmp [1:6], bpl_sr [1:6];
  integer k, k0;
  initial for (k0 = 1; k0 <= 6; k0 = k0 + 1) begin bpl_tmp[k0] = 16'd0; bpl_sr[k0] = 16'd0; end
  always @(posedge clk) begin
    if (lat1_en) begin
      pf1_armq <= pf1_arm; pf2_armq <= pf2_arm; new_dat <= f_bpl1;
      bpl_ld <= {pf2_hit & (BPU >= 3'd6), pf1_hit & (BPU >= 3'd5), pf2_hit & (BPU >= 3'd4),
                 pf1_hit & (BPU >= 3'd3), pf2_hit & (BPU >= 3'd2), pf1_hit & (BPU >= 3'd1)};
      shift4 <= ~{pf2_hit, pf1_hit} & {2{shres_q}};
      shift2 <= ~{pf2_hit, pf1_hit} & {2{HIRES}};
      shift1 <= ~{pf2_hit, pf1_hit} & {2{~hs_res}};
    end
    if (lat2_en) begin
      pf1_hit <= pf1_eq; pf2_hit <= pf2_eq;
      pf1_arm <= (cck && w_bpl1) | (pf1_arm & ~pf1_eq);
      pf2_arm <= (cck && w_bpl1) | (pf2_arm & ~pf2_eq);
      for (k = 1; k <= 6; k = k + 1) begin
        // A load in the same cycle as a new BPL1DAT is always for the word before it (a word is armed a
        // cycle after it lands).  In the netlist as drawn the new word falls through both latches: at
        // one scroll value per fetch position the first word is lost and the line sits a word too far
        // left, which an A500+ showed in DblPAL/DblNTSC.  NETLIST_LDAT keeps that for the lockstep.
        if (new_dat) bpl_tmp[k] <= bpldat[16*(k-1) +: 16];
`ifdef NETLIST_LDAT
        if (bpl_ld[k])                       bpl_sr[k] <= new_dat ? bpldat[16*(k-1) +: 16] : bpl_tmp[k];
`else
        if (bpl_ld[k])                       bpl_sr[k] <= bpl_tmp[k];
`endif
        // SHRES -> hires write: both strobes are on for one cycle, the cell takes the AND of both taps
        else if (k <= 2 && shift4[2-(k%2)])
          bpl_sr[k] <= {bpl_sr[k][11:0], 4'd0} & (shift2[2-(k%2)] ? {bpl_sr[k][13:0], 2'd0} : 16'hffff);
        else if (k <= 4 && shift2[2-(k%2)]) bpl_sr[k] <= {bpl_sr[k][13:0], 2'd0};
        else if (shift1[2-(k%2)])           bpl_sr[k] <= {bpl_sr[k][14:0], 1'd0};
      end
    end
  end

  // ---- priority (C7M1 half).  tap15..tap12 are the plane bits of p0..p3
  wire [6:1] tap15 = {bpl_sr[6][15], bpl_sr[5][15], bpl_sr[4][15], bpl_sr[3][15], bpl_sr[2][15], bpl_sr[1][15]};
  wire [4:1] tap14 = {bpl_sr[4][14], bpl_sr[3][14], bpl_sr[2][14], bpl_sr[1][14]} & {4{hs_res}};
  wire [2:1] tap13 = {bpl_sr[2][13], bpl_sr[1][13]} & {2{shres_q}};
  wire [2:1] tap12 = {bpl_sr[2][12], bpl_sr[1][12]} & {2{shres_q}};
  wire grp0 = lane_on[0] | lane_on[1], grp1 = lane_on[2] | lane_on[3],
       grp2 = lane_on[4] | lane_on[5], grp3 = lane_on[6] | lane_on[7];
  wire [2:0] grp_low = grp0 ? 3'd0 : grp1 ? 3'd1 : grp2 ? 3'd2 : grp3 ? 3'd3 : 3'd4;
  // grp_low: the lowest sprite group present (4: none).  A playfield is in front when it is >= PFxP.
  // p0 (Q15) and p1 (Q14) compare the front playfield's PFxP, p2/p3 PF2P in 2 bits
  wire p0_pf2 = ((tap15[2] | tap15[4] | tap15[6]) & (PF2PRI | shres_q))   // n_8FQ1
              | ~(tap15[1] | tap15[3] | tap15[5]) | ~DPF;
  wire p1_pf2 = ((tap14[2] | tap14[4]) & PF2PRI)   // n_8FQ0
              | ~(tap14[1] | tap14[3]) | shres_q | ~DPF;
  wire [2:0] p0_pri = (p0_pf2 | shres_q) ? PF2P : PF1P;   // SHRES: all four pixels use PF2P
  wire [2:0] p1_pri = p1_pf2 ? PF2P : PF1P;
  wire p0_front     = disp_on & (|tap15) & (grp_low >= p0_pri);   // ~n_8HQ2#
  wire p1_front     = disp_on & (|tap14) & (grp_low >= p1_pri);   // ~n_8HQ3#
  wire p23_pri      = (PF2P == 3'd0) | (~grp2 & ((PF2P == 3'd1) | ~grp3));   // only the second pixels' lanes count
  wire p2_front     = disp_on & (|tap13) & p23_pri;   // ~n_8HQ0#
  wire p3_front     = disp_on & (|tap12) & p23_pri;   // ~n_8HQ1#
  // the sprite shown: [7:0] for the first pixel, [11:8] lanes 4-7 for the second
  wire [11:0] spr_sel = {12{disp_on}} & {
      lane_on[7] & ~lane_on[6] & ~grp2,
      lane_on[6] & ~grp2,
      lane_on[5] & ~lane_on[4],
      lane_on[4],
      lane_on[7] & (~lane_on[6] | spratt[7]) & ~grp0 & ~grp1 & ~grp2 & ~shres_q,
      lane_on[6] & ~grp0 & ~grp1 & ~grp2 & ~shres_q,
      lane_on[5] & (~lane_on[4] | spratt[5]) & ~grp0 & ~grp1 & ~shres_q,
      lane_on[4] & ~grp0 & ~grp1 & ~shres_q,
      lane_on[3] & (~lane_on[2] | spratt[3]) & ~grp0,
      lane_on[2] & ~grp0,
      lane_on[1] & (~lane_on[0] | spratt[1]),
      lane_on[0] };

  // ---- stage 1 (L1): the taps, lanes and priority of this cycle
  reg  [6:1]  s_tap15 = 0;
  reg  [4:1]  s_tap14 = 0;
  reg  [2:1]  s_tap13 = 0, s_tap12 = 0;
  reg  [11:0] s_sprsel = 0;
  reg  [7:0]  s_lane_a = 0, s_lane_b = 0;
  reg  [3:0]  s_front = 0;   // playfield in front: {p1, p0, p3, p2} (~n_8HQ3#..0#)
  reg         s_spr_lo = 0, s_spr_hi = 0, s_p0_pf2 = 0, s_p0_pf1 = 0, s_p1_pf2 = 0, s_p1_pf1 = 0,
              s_shres = 0, s_lores = 0, s_key5 = 0;
  always @(posedge clk) if (lat1_en) begin
    s_tap15 <= tap15; s_tap14 <= tap14; s_tap13 <= tap13; s_tap12 <= tap12;
    s_sprsel <= spr_sel; s_lane_a <= lane_a; s_lane_b <= lane_b;
    s_front <= {p1_front, p0_front, p3_front, p2_front};
    s_spr_lo <= |spr_sel[7:0]; s_spr_hi <= |spr_sel[11:8];
    s_p0_pf2 <= p0_front & p0_pf2; s_p0_pf1 <= p0_front & ~p0_pf2;
    s_p1_pf2 <= p1_front & p1_pf2; s_p1_pf1 <= p1_front & ~p1_pf2;
    disp_q  <= disp_on;   // C_BD
    s_shres <= shres_q;   // SH_RES
    s_lores <= ~hs_res;   // HS_RES#
    s_key5  <= tap15[5] & ~hs_res;
  end

  // ---- stage 2 (L2): the colour RAM addresses
  wire p0_spr        = s_spr_lo & ~s_front[2];   // a sprite is shown at p0, p1 (hires), p2, p3
  wire p1_spr        = s_spr_lo & ~s_front[3];
  wire p2_spr        = s_spr_hi & ~s_front[0];
  wire p3_spr        = s_spr_hi & ~s_front[1];
  wire p0_nport      = (s_tap15[5] & disp_q & ~HAM & ~DPF) | p0_spr;
  wire [11:0] sel_on = s_sprsel & {12{~s_front[2] | hs_res}};
  wire [3:0] odd_att = {spratt[7], spratt[5], spratt[3], spratt[1]};
  // the odd sprites' colour bits: low half of the index when unattached, upper half when attached
  wire [3:0] odd_on  = {sel_on[7], sel_on[5], sel_on[3], sel_on[1]};
  wire [3:0] even_on = {sel_on[6], sel_on[4], sel_on[2], sel_on[0]};
  wire [3:0] odd_a   = {s_lane_a[7], s_lane_a[5], s_lane_a[3], s_lane_a[1]},
             odd_b   = {s_lane_b[7], s_lane_b[5], s_lane_b[3], s_lane_b[1]};
  wire [3:0] even_a  = {s_lane_a[6], s_lane_a[4], s_lane_a[2], s_lane_a[0]},
             even_b  = {s_lane_b[6], s_lane_b[4], s_lane_b[2], s_lane_b[0]};
  wire [3:0] spr_idx;
  assign spr_idx[0] = shres_q ? |(even_on[1:0] & even_a[1:0]) | (|(odd_on[1:0] & odd_a[1:0]))
                    : |(even_on & even_a) | (|(odd_on & ~odd_att & odd_a));
  assign spr_idx[1] = shres_q ? |(even_on[1:0] & even_b[1:0]) | (|(odd_on[1:0] & odd_b[1:0]))
                    : |(even_on & even_b) | (|(odd_on & ~odd_att & odd_b));
  assign spr_idx[2] = shres_q ? |(sel_on[11:8] & s_lane_a[7:4])
                    : |(odd_on & odd_att & odd_a)
                      | ((odd_on[1] | even_on[1]) & ~odd_att[1]) | ((odd_on[3] | even_on[3]) & ~odd_att[3]);
  assign spr_idx[3] = shres_q ? |(sel_on[11:8] & s_lane_b[7:4])
                    : |(odd_on & odd_att & odd_b)
                      | ((odd_on[2] | even_on[2]) & ~odd_att[2]) | ((odd_on[3] | even_on[3]) & ~odd_att[3]);

  reg  [3:0] adr_s = 0, adr_m = 0, adr_n = 0, n_sel2 = 0, zd_bp2 = 0, zd_n2 = 0, zd_bg2 = 0;
  reg        no_ehb2 = 0, ham5_2 = 0, ham6_2 = 0, zd_en2 = 0;
  always @(posedge clk) if (lat2_en) begin
    adr_s <= s_shres ? {s_tap13 & {2{s_front[0]}}, s_tap15[2:1] & {2{s_front[2]}}}
         : DPF     ? {s_p0_pf2, s_p0_pf2 & s_tap15[6] | s_p0_pf1 & s_tap15[5],
                      s_p0_pf2 & s_tap15[4] | s_p0_pf1 & s_tap15[3],
                      s_p0_pf2 & s_tap15[2] | s_p0_pf1 & s_tap15[1]}
                   : s_tap15[4:1] & {4{disp_q}};
    adr_m <= s_shres ? {s_tap12 & {2{s_front[1]}}, s_tap14[2:1] & {2{s_front[3]}}}
         : DPF     ? {s_p1_pf2, 1'b0, s_p1_pf2 & s_tap14[4] | s_p1_pf1 & s_tap14[3],
                      s_p1_pf2 & s_tap14[2] | s_p1_pf1 & s_tap14[1]}
                   : s_tap14[4:1] & {4{disp_q}};
    adr_n <= spr_idx | (s_tap15[4:1] & {4{s_lores & s_front[2]}});
    // n_sel: the gun takes the N port instead of {M bits 3:2, S bits 3:2, M bits 1:0, S bits 1:0}
    n_sel2  <= {p1_spr, p0_nport, shres_q ? p3_spr : p1_spr, shres_q ? p2_spr : p0_nport};
    no_ehb2 <= p0_spr | DPF | KILLEHB | ~disp_q | ~s_tap15[6] | HAM;
    ham5_2  <= s_tap15[5] & disp_q;
    ham6_2  <= s_tap15[6] & disp_q;
    // ZD, bits 3..0 for p3..p0: zd_bp the ZDBPSEL plane, zd_bg background shows, zd_en not a
    // BRDNTRAN border, zd_n the key is the N port's
    zd_bp2[0] <= (ZDBPSEL <= 3'd5) && s_tap15[{1'b0, ZDBPSEL} + 4'd1];
    zd_bp2[1] <= (ZDBPSEL <= 3'd3) && s_tap14[{1'b0, ZDBPSEL} + 4'd1];
    zd_bp2[2] <= (ZDBPSEL <= 3'd1) && s_tap13[{1'b0, ZDBPSEL} + 4'd1];
    zd_bp2[3] <= (ZDBPSEL <= 3'd1) && s_tap12[{1'b0, ZDBPSEL} + 4'd1];
    zd_n2     <= {p3_spr, p2_spr, p1_spr, s_key5 | p0_spr};
    zd_bg2    <= {~(p3_spr | s_front[1]), ~(p2_spr | s_front[0]), ~(p1_spr | s_front[3]), ~(p0_spr | s_front[2])};
    zd_en2    <= ~BRDNTRAN | disp_q;
  end

  // ---- colour RAM: S and M ports read COLOR00-15, N reads COLOR16-31; {D15, D14, RGB}
  reg [13:0] ram_s [0:15], ram_m [0:15], ram_n [0:15];
  reg [13:0] col_s = 0, col_m = 0, col_n = 0;
  integer r0;
  initial for (r0 = 0; r0 < 16; r0 = r0 + 1) begin ram_s[r0] = 0; ram_m[r0] = 0; ram_n[r0] = 0; end
  always @(posedge clk) begin
    if (bus_wr && w_clut && !clut_a[4]) ram_s[clut_a[3:0]] <= {db[15:14], db[11:0]};
    if (bus_wr && w_clut && !clut_a[4]) ram_m[clut_a[3:0]] <= {db[15:14], db[11:0]};
    if (bus_wr && w_clut &&  clut_a[4]) ram_n[clut_a[3:0]] <= {db[15:14], db[11:0]};
    if (lat1_en) col_s <= ram_s[adr_s];
    if (lat1_en) col_m <= ram_m[adr_m];
    if (lat1_en) col_n <= ram_n[adr_n];
  end

  // ---- stage 3 (L1, L2): the selects, delayed along with the colour RAM read
  reg  [3:0] ham_dat = 0, n_sel = 0, zd_bp = 0, zd_n = 0, zd_bg = 0;
  reg        no_ehb = 0, ham5 = 0, ham6 = 0, zd_en = 0;
  reg  [3:0] ham_sel = 0;   // HAM: change {green, red, blue} or load all, L2
  always @(posedge clk) begin
    if (lat1_en) begin
      ham_dat <= adr_s; n_sel <= n_sel2; no_ehb <= no_ehb2; ham5 <= ham5_2; ham6 <= ham6_2;
      zd_bp <= zd_bp2; zd_n <= zd_n2; zd_bg <= zd_bg2; zd_en <= zd_en2;
    end
    if (lat2_en) ham_sel <= 4'b0001 << {HAM & ham6, HAM & ham5};
  end

  // ---- guns: HAM hold latch, sprite / plane-5 mux (N port), EHB halve, long-line stage (LSTR)
  reg  [11:0] gun_hold = 12'd0;
  wire [11:0] gun_nxt = { ham_sel[0] ? col_s[11:8] : ham_sel[2] ? ham_dat : gun_hold[11:8],
                          ham_sel[0] ? col_s[7:4]  : ham_sel[3] ? ham_dat : gun_hold[7:4],
                          ham_sel[0] ? col_s[3:0]  : ham_sel[1] ? ham_dat : gun_hold[3:0] };
  wire [11:0] nmask_s = {3{{2{n_sel[2]}}, {2{n_sel[0]}}}};
  wire [11:0] nmask_m = {3{{2{n_sel[3]}}, {2{n_sel[1]}}}};
  wire [11:0] mix_s   = (nmask_s & col_n[11:0]) | (~nmask_s & gun_nxt);
  wire [11:0] mix_m   = (nmask_m & col_n[11:0]) | (~nmask_m & col_m[11:0]);
  wire [11:0] gun_s   = no_ehb ? mix_s : {1'b0, mix_s[11:9], 1'b0, mix_s[7:5], 1'b0, mix_s[3:1]};
  reg  [11:0] gun_sq = 0, mix_mq = 0, out_s = 0, out_m = 0;
  reg         blk_d1 = 1'b0, blk_d2 = 1'b0, blk_out = 1'b0;
  wire        blk_nxt = long_ln ? blk_d2 : blk_d1;
  // ---- ZD: per pixel the colour key or background, or the plane key; border, then ZDCLKEN
  wire [3:0] zd_key = {zd_n[3] ? col_n[12] : col_m[12],
                        zd_n[2] ? col_n[12] : col_s[12],
                        zd_n[1] ? col_n[13] : col_m[13],
                        zd_n[0] ? col_n[13] : col_s[13]};
  wire [3:0] zd_pix = ((ZDCTEN ? zd_key : zd_bg) | (zd_bp & {4{ZDBPEN}})) & {4{zd_en}};
  wire [3:0] zd_mux = ZDCLKEN ? 4'b1010 : zd_pix;
  reg  [3:0] zd_muxq = 0, zd_out = 0;
  always @(posedge clk) if (lat1_en) begin
    gun_hold <= gun_nxt;
    gun_sq <= gun_s; mix_mq <= mix_m; zd_muxq <= zd_mux;
    out_s  <= long_ln ? gun_sq : gun_s;
    out_m  <= long_ln ? mix_mq : mix_m;
    zd_out <= long_ln ? zd_muxq : zd_mux;
    blk_d1 <= blk_pin; blk_d2 <= blk_d1; blk_out <= blk_nxt;
  end

  // ---- pins. SHRES: p0..p3, two bits per gun (upper pair for p0/p1, lower for p2/p3), each doubled;
  // hires: S then M; lores: S, then nothing drives (held)
  wire [11:0] pin_s   = out_s & {12{~blk_out}};
  wire [11:0] pin_m   = out_m & {12{~blk_out}};
  wire [11:0] pin_rgb = qtr ? pin_m : pin_s;   // T0 S, T1 M, T2 S, T3 M
  wire [11:0] pin_shr = half2 ? {pin_rgb[11:10], pin_rgb[11:10], pin_rgb[7:6], pin_rgb[7:6], pin_rgb[3:2], pin_rgb[3:2]}
                             : {pin_rgb[9:8], pin_rgb[9:8], pin_rgb[5:4], pin_rgb[5:4], pin_rgb[1:0], pin_rgb[1:0]};
  // ZD output switches: their gates are set in the half cycle before (bootstrapped), so mode, blank
  // and ZDCLKEN reach them later than the pins
  reg  zda_pix = 0, zda_shr = 0, zda_gaud = 0, zdb_pix = 0, zdb_shr = 0;
  always @(posedge clk) begin
    if (lat1_en) begin
      zda_pix  <= ~blk_nxt & ~ZDCLKEN & ~shres_q;
      zda_shr  <= ZDCLKEN | (~blk_nxt & shres_q);
      zda_gaud <= blk_nxt & ~ZDCLKEN;
    end
    if (lat2_en) begin
      zdb_pix <= ~blk_out & ~ZDCLKEN & ~shres_q & HIRES;
      zdb_shr <= ZDCLKEN | (~blk_out & shres_q);
    end
  end
  wire zdb_pix_n = ~blk_nxt & ~ZDCLKEN & ~SHRES & HIRES;
  wire zdb_shr_n = ZDCLKEN | (~blk_nxt & SHRES);
  always @(posedge clk) begin
    if (SHRES)                {red, green, blue} <= pin_shr;
    else if (half2)           {red, green, blue} <= pin_s;
    else if (HIRES)           {red, green, blue} <= pin_m;
    else if (shres_q && !qtr) {red, green, blue} <= pin_shr;   // SHRES just ended: p2 still comes out, p3 does not
    if (half2) begin
      if (zda_pix)       zd <= zd_out[0];
      else if (zda_shr) begin if (!qtr) zd <= zd_out[0]; else if (shres_q | ZDCLKEN) zd <= zd_out[1]; end
      else if (zda_gaud) zd <= GAUD;
    end else begin
      if (zdb_shr_n | (zdb_shr & ~zdb_pix_n)) zd <= qtr ? zd_out[3] : zd_out[2];
      else if (zdb_pix | zdb_pix_n)           zd <= zd_out[1];
      else if (zda_gaud)                      zd <= GAUD;   // written in the first half: still open there
    end
    burst <= burst3 & COLOR;   // COLOR is gated in after a write in the same cycle
  end

  // ---- collisions, on p0 only: even = planes 2/4/6, odd = planes 1/3/5
  reg  [15:0] clxc_q = 16'd0;   // CLXCON {ENSP, ENBP, MVBP}, L2
  reg  [3:0]  clx_spr = 4'd0;   // S76C S54C S32C S10C
  reg         clx_even = 1'b0, clx_odd = 1'b0;
  wire [5:0]  clx_mis = clxc_q[11:6] & (clxc_q[5:0] ^ tap15);
  wire        even_ok = ~(clx_mis[1] | clx_mis[3] | clx_mis[5]);
  always @(posedge clk) begin
    if (lat2_en) clxc_q <= CLXCON;
    if (lat1_en) begin
      clx_even <= even_ok;
      clx_odd  <= ~(clx_mis[0] | clx_mis[2] | clx_mis[4]) & (even_ok | DPF);
      clx_spr <= {lane47[6] | (clxc_q[15] & lane47[7]), lane47[4] | (clxc_q[14] & lane47[5]),
                  lane_on[2] | (clxc_q[13] & lane_on[3]), lane_on[0] | (clxc_q[12] & lane_on[1])};
    end
  end
  wire [14:0] clx_hit = {clx_spr[2] & clx_spr[3], clx_spr[1] & clx_spr[3], clx_spr[1] & clx_spr[2],
                     clx_spr[0] & clx_spr[3], clx_spr[0] & clx_spr[2], clx_spr[0] & clx_spr[1],
                     {4{clx_even}} & clx_spr, {4{clx_odd}} & clx_spr, clx_odd & clx_even} & {15{half2 & disp_on}};
  reg  [14:0] clx_reg = 15'd0;
  assign clxdat = clx_reg;   // the read path is open all the time CCK is low
  reg  [1:0]  clx_clr = 2'b00;   // CLX_CLR: one CCK, from the cycle after the read
  always @(posedge clk) begin
    if (lat1_en) clx_clr <= {clx_clr[0], f_clx};
    clx_reg <= clx_hit | (clx_reg & {15{~(|clx_clr)}});
  end
endmodule
