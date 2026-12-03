`timescale 1ns/1ps

module converter_checker #(
  parameter int DATA_WIDTH = 4,
  parameter string INST_NAME = "DUT"
) (
  input logic                  clk,
  input logic                  rst_n,
  input logic                  loopback_en_i,
  input logic                  tx_p_valid_i,
  input logic [DATA_WIDTH-1:0] tx_p_data_i,
  input logic                  tx_p_ready_o,
  input logic                  tx_s_valid_o,
  input logic                  tx_s_data_o,
  input logic                  tx_done_o,
  input logic                  rx_s_valid_i,
  input logic                  rx_s_data_i,
  input logic                  rx_p_valid_o,
  input logic [DATA_WIDTH-1:0] rx_p_data_o
);

  logic                  prev_rst_n;
  logic                  prev_wait_ready;
  logic [DATA_WIDTH-1:0] prev_tx_data;
  logic                  prev_rx_valid;
  logic [DATA_WIDTH-1:0] prev_rx_data;
  int                    frame_rem;

  // Asynchronous reset state clear + immediate reset output check (Rule 2)
  always @(negedge rst_n) begin
    prev_rst_n      <= 1'b0;
    prev_wait_ready <= 1'b0;
    prev_tx_data    <= '0;
    prev_rx_valid   <= 1'b0;
    prev_rx_data    <= '0;
    frame_rem       <= 0;
    #1ps;
    if (!rst_n) begin
      if (!(tx_s_valid_o === 1'b0 && tx_done_o === 1'b0 &&
            rx_p_valid_o === 1'b0 && tx_p_ready_o === 1'b1)) begin
        $fatal(1, "[%s SVA-2] Async reset output mismatch @%0t: s_val=%b done=%b rx_val=%b rdy=%b",
               INST_NAME, $time, tx_s_valid_o, tx_done_o, rx_p_valid_o, tx_p_ready_o);
      end
    end
  end

  always @(posedge clk) begin
    if (!rst_n) begin
      // Rule 2: Reset values on clock edge
      if (!(tx_s_valid_o === 1'b0 && tx_done_o === 1'b0 &&
            rx_p_valid_o === 1'b0 && tx_p_ready_o === 1'b1)) begin
        $fatal(1, "[%s SVA-2] Sync reset output mismatch @%0t", INST_NAME, $time);
      end
      prev_rst_n      <= 1'b0;
      prev_wait_ready <= 1'b0;
      prev_rx_valid   <= 1'b0;
      prev_rx_data    <= '0;
      frame_rem       <= 0;
    end else begin
      // Rule 6: Known value checks
      if ($isunknown({tx_p_ready_o, tx_s_valid_o, tx_done_o, rx_p_valid_o})) begin
        $fatal(1, "[%s SVA-6] Unknown control output @%0t", INST_NAME, $time);
      end
      if (tx_s_valid_o === 1'b1 && $isunknown(tx_s_data_o)) begin
        $fatal(1, "[%s SVA-6] Unknown tx_s_data_o while tx_s_valid_o=1 @%0t", INST_NAME, $time);
      end
      if (rx_p_valid_o === 1'b1 && $isunknown(rx_p_data_o)) begin
        $fatal(1, "[%s SVA-6] Unknown rx_p_data_o while rx_p_valid_o=1 @%0t", INST_NAME, $time);
      end

      // Rule 4: tx_done_o implies tx_s_valid_o
      if (tx_done_o === 1'b1 && tx_s_valid_o !== 1'b1) begin
        $fatal(1, "[%s SVA-4] tx_done_o=1 while tx_s_valid_o=%b @%0t", INST_NAME, tx_s_valid_o, $time);
      end

      // Rule 1: TX Handshake Stability
      if (prev_rst_n && prev_wait_ready) begin
        if (!(tx_p_valid_i === 1'b1 && tx_p_data_i === prev_tx_data)) begin
          $fatal(1, "[%s SVA-1] TX valid/data unstable while waiting for ready @%0t", INST_NAME, $time);
        end
      end

      // Rule 3: PISO DATA_WIDTH-cycle frame, ready, and done timing
      if (frame_rem > 1) begin
        if (!(tx_s_valid_o === 1'b1 && tx_done_o === 1'b0 && tx_p_ready_o === 1'b0)) begin
          $fatal(1, "[%s SVA-3] Mid-frame violation (rem=%0d) @%0t: s_val=%b done=%b rdy=%b",
                 INST_NAME, frame_rem, $time, tx_s_valid_o, tx_done_o, tx_p_ready_o);
        end
        frame_rem <= frame_rem - 1;
      end else if (frame_rem == 1) begin
        if (!(tx_s_valid_o === 1'b1 && tx_done_o === 1'b1 && tx_p_ready_o === 1'b1)) begin
          $fatal(1, "[%s SVA-3] Last-bit violation @%0t: s_val=%b done=%b rdy=%b",
                 INST_NAME, $time, tx_s_valid_o, tx_done_o, tx_p_ready_o);
        end
        if (tx_p_valid_i === 1'b1) begin
          frame_rem <= DATA_WIDTH;
        end else begin
          frame_rem <= 0;
        end
      end else begin
        // Idle state before new frame
        if (!(tx_s_valid_o === 1'b0 && tx_done_o === 1'b0 && tx_p_ready_o === 1'b1)) begin
          $fatal(1, "[%s SVA-3] Idle-state violation @%0t: s_val=%b done=%b rdy=%b",
                 INST_NAME, $time, tx_s_valid_o, tx_done_o, tx_p_ready_o);
        end
        if (tx_p_valid_i === 1'b1 && tx_p_ready_o === 1'b1) begin
          frame_rem <= DATA_WIDTH;
        end
      end

      // Rule 5: SIPO single-cycle pulse & rx_p_data_o hold stability
      if (prev_rst_n) begin
        if (prev_rx_valid && rx_p_valid_o === 1'b1) begin
          $fatal(1, "[%s SVA-5] rx_p_valid_o stayed high for >1 cycle @%0t", INST_NAME, $time);
        end
        if (rx_p_valid_o === 1'b0 && rx_p_data_o !== prev_rx_data) begin
          $fatal(1, "[%s SVA-5] rx_p_data_o changed while rx_p_valid_o=0 @%0t: prev=%h cur=%h",
                 INST_NAME, $time, prev_rx_data, rx_p_data_o);
        end
      end

      prev_rst_n      <= 1'b1;
      prev_wait_ready <= (tx_p_valid_i === 1'b1 && tx_p_ready_o === 1'b0);
      prev_tx_data    <= tx_p_data_i;
      prev_rx_valid   <= rx_p_valid_o;
      prev_rx_data    <= rx_p_data_o;
    end
  end

endmodule
