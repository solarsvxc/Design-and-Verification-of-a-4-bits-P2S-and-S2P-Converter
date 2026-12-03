`timescale 1ns/1ps

module tb_core_sv;

  logic       clk;
  logic       rst_n;

  // Standalone bitslice_1bit signals
  logic       bs_sel_i, bs_in0_i, bs_in1_i;
  wire        bs_q_o;

  // Standalone sipo_core_4bit signals (for independent bit_gap / hold noise test)
  logic       sipo_shift_en_i;
  logic       sipo_s_data_i;
  wire  [3:0] sipo_p_data_o;

  // Loopback core signals
  logic       lb_load_i;
  logic       lb_shift_en_i;
  logic [3:0] lb_p_data_i;
  wire        lb_s_data_o;
  wire  [3:0] lb_p_data_o;

  int unsigned check_count = 0;
  int unsigned fail_count  = 0;

  // 100 MHz clock (10 ns period)
  initial begin
    clk = 1'b0;
    forever #5 clk = ~clk;
  end

  bitslice_1bit u_bitslice (
    .clk   (clk),
    .rst_n (rst_n),
    .sel_i (bs_sel_i),
    .in0_i (bs_in0_i),
    .in1_i (bs_in1_i),
    .q_o   (bs_q_o)
  );

  sipo_core_4bit u_sipo_standalone (
    .clk        (clk),
    .rst_n      (rst_n),
    .shift_en_i (sipo_shift_en_i),
    .s_data_i   (sipo_s_data_i),
    .p_data_o   (sipo_p_data_o)
  );

  loopback_core_4bit u_loopback_core (
    .clk        (clk),
    .rst_n      (rst_n),
    .load_i     (lb_load_i),
    .shift_en_i (lb_shift_en_i),
    .p_data_i   (lb_p_data_i),
    .s_data_o   (lb_s_data_o),
    .p_data_o   (lb_p_data_o)
  );

  task automatic check_cond(input bit cond, input string msg);
    check_count++;
    if (!cond) begin
      fail_count++;
      $display("[FAIL] @%0t: %s", $time, msg);
    end
  endtask

  initial begin
    logic [3:0] b2b_vec [0:3];
    logic [3:0] hold_vec [0:3];

    $dumpfile("work/core_sv.vcd");
    $dumpvars(0, tb_core_sv);

    // Initialize inputs
    rst_n           = 1'b0;
    bs_sel_i        = 1'b0;
    bs_in0_i        = 1'b0;
    bs_in1_i        = 1'b0;
    sipo_shift_en_i = 1'b0;
    sipo_s_data_i   = 1'b0;
    lb_load_i       = 1'b0;
    lb_shift_en_i   = 1'b0;
    lb_p_data_i     = 4'h0;

    repeat (2) @(negedge clk);
    rst_n = 1'b1;
    @(negedge clk);

    // ------------------------------------------------------------
    // Test 0: Standalone bitslice_1bit mux select & register check
    // ------------------------------------------------------------
    bs_sel_i = 1'b0; bs_in0_i = 1'b1; bs_in1_i = 1'b0;
    @(negedge clk);
    check_cond(bs_q_o === 1'b1, "bitslice sel=0 should capture in0=1");

    bs_sel_i = 1'b1; bs_in0_i = 1'b1; bs_in1_i = 1'b0;
    @(negedge clk);
    check_cond(bs_q_o === 1'b0, "bitslice sel=1 should capture in1=0");

    // ------------------------------------------------------------
    // Test 1: Asynchronous mid-cycle reset check
    // ------------------------------------------------------------
    lb_load_i     = 1'b1;
    lb_p_data_i   = 4'hF;
    lb_shift_en_i = 1'b0;
    @(negedge clk);
    lb_load_i     = 1'b0;
    lb_shift_en_i = 1'b1;
    repeat (4) @(negedge clk);
    check_cond(lb_p_data_o === 4'hF, "pre-reset loopback p_data_o should be 4'hF");

    // Load 4'hF again so s_data_o == 1'b1, then drop rst_n mid-cycle before next posedge
    lb_load_i     = 1'b1;
    lb_p_data_i   = 4'hF;
    lb_shift_en_i = 1'b0;
    @(negedge clk);
    lb_load_i     = 1'b0;
    check_cond(lb_s_data_o === 1'b1, "pre-reset lb_s_data_o should be 1'b1");
    #2; // t = negedge + 2ns (still 3ns before next posedge clk)
    rst_n = 1'b0;
    #1; // t = negedge + 3ns (still 2ns before next posedge clk)
    check_cond(lb_s_data_o === 1'b0, "async rst_n must clear lb_s_data_o immediately before posedge");
    check_cond(lb_p_data_o === 4'h0, "async rst_n must clear lb_p_data_o immediately before posedge");
    check_cond(bs_q_o === 1'b0,      "async rst_n must clear bs_q_o immediately before posedge");

    repeat (2) @(negedge clk);
    rst_n = 1'b1;
    @(negedge clk);

    // ------------------------------------------------------------
    // Test 2: Exhaustive 16-value loopback (4'h0 .. 4'hF) + idle zeroing
    // ------------------------------------------------------------
    for (int w = 0; w < 16; w++) begin
      logic [3:0] word;
      word = w[3:0];

      // Load word at next posedge
      lb_load_i     = 1'b1;
      lb_p_data_i   = word;
      lb_shift_en_i = 1'b0;
      @(negedge clk);

      // Shift all 4 bits LSB-first into SIPO
      lb_load_i     = 1'b0;
      lb_shift_en_i = 1'b1;
      for (int b = 0; b < 4; b++) begin
        check_cond(lb_s_data_o === word[b],
          $sformatf("Exhaustive w=%0h bit[%0d]: expected %0b got %0b", word, b, word[b], lb_s_data_o));
        @(negedge clk);
      end

      // After 4th shift posedge, SIPO holds word and PISO shifts out 0 when idle
      lb_shift_en_i = 1'b0;
      check_cond(lb_p_data_o === word,
        $sformatf("Exhaustive w=%0h p_data_o: expected %0h got %0h", word, word, lb_p_data_o));
      check_cond(lb_s_data_o === 1'b0,
        $sformatf("Exhaustive w=%0h idle s_data_o should return to 0, got %0b", word, lb_s_data_o));
      @(negedge clk);
      check_cond(lb_p_data_o === word,
        $sformatf("Exhaustive w=%0h p_data_o hold failed: got %0h", word, lb_p_data_o));
    end

    // ------------------------------------------------------------
    // Test 3: 0-bubble back-to-back 4-word burst (4'hB -> 4'h5 -> 4'hA -> 4'hF)
    // ------------------------------------------------------------
    b2b_vec[0] = 4'hB;
    b2b_vec[1] = 4'h5;
    b2b_vec[2] = 4'hA;
    b2b_vec[3] = 4'hF;

    // Prime word 0
    lb_load_i     = 1'b1;
    lb_p_data_i   = b2b_vec[0];
    lb_shift_en_i = 1'b0;
    @(negedge clk);

    for (int idx = 0; idx < 4; idx++) begin
      for (int b = 0; b < 4; b++) begin
        lb_shift_en_i = 1'b1;
        if (b == 3 && idx < 3) begin
          // Load next word on the exact same posedge that SIPO captures bit 3 of current word
          lb_load_i   = 1'b1;
          lb_p_data_i = b2b_vec[idx + 1];
        end else begin
          lb_load_i   = 1'b0;
          lb_p_data_i = 4'h0;
        end
        check_cond(lb_s_data_o === b2b_vec[idx][b],
          $sformatf("B2B idx=%0d bit[%0d]: expected %0b got %0b", idx, b, b2b_vec[idx][b], lb_s_data_o));
        @(negedge clk);
      end
      check_cond(lb_p_data_o === b2b_vec[idx],
        $sformatf("B2B idx=%0d p_data_o: expected %0h got %0h", idx, b2b_vec[idx], lb_p_data_o));
    end
    lb_shift_en_i = 1'b0;
    lb_load_i     = 1'b0;
    @(negedge clk);

    // ------------------------------------------------------------
    // Test 4: sipo_core_4bit hold stability during shift_en_i=0 gaps with input noise
    // ------------------------------------------------------------
    hold_vec[0] = 4'b1011;
    hold_vec[1] = 4'b0110;
    hold_vec[2] = 4'b1100;
    hold_vec[3] = 4'b0001;

    for (int idx = 0; idx < 4; idx++) begin
      for (int b = 0; b < 4; b++) begin
        logic [3:0] snap_before;
        // Inject (b + 1) pause cycles with inverted noise on s_data_i
        sipo_shift_en_i = 1'b0;
        snap_before     = sipo_p_data_o;
        for (int g = 0; g <= b; g++) begin
          sipo_s_data_i = ~hold_vec[idx][b];
          @(negedge clk);
          check_cond(sipo_p_data_o === snap_before,
            $sformatf("SIPO hold corrupted during pause idx=%0d b=%0d g=%0d", idx, b, g));
        end
        // Shift 1 valid bit
        sipo_shift_en_i = 1'b1;
        sipo_s_data_i   = hold_vec[idx][b];
        @(negedge clk);
      end
      sipo_shift_en_i = 1'b0;
      check_cond(sipo_p_data_o === hold_vec[idx],
        $sformatf("SIPO gapped word idx=%0d: expected %0h got %0h", idx, hold_vec[idx], sipo_p_data_o));
    end

    $display("CORE_TB SUMMARY: CHECKS=%0d FAIL=%0d %s",
             check_count, fail_count, (fail_count == 0) ? "PASS" : "FAIL");
    if (fail_count != 0) begin
      $fatal(1, "tb_core_sv failed with %0d errors", fail_count);
    end
    $finish;
  end

endmodule
