// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright 2027 Renee Cousins, The Buffee project
//
// Counts the 16 clocks of a CCK, in step with the CCK pin.
//
// The PLL ties our clock to CCK, but any of its 16 edges could be the first one
// after CCK rises. So the count is set once from the pin and then runs freely.
// Step 0 has to start within a clock after the rise. A rise is seen here three
// clocks late: in step 1, or in step 2 if the pin moves close to a clock edge.
// Four rises in a row anywhere else, and the count is set again.

module cck_sync (
    input  logic       clk,
    input  logic       cck,
    output logic [3:0] step
  );

  logic [2:0] sync   = '0;
  logic [1:0] misses = 2'd3;             // so the first rise after power-up sets the count

  logic rise, in_step, set;
  assign rise    = sync[1] & ~sync[2];
  assign in_step = step == 4'd1 || step == 4'd2;
  assign set     = rise && !in_step && misses == 2'd3;

  initial step = 4'd5;
  always_ff @(posedge clk) begin
    sync <= {sync[1:0], cck};
    step <= set ? 4'd2 : step + 4'd1;
    if (rise) misses <= (in_step || set) ? 2'd0 : misses + 2'd1;
  end

endmodule
