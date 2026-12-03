`timescale 1ns/1ps
`default_nettype none

module sipo_4bit #(
  parameter DATA_WIDTH = 4,
  parameter LSB_FIRST  = 1
) (
  input  wire                  clk,
  input  wire                  rst_n,
  input  wire                  s_valid_i,
  input  wire                  s_data_i,
  output wire                  p_valid_o,
  output wire [DATA_WIDTH-1:0] p_data_o
);

  function integer clog2;
    input integer value;
    integer v;
    begin
      v     = value - 1;
      clog2 = 0;
      while (v > 0) begin
        v     = v >> 1;
        clog2 = clog2 + 1;
      end
      if (clog2 < 1) begin
        clog2 = 1;
      end
    end
  endfunction

  localparam integer     CNT_W        = clog2(DATA_WIDTH);
  localparam [31:0]      LAST_BIT_U32 = DATA_WIDTH - 1;
  localparam [CNT_W-1:0] LAST_BIT     = LAST_BIT_U32[CNT_W-1:0];
  localparam [CNT_W-1:0] CNT_ZERO     = {CNT_W{1'b0}};
  localparam [CNT_W-1:0] CNT_ONE      = {{(CNT_W-1){1'b0}}, 1'b1};

  reg [DATA_WIDTH-2:0] shift_reg_q;
  reg [DATA_WIDTH-1:0] p_data_q;
  reg [CNT_W-1:0]      bit_cnt_q;
  reg                  p_valid_q;

  wire [DATA_WIDTH-1:0] next_word_w;
  wire [DATA_WIDTH-2:0] next_shift_w;

  generate
    if (LSB_FIRST != 0) begin : gen_lsb
      assign next_word_w  = {s_data_i, shift_reg_q};
      assign next_shift_w = next_word_w[DATA_WIDTH-1:1];
    end else begin : gen_msb
      assign next_word_w  = {shift_reg_q, s_data_i};
      assign next_shift_w = next_word_w[DATA_WIDTH-2:0];
    end
  endgenerate

  assign p_valid_o = p_valid_q;
  assign p_data_o  = p_data_q;

  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      shift_reg_q <= {(DATA_WIDTH-1){1'b0}};
      p_data_q    <= {DATA_WIDTH{1'b0}};
      bit_cnt_q   <= CNT_ZERO;
      p_valid_q   <= 1'b0;
    end else begin
      p_valid_q <= 1'b0;
      if (s_valid_i) begin
        shift_reg_q <= next_shift_w;
        if (bit_cnt_q == LAST_BIT) begin
          p_data_q  <= next_word_w;
          p_valid_q <= 1'b1;
          bit_cnt_q <= CNT_ZERO;
        end else begin
          bit_cnt_q <= bit_cnt_q + CNT_ONE;
        end
      end
    end
  end

endmodule

`default_nettype wire
