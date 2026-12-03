`timescale 1ns/1ps
`default_nettype none

module loopback_core_4bit (
  input  wire       clk,
  input  wire       rst_n,
  input  wire       load_i,
  input  wire       shift_en_i,
  input  wire [3:0] p_data_i,
  output wire       s_data_o,
  output wire [3:0] p_data_o
);

  piso_core_4bit u_piso_core (
    .clk      (clk),
    .rst_n    (rst_n),
    .load_i   (load_i),
    .p_data_i (p_data_i),
    .s_data_o (s_data_o)
  );

  sipo_core_4bit u_sipo_core (
    .clk        (clk),
    .rst_n      (rst_n),
    .shift_en_i (shift_en_i),
    .s_data_i   (s_data_o),
    .p_data_o   (p_data_o)
  );

endmodule

`default_nettype wire
