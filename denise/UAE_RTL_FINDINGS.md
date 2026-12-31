# UAE Denise Timing vs. RTL

> Written against an early version of `denise.v`. The files, line numbers and most findings no longer apply; kept for its description of UAE.

## Scope and Confidence

This comparison uses the checked-in UAE rewrite in `uae/custom.cpp` and the Denise renderer in `uae/drawing.cpp`, against `denise/src/denise.v` and its clock/integration modules. UAE has a cycle-oriented Agnus/RGA scheduler, but its Denise output is reconstructed by software renderers. Its rules are strong behavioral evidence, not a gate-level timing specification. The local clock notes are design documentation, not an independent measurement of a physical chip.

The high-confidence findings below are directly visible in the event ordering and state updates. The sprite-coordinate conclusion is conditional: RTL and UAE encode sprite positions in matching 35 ns coordinate units, but the RTL horizontal counter's phase origin must be confirmed on a waveform before turning the apparent eight-lores-pixel discrepancy into a silicon-level assertion.

## Clock and Coordinate Vocabulary

The Amiga timing hierarchy relevant here is:

| Domain | Approximate period | Role in this comparison |
|---|---:|---|
| 28 MHz master (RTL `clk`) | 17.86 ns | State-update clock in the FPGA implementation |
| 28 MHz pixel event (`c28m`) | 35.7 ns | ECS super-hires output/shift quantum in this RTL |
| 14 MHz pixel event | 70.4 ns | Hires quantum |
| 7 MHz pixel event | 140.8 ns | Lores quantum; the CCK transition rate |
| CCK full period | 281.7 ns | About 3.55 MHz; CCK has both transition edges within this period |

These rates follow the RTL's 56 MHz internal clock and event enables and the PAL/NTSC chipset clocks documented in UAE. A low-resolution pixel is not one complete CCK period: UAE advances its Denise counter by two units per CCK and emits two low-resolution subpositions in the rendering loop. UAE's resolution constants likewise encode 8/4/2 internal units per lores/hires/superhires pixel. See [clock generation](src/clock.v#L64), [UAE resolution and chipset constants](../uae/include/custom.h#L47), and [the local phase notes](refs/clocks.md#L1).

Sprite horizontal coordinates have a useful common representation. UAE computes `((SPRxPOS & 0xff) * 2 + SPRxCTL.bit0) << 2`; RTL stores the same position as `SPRxPOS[7:0]` in bits `[10:3]` and `SPRxCTL.bit0` in bit 2. Thus one RTL/UAE sprite coordinate unit is 35 ns, four units per lores pixel, and eight units per increment of `SPRxPOS[7:0]`. UAE's conversion is in [sprwrite](../uae/drawing.cpp#L2676); RTL's register mapping is in [sprite register writes](src/denise.v#L212).

## UAE Behavioral Pipeline

### 1. Agnus schedules memory ownership; Denise consumes fetched words

UAE's `custom.cpp` separates the Agnus memory schedule from Denise pixel generation. The bitplane sequencer uses fetch-mode/resolution cycle tables and a repeating plane order. DDF and DIW/DMA state decide when it runs; `generate_bpl` allocates bitplane RGA slots and `generate_sprites` allocates sprite slots. Sprite requests are made on selected odd horizontal positions and are constrained by the playfield start. UAE explicitly allows the last bitplane cycle to be used by sprites when bitplane DMA ends early. See [fetch-cycle tables](../uae/custom.cpp#L934), [bitplane sequencing](../uae/custom.cpp#L9822), [DDF start/stop decisions](../uae/custom.cpp#L9864), and [sprite slot scheduling](../uae/custom.cpp#L10154).

An allocated DMA slot is not the same event as the visible pixel. On the RGA output side, UAE fetches the sprite or bitplane word, writes the corresponding Denise data register, and advances its pointer. The slots can be withheld or moved by other DMA users; the Denise renderer then handles the register-to-shifter path. The RGA output path is in [custom.cpp](../uae/custom.cpp#L12052). This distinction matters: a Denise-only RTL test that writes `SPRxDATA`/`BPLxDAT` directly cannot establish Agnus contention timing.

### 2. Sprite data register, position match, and output are separate events

UAE treats sprite data registers as staging storage. A `SPRxDATA` write arms a sprite; `SPRxPOS`/`SPRxCTL` establish its horizontal compare coordinate. On a compare, `matchsprites2` copies the staged A/B words into the sprite shifters. The renderer starts with an explicit one-lores-pixel delay after horizontal arming, then shifts at the selected sprite resolution. Relevant code: [sprite position/data writes](../uae/drawing.cpp#L2676), [position-match and shifter copy](../uae/drawing.cpp#L4984), [one-lores-pixel start delay](../uae/drawing.cpp#L2599), and [sprite pixel extraction/shift](../uae/drawing.cpp#L4371).

The same-cycle write rules are intentional and asymmetric. UAE documents that a coincident `SPRxDATA` write and position match may display the old or new word depending on the low position bit; a coincident `SPRxPOS` write copies the old shifter contents before accepting the new position. `sprwrite` also explicitly copies the old data when an already-armed sprite is rewritten at its match. RTL needs equivalent edge ordering if writes and matches can coincide; a generic “capture armed, then compare” pipeline does not encode these cases. See [UAE's documented ordering](../uae/custom.cpp#L4155) and [rewrites at a match](../uae/drawing.cpp#L2676).

### 3. Bitplane start and sprite start are not the same event

UAE gives `BPL1DAT` an early sprite-enable effect and a separately delayed bitplane-enable effect. Its comments specify that sprites are enabled two lores pixels earlier than bitplanes; the general Denise code also describes sprite visibility one lores pixel ahead of bitplanes. This is a real behavioral offset, not an arbitrary renderer compensation. See [BPL1DAT early enable](../uae/drawing.cpp#L3602) and [the distinct BPL1DAT processing](../uae/drawing.cpp#L3729).

### 4. UAE's rendered pixel order

For each output subposition, the active renderer first performs horizontal match logic, reads the current bitplane pixel, advances the bitplane shifter, applies pending BPLDAT copies/scroll, then obtains and mixes the sprite pixel against that bitplane value. For example, the OCS/ECS generated paths call `matchsprites(cnt)` before sampling; the AGA path shows the bitplane sample, shift/copy, sprite extraction, and merge in one sequence. See [OCS/ECS match call](../uae/linetoscr_ocs_ecs.cpp#L2123) and [the explicit sample/shift/mix order](../uae/drawing.cpp#L6161).

`do_denise_cck` applies register/RGA changes through indexed positions around each CCK, while the renderer visits two lores subpositions. It also maintains separate Denise horizontal-counter and pixel-resolution state. Therefore the software output should be compared at the same Denise subposition and with the same chipset mode; comparing only a DMA hpos or an unqualified image x coordinate can introduce a false one-pixel disagreement. See [UAE CCK/RGA event expansion](../uae/drawing.cpp#L4766).

## RTL Pipeline as Written

1. **Bus capture and register update.** `top.v` samples external RGA when external CCK is high and DB when it is low, then passes both through two 56 MHz synchronizer stages. Inside Denise, RGA is latched on `cck_e && cck`; the data bus is registered and writes are applied on a later CCK event. See [external capture and synchronizers](src/top.v#L75) and [Denise bus latching/writes](src/denise.v#L193).

2. **Horizontal timebase.** `r_rhpos` is advanced from internal 14 MHz events and divided into `r_hpos` lores-coordinate bits and subposition bits. The sprite register coordinate encoding matches UAE's encoding described above. The counter update and documented relationship are in [the horizontal counter](src/denise.v#L134) and [its increment/reset logic](src/denise.v#L346).

3. **Bitplane path.** BPL1DAT captures its word and the other current BPLDAT values into temporary registers and sets PF1/PF2 load flags. On `c28m`, each group loads on its scroll comparator or shifts under `w_bpl_shift`; the selected bit is then registered into `w_bpl_bus`, gated by the horizontal window. The RTL uses 7/14/28 MHz shift rates for lores/hires/superhires while the output-pixel enable uses 7/14/28 MHz respectively. See [pixel and shift enables](src/denise.v#L419), [bitplane load/shift/bus sample](src/denise.v#L435).

4. **Sprite path.** Sprite DMA data writes arm the sprite. On every master edge where `c28m` is low, RTL first samples `r_armed` into `r_enabled`, compares `r_rhpos_lol` against the stored sprite position, loads both sprite shifters on a match, otherwise shifts them at the selected sprite rate, and registers `w_spr_bus` from the shifter MSBs. All of these assignments are nonblocking, so the bus register observes the pre-edge shifter contents, including on a load edge. See [sprite staging writes](src/denise.v#L212) and [sprite match/shift/bus capture](src/denise.v#L516).

5. **Composition and output.** On `c28m`, RTL registers the bitplane lookup index and sprite visibility/color index. Palette lookup registers update on every master edge from those registered indices. RGB selects the sprite palette whenever `c28m && spr_vis`, but selects playfield RGB only on `w_pixel_clk`. Thus the two visible paths do not have a single common sample/commit enable: the playfield index is derived from a bus registered on `c28m`; the sprite index is derived from a bus registered on the opposite half-phase; both then pass through their own composition registers. See [bitplane composition](src/denise.v#L630), [sprite composition](src/denise.v#L662), and [palette/output selection](src/denise.v#L698).

## Findings

### 1. Internal video phase is not explicitly aligned to the external chipset phase

**High confidence; strongest system-level risk.** The top-level receives external `CCK` and `CDAC_n`, but the internal `clock` module is driven only by `C7M`; its 4-bit phase counter has no reset/phase-capture input. The derived CCK/CCKQ/CDAC aliases are therefore frequency-related to the local PLL, but the source shown does not establish their phase relative to the external CCK/CDAC used to capture RGA/DB. See [top-level clock connections](src/top.v#L34), [external bus capture](src/top.v#L75), and [free-running phase generation](src/clock.v#L64).

That is a phase-origin ambiguity at the very boundary where a sampled RGA address and its later data must be interpreted by `cck_e && cck`. Even a stable one-event offset can move register writes relative to sprite-position comparisons; startup phase variation or a CDC boundary transition can make it appear inconsistent. The FPGA implementation needs either a documented, measured phase relationship or explicit phase acquisition/validation. The no-reset property of Denise does not remove the need to establish a known phase between externally supplied bus events and locally generated enables.

### 2. Sprite compare uses a delayed coordinate, while UAE compares the beam coordinate

**High confidence in the code difference; medium confidence in its pixel consequence until the counter origin is measured.** RTL computes `r_rhpos_lol <= r_rhpos - 32` (or `-4` when `r_lol_ena`) and compares that value to the position register. Given the register encoding above, `32` is eight lores pixels and `4` is one lores pixel. UAE's normal path matches the sprite at `xpos & ~3` and then applies a one-lores-pixel shifter-start delay. It does not express an eight-lores-pixel-late compare in that coordinate system. See [RTL compare offset](src/denise.v#L526) and [UAE match/start behavior](../uae/drawing.cpp#L4984).

If `r_rhpos` is the same beam-coordinate origin as the sprite register (as its counter use and register scaling imply), the RTL's ordinary compare fires when the beam is eight lores pixels beyond the programmed coordinate, rather than at the compare followed by the documented one-pixel startup delay. The `r_lol_ena` branch instead changes this to one lores pixel. This is the most direct candidate for a large fixed sprite/bitmap displacement or a mode-dependent displacement. Confirm the raw compare edge against the effective beam pixel before editing the constant: a counter-origin offset could account for some or all of the subtraction.

### 3. The RTL omits UAE's same-event sprite-write/match ordering

**High confidence; likely source of application-dependent edge errors.** `r_armed` changes on the CCK-qualified bus write, while `r_enabled` samples the prior `r_armed` value on a later `!c28m` edge; match logic uses the prior `r_enabled` value. The compare can therefore see a new arm one such event later, and a same-cycle `SPRxDATA`/`SPRxPOS` write has no explicit old-word/new-word resolution. UAE does model those cases explicitly. A write landing near a match can produce a one-or-more-subposition difference depending on phase, independent of the main coordinate offset. See [RTL arm/position/data writes](src/denise.v#L212), [RTL enable pipeline](src/denise.v#L532), and [UAE same-cycle rules](../uae/custom.cpp#L4155).

### 4. Bitplane and sprite samples enter composition on opposite phases

**High confidence in structural asymmetry; likely contributor to small persistent alignment errors.** `w_bpl_bus` is registered under `c28m`; `w_spr_bus` is registered under `!c28m`. The composition registers update under `c28m` and consume the previous values. A sprite bus sample is consequently taken a half 28 MHz interval (one 56 MHz tick, about 17.9 ns) later in the master phase than the bitplane sample that feeds the same composition phase. This may be intentional if the shifter/compare offsets compensate for it, but no shared pixel tag or explicit delay makes that alignment invariant. The downstream palette/output stage adds further registered latency, and sprite and playfield output updates use different enables. See [bitplane bus register](src/denise.v#L494), [sprite bus register](src/denise.v#L548), and [composition/output registers](src/denise.v#L630).

UAE's normal pixel path instead samples the playfield and sprite data in one output-subposition iteration and applies the sprite mix to that sampled playfield pixel. This does not prove the hardware has zero internal propagation delay; it does make clear that UAE's externally visible contract is a common output sample. The RTL needs an explicitly equivalent sample index, even if the internal paths retain different phases.

### 5. BPL1DAT early sprite visibility is not represented as an explicit offset

**High confidence; may affect display-window edges more than ordinary sprites.** RTL sets both bitplane load flags when BPL1DAT is written and masks both buses with the same `r_hwin_ena`. UAE separately makes sprites visible earlier than bitplanes around BPL1DAT and models the bitplane trigger delay. The RTL's shared window mask does not encode that difference. This matters for sprite pixels at the first playfield pixels and for sprites crossing the DIW start edge, even if the main horizontal sprite compare is corrected. See [RTL BPL1DAT load and common window gating](src/denise.v#L448) and [UAE early-enable behavior](../uae/drawing.cpp#L3602).

### 6. Existing alignment benches do not assert the pixel offset

The smoke bench checks that several expected colors appear, not that a known sprite edge coincides with a known bitplane edge. The trace bench validates row length and color presence. The trace preparation script consumes `VAMIGA_DENISE_TRACE`, not UAE's event stream. These are useful integration/regression checks but cannot discriminate a one-subposition offset, a fixed compare displacement, or an external phase-origin error. See [smoke assertions](sim/spralign_smoke_tb.v#L160), [trace assertions](sim/spralign_trace_tb.v#L91), and [trace source/translation](sim/prepare_vamiga_trace.rb#L1).

## Recommended Discriminating Checks

1. Capture `r_rhpos`, `r_rhpos_lol`, stored `SPRxHPOS`, `r_enabled`, both shifter MSBs, both registered buses, `w_pixel_clk`, `bpl_clut`, `spr_clut`, and final RGB against an external CCK edge. Use one isolated sprite bit and one isolated bitplane bit at known adjacent coordinates. Record the first raw master-clock edge at which each pixel becomes visible; do not infer the offset from a scaled screenshot.
2. Repeat with all supported resolutions and sprite resolutions, with and without `r_lol_ena`, and at the DIW start. First verify that the sprite compare occurs at the intended beam coordinate; only then adjust the `-32`/`-4` lead or the shifter-start delay.
3. Sweep the external CCK phase relative to the generated 56 MHz phase in simulation or on hardware. The intended result is either a defined acquisition to one phase or a documented invariant phase. Check address capture, data capture, and the Denise write enable together.
4. Exercise writes to `SPRxDATA`, `SPRxPOS`, and `SPRxCTL` immediately before, on, and after a match, including both values of the low X bit. Compare with UAE's documented old/new data ordering.
5. Keep Agnus contention validation separate: feed cycle-tagged DMA/RGA events, including bitplane/sprite overlap and the final bitplane slot, before attributing a fetched-word shift to Denise's pixel pipeline.

## Bottom Line

The first correction target should be the phase relationship between external bus capture and internally generated CCK events; the current source does not establish that relationship. Next, validate the sprite compare coordinate: the RTL subtracts 32 raw units (eight lores pixels in the stored coordinate scale) where UAE compares at the programmed coordinate and starts the shifter with a one-lores-pixel delay. Finally, make the playfield and sprite paths consume a common named pixel/subposition, with explicit delays, rather than relying on opposite-phase bus registers and subsequent independent enables.

Do not change the sprite offset solely from this static comparison. The counter-origin waveform check in item 1 determines whether the `-32` is an erroneous late compare or a deliberate compensation for an earlier internal beam origin. The UAE evidence establishes the event ordering and externally visible behavior; it cannot by itself establish the FPGA's pin-to-internal-clock propagation or the exact analog output aperture.