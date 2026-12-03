module loopback_core_4bit (clk,
    load_i,
    rst_n,
    s_data_o,
    shift_en_i,
    p_data_i,
    p_data_o);
 input clk;
 input load_i;
 input rst_n;
 output s_data_o;
 input shift_en_i;
 input [3:0] p_data_i;
 output [3:0] p_data_o;

 wire _00_;
 wire _01_;
 wire _02_;
 wire _03_;
 wire _04_;
 wire _05_;
 wire _06_;
 wire _07_;
 wire _08_;
 wire _09_;
 wire _10_;
 wire _11_;
 wire net1;
 wire net2;
 wire net3;
 wire net4;
 wire net5;
 wire net8;
 wire net9;
 wire net10;
 wire net11;
 wire net6;
 wire net12;
 wire net7;
 wire \u_piso_core.u_slice_0.d_w ;
 wire \u_piso_core.u_slice_0.in0_i ;
 wire \u_piso_core.u_slice_1.d_w ;
 wire \u_piso_core.u_slice_1.in0_i ;
 wire \u_piso_core.u_slice_2.d_w ;
 wire \u_piso_core.u_slice_2.in0_i ;
 wire \u_piso_core.u_slice_3.d_w ;
 wire \u_sipo_core.u_slice_0.in0_i ;
 wire \u_sipo_core.u_slice_0.in1_i ;
 wire \u_sipo_core.u_slice_1.in1_i ;
 wire \u_sipo_core.u_slice_2.in1_i ;
 wire clknet_0_clk;
 wire clknet_1_0__leaf_clk;
 wire clknet_1_1__leaf_clk;
 wire net13;
 wire net14;
 wire net15;

 sky130_fd_sc_hd__decap_12 FILLER_0_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_27 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_29 ();
 sky130_fd_sc_hd__decap_12 FILLER_0_3 ();
 sky130_fd_sc_hd__decap_12 FILLER_0_43 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_55 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_57 ();
 sky130_fd_sc_hd__decap_12 FILLER_0_69 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_81 ();
 sky130_fd_sc_hd__decap_12 FILLER_0_85 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_97 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_11 ();
 sky130_fd_sc_hd__decap_6 FILLER_10_21 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_27 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_38 ();
 sky130_fd_sc_hd__decap_12 FILLER_10_61 ();
 sky130_fd_sc_hd__decap_8 FILLER_10_73 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_81 ();
 sky130_fd_sc_hd__decap_12 FILLER_10_85 ();
 sky130_fd_sc_hd__decap_6 FILLER_10_97 ();
 sky130_fd_sc_hd__fill_2 FILLER_11_101 ();
 sky130_fd_sc_hd__decap_4 FILLER_11_27 ();
 sky130_fd_sc_hd__decap_4 FILLER_11_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_31 ();
 sky130_fd_sc_hd__decap_4 FILLER_11_52 ();
 sky130_fd_sc_hd__decap_12 FILLER_11_69 ();
 sky130_fd_sc_hd__decap_12 FILLER_11_81 ();
 sky130_fd_sc_hd__decap_8 FILLER_11_93 ();
 sky130_fd_sc_hd__decap_12 FILLER_12_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_12_27 ();
 sky130_fd_sc_hd__decap_12 FILLER_12_29 ();
 sky130_fd_sc_hd__decap_12 FILLER_12_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_12_41 ();
 sky130_fd_sc_hd__decap_8 FILLER_12_51 ();
 sky130_fd_sc_hd__fill_2 FILLER_12_59 ();
 sky130_fd_sc_hd__decap_12 FILLER_12_69 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_81 ();
 sky130_fd_sc_hd__decap_12 FILLER_12_85 ();
 sky130_fd_sc_hd__decap_6 FILLER_12_97 ();
 sky130_fd_sc_hd__decap_12 FILLER_13_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_13_27 ();
 sky130_fd_sc_hd__decap_12 FILLER_13_29 ();
 sky130_fd_sc_hd__decap_12 FILLER_13_3 ();
 sky130_fd_sc_hd__decap_4 FILLER_13_41 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_49 ();
 sky130_fd_sc_hd__fill_2 FILLER_13_57 ();
 sky130_fd_sc_hd__decap_12 FILLER_13_63 ();
 sky130_fd_sc_hd__decap_8 FILLER_13_75 ();
 sky130_fd_sc_hd__fill_1 FILLER_13_83 ();
 sky130_fd_sc_hd__decap_12 FILLER_13_85 ();
 sky130_fd_sc_hd__decap_6 FILLER_13_97 ();
 sky130_fd_sc_hd__fill_2 FILLER_1_101 ();
 sky130_fd_sc_hd__decap_12 FILLER_1_15 ();
 sky130_fd_sc_hd__decap_6 FILLER_1_27 ();
 sky130_fd_sc_hd__decap_12 FILLER_1_3 ();
 sky130_fd_sc_hd__decap_8 FILLER_1_45 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_53 ();
 sky130_fd_sc_hd__decap_12 FILLER_1_57 ();
 sky130_fd_sc_hd__decap_12 FILLER_1_69 ();
 sky130_fd_sc_hd__decap_12 FILLER_1_81 ();
 sky130_fd_sc_hd__decap_8 FILLER_1_93 ();
 sky130_fd_sc_hd__decap_12 FILLER_2_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_2_27 ();
 sky130_fd_sc_hd__decap_6 FILLER_2_29 ();
 sky130_fd_sc_hd__decap_12 FILLER_2_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_2_35 ();
 sky130_fd_sc_hd__decap_6 FILLER_2_56 ();
 sky130_fd_sc_hd__decap_6 FILLER_2_78 ();
 sky130_fd_sc_hd__decap_12 FILLER_2_85 ();
 sky130_fd_sc_hd__decap_6 FILLER_2_97 ();
 sky130_fd_sc_hd__fill_1 FILLER_3_102 ();
 sky130_fd_sc_hd__decap_12 FILLER_3_15 ();
 sky130_fd_sc_hd__decap_4 FILLER_3_27 ();
 sky130_fd_sc_hd__decap_12 FILLER_3_3 ();
 sky130_fd_sc_hd__decap_6 FILLER_3_49 ();
 sky130_fd_sc_hd__fill_1 FILLER_3_55 ();
 sky130_fd_sc_hd__decap_4 FILLER_3_57 ();
 sky130_fd_sc_hd__fill_1 FILLER_3_61 ();
 sky130_fd_sc_hd__fill_1 FILLER_3_71 ();
 sky130_fd_sc_hd__decap_12 FILLER_3_84 ();
 sky130_fd_sc_hd__decap_6 FILLER_3_96 ();
 sky130_fd_sc_hd__decap_12 FILLER_4_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_27 ();
 sky130_fd_sc_hd__decap_4 FILLER_4_29 ();
 sky130_fd_sc_hd__decap_12 FILLER_4_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_33 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_83 ();
 sky130_fd_sc_hd__decap_8 FILLER_4_89 ();
 sky130_fd_sc_hd__fill_2 FILLER_4_97 ();
 sky130_fd_sc_hd__decap_8 FILLER_5_15 ();
 sky130_fd_sc_hd__fill_2 FILLER_5_23 ();
 sky130_fd_sc_hd__decap_12 FILLER_5_3 ();
 sky130_fd_sc_hd__decap_8 FILLER_5_45 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_53 ();
 sky130_fd_sc_hd__decap_6 FILLER_5_57 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_63 ();
 sky130_fd_sc_hd__decap_8 FILLER_5_84 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_92 ();
 sky130_fd_sc_hd__decap_12 FILLER_6_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_6_27 ();
 sky130_fd_sc_hd__decap_12 FILLER_6_29 ();
 sky130_fd_sc_hd__decap_12 FILLER_6_3 ();
 sky130_fd_sc_hd__decap_12 FILLER_6_41 ();
 sky130_fd_sc_hd__decap_6 FILLER_6_53 ();
 sky130_fd_sc_hd__decap_4 FILLER_6_79 ();
 sky130_fd_sc_hd__fill_1 FILLER_6_83 ();
 sky130_fd_sc_hd__decap_12 FILLER_6_85 ();
 sky130_fd_sc_hd__decap_6 FILLER_6_97 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_102 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_15 ();
 sky130_fd_sc_hd__decap_12 FILLER_7_3 ();
 sky130_fd_sc_hd__decap_6 FILLER_7_57 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_63 ();
 sky130_fd_sc_hd__decap_12 FILLER_7_84 ();
 sky130_fd_sc_hd__decap_6 FILLER_7_96 ();
 sky130_fd_sc_hd__decap_12 FILLER_8_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_27 ();
 sky130_fd_sc_hd__decap_12 FILLER_8_29 ();
 sky130_fd_sc_hd__decap_12 FILLER_8_3 ();
 sky130_fd_sc_hd__decap_12 FILLER_8_41 ();
 sky130_fd_sc_hd__decap_12 FILLER_8_53 ();
 sky130_fd_sc_hd__decap_12 FILLER_8_65 ();
 sky130_fd_sc_hd__decap_6 FILLER_8_77 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_83 ();
 sky130_fd_sc_hd__decap_12 FILLER_8_85 ();
 sky130_fd_sc_hd__decap_6 FILLER_8_97 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_102 ();
 sky130_fd_sc_hd__decap_12 FILLER_9_43 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_55 ();
 sky130_fd_sc_hd__decap_4 FILLER_9_57 ();
 sky130_fd_sc_hd__decap_12 FILLER_9_70 ();
 sky130_fd_sc_hd__decap_12 FILLER_9_82 ();
 sky130_fd_sc_hd__decap_8 FILLER_9_94 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_0_Left_14 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_0_Right_0 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_10_Left_24 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_10_Right_10 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_11_Left_25 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_11_Right_11 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_12_Left_26 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_12_Right_12 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_13_Left_27 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_13_Right_13 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_1_Left_15 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_1_Right_1 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_2_Left_16 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_2_Right_2 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_3_Left_17 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_3_Right_3 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_4_Left_18 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_4_Right_4 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_5_Left_19 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_5_Right_5 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_6_Left_20 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_6_Right_6 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_7_Left_21 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_7_Right_7 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_8_Left_22 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_8_Right_8 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_9_Left_23 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_9_Right_9 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_28 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_29 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_30 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_44 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_45 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_46 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_47 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_48 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_49 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_50 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_51 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_31 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_32 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_33 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_34 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_35 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_36 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_37 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_38 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_39 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_40 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_41 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_42 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_43 ();
 sky130_fd_sc_hd__mux2_4 _12_ (.A0(\u_sipo_core.u_slice_0.in1_i ),
    .A1(\u_sipo_core.u_slice_1.in1_i ),
    .S(net7),
    .X(_04_));
 sky130_fd_sc_hd__buf_6 _13_ (.A(_04_),
    .X(_03_));
 sky130_fd_sc_hd__mux2_4 _14_ (.A0(\u_sipo_core.u_slice_2.in1_i ),
    .A1(net12),
    .S(net7),
    .X(_09_));
 sky130_fd_sc_hd__buf_6 _15_ (.A(_09_),
    .X(_01_));
 sky130_fd_sc_hd__mux2_4 _16_ (.A0(\u_sipo_core.u_slice_1.in1_i ),
    .A1(\u_sipo_core.u_slice_2.in1_i ),
    .S(net7),
    .X(_10_));
 sky130_fd_sc_hd__buf_6 _17_ (.A(_10_),
    .X(_00_));
 sky130_fd_sc_hd__mux2_4 _18_ (.A0(net13),
    .A1(net2),
    .S(net1),
    .X(_11_));
 sky130_fd_sc_hd__buf_6 _19_ (.A(_11_),
    .X(\u_piso_core.u_slice_0.d_w ));
 sky130_fd_sc_hd__mux2_4 _20_ (.A0(\u_sipo_core.u_slice_0.in0_i ),
    .A1(\u_sipo_core.u_slice_0.in1_i ),
    .S(net7),
    .X(_05_));
 sky130_fd_sc_hd__buf_6 _21_ (.A(_05_),
    .X(_02_));
 sky130_fd_sc_hd__mux2_4 _22_ (.A0(net14),
    .A1(net3),
    .S(net1),
    .X(_06_));
 sky130_fd_sc_hd__buf_6 _23_ (.A(_06_),
    .X(\u_piso_core.u_slice_1.d_w ));
 sky130_fd_sc_hd__mux2_4 _24_ (.A0(net15),
    .A1(net4),
    .S(net1),
    .X(_07_));
 sky130_fd_sc_hd__buf_6 _25_ (.A(_07_),
    .X(\u_piso_core.u_slice_2.d_w ));
 sky130_fd_sc_hd__and2_1 _26_ (.A(net1),
    .B(net5),
    .X(_08_));
 sky130_fd_sc_hd__buf_2 _27_ (.A(_08_),
    .X(\u_piso_core.u_slice_3.d_w ));
 sky130_fd_sc_hd__dfrtp_1 _28_ (.CLK(clknet_1_0__leaf_clk),
    .D(\u_piso_core.u_slice_3.d_w ),
    .RESET_B(net6),
    .Q(\u_piso_core.u_slice_2.in0_i ));
 sky130_fd_sc_hd__dfrtp_1 _29_ (.CLK(clknet_1_0__leaf_clk),
    .D(\u_piso_core.u_slice_2.d_w ),
    .RESET_B(net6),
    .Q(\u_piso_core.u_slice_1.in0_i ));
 sky130_fd_sc_hd__dfrtp_1 _30_ (.CLK(clknet_1_0__leaf_clk),
    .D(\u_piso_core.u_slice_1.d_w ),
    .RESET_B(net6),
    .Q(\u_piso_core.u_slice_0.in0_i ));
 sky130_fd_sc_hd__dfrtp_1 _31_ (.CLK(clknet_1_1__leaf_clk),
    .D(\u_piso_core.u_slice_0.d_w ),
    .RESET_B(net6),
    .Q(net12));
 sky130_fd_sc_hd__dfrtp_1 _32_ (.CLK(clknet_1_1__leaf_clk),
    .D(_01_),
    .RESET_B(net6),
    .Q(\u_sipo_core.u_slice_2.in1_i ));
 sky130_fd_sc_hd__dfrtp_1 _33_ (.CLK(clknet_1_1__leaf_clk),
    .D(_00_),
    .RESET_B(net6),
    .Q(\u_sipo_core.u_slice_1.in1_i ));
 sky130_fd_sc_hd__dfrtp_1 _34_ (.CLK(clknet_1_1__leaf_clk),
    .D(_03_),
    .RESET_B(net6),
    .Q(\u_sipo_core.u_slice_0.in1_i ));
 sky130_fd_sc_hd__dfrtp_1 _35_ (.CLK(clknet_1_0__leaf_clk),
    .D(_02_),
    .RESET_B(net6),
    .Q(\u_sipo_core.u_slice_0.in0_i ));
 sky130_fd_sc_hd__buf_2 _36_ (.A(\u_sipo_core.u_slice_0.in0_i ),
    .X(net8));
 sky130_fd_sc_hd__buf_2 _37_ (.A(\u_sipo_core.u_slice_0.in1_i ),
    .X(net9));
 sky130_fd_sc_hd__buf_2 _38_ (.A(\u_sipo_core.u_slice_1.in1_i ),
    .X(net10));
 sky130_fd_sc_hd__buf_2 _39_ (.A(\u_sipo_core.u_slice_2.in1_i ),
    .X(net11));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_0_clk (.A(clk),
    .X(clknet_0_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_1_0__f_clk (.A(clknet_0_clk),
    .X(clknet_1_0__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_1_1__f_clk (.A(clknet_0_clk),
    .X(clknet_1_1__leaf_clk));
 sky130_fd_sc_hd__dlygate4sd3_1 hold13 (.A(\u_piso_core.u_slice_0.in0_i ),
    .X(net13));
 sky130_fd_sc_hd__dlygate4sd3_1 hold14 (.A(\u_piso_core.u_slice_1.in0_i ),
    .X(net14));
 sky130_fd_sc_hd__dlygate4sd3_1 hold15 (.A(\u_piso_core.u_slice_2.in0_i ),
    .X(net15));
 sky130_fd_sc_hd__buf_2 input1 (.A(load_i),
    .X(net1));
 sky130_fd_sc_hd__buf_2 input2 (.A(p_data_i[0]),
    .X(net2));
 sky130_fd_sc_hd__buf_2 input3 (.A(p_data_i[1]),
    .X(net3));
 sky130_fd_sc_hd__buf_2 input4 (.A(p_data_i[2]),
    .X(net4));
 sky130_fd_sc_hd__buf_2 input5 (.A(p_data_i[3]),
    .X(net5));
 sky130_fd_sc_hd__buf_2 input6 (.A(rst_n),
    .X(net6));
 sky130_fd_sc_hd__buf_2 input7 (.A(shift_en_i),
    .X(net7));
 sky130_fd_sc_hd__buf_2 output10 (.A(net10),
    .X(p_data_o[2]));
 sky130_fd_sc_hd__buf_2 output11 (.A(net11),
    .X(p_data_o[3]));
 sky130_fd_sc_hd__buf_2 output12 (.A(net12),
    .X(s_data_o));
 sky130_fd_sc_hd__buf_2 output8 (.A(net8),
    .X(p_data_o[0]));
 sky130_fd_sc_hd__buf_2 output9 (.A(net9),
    .X(p_data_o[1]));
endmodule
