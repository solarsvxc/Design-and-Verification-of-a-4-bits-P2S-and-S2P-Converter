`timescale 1ns/1ps
`default_nettype none

module bitslice_1bit (
  input  wire clk,
  input  wire rst_n,
  input  wire sel_i,
  input  wire in0_i,
  input  wire in1_i,
  output reg  q_o
);

  wire d_w;
  assign d_w = sel_i ? in1_i : in0_i;

  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      q_o <= 1'b0;
    end else begin
      q_o <= d_w;
    end
  end

endmodule

`default_nettype wire
