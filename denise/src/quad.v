`timescale 1ps/1ps

module quad(
    input            clk,
    input            cck,
    input            cck_edge,
    input            load_test,
    input      [7:0] test,
    input            data,
    output reg [7:0] counter
);

reg        phase_a;
reg        phase_b;
// the pins' Gray code as the two low bits of the count
wire [1:0] gray = { !phase_b, phase_b ^ phase_a };

// The external mux puts the plain phase (Y/X, FORWARD/BACK) on the pin while CCK is high (sampled at
// cck_edge && !cck, phase 0) and the Q phase (YQ/XQ, LEFT/RIGHT) while it is low (phase 8): Lisa spec
// port table, and the pointer direction in an A500+.  data_sr delays both so that a step on the pins
// shows in a read three CCKs later, as in the 8373 (netlist, 814 reads).
reg [5:0] data_sr;
// JOYTEST (8373) loads counter bits 7:2 only; bits 1:0 are always the sampled pins.
always @(posedge clk)
  if (cck_edge) begin
    data_sr <= {data_sr[4:0], data};
    if(cck) phase_b <= data_sr[5];
    else phase_a <= data_sr[5];

    if (load_test && cck)
        counter[7:2] <= test[7:2];
    else if((counter[1:0] == 2'b11) && (gray == 2'b00))
        counter[7:2] <= counter[7:2] + 6'd1;
    else if((counter[1:0] == 2'b00) && (gray == 2'b11))
        counter[7:2] <= counter[7:2] - 6'd1;

    counter[1:0] <= gray;
  end
endmodule
