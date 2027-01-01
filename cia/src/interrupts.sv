// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// ICR: five flags, their mask, and the interrupt itself.
//
// Reading clears all of them. What arrives in that same cycle is kept: the
// interrupt then goes away for half a cycle and comes back.
//
// A write reaches the mask in the next cycle, and the latches are open for all
// of it. So the second of two writes in a row gets there as soon as E rises.

module interrupts (
    input  logic       clk, step, sample, reset,
    input  logic       read, write,
    input  logic [7:0] data,
    input  logic [4:0] events,

    output logic [7:0] value,
    output logic       irq
  );

  logic [4:0] flags = '0, mask = '0, flags_next, mask_next, mask_now;
  logic       irq_q = 1'b0, write_q = 1'b0;

  assign flags_next = (read ? 5'd0 : flags) | events;
  assign mask_next  = !write  ? mask :
                      data[7] ? mask | data[4:0] : mask & ~data[4:0];
  assign mask_now   = write_q ? mask_next : mask;

  always_ff @(posedge clk) begin
    if (step) begin
      flags <= flags_next;
      mask  <= mask_next;
      write_q <= write;
      irq_q <= !read && (irq_q || |(flags_next & (mask_now | mask_next)));
    end
    if (sample && |(flags & mask_now)) irq_q <= 1'b1;
    if (reset) {flags, mask, irq_q, write_q} <= '0;
  end

  assign value = {irq_q, 2'b00, flags};
  assign irq   = irq_q;

endmodule
