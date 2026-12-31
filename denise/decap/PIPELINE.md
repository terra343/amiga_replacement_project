# 8373 pixel pipeline: what gates bitplanes and sprites

This is a summary of `gen/denise8373_sheet1.v`, the netlist the decap produced.

The net names are the schematic's. Some of them are misleading; notes below say where.

> **About file names.** Our design was rewritten on 2026-12-30, with the same behaviour ([../docs/ARCHITECTURE.md](../docs/ARCHITECTURE.md)). This document still speaks of the version before: `src/ecs8373.v` (the video path) is now `beam.sv`, `bitplanes.sv`, `sprites.sv`, `layer_priority.sv` and the stages after it; `denise.v` is now `denise.sv` with `bus_interface.sv` and `control_registers.sv`; `quad.v` is `quadrature_counter.sv`; `clock.v` is `pll.sv` and `cck_sync.sv`. Its `phase` is `step` - 3, `lat2_en` is `mid`, `lat1_en` is `last`, and the define `NETLIST_LDAT` is `NETLIST_LOAD_RACE`. `NETLIST_HC0` and the `cfg_aga` pipeline are gone.

**Units used throughout:**
- One "lores pixel" (lp) is one 7 MHz cycle, which is one H count.
- CCK is the colour clock, equal to 2 lp. It is also one register slot on the bus.

## The one rule

Every horizontal decision is a compare against the **H counter**. That covers:
- the window,
- the bitplane load,
- the sprite start.

**H counter properties:**
- 9 bits, counting 7 MHz cycles. H0..H8 are latched on C7M1.
- STRHOR, STREQU and STRVBL reset it (ORed).
- Nothing else is positional.
- DMA timing matters only through *when* BPL1DAT and SPRxDATA arrive relative to those compares.

## Stages

```
 RGA/D pads ─ register clockogators (cXXX strobes) ─ register latches
                                                         │
 H counter ──┬── DIW compare ── DWIN ─┐                  │
             │                         ├─ CBD ──(C_BD = CBD@C7M1)
             │   BPL1DAT seen latch ───┘   │
             │                             ▼
             ├── PFxH compare ─ load ─ bitplane shifters ─ taps ─ AND C_BD ─┐
             │                                                              ├─ priority ─ colour RAM ─ HAM/EHB ─ 9h serializer ─ pins
             └── HSTART compare ─ 1-px load ─ sprite shifters ──────────────┘    (gated by CBD; collisions use CB2 = CBD & C7M2)
```

### 1. Window and display enable

**DWIN:**
- An SR latch.
- Set at H = DIWSTRT, cleared at H = DIWSTOP.
- On ECS, H8 comes from DIWHIGH, with the legacy rule that stop has H8 = 1.

**CBD = window open AND "BPL1DAT written since the last blank started":**
- The second term is a latch set by the BPL1DAT write.
- An edge detector on the start of blanking clears it (CBL1, delayed by IC12726..12735).
- It is set by **BPL1DAT only**, not by any other BPLxDAT.

**What CBD gates:**
- the bitplane bits (IC12105/12106/12109/12110: `BxQ15 & C_BD`);
- the sprite visibility/priority terms (IC12163..12225, with SAB*/S*ABF);
- the collision rows (CB2).

**Consequence: a sprite is not shown on a line with no BPL1DAT write.** This was checked in the netlist: the same sprite with 0 bitplane words never appears.

**Measured edges** (replay at 28 MHz):
- The window opens 1 lp earlier than "H == DIWSTRT through the bitplane pipeline" would suggest, in every mode. The stop edge falls outside the replay capture and is assumed to follow the same latch.
- "BPL1DAT seen" takes effect 2 lp (8 SHRES pixels) after the write's CCK, for bitplanes, sprites and the BRDRBLNK border alike.

### 1b. Blank

**Horizontal blank (STOPDIW, cross-coupled NOR IC12547):**
- set by H = $10 (HCMP3, latched C7M2; drawn as $30);
- cleared by H = $5D (HCMP4, latched C7M2; drawn as $7D), but only when the vertical-blank latch is clear.

**Vertical blank (IC12504):**
- set by the STREQU or STRVBL strobe;
- cleared by **STRHOR** (the net drawn as "cDIWSTOP" is the STRHOR decode; see the PIN_RENAME rotation in tools/fixups.py). STRLONG leaves it.

**H counter (HC_CLR):** set to 2 (see "H counter timing") by STREQU, STRVBL and STRHOR only. STRLONG just sets LONGSTR (Agnus sends it in the line's second refresh slot, after STRHOR). VHPOSW ($02C) loads H (HC_LD).

**LONGSTR** is reset by the same three strobes. LSTR (LONGSTR latched while CBL3 is high) adds one C7M stage to the gun data, ZD and CBL4 (IC11806), so the whole long line, blank included, comes out 1 lp later.

**CBL3 (blank to the pins):**
- CBL3 = (EXTBLKEN ? the CBL# pad : STOPDIW) | (BRDRBLNK & ECSENA & ~CBD, one lp late).
- It reaches the RGB pins through C7M latches as CBL4, and blank is black.
- CBL1, which clears "BPL1DAT seen", is read back from the CBL# pad. sim/tb_replay.v ties that pad high, so in the replay that clear never fires.

### 2. Bitplane path

Each bit of each plane goes through three stages:

```
BPLxDAT latch (cBPLxDAT) → BPL_LDAT latch (on every BPL1DAT write, all planes at once) → shifter (on BPLx_LD)
```

That is the same as denise.v's DAT → TMP → SHF.

**When the load (BPLx_LD) happens:**
- **Arm:** an SR latch (IC12243/12244) is set by the BPL1DAT write and cleared by the load itself. There is one for PF1 (odd planes) and one for PF2 (even planes).
- **Compare (isPLAYFIELDx):** `H[1:0] == PFxH[1:0] && (SHRES || H2 == PFxH2) && (SHRES || HIRES || H3 == PFxH3)`. Masked bits are ignored **on both sides**:
  - lores scroll range is 0–15 lp;
  - hires is 0–7 lp, and bit 3 of the nibble is ignored;
  - SHRES is 0–3 lp, and bits 3:2 are ignored.
- **Load:** `isPFx = latch_C7M2(compare & armed)`, then `BPLx_LD = isPFx & (BPU ≥ x)`. Planes beyond BPU are never loaded.

**Load against a new word (src/ecs8373.v departs from the netlist, 2026-12-27).** For each fetch position one scroll value makes a load coincide with the next BPL1DAT. As drawn, BPL_LDAT and BPLx_LD are both open in C7M2, so the new word falls through, the waiting word is lost and the line sits one word left. An A500+ in DblPAL/DblNTSC showed that symptom (picture 16 px left of the sprites, first word missing). denise.v loads the waiting word instead, which makes every scroll value continuous. Confirmed on the A500+ the same day: the crop and the click offset are both gone. Not compared with a real 8373. `NETLIST_LDAT` selects the netlist's behaviour and replay.py sets it by default; with `NETLIST=0`, 211 of the 1880 stored rows differ.

**Shift clocks.** There is one clock per mode and playfield. Their schematic names are misleading:
- "BPL5/6_SH" is the lores clock;
- "BPL3/4_SH" is the hires clock (HRES);
- "BPL1/2_SH" is the SHRES clock.

Each 7 MHz cycle shifts 1, 2 or 4 bits.

**Output taps:**
- Q15 on every plane.
- Q14 on planes 1–4, for the second hires pixel.
- Q12–13 on planes 1–2, for SHRES.
- **Planes 5/6 work in lores only:** they have no hires tap, and their shift clock is gated off in hires and SHRES.

All taps are latched on C7M1.

### 3. Sprite path (one copy per sprite)

**Registers:** POS[7:0] and CTL[0] latches, plus the DATA/DATB data cells.

**Arm:** an SR latch; DATA sets it and CTL clears it.

**Start compare:** `isSPRn = (H[8:0] == {POS[7:0], CTL[0]}) & armed`.
- This is open-drain wired-AND, with **no offset**.
- It is latched on C7M2 into a **one-lp load pulse** (IC12430) into the A/B shifters.

**Width:**
- 1 lp per sprite pixel in lores and hires.
- In SHRES, CTL bit 4 adds one SHRES pixel, and **sprites 4–7 are replaced by sprites 0–3's second pixel stream**.

The visible pixels then go through priority, which CBD gates.

**SHRES sprite colour** (netlist, tested with every mixed pair):
- Each 7 MHz group pairs two hires sprite pixels: a (first) and b (second), using the lowest sprite 0–3 that has a pixel in the pair.
- Index N = 16 + 4b + a, for any sprite number.
- The first half (2 SHRES pixels) shows hi(COLOR[N]) if a ≠ 0, else hi(COLOR00).
- The second half shows lo(COLOR[N]) if b ≠ 0, else lo(COLOR00).
- A (0,0) pair shows the playfield.

### 4. Priority, colour, output

These are covered in README.md:
- BPLCON2 latches are inverted;
- in DPF the front playfield is chosen first;
- the N bank (COLOR16–31) serves sprites and the upper lores colours;
- the S/M ports serve SHRES: per group p0..p3, S = COLOR[{p2,p0}] and M = COLOR[{p3,p1}], and the four pixels are hi(S), hi(M), lo(S), lo(M). hi() keeps each gun's bits 3:2 and lo() bits 1:0, each doubled to 4 bits;
- the HAM hold updates at 7 MHz;
- the 9h serializer drives the pins.

## Measured alignment (netlist replay of vAmigaTS Sprites/align/spralign)

**Setup:** DIWSTRT $2C71, DDFSTRT $38, sprites at HSTART $80 + 32k.

**Results by mode:**
- **Lores and hires:** sprite *k* covers the playfield stripes exactly. In the upper half (sprite colour = stripe colour) nothing shows.
- **SHRES:** only 4 sprites show, at the same x as in lores/hires.

This matches the A500+ (8373) photo, where SHRES also shows 4. The vAmiga reference image shows 8.

## H counter timing

A strobe written in CCK slot s gives, in the netlist:
- H = 0 in the second half of slot s+2;
- H = 1 at the start of slot s+3;
- then 2 lp per slot.

**The real chip is 2 lp further on: the strobe sets H to 2, not 0** (2026-12-27). H = 2 in the second half of slot s+2, H = 3 at the start of s+3. The netlist as extracted cleared every counter cell. The evidence:
- In Lisa's `horiz` sheet the cell loaded from D0 is an HCNTS (set) among HCNTR (reset) cells. The reset values noted in denise.v for OCS and AGA say the same, and UAE starts at 1*2.
- With 0, an A500+ showed sprites, window and bitplanes 2 lores pixels late against copper colour writes, and scroll values 14/15 (hires 6/7) one word left at the standard fetch (Planet Rocklobster's vectorplot, rotozoom and scroller). With 2 all of it lines up.

Both `src/ecs8373.v` and the netlist (`HC_SET` in tools/fixups.py) now reset to 2. Defining `NETLIST_HC0` gives the old value, for logs made with the older netlist (`HC0=1 python3 sim/replay.py ...`). The `cfg_aga = 1` pipeline in denise.v still behaves as if H were reset to 0.

This fixes where a BPL1DAT write lands against the scroll compare. denise.v's old reset value (lp 2 at the strobe) put H 1.5 slots early. Lores and hires hid that, because their 16/8-lp compare period is coarse. SHRES then loaded every word 4 lp (one fetch) late.

## src/ecs8373.v: the video path as in the chip

Since 2026-12-26 denise.v's ECS video path is `../src/ecs8373.v`, written from the netlist's equations instead of tuned to match its output. It covers the H counter, window, blank, burst, shifters, priority, colour RAM, HAM/EHB, ZD, the pin serialiser and collisions. denise.v keeps the bus, the register file, JOYxDAT and DENISEID. The older pipeline in denise.v now only drives the pins with `cfg_aga = 1`, and the sections below about its delays (MD_*, *_DLY) are history.

**How it is built.** The chip works once per 7 MHz cycle on up to four pixels in parallel and serialises at the pins. One cycle is four 28 MHz ticks, T0..T3:

| | T0 T1 (C7M high) | T2 T3 (C7M low) |
|---|---|---|
| Latches open | C7M2 ("L2") | C7M1 ("L1") |
| Register taken at | `lat2_en` = start of T2 | `lat1_en` = start of the next T0 |
| What changes at its start | S_HRES (SHRES latched again on CAS1) | bus writes, H, HRES |
| SHRES pins | p0 (S hi), p1 (M hi) | p2 (S lo), p3 (M lo) |
| Hires pins | S | M |
| Lores pins | S | not driven, the pin holds |

- An L2 latch sees a register as it was before a write in the same cycle, an L1 latch as it is after it. S_HRES follows SHRES half a cycle later. The staggered mode switch, the BPLCON1/2/3 latencies and the rest all follow from those two facts, with no tuned delay anywhere.
- Shifters move once per cycle: planes 1/2 by 4 in SHRES, planes 1-4 by 2 in hires, all six by 1 in lores; sprites 0-3 by 2 in SHRES, otherwise 1.
- The pads switch to SHRES with the SHRES latch itself, half a cycle before S_HRES. When SHRES ends, p2 of that cycle still comes out and p3 does not: the pin holds p2.
- The five ZD output switches have bootstrapped gates that still let an enable through as it changes with the clock edge (`bootstrap_t`). ZD goes to GAUD together with RGB going black. A BPLCON0/BPLCON3 write can leave one or two ZD pixels that depend on gate delays; `replay.py` counts those ("let through") and does not fail them.
- A BPLCON0 write from SHRES to hires has one cycle where both the SHRES and the hires shift strobes are on (S_HRES lags HRES). Planes 1/2 cells are then driven from the tap 4 back and the tap 2 back at once, and take the AND of the two (NMOS wired-AND, a decision, not something the drawing states). The netlist does the same through `fixups.BPL_SHIFT_GATES`; as plain switches those nodes went to X and the model kept the old bits.
- VHPOSW: H = 2 x D[7:0] in the second half of slot s+2, the same timing as a strobe's H = 2. denise.v used to load it 4 lp off; no test had ever written it.
- Colour RAM is three 16 x 14 block RAMs (S, M, N ports), read once per cycle.

**Size** (before the rewrite; HX8K, whole design, nextpnr): 2316 of 7680 logic cells (30%), 3 block RAMs, about 85 MHz against the 57 MHz needed.

## Pins and clocks (src/clock.v, src/top.v)

The PLL makes 56 MHz from C7M. Until 2026-12-26 the phase counter behind all internal clocks was free running, so which of the 16 phases met a CCK edge was chance at power-up. It is now set from the CCK pin.

**What the pins do** (Agnus 390544 and Denise 390110 AC tables). One tick is 17.6 ns, 16 ticks per CCK; CCK falls at tick 4 and rises at tick 12, so these numbers line up with `phase`.

| Signal | Good, in ticks | Taken by denise.v |
|---|---|---|
| D, writes | 9.2 to 12 (50 ns before CCK rises, no hold) | end of phase 8 = tick 10+u |
| RGA | 14.2 to 20.5 (40 ns after CCK rises to 10 ns after it falls) | end of phase 14 = tick 16+u |
| MxH/MxV | the mux on CCK shows the plain phase (Y/X) while CCK is high, the Q phase while low | end of phase 0 (plain) and phase 8 (Q) |
| CBL# | C7M rise | seven clocks later (shift register in top.v) |
| D, reads | the system takes them as CCK rises | driven while the CCK pin is low |

u is where the PLL happens to put its edges between two ticks. It can be anything from 0 to 1 and stays fixed after lock; every window above has room for it.

- RGA and D go straight from the pins into the registers, with no synchroniser. That is safe only because of the phase lock.
- The lock looks at every CCK rise. Phase 12 is right, 13 is accepted (the pin may move across a clock edge), and after four wrong rises in a row the count is set again. If the first rise is caught late there can be one correction of one tick shortly after power-up.
- CCK edges come just before the falling edge of C7M. The drawing leaves out an inverter between the C7M pin and the gates that make C7M1, C7M2, CK1 and CK2, and swaps CDAC1 with its inverse; `tools/fixups.py` (`C7M_INV`) corrects both from the layout, so the netlist now takes C7M with the polarity of the pin.
- Write data must stay on D until CCK and C7M have both fallen: VHPOSW passes the live bus into the H counter. The netlist's internal data-in bus has a few units of delay for the same reason (`tools/run_sheet1.py`): with one unit, a write in the slot after VHPOSW got into the counter.

`sim/replay.py pins` checks this: `../sim/pins_tb.v` drives all of `top.v` with that timing, puts garbage on RGA and D outside the windows, and compares video and reads with the stored netlist logs.

## denise.v against the netlist (history: the old pipeline)

The same register schedule was fed to both, 1432 SHRES px (28 MHz) per line. A row passes only at the constant origin offset (−16 px) with no differences.

| # | What | Netlist (8373) | denise.v | Status |
|---|---|---|---|---|
| 1 | Sprite start | H == HSTART | was `r_rhpos - 32`: **8 lp late** relative to the playfield | **Fixed** in src/denise.v |
| 2 | Sprite first pixel | full width | first hires px showed the playfield: the shift phase used `r_rhpos[1:0]` but the load used `r_rhpos_lol` | **Fixed** |
| 3 | Scroll compare | PFxH masked like H | PFxH was unmasked: hires nibble ≥ 8 or SHRES ≥ 4 **never loaded**, so the line was blank | **Fixed** |
| 4 | Lores 0–15 / hires 0–7 scroll | — | matches (706/708 px per line) | OK |
| 5 | Window open | — | opened 1 lp late | **Fixed** (compared 1 lp early) |
| 6 | SHRES sprites 4–7 | hidden (second stream of 0–3) | shown | **Fixed** |
| 7 | Display enable | BPL1DAT only, 2 lp after the write, cleared at blank start | any BPLxDAT, at once, cleared at hpos $13 | **Fixed** |
| 8 | BRDRBLNK | border black with ECSENA | commented out; ECSENA never decoded | **Fixed** |
| 9 | `w_wregs_clx_en` | — | declared twice ($00E read, $098 write) | Not fixed |
| 10 | Blank | H $10–$5D (then read as $30–$7D), vertical blank until DIWSTOP | never blanked | **Fixed** |
| 11 | H reset | see "H counter timing" | 1.5 slots early: SHRES loaded 4 lp late | **Fixed** |
| 12 | SHRES colour | S/M ports, hi/lo halves | UAE-style pairs | **Fixed** |
| 13 | SHRES sprites | pairs, N = 16 + 4b + a, COLOR00 half | 8 sprites, SHRES-wide | **Fixed** |
| 14 | Sprite first pixel | — | one SHRES pixel of the previous colour index (spr_vis ahead of r_clut_hi) | **Fixed** |
| 15 | SPRES | no latch on the 8373 | decoded under cfg_ecs | **Fixed** (cfg_aga) |
| 16 | ZD | Lisa vdout | border ZD = ~BRDNTRAN, blank ZD = GAUD | Added, **not compared** |

**Sprite fix (1+2), as applied:**

```verilog
r_rhpos_lol <= r_rhpos + 2 - (r_lol_ena ? 4 : 0);        // was: r_rhpos - (r_lol_ena ? 4 : 32)
...
|| (w_SPR_HIRES && (r_rhpos_lol[0:0] == r_SPRxHPOS[i_spr][0:0]))
|| (w_SPR_LORES && (r_rhpos_lol[1:0] == r_SPRxHPOS[i_spr][1:0]))
```

The LOL branch is not tested.

**Scroll fix (3), as applied:** compare `(r_PFxH & w_delaymask)` instead of `r_PFxH`.

**Results after all fixes** (`sim/replay.py`, 28 MHz):

| Set | Rows | Result |
|---|---|---|
| spralign | lores, hires, SHRES | match |
| scroll | lores/hires × k = 0, 3, 7, 8, 13 | match |
| ecs | 12 | match |
| SHRES sprite probes | HSTART $80, $81, $84, $88, $90, $A0, plus hires | match |

- Every row matches pixel for pixel over the whole line, blank and border included, at shift −16.
- The only exceptions are netlist X pixels before the first line has settled.
- The ecs set covers SHRES k = 0/1/3/5, SHRES sprites and mixed pairs, BRDRBLNK on and off, ECSENA off, and a late first BPL1DAT.

**Not covered:**
- the DIWSTOP edge;
- LOL lines;
- HAM and EHB in SHRES;
- DPF priority in SHRES;
- sprites behind the playfield in SHRES;
- vertical blank end (the replay never sends STRVBL).

**Replay harness note.** `sim/prepare_vamiga_trace.rb` keeps only vpos ≥ 28. That drops the copper list's frame-top setup:
- BPLCON1/2/3,
- DIWSTRT/STOP,
- COLOR00/01/17/21/25/29,
- the lores section's sprite POS/CTL.

So `rtl_spralign_plus_trace` ran with power-up values. In particular BPLCON2 = 0 put the playfield in front of the sprites, which hid most of them.

The script now keeps those writes and sends STRHOR rather than STREQU on captured rows. The stored TSV predates that fix: replay it with `--setup sim/spralign_setup.txt`.

**Second harness bug (fixed in `../sim/replay_tb.v`).** The TSVs list only writes, so the testbench left RGA on the last written register through the idle slots after it. denise.v latches RGA every CCK, so every strobe repeated over the following idle slots and kept resetting H; any other write repeated too. RGA now returns to $1FE one slot after each write, as on the bus.

The earlier calibration (sprite offset, "SHRES sprites 4 lp late") was partly against this artefact and has been redone. `../sim/spralign_trace_tb.v` has the same pattern and should get the same fix.

## Lockstep replay (`sim/replay.py`)

`sim/replay.py` feeds the same per-CCK register schedule to the netlist (`sim/tb_replay.v`, Icarus) and to denise.v (`../sim/replay_tb.v`, Verilator, `+x2`). It then compares each row at 1432 SHRES px.

```
python3 -I sim/replay.py trace ../test-output/spralign_plus_replay.tsv 70,140 out/rp --setup sim/spralign_setup.txt
python3 -I sim/replay.py scroll out/sc            # synthetic scrolling, lores k=0/3/7/8/13, hires likewise
python3 -I sim/replay.py ecs out/ecs              # SHRES colour/sprites, blank, display enable, BRDRBLNK
python3 -I sim/replay.py run out/sc               # netlist about 17 s per line; --no-netlist reuses net.log
```

`sim/replay.py regress` reruns denise.v against every stored netlist log in `sim/regress/` (1880 rows in 163 schedules, all agree 2026-12-28 with the layout corrections; git-ignored). `replay.py fuzz` makes new random cases; its `wild` feature writes any register at any slot.

Pixels where the netlist is X are skipped, so an X hides mismatches. Two kinds of latch have no reset and stay X until first written: each sprite's armed flag (SPRxCTL/SPRxDATA) and the STREQU/STRVBL burst gate. The fuzz preamble writes them all once. After a change to the netlist the stored logs in `sim/regress/` are stale and need re-simulating.

The two captures start a constant 12 SHRES px apart (DEN_OFF). A row passes only at that shift with no RGB, ZD or burst differences inside the window, so a mode whose pipeline is off shows up as a wrong shift.


**DENISEID.** The chip drives all 16 bits: any register read, DENISEID included, sets RD, and RD enables every D pad (IC12088_A, IC12707_A, OED_n). DENISEID only pulls D0out/D1out low; the internal pull-ups make the other bits 1, so it reads $FFFC. denise.v drove only D0/D1 from 2026-12-26 to 2026-12-27, which left leftovers on D2-D15 in the A500+. The benches missed it because they gave D pull-ups; they now show an undriven bit as x or z.

**Register reads.** Until the evening of 2026-12-26 reads were not really compared: replay.py took the netlist's value at the end of the read slot, when the chip has already let go of D, and `z` counted as agreement. It now takes the value just before CCK rises. That showed three things:

- CLXDAT is live. The chip shows the collision latches through while CCK is low; denise.v returned a copy up to one CCK old. Fixed (`clx` drives `clxdat` directly).
- **Mux polarity.** On the machine the plain phase (Y/X) is on the M pins while CCK is high and Q while it is low (Lisa spec port table; confirmed 2026-12-27 by the pointer direction in an A500+). The netlist as drawn only counts the right way with Q on the high half, so its sampler enables (IC12668 B/C) or its A/B names look swapped. Not fixed: tb_joy.v and tb_replay.v still feed the netlist the other way round, while the denise.v benches use the real polarity. Both see the same logical phases, so the reads still compare.
- A step on a joystick pin shows in a read three CCKs later. Fixed in `../src/quad.v`.
- Six CLXDAT reads had bits set that denise.v did not have. That was the netlist model: 1 ns pulses on the collision set gate, from signals that switch in the same instant, put the NOR latch into endless oscillation. The set gates now have two units of delay, which drops such pulses (`tools/run_sheet1.py`).

### Findings 2026-12-26 (applied to denise.v)

- Shifter cells: the SHRES shift strobe (BPL1/2_SH) reaches only planes 1/2, the hires one (BPL3/4_SH) planes 1-4, the lores one all six. In SHRES planes 3-6, in hires planes 5/6 hold their loaded word. The SHRES shift follows S_HRES (CAS1), HRES the BPLCON0 latch.
- Hires: planes 5/6 reach only the first pixel of each lores pixel (the second-pixel path has Q14 of planes 1-4 only). The N bank address CNA = sprite index | (HS_RES# & planes 1-4), so a hires playfield colour 16-31 reads COLOR16.
- CNS2 (the N port for SHRES p0) = sprite in front OR (plane 5 & C_BD & ~HAM & ~DPF): SHRES with 5+ planes shows hi(COLOR16+) on p0.
- ZDBPEN muxes (hm0-3): p0 B1-B6 Q15, p1 B1-B4 Q14, p2/p3 B1/B2 Q13/Q12, raw taps without the window gate (ZD shows plane bits in the border).
- BPLCON2 at the output stage (KILLEHB, the PFxP <= 4 check): 6 ticks after den's write; SHRES priority decode 10.
- Sprite HSTART compares against the chip's H, which reaches $1C3-$1C5 before the strobe clears it.
- BURST: BST# = ~(VBLSTR through 3-4 C7M latches, LSTR adds one) & COLOR). Window H $040-$052 (drawn as $072). Now compared in lockstep (replay.py `burst`): 0 differences over the whole fuzz regression, long lines included (den delays it one lp under LSTR, like the pixels).

### Findings 2026-12-26, second pass (applied to denise.v)

- DIW H8 (IC12505-12512, H8STR): one "legacy" flag, set by a write to DIWSTRT *or* DIWSTOP, cleared by DIWHIGH. While set, start H8 = 0 and stop H8 = 1 for both comparators; otherwise both come from the DIWHIGH latches (D5, D13). So a DIWSTRT write after DIWHIGH also puts the stop back to $1xx (the window can then stay open into the next line).
- ZD in HAM: no special case. ZD keys the S address (planes 1-4) like any pixel, modify pixels included; ZDBPEN works on them too.
- HAM modify data XC0-3 is the S colour address CSA (latched C7M1/C7M2), not the raw planes. In lores/hires that is planes 1-4; in SHRES it is {p2, p0} after the priority mask.
- Hires HAM: only the first pixel of a 7 MHz cycle goes through the S path (hold/modify). The second pixel is the plain M-port colour and leaves the hold alone.
- SHRES HAM: the S path's hold is loaded once per group. The control is planes 6/5 Q15 (held words); p0 shows hold[3:2] and p2 hold[1:0] per gun. The M path (p1/p3) has no HAM.
- EHB (LCN) is plane 6 Q15 whatever BPU or the resolution. In SHRES that is plane 6's held word: S path p0 = {0, X3}, p2 = {X2, Y1}.
- CNA = sprite index (gated by n_8BE# = ~n_8H_Q2 | HRES | S_HRES) | CNI. In hires the sprite index always reaches CNA, so a plane-5 pixel (BPU 5/6) shows COLOR[16 | sprite index] even behind the playfield.
- SPRxCTL ATT reaches the colour select ~6 ticks after den's write.
- Collisions: S54C/MBPA are C7M1 latches of unwindowed data. They set the clx_cell SR latch through CB2 = CBD & C7M2. A read clears it from 1.5 C7M after the read slot, for one CCK (den CLX_HOLD 14), and clear wins. The netlist TB now samples read data at the slot end (CAS fall), as a real bus does. Before that, about 1 in 30 CLXDAT reads looked wrong.
- SHRES->hires/lores: the S/M address muxes (SH_RES = S_HRES latched C7M1) keep SHRES addressing for about 12 ticks after the output stage switches (den MD_ADDR).
- PF2P/PF1P/PF2PRI reach the lores pf_front decode 6 ticks after den's write (LPF_DLY).
- (Modelled since, see src/ecs8373.v above.) Was not modelled: the transients for a few lp after a mid-line SHRES<->lores/hires switch (the CNS chain keeps the old semantics about 1.5 C7M, among others), and the same after a BPLCON0 write at CCK 2 (inside hblank on real hardware).
