// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// The CIA, MOS 8520: two ports, two timers, a counter with an alarm, a serial
// port, and the interrupts of all of them.
//
// Follows the logic of the 8520R4 as found in its layout. The chip works with
// two latches per cycle, one for each half of E. Together they are a flip-flop
// that changes when E falls, `step` here, on a fast clock of any speed above
// about 20 MHz. Two things happen when E rises, `sample`: the ports are read,
// and an interrupt that came in during a read of ICR comes back.

module cia (
    input  logic           clk,
    input  cia_pkg::pins_t now,

    output logic [7:0]     data,
    output logic           data_oe,
    output logic [7:0]     pa, pa_oe,
    output logic [7:0]     pb, pb_oe,
    output logic           pc,               // port B has been used
    output logic           cnt_low, sp_low,
    output logic           irq
  );

  // ---- Two stages against metastability. The bus counts as it was one clock before E fell.
  cia_pkg::pins_t caught = '0, seen = '0, bus = '0;
  always_ff @(posedge clk) {bus, seen, caught} <= {seen, caught, now};

  logic step, sample, reset;
  assign step   = bus.e && !seen.e;
  assign sample = !bus.e && seen.e;
  assign reset  = seen.reset;

  logic [15:0] write, read;
  always_comb begin
    write = '0;
    read  = '0;
    if (bus.cs &&  bus.read) read[bus.rs]  = 1'b1;
    if (bus.cs && !bus.read) write[bus.rs] = 1'b1;
  end

  // ---- CNT, FLAG and TOD have Schmitt triggers on the chip. Here they have to hold still
  //      for four clocks.
  logic cnt, flag, tod, cnt_pulse, flag_pulse, cnt_q = 1'b0;
  quiet #(.RESET(1'b1)) quiet_cnt  (.clk, .in(seen.cnt),  .out(cnt));
  quiet #(.RESET(1'b0)) quiet_flag (.clk, .in(seen.flag), .out(flag));
  quiet #(.RESET(1'b1)) quiet_tod  (.clk, .in(seen.tod),  .out(tod));

  edge_catcher catch_cnt  (.clk, .step, .in(cnt),  .pulse(cnt_pulse));
  edge_catcher catch_flag (.clk, .step, .in(flag), .pulse(flag_pulse));
  always_ff @(posedge clk) if (step) cnt_q <= cnt;

  // ---- Timers
  logic [15:0] ta, tb;
  cia_pkg::control_t    cra, crb;
  logic        underflow_a, underflow_b, pin_a, pin_b, count_a, count_b;

  assign count_a = !cra.source[0] || cnt_pulse;
  always_comb case (crb.source[1:0])
    2'b00: count_b = 1'b1;
    2'b01: count_b = cnt_pulse;
    2'b10: count_b = underflow_a;
    2'b11: count_b = underflow_a && cnt_q;
  endcase

  timer timer_a (.clk, .step, .reset, .data(bus.data), .count(count_a),
                 .write_lo(write[cia_pkg::TALO]), .write_hi(write[cia_pkg::TAHI]), .write_control(write[cia_pkg::CRA]),
                 .value(ta), .control(cra), .underflow(underflow_a), .pin(pin_a));

  timer timer_b (.clk, .step, .reset, .data(bus.data), .count(count_b),
                 .write_lo(write[cia_pkg::TBLO]), .write_hi(write[cia_pkg::TBHI]), .write_control(write[cia_pkg::CRB]),
                 .value(tb), .control(crb), .underflow(underflow_b), .pin(pin_b));

  // ---- Ports. The timers can have the two top bits of port B.
  logic [7:0] pa_q, pb_q, pb_reg, pb_dir;

  port port_a (.clk, .step, .sample, .reset, .data(bus.data), .pins(bus.pa), .pins_q(pa_q),
               .write_data(write[cia_pkg::PRA]), .write_dir(write[cia_pkg::DDRA]), .out(pa), .dir(pa_oe));
  port port_b (.clk, .step, .sample, .reset, .data(bus.data), .pins(bus.pb), .pins_q(pb_q),
               .write_data(write[cia_pkg::PRB]), .write_dir(write[cia_pkg::DDRB]), .out(pb_reg), .dir(pb_dir));

  assign pb    = {crb.pin ? pin_b : pb_reg[7], cra.pin ? pin_a : pb_reg[6], pb_reg[5:0]};
  assign pb_oe = pb_dir | {crb.pin, cra.pin, 6'd0};

  // PC comes in the third cycle after port B was read or written, unless it came two cycles ago
  logic [5:1] used = '0;
  always_ff @(posedge clk) if (step) used <= {used[4:1], read[cia_pkg::PRB] || write[cia_pkg::PRB]};
  assign pc = used[3] && !used[5];

  // ---- The rest
  logic [23:0] clock;
  logic [7:0]  sdr, icr;
  logic        alarm, byte_done;

  tod tod_counter (.clk, .step, .reset, .in(tod), .alarm_mode(crb.source[2]), .data(bus.data),
                   .write(write[cia_pkg::TODHI:cia_pkg::TODLO]), .read(read[cia_pkg::TODHI:cia_pkg::TODLO]),
                   .value(clock), .irq(alarm));

  serial serial (.clk, .step, .sample, .reset, .output_mode(cra.source[1]), .underflow_a,
                 .cnt_pulse, .sp(bus.sp), .write(write[cia_pkg::SDR]), .data(bus.data),
                 .sdr, .cnt_low, .sp_low, .irq(byte_done));

  interrupts interrupts (.clk, .step, .sample, .reset, .read(read[cia_pkg::ICR]), .write(write[cia_pkg::ICR]),
                         .data(bus.data), .value(icr), .irq,
                         .events({flag_pulse, byte_done, alarm, underflow_b, underflow_a}));

  // ---- Reading, straight from the pins: nothing in here changes while E is high. When E falls, the
  //      data stays until the next state is in, two to three clocks later. The 68000 may have taken
  //      the address away by then, so this part uses the synchronized one.
  logic [3:0] rs;
  assign rs      = now.e ? now.rs : bus.rs;
  assign data_oe = now.e ? now.cs && now.read : bus.e && bus.cs && bus.read;

  always_comb case (rs)
    cia_pkg::PRA:    data = pa_q;
    cia_pkg::PRB:    data = pb_q;
    cia_pkg::DDRA:   data = pa_oe;
    cia_pkg::DDRB:   data = pb_dir;
    cia_pkg::TALO:   data = ta[7:0];
    cia_pkg::TAHI:   data = ta[15:8];
    cia_pkg::TBLO:   data = tb[7:0];
    cia_pkg::TBHI:   data = tb[15:8];
    cia_pkg::TODLO:  data = clock[7:0];
    cia_pkg::TODMID: data = clock[15:8];
    cia_pkg::TODHI:  data = clock[23:16];
    cia_pkg::NONE:   data = 8'hFF;
    cia_pkg::SDR:    data = sdr;
    cia_pkg::ICR:    data = icr;
    cia_pkg::CRA:    data = {1'b0, cra[6:0]};
    cia_pkg::CRB:    data = crb;
  endcase

endmodule
