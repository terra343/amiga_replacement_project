// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2026 Renee Cousins, The Buffee project
//
// Lets the CPU onto the chip bus, and ends its cycles with DTACK.
//
//   68000 state      S2     S3     S4     S5     S6     S7
//                 _______        ______        ______
//   7 MHz                \______/      \______/      \______
//                         _____________               ______
//   CCK           _______/             \_____________/
//                                _____________
//   CCKQ          ______________/             \_____________
//
//   phase         [ idle][start][     ][ end ][ idle][start]
//   granted              [___________________]
//   dtack                       [_____________________ until /AS rises
//   to_chips             [__________________________]
//   to_cpu                             [______________ until the data strobes rise
//
// The CPU can get in at one place in each colour clock, `start`. If /AS is
// there and Agnus does not want the bus, the CPU has it until both clocks are
// low again. If not, the same question is asked 280 ns later.
//
// Everything that is remembered works on `seen`, the pins two clocks ago.
// Outputs that are in a hurry look at `now`, the pins as they are.

module chip_bus (
    input  logic              clk,
    input  gary_pkg::pins_t   now,
    input  gary_pkg::pins_t   seen,
    input  gary_pkg::decode_t now_at,
    input  gary_pkg::decode_t seen_at,

    output logic              ram, regs,       // to Agnus
    output logic              slow_blitter,
    output logic              dtack,
    output logic              to_cpu,          // the buffers between the chip and CPU data buses
    output logic              to_chips,
    output logic              latch            // C4: chip data goes through while 1
  );

  // ---- where we are in the colour clock
  logic idle, start, finish;
  assign idle   = !seen.cck && !seen.cckq;
  assign start  = seen.cck && !seen.cckq;
  assign finish = !seen.cck && seen.cckq;

  // ---- DMA by a card has its own timing for /AS. It counts only after an edge of CCK and then
  //      a rising edge of CCKQ. The CPU does not have to wait for that.
  logic cck_last = 1'b0, cckq_last = 1'b0, dma_1 = 1'b0, dma_2 = 1'b0;
  logic address_ok;

  always_ff @(posedge clk) begin
    cck_last  <= seen.cck;
    cckq_last <= seen.cckq;
    if (seen.cck != cck_last)     dma_1 <= 1'b1;
    if (seen.cckq && !cckq_last)  dma_2 <= dma_1;
    if (!seen.as)                 {dma_1, dma_2} <= 2'b00;
  end

  assign address_ok = !seen.dma || dma_2;

  // ---- what is held for one colour clock. The selects follow the address while the bus is idle,
  //      strobe or not. The others are set by a granted `start`.
  logic ram_q = 1'b0, regs_q = 1'b0, overridden = 1'b0;
  logic chip_cycle = 1'b0, rom_cycle = 1'b0, waiting = 1'b0;
  logic want, dtack_q = 1'b0;

  assign want = start && seen.as && !seen.ovr && !dtack_q;

  always_ff @(posedge clk) begin
    if (idle) begin
      ram_q      <= seen_at.ram  && address_ok;
      regs_q     <= seen_at.regs && address_ok;
      chip_cycle <= 1'b0;
      rom_cycle  <= 1'b0;
      waiting    <= 1'b0;
      overridden <= 1'b0;
    end
    if (want) begin
      if ((seen_at.ram || seen_at.regs) && address_ok && !seen.busy) chip_cycle <= 1'b1;
      if (seen_at.rom_time)     rom_cycle <= 1'b1;
      if (seen_at.slow_blitter) waiting   <= 1'b1;
    end
    if (seen.ovr) overridden <= 1'b1;
  end

  assign ram          = ram_q  && !overridden && !now.ovr;
  assign regs         = regs_q && !overridden && !now.ovr;
  assign slow_blitter = waiting;

  // A grant is over the moment both clocks are low, which `chip_cycle` shows two clocks late
  logic granted;
  assign granted = chip_cycle && (now.cck || now.cckq);

  // ---- DTACK, held until /AS goes away or XRDY asks for a wait. The direct terms start it,
  //      `ack_seen` has taken over long before they end.
  logic ack_seen;
  assign ack_seen = (seen.cckq && chip_cycle) || (seen.cckq && rom_cycle && seen.xrdy) ||
                    (seen.as && seen.xrdy && (seen_at.open_time || dtack_q));

  always_ff @(posedge clk) dtack_q <= ack_seen;

  assign dtack = !now.ovr &&
                 ((now.cckq && granted) ||
                  (now.cckq && rom_cycle && now.xrdy) ||
                  (now.as && now.xrdy && now_at.open_time) ||
                  (now.as && now.xrdy && ack_seen && seen.as && seen.xrdy));

  // ---- the data buffers. A read opens when CCK goes low and lasts as long as the data strobes,
  //      a write opens at once and lasts until CCK rises.
  logic to_cpu_q = 1'b0, to_chips_q = 1'b0;

  always_ff @(posedge clk) begin
    to_cpu_q   <= !seen.ovr && ((chip_cycle &&  seen.read && finish) || (to_cpu_q   && seen.ds));
    to_chips_q <= !seen.ovr && ((chip_cycle && !seen.read && !idle)  || (to_chips_q && !seen.cck));
  end

  assign to_cpu   = !now.ovr && ((granted &&  now.read && !now.cck) || (to_cpu_q && seen.ds && now.ds));
  assign to_chips = !now.ovr && ((granted && !now.read)             || to_chips_q);

  // ---- CCKQ, moved to the falling edge of /CDAC. The latch for chip data runs on this.
  logic latch_q = 1'b0;

  always_ff @(posedge clk) if (seen.cdac) latch_q <= seen.cckq;

  assign latch = now.cdac ? now.cckq : latch_q;

endmodule
