`timescale 1ns/1ps
`default_nettype none

module converter_top #(
  parameter DATA_WIDTH = 4,
  parameter LSB_FIRST  = 1
) (
  input  wire                  clk,
  input  wire                  rst_n,
  input  wire                  loopback_en_i,
  input  wire                  tx_p_valid_i,
  input  wire [DATA_WIDTH-1:0] tx_p_data_i,
  output wire                  tx_p_ready_o,
  output wire                  tx_s_valid_o,
  output wire                  tx_s_data_o,
  output wire                  tx_done_o,
  input  wire                  rx_s_valid_i,
  input  wire                  rx_s_data_i,
  output wire                  rx_p_valid_o,
  output wire [DATA_WIDTH-1:0] rx_p_data_o
);

  wire sipo_s_valid_w;
  wire sipo_s_data_w;

  assign sipo_s_valid_w = loopback_en_i ? tx_s_valid_o : rx_s_valid_i;
  assign sipo_s_data_w  = loopback_en_i ? tx_s_data_o  : rx_s_data_i;

  piso_4bit #(
    .DATA_WIDTH (DATA_WIDTH),
    .LSB_FIRST  (LSB_FIRST)
  ) u_piso (
    .clk       (clk),
    .rst_n     (rst_n),
    .p_valid_i (tx_p_valid_i),
    .p_data_i  (tx_p_data_i),
    .p_ready_o (tx_p_ready_o),
    .s_valid_o (tx_s_valid_o),
    .s_data_o  (tx_s_data_o),
    .done_o    (tx_done_o)
  );

  sipo_4bit #(
    .DATA_WIDTH (DATA_WIDTH),
    .LSB_FIRST  (LSB_FIRST)
  ) u_sipo (
    .clk       (clk),
    .rst_n     (rst_n),
    .s_valid_i (sipo_s_valid_w),
    .s_data_i  (sipo_s_data_w),
    .p_valid_o (rx_p_valid_o),
    .p_data_o  (rx_p_data_o)
  );

endmodule

`default_nettype wire
