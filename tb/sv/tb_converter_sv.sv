`timescale 1ns/1ps

module tb_converter_sv;

  localparam int DATA_WIDTH = 4;

  logic clk;
  logic rst_n;

  // LSB_FIRST = 1 signals
  logic                  lsb_loopback_en;
  logic                  lsb_tx_p_valid;
  logic [DATA_WIDTH-1:0] lsb_tx_p_data;
  wire                   lsb_tx_p_ready;
  wire                   lsb_tx_s_valid;
  wire                   lsb_tx_s_data;
  wire                   lsb_tx_done;
  logic                  lsb_rx_s_valid;
  logic                  lsb_rx_s_data;
  wire                   lsb_rx_p_valid;
  wire  [DATA_WIDTH-1:0] lsb_rx_p_data;

  // LSB_FIRST = 0 signals
  logic                  msb_loopback_en;
  logic                  msb_tx_p_valid;
  logic [DATA_WIDTH-1:0] msb_tx_p_data;
  wire                   msb_tx_p_ready;
  wire                   msb_tx_s_valid;
  wire                   msb_tx_s_data;
  wire                   msb_tx_done;
  logic                  msb_rx_s_valid;
  logic                  msb_rx_s_data;
  wire                   msb_rx_p_valid;
  wire  [DATA_WIDTH-1:0] msb_rx_p_data;

  int unsigned check_count = 0;
  int unsigned fail_count  = 0;

  initial begin
    clk = 1'b0;
    forever #5 clk = ~clk;
  end

  converter_top #(
    .DATA_WIDTH (DATA_WIDTH),
    .LSB_FIRST  (1)
  ) u_dut_lsb (
    .clk           (clk),
    .rst_n         (rst_n),
    .loopback_en_i (lsb_loopback_en),
    .tx_p_valid_i  (lsb_tx_p_valid),
    .tx_p_data_i   (lsb_tx_p_data),
    .tx_p_ready_o  (lsb_tx_p_ready),
    .tx_s_valid_o  (lsb_tx_s_valid),
    .tx_s_data_o   (lsb_tx_s_data),
    .tx_done_o     (lsb_tx_done),
    .rx_s_valid_i  (lsb_rx_s_valid),
    .rx_s_data_i   (lsb_rx_s_data),
    .rx_p_valid_o  (lsb_rx_p_valid),
    .rx_p_data_o   (lsb_rx_p_data)
  );

  converter_checker #(
    .DATA_WIDTH (DATA_WIDTH),
    .INST_NAME  ("DUT_LSB")
  ) u_chk_lsb (
    .clk           (clk),
    .rst_n         (rst_n),
    .loopback_en_i (lsb_loopback_en),
    .tx_p_valid_i  (lsb_tx_p_valid),
    .tx_p_data_i   (lsb_tx_p_data),
    .tx_p_ready_o  (lsb_tx_p_ready),
    .tx_s_valid_o  (lsb_tx_s_valid),
    .tx_s_data_o   (lsb_tx_s_data),
    .tx_done_o     (lsb_tx_done),
    .rx_s_valid_i  (lsb_rx_s_valid),
    .rx_s_data_i   (lsb_rx_s_data),
    .rx_p_valid_o  (lsb_rx_p_valid),
    .rx_p_data_o   (lsb_rx_p_data)
  );

  converter_top #(
    .DATA_WIDTH (DATA_WIDTH),
    .LSB_FIRST  (0)
  ) u_dut_msb (
    .clk           (clk),
    .rst_n         (rst_n),
    .loopback_en_i (msb_loopback_en),
    .tx_p_valid_i  (msb_tx_p_valid),
    .tx_p_data_i   (msb_tx_p_data),
    .tx_p_ready_o  (msb_tx_p_ready),
    .tx_s_valid_o  (msb_tx_s_valid),
    .tx_s_data_o   (msb_tx_s_data),
    .tx_done_o     (msb_tx_done),
    .rx_s_valid_i  (msb_rx_s_valid),
    .rx_s_data_i   (msb_rx_s_data),
    .rx_p_valid_o  (msb_rx_p_valid),
    .rx_p_data_o   (msb_rx_p_data)
  );

  converter_checker #(
    .DATA_WIDTH (DATA_WIDTH),
    .INST_NAME  ("DUT_MSB")
  ) u_chk_msb (
    .clk           (clk),
    .rst_n         (rst_n),
    .loopback_en_i (msb_loopback_en),
    .tx_p_valid_i  (msb_tx_p_valid),
    .tx_p_data_i   (msb_tx_p_data),
    .tx_p_ready_o  (msb_tx_p_ready),
    .tx_s_valid_o  (msb_tx_s_valid),
    .tx_s_data_o   (msb_tx_s_data),
    .tx_done_o     (msb_tx_done),
    .rx_s_valid_i  (msb_rx_s_valid),
    .rx_s_data_i   (msb_rx_s_data),
    .rx_p_valid_o  (msb_rx_p_valid),
    .rx_p_data_o   (msb_rx_p_data)
  );

  task automatic check_cond(input bit cond, input string msg);
    check_count++;
    if (!cond) begin
      fail_count++;
      $display("[FAIL] @%0t: %s", $time, msg);
    end
  endtask

  task automatic apply_reset(input int unsigned cycles = 2);
    rst_n           = 1'b0;
    lsb_tx_p_valid  = 1'b0;
    lsb_tx_p_data   = '0;
    lsb_rx_s_valid  = 1'b0;
    lsb_rx_s_data   = 1'b0;
    msb_tx_p_valid  = 1'b0;
    msb_tx_p_data   = '0;
    msb_rx_s_valid  = 1'b0;
    msb_rx_s_data   = 1'b0;
    repeat (cycles) @(posedge clk);
    #1;
    rst_n = 1'b1;
  endtask

  initial begin
    logic [3:0] rx_lsb_q [$];
    logic [3:0] rx_msb_q [$];
    logic [3:0] exp_q    [$];

    $dumpfile("work/converter_sv.vcd");
    $dumpvars(0, tb_converter_sv);

    lsb_loopback_en = 1'b1;
    msb_loopback_en = 1'b1;
    apply_reset(3);

    // =========================================================================
    // Suite 1: Exhaustive 16-value loopback (0..15) + serial bit order + latency
    // =========================================================================
    $display("--- Running Suite 1: Exhaustive 16-value Loopback (LSB & MSB) ---");
    for (int w = 0; w < 16; w++) begin
      logic [3:0] word;
      word = w[3:0];

      // Drive valid #1ns after posedge; handshake occurs at next posedge
      lsb_tx_p_valid = 1'b1; lsb_tx_p_data = word;
      msb_tx_p_valid = 1'b1; msb_tx_p_data = word;
      do @(posedge clk); while (!(lsb_tx_p_ready && msb_tx_p_ready));
      #1;
      lsb_tx_p_valid = 1'b0;
      msb_tx_p_valid = 1'b0;

      // Verify all 4 serial bits at the next 4 posedges
      for (int b = 0; b < 4; b++) begin
        @(posedge clk);
        check_cond(lsb_tx_s_valid === 1'b1 && lsb_tx_s_data === word[b],
          $sformatf("Suite1 LSB w=%0h bit[%0d]: exp %0b got %0b", word, b, word[b], lsb_tx_s_data));
        check_cond(msb_tx_s_valid === 1'b1 && msb_tx_s_data === word[3 - b],
          $sformatf("Suite1 MSB w=%0h bit[%0d]: exp %0b got %0b", word, b, word[3 - b], msb_tx_s_data));
        #1;
      end

      // Exact 5th cycle after TX handshake posedge: rx_p_valid_o pulses high for 1 cycle
      @(posedge clk);
      check_cond(lsb_rx_p_valid === 1'b1 && lsb_rx_p_data === word,
        $sformatf("Suite1 LSB RX w=%0h: val=%b data=%0h", word, lsb_rx_p_valid, lsb_rx_p_data));
      check_cond(msb_rx_p_valid === 1'b1 && msb_rx_p_data === word,
        $sformatf("Suite1 MSB RX w=%0h: val=%b data=%0h", word, msb_rx_p_valid, msb_rx_p_data));
      check_cond(lsb_tx_s_data === 1'b0 && msb_tx_s_data === 1'b0,
        "Suite1 idle tx_s_data_o must return to 0");
      #1;
    end

    // =========================================================================
    // Suite 2: 20-word 0-bubble back-to-back burst (80 consecutive serial cycles)
    // =========================================================================
    $display("--- Running Suite 2: 20-Word 0-Bubble Back-to-Back Burst ---");
    rx_lsb_q.delete();
    rx_msb_q.delete();
    exp_q.delete();
    for (int i = 0; i < 20; i++) begin
      exp_q.push_back(4'((i * 7 + 3) & 4'hF));
    end

    begin
      int unsigned s_valid_lsb_cycles;
      int unsigned s_valid_msb_cycles;
      s_valid_lsb_cycles = 0;
      s_valid_msb_cycles = 0;

      fork
        // Driver thread: hold tx_p_valid=1 continuously across all 20 words
        begin
          for (int i = 0; i < 20; i++) begin
            lsb_tx_p_valid = 1'b1; lsb_tx_p_data = exp_q[i];
            msb_tx_p_valid = 1'b1; msb_tx_p_data = exp_q[i];
            do @(posedge clk); while (!lsb_tx_p_ready);
            #1;
          end
          lsb_tx_p_valid = 1'b0;
          msb_tx_p_valid = 1'b0;
        end

        // Monitor thread: count consecutive tx_s_valid_o cycles and collect RX words
        begin
          while (rx_lsb_q.size() < 20 || rx_msb_q.size() < 20) begin
            @(posedge clk);
            if (lsb_tx_s_valid) s_valid_lsb_cycles++;
            if (msb_tx_s_valid) s_valid_msb_cycles++;
            if (lsb_rx_p_valid) rx_lsb_q.push_back(lsb_rx_p_data);
            if (msb_rx_p_valid) rx_msb_q.push_back(msb_rx_p_data);
          end
        end
      join

      check_cond(s_valid_lsb_cycles == 80,
        $sformatf("Suite2 LSB expected 80 active serial cycles, got %0d", s_valid_lsb_cycles));
      check_cond(s_valid_msb_cycles == 80,
        $sformatf("Suite2 MSB expected 80 active serial cycles, got %0d", s_valid_msb_cycles));
      for (int i = 0; i < 20; i++) begin
        check_cond(rx_lsb_q[i] === exp_q[i],
          $sformatf("Suite2 LSB word[%0d]: exp %0h got %0h", i, exp_q[i], rx_lsb_q[i]));
        check_cond(rx_msb_q[i] === exp_q[i],
          $sformatf("Suite2 MSB word[%0d]: exp %0h got %0h", i, exp_q[i], rx_msb_q[i]));
      end
      @(posedge clk); #1;
    end

    // =========================================================================
    // Suite 3: Independent Full-Duplex Mode (loopback_en_i = 0)
    // =========================================================================
    $display("--- Running Suite 3: Independent Full-Duplex TX & RX ---");
    lsb_loopback_en = 1'b0;
    msb_loopback_en = 1'b0;
    @(posedge clk); #1;

    for (int i = 0; i < 12; i++) begin
      logic [3:0] tx_w, rx_w;
      logic [3:0] cap_lsb_tx, cap_msb_tx;
      tx_w = 4'((i * 3 + 1) & 4'hF);
      rx_w = 4'((14 - i) & 4'hF);

      fork
        // Parallel TX -> capture serial output
        begin
          lsb_tx_p_valid = 1'b1; lsb_tx_p_data = tx_w;
          msb_tx_p_valid = 1'b1; msb_tx_p_data = tx_w;
          do @(posedge clk); while (!lsb_tx_p_ready);
          #1;
          lsb_tx_p_valid = 1'b0;
          msb_tx_p_valid = 1'b0;
          for (int b = 0; b < 4; b++) begin
            @(posedge clk);
            cap_lsb_tx[b]     = lsb_tx_s_data;
            cap_msb_tx[3 - b] = msb_tx_s_data;
          end
        end

        // Simultaneous independent RX serial input -> parallel output
        begin
          @(posedge clk); #1;
          for (int b = 0; b < 4; b++) begin
            lsb_rx_s_valid = 1'b1; lsb_rx_s_data = rx_w[b];
            msb_rx_s_valid = 1'b1; msb_rx_s_data = rx_w[3 - b];
            @(posedge clk); #1;
          end
          lsb_rx_s_valid = 1'b0;
          msb_rx_s_valid = 1'b0;
          check_cond(lsb_rx_p_valid === 1'b1 && lsb_rx_p_data === rx_w,
            $sformatf("Suite3 Indep LSB RX[%0d]: exp %0h got %0h", i, rx_w, lsb_rx_p_data));
          check_cond(msb_rx_p_valid === 1'b1 && msb_rx_p_data === rx_w,
            $sformatf("Suite3 Indep MSB RX[%0d]: exp %0h got %0h", i, rx_w, msb_rx_p_data));
        end
      join

      check_cond(cap_lsb_tx === tx_w,
        $sformatf("Suite3 Indep LSB TX[%0d]: exp %0h got %0h", i, tx_w, cap_lsb_tx));
      check_cond(cap_msb_tx === tx_w,
        $sformatf("Suite3 Indep MSB TX[%0d]: exp %0h got %0h", i, tx_w, cap_msb_tx));
      @(posedge clk); #1;
    end

    // =========================================================================
    // Suite 4: SIPO Serial Idle-Gap Resilience (rx_s_valid_i = 0 between bits)
    // =========================================================================
    $display("--- Running Suite 4: SIPO Serial Idle-Gap Resilience ---");
    for (int i = 0; i < 10; i++) begin
      logic [3:0] rx_w;
      rx_w = 4'((i * 5 + 9) & 4'hF);

      for (int b = 0; b < 4; b++) begin
        int gap;
        gap = (i + b) % 4 + 1; // 1..4 idle cycles before each valid bit
        lsb_rx_s_valid = 1'b0;
        msb_rx_s_valid = 1'b0;
        for (int g = 0; g < gap; g++) begin
          lsb_rx_s_data = ~rx_w[b];
          msb_rx_s_data = ~rx_w[3 - b];
          @(posedge clk);
          check_cond(lsb_rx_p_valid === 1'b0 && msb_rx_p_valid === 1'b0,
            "Suite4 unexpected rx_p_valid during serial gap");
          #1;
        end
        lsb_rx_s_valid = 1'b1; lsb_rx_s_data = rx_w[b];
        msb_rx_s_valid = 1'b1; msb_rx_s_data = rx_w[3 - b];
        @(posedge clk); #1;
      end
      lsb_rx_s_valid = 1'b0;
      msb_rx_s_valid = 1'b0;
      check_cond(lsb_rx_p_valid === 1'b1 && lsb_rx_p_data === rx_w,
        $sformatf("Suite4 Gapped LSB[%0d]: exp %0h got %0h", i, rx_w, lsb_rx_p_data));
      check_cond(msb_rx_p_valid === 1'b1 && msb_rx_p_data === rx_w,
        $sformatf("Suite4 Gapped MSB[%0d]: exp %0h got %0h", i, rx_w, msb_rx_p_data));
      @(posedge clk); #1;
    end

    // =========================================================================
    // Suite 5: Mid-Stream Async Reset After Bit 2 + Immediate 10-Word Recovery
    // =========================================================================
    $display("--- Running Suite 5: Mid-Stream Async Reset & Immediate Recovery ---");
    @(posedge clk); #1;
    lsb_loopback_en = 1'b1;
    msb_loopback_en = 1'b1;
    @(posedge clk); #1;

    // Launch a frame (4'hD), let 2 bits shift into SIPO, then asynchronously reset mid-cycle
    lsb_tx_p_valid = 1'b1; lsb_tx_p_data = 4'hD;
    msb_tx_p_valid = 1'b1; msb_tx_p_data = 4'hD;
    @(posedge clk); #1;
    lsb_tx_p_valid = 1'b0;
    msb_tx_p_valid = 1'b0;
    repeat (2) @(posedge clk); // 2 bits sampled by SIPO
    #2;                        // Mid-cycle!
    rst_n = 1'b0;
    #1;
    check_cond(lsb_tx_s_valid === 1'b0 && lsb_rx_p_valid === 1'b0 && lsb_tx_p_ready === 1'b1,
      "Suite5 async reset must immediately clear LSB outputs");
    check_cond(msb_tx_s_valid === 1'b0 && msb_rx_p_valid === 1'b0 && msb_tx_p_ready === 1'b1,
      "Suite5 async reset must immediately clear MSB outputs");

    repeat (2) @(posedge clk);
    #1;
    rst_n = 1'b1;

    // Immediately drive 10 back-to-back words starting on the very next posedge!
    rx_lsb_q.delete();
    rx_msb_q.delete();
    exp_q.delete();
    for (int i = 0; i < 10; i++) begin
      exp_q.push_back(4'((i * 11 + 6) & 4'hF));
    end

    fork
      begin
        for (int i = 0; i < 10; i++) begin
          lsb_tx_p_valid = 1'b1; lsb_tx_p_data = exp_q[i];
          msb_tx_p_valid = 1'b1; msb_tx_p_data = exp_q[i];
          do @(posedge clk); while (!lsb_tx_p_ready);
          #1;
        end
        lsb_tx_p_valid = 1'b0;
        msb_tx_p_valid = 1'b0;
      end
      begin
        while (rx_lsb_q.size() < 10 || rx_msb_q.size() < 10) begin
          @(posedge clk);
          if (lsb_rx_p_valid) rx_lsb_q.push_back(lsb_rx_p_data);
          if (msb_rx_p_valid) rx_msb_q.push_back(msb_rx_p_data);
        end
      end
    join

    for (int i = 0; i < 10; i++) begin
      check_cond(rx_lsb_q[i] === exp_q[i],
        $sformatf("Suite5 Recovery LSB[%0d]: exp %0h got %0h", i, exp_q[i], rx_lsb_q[i]));
      check_cond(rx_msb_q[i] === exp_q[i],
        $sformatf("Suite5 Recovery MSB[%0d]: exp %0h got %0h", i, exp_q[i], rx_msb_q[i]));
    end

    repeat (3) @(posedge clk);
    $display("CONVERTER_TB SUMMARY: CHECKS=%0d FAIL=%0d %s",
             check_count, fail_count, (fail_count == 0) ? "PASS" : "FAIL");
    if (fail_count != 0) begin
      $fatal(1, "tb_converter_sv failed with %0d errors", fail_count);
    end
    $finish;
  end

endmodule
