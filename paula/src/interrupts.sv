// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// INTREQ, INTENA and the priority encoder in front of the processor.
//
// An event sets its request even in the cycle in which the software clears it.

module interrupts (
    input  logic                   clk, tick, reset,
    input  logic [8:1]             rga,
    input  logic [15:0]            data,
    input  paula_pkg::interrupts_t events,

    output paula_pkg::interrupts_t requested, enabled,
    output logic [2:0]             level                // 7 is the highest, 0 is none
  );

  initial {requested, level} = '0;

  logic [14:0] chosen, kept;
  assign chosen = data[14:0];
  always_comb begin
    kept = requested;
    if (rga == paula_pkg::INTREQ) kept = data[15] ? requested | chosen : requested & ~chosen;
  end
  always_ff @(posedge clk) if (tick) requested <= reset ? '0 : kept | events;

  set_clear #(.WIDTH(15)) intena (
    .clk, .tick, .reset, .write(rga == paula_pkg::INTENA), .data(chosen), .set(data[15]), .q(enabled)
  );

  paula_pkg::interrupts_t now;
  assign now = requested & enabled;

  always_ff @(posedge clk) if (tick) begin
    if      (now.external || now.master)                          level <= 3'd6;
    else if (now.serial_in || now.disk_sync)                      level <= 3'd5;
    else if (now.audio != '0)                                     level <= 3'd4;
    else if (now.copper || now.vertical_blank || now.blitter)     level <= 3'd3;
    else if (now.ports)                                           level <= 3'd2;
    else if (now.serial_out || now.disk_block || now.software)    level <= 3'd1;
    else                                                          level <= 3'd0;
    if (!enabled.master) level <= 3'd0;
  end

endmodule
