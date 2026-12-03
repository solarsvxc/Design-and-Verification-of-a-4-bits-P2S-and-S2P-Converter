`timescale 1ns/1ps
`default_nettype none

module piso_4bit #(
  parameter DATA_WIDTH = 4,
  parameter LSB_FIRST  = 1
) (
  input  wire                  clk,
  input  wire                  rst_n,
  input  wire                  p_valid_i,
  input  wire [DATA_WIDTH-1:0] p_data_i,
  output wire                  p_ready_o,
  output wire                  s_valid_o,
  output wire                  s_data_o,
  output wire                  done_o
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

  reg [DATA_WIDTH-1:0] shift_reg_q;
  reg [CNT_W-1:0]      bit_cnt_q;
  reg                  active_q;
  reg                  s_valid_q;

  wire [DATA_WIDTH-1:0] next_shift_w;

  generate
    if (LSB_FIRST != 0) begin : gen_lsb
      assign next_shift_w = {1'b0, shift_reg_q[DATA_WIDTH-1:1]};
      assign s_data_o     = shift_reg_q[0];
    end else begin : gen_msb
      assign next_shift_w = {shift_reg_q[DATA_WIDTH-2:0], 1'b0};
      assign s_data_o     = shift_reg_q[DATA_WIDTH-1];
    end
  endgenerate

  assign p_ready_o = (~active_q) || (bit_cnt_q == LAST_BIT);
  assign s_valid_o = s_valid_q;
  assign done_o    = active_q && (bit_cnt_q == LAST_BIT);

  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      shift_reg_q <= {DATA_WIDTH{1'b0}};
      bit_cnt_q   <= CNT_ZERO;
      active_q    <= 1'b0;
      s_valid_q   <= 1'b0;
    end else if (p_valid_i && p_ready_o) begin
      shift_reg_q <= p_data_i;
      bit_cnt_q   <= CNT_ZERO;
      active_q    <= 1'b1;
      s_valid_q   <= 1'b1;
    end else if (active_q) begin
      if (bit_cnt_q == LAST_BIT) begin
        shift_reg_q <= {DATA_WIDTH{1'b0}};
        bit_cnt_q   <= CNT_ZERO;
        active_q    <= 1'b0;
        s_valid_q   <= 1'b0;
      end else begin
        shift_reg_q <= next_shift_w;
        bit_cnt_q   <= bit_cnt_q + CNT_ONE;
      end
    end
  end

endmodule

`default_nettype wire
