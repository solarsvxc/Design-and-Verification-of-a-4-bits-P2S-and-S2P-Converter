`timescale 1ns/1ps
`default_nettype none

module piso_core_4bit (
  input  wire       clk,
  input  wire       rst_n,
  input  wire       load_i,
  input  wire [3:0] p_data_i,
  output wire       s_data_o
);

  wire [3:0] q_w;

  bitslice_1bit u_slice_0 (
    .clk   (clk),
    .rst_n (rst_n),
    .sel_i (load_i),
    .in0_i (q_w[1]),
    .in1_i (p_data_i[0]),
    .q_o   (q_w[0])
  );

  bitslice_1bit u_slice_1 (
    .clk   (clk),
    .rst_n (rst_n),
    .sel_i (load_i),
    .in0_i (q_w[2]),
    .in1_i (p_data_i[1]),
    .q_o   (q_w[1])
  );

  bitslice_1bit u_slice_2 (
    .clk   (clk),
    .rst_n (rst_n),
    .sel_i (load_i),
    .in0_i (q_w[3]),
    .in1_i (p_data_i[2]),
    .q_o   (q_w[2])
  );

  bitslice_1bit u_slice_3 (
    .clk   (clk),
    .rst_n (rst_n),
    .sel_i (load_i),
    .in0_i (1'b0),
    .in1_i (p_data_i[3]),
    .q_o   (q_w[3])
  );

  assign s_data_o = q_w[0];

endmodule

`default_nettype wire
