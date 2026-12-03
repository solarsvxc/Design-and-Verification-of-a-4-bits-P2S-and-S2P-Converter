module converter_top (clk,
    loopback_en_i,
    rst_n,
    rx_p_valid_o,
    rx_s_data_i,
    rx_s_valid_i,
    tx_done_o,
    tx_p_ready_o,
    tx_p_valid_i,
    tx_s_data_o,
    tx_s_valid_o,
    rx_p_data_o,
    tx_p_data_i);
 input clk;
 input loopback_en_i;
 input rst_n;
 output rx_p_valid_o;
 input rx_s_data_i;
 input rx_s_valid_i;
 output tx_done_o;
 output tx_p_ready_o;
 input tx_p_valid_i;
 output tx_s_data_o;
 output tx_s_valid_o;
 output [3:0] rx_p_data_o;
 input [3:0] tx_p_data_i;

 wire _000_;
 wire _001_;
 wire _002_;
 wire _003_;
 wire _004_;
 wire _005_;
 wire _006_;
 wire _007_;
 wire _008_;
 wire _009_;
 wire _010_;
 wire _011_;
 wire _012_;
 wire _013_;
 wire _014_;
 wire _015_;
 wire _016_;
 wire _017_;
 wire _018_;
 wire _019_;
 wire _020_;
 wire _021_;
 wire _022_;
 wire _023_;
 wire _024_;
 wire _025_;
 wire _026_;
 wire _027_;
 wire _028_;
 wire _029_;
 wire _030_;
 wire _031_;
 wire _032_;
 wire _033_;
 wire _034_;
 wire _035_;
 wire _036_;
 wire _037_;
 wire _038_;
 wire _039_;
 wire _040_;
 wire _041_;
 wire _042_;
 wire _043_;
 wire _044_;
 wire _045_;
 wire _046_;
 wire _047_;
 wire net1;
 wire net2;
 wire net10;
 wire net11;
 wire net12;
 wire net13;
 wire net14;
 wire net3;
 wire net4;
 wire net15;
 wire net5;
 wire net6;
 wire net7;
 wire net8;
 wire net16;
 wire net9;
 wire net17;
 wire net18;
 wire \u_piso.active_q ;
 wire \u_piso.bit_cnt_q[0] ;
 wire \u_piso.bit_cnt_q[1] ;
 wire \u_piso.next_shift_w[0] ;
 wire \u_piso.next_shift_w[1] ;
 wire \u_piso.next_shift_w[2] ;
 wire \u_sipo.bit_cnt_q[0] ;
 wire \u_sipo.bit_cnt_q[1] ;
 wire \u_sipo.next_shift_w[0] ;
 wire \u_sipo.next_shift_w[1] ;
 wire \u_sipo.next_word_w[0] ;
 wire net19;
 wire net20;
 wire net21;
 wire clknet_0_clk;
 wire clknet_1_0__leaf_clk;
 wire clknet_1_1__leaf_clk;
 wire net22;
 wire net23;
 wire net24;
 wire net25;
 wire net26;
 wire net27;
 wire net28;
 wire net29;
 wire net30;

 sky130_fd_sc_hd__decap_6 FILLER_0_105 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_111 ();
 sky130_fd_sc_hd__decap_12 FILLER_0_113 ();
 sky130_fd_sc_hd__decap_12 FILLER_0_125 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_137 ();
 sky130_fd_sc_hd__decap_12 FILLER_0_141 ();
 sky130_fd_sc_hd__decap_12 FILLER_0_15 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_153 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_27 ();
 sky130_fd_sc_hd__decap_12 FILLER_0_29 ();
 sky130_fd_sc_hd__decap_12 FILLER_0_3 ();
 sky130_fd_sc_hd__decap_12 FILLER_0_41 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_53 ();
 sky130_fd_sc_hd__decap_12 FILLER_0_57 ();
 sky130_fd_sc_hd__decap_12 FILLER_0_69 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_81 ();
 sky130_fd_sc_hd__decap_12 FILLER_0_85 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_97 ();
 sky130_fd_sc_hd__decap_12 FILLER_10_109 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_121 ();
 sky130_fd_sc_hd__decap_8 FILLER_10_131 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_139 ();
 sky130_fd_sc_hd__decap_12 FILLER_10_141 ();
 sky130_fd_sc_hd__decap_12 FILLER_10_15 ();
 sky130_fd_sc_hd__decap_4 FILLER_10_153 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_27 ();
 sky130_fd_sc_hd__decap_12 FILLER_10_29 ();
 sky130_fd_sc_hd__decap_12 FILLER_10_3 ();
 sky130_fd_sc_hd__decap_12 FILLER_10_41 ();
 sky130_fd_sc_hd__decap_12 FILLER_10_53 ();
 sky130_fd_sc_hd__decap_12 FILLER_10_65 ();
 sky130_fd_sc_hd__decap_6 FILLER_10_77 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_83 ();
 sky130_fd_sc_hd__decap_12 FILLER_10_85 ();
 sky130_fd_sc_hd__decap_12 FILLER_10_97 ();
 sky130_fd_sc_hd__decap_6 FILLER_11_105 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_111 ();
 sky130_fd_sc_hd__decap_12 FILLER_11_113 ();
 sky130_fd_sc_hd__decap_4 FILLER_11_125 ();
 sky130_fd_sc_hd__decap_8 FILLER_11_141 ();
 sky130_fd_sc_hd__decap_12 FILLER_11_15 ();
 sky130_fd_sc_hd__decap_12 FILLER_11_27 ();
 sky130_fd_sc_hd__decap_12 FILLER_11_3 ();
 sky130_fd_sc_hd__decap_12 FILLER_11_39 ();
 sky130_fd_sc_hd__decap_4 FILLER_11_51 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_55 ();
 sky130_fd_sc_hd__decap_12 FILLER_11_60 ();
 sky130_fd_sc_hd__decap_12 FILLER_11_72 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_84 ();
 sky130_fd_sc_hd__fill_1 FILLER_12_11 ();
 sky130_fd_sc_hd__decap_12 FILLER_12_126 ();
 sky130_fd_sc_hd__fill_2 FILLER_12_138 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_150 ();
 sky130_fd_sc_hd__decap_4 FILLER_12_24 ();
 sky130_fd_sc_hd__decap_12 FILLER_12_29 ();
 sky130_fd_sc_hd__decap_12 FILLER_12_41 ();
 sky130_fd_sc_hd__decap_12 FILLER_12_53 ();
 sky130_fd_sc_hd__decap_12 FILLER_12_65 ();
 sky130_fd_sc_hd__decap_6 FILLER_12_77 ();
 sky130_fd_sc_hd__fill_1 FILLER_12_83 ();
 sky130_fd_sc_hd__decap_6 FILLER_12_85 ();
 sky130_fd_sc_hd__decap_6 FILLER_13_106 ();
 sky130_fd_sc_hd__decap_12 FILLER_13_113 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_125 ();
 sky130_fd_sc_hd__decap_8 FILLER_13_148 ();
 sky130_fd_sc_hd__fill_1 FILLER_13_156 ();
 sky130_fd_sc_hd__decap_12 FILLER_13_29 ();
 sky130_fd_sc_hd__decap_6 FILLER_13_3 ();
 sky130_fd_sc_hd__decap_6 FILLER_13_41 ();
 sky130_fd_sc_hd__fill_1 FILLER_13_47 ();
 sky130_fd_sc_hd__decap_4 FILLER_13_52 ();
 sky130_fd_sc_hd__decap_8 FILLER_13_64 ();
 sky130_fd_sc_hd__fill_1 FILLER_13_72 ();
 sky130_fd_sc_hd__decap_4 FILLER_13_93 ();
 sky130_fd_sc_hd__fill_1 FILLER_13_97 ();
 sky130_fd_sc_hd__decap_12 FILLER_14_110 ();
 sky130_fd_sc_hd__decap_12 FILLER_14_122 ();
 sky130_fd_sc_hd__decap_6 FILLER_14_134 ();
 sky130_fd_sc_hd__decap_12 FILLER_14_141 ();
 sky130_fd_sc_hd__decap_4 FILLER_14_153 ();
 sky130_fd_sc_hd__decap_12 FILLER_14_29 ();
 sky130_fd_sc_hd__decap_12 FILLER_14_3 ();
 sky130_fd_sc_hd__decap_4 FILLER_14_41 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_45 ();
 sky130_fd_sc_hd__decap_12 FILLER_14_71 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_83 ();
 sky130_fd_sc_hd__decap_12 FILLER_14_85 ();
 sky130_fd_sc_hd__decap_4 FILLER_15_107 ();
 sky130_fd_sc_hd__decap_6 FILLER_15_11 ();
 sky130_fd_sc_hd__fill_1 FILLER_15_111 ();
 sky130_fd_sc_hd__decap_6 FILLER_15_113 ();
 sky130_fd_sc_hd__fill_1 FILLER_15_119 ();
 sky130_fd_sc_hd__decap_12 FILLER_15_133 ();
 sky130_fd_sc_hd__decap_12 FILLER_15_145 ();
 sky130_fd_sc_hd__decap_12 FILLER_15_25 ();
 sky130_fd_sc_hd__decap_8 FILLER_15_37 ();
 sky130_fd_sc_hd__fill_2 FILLER_15_54 ();
 sky130_fd_sc_hd__decap_4 FILLER_15_57 ();
 sky130_fd_sc_hd__fill_2 FILLER_15_81 ();
 sky130_fd_sc_hd__decap_12 FILLER_16_118 ();
 sky130_fd_sc_hd__decap_8 FILLER_16_130 ();
 sky130_fd_sc_hd__fill_2 FILLER_16_138 ();
 sky130_fd_sc_hd__decap_12 FILLER_16_141 ();
 sky130_fd_sc_hd__decap_4 FILLER_16_153 ();
 sky130_fd_sc_hd__decap_8 FILLER_16_19 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_27 ();
 sky130_fd_sc_hd__decap_12 FILLER_16_29 ();
 sky130_fd_sc_hd__decap_6 FILLER_16_41 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_67 ();
 sky130_fd_sc_hd__decap_12 FILLER_16_7 ();
 sky130_fd_sc_hd__decap_8 FILLER_16_73 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_81 ();
 sky130_fd_sc_hd__decap_4 FILLER_16_85 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_89 ();
 sky130_fd_sc_hd__decap_6 FILLER_17_105 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_11 ();
 sky130_fd_sc_hd__fill_1 FILLER_17_111 ();
 sky130_fd_sc_hd__decap_12 FILLER_17_113 ();
 sky130_fd_sc_hd__decap_8 FILLER_17_125 ();
 sky130_fd_sc_hd__decap_8 FILLER_17_3 ();
 sky130_fd_sc_hd__decap_6 FILLER_17_31 ();
 sky130_fd_sc_hd__decap_8 FILLER_17_45 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_53 ();
 sky130_fd_sc_hd__decap_12 FILLER_17_57 ();
 sky130_fd_sc_hd__decap_12 FILLER_17_69 ();
 sky130_fd_sc_hd__decap_12 FILLER_17_81 ();
 sky130_fd_sc_hd__decap_12 FILLER_17_93 ();
 sky130_fd_sc_hd__decap_12 FILLER_18_113 ();
 sky130_fd_sc_hd__decap_12 FILLER_18_125 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_137 ();
 sky130_fd_sc_hd__decap_8 FILLER_18_141 ();
 sky130_fd_sc_hd__fill_1 FILLER_18_152 ();
 sky130_fd_sc_hd__decap_4 FILLER_18_3 ();
 sky130_fd_sc_hd__decap_12 FILLER_18_37 ();
 sky130_fd_sc_hd__decap_12 FILLER_18_49 ();
 sky130_fd_sc_hd__decap_12 FILLER_18_61 ();
 sky130_fd_sc_hd__fill_1 FILLER_18_7 ();
 sky130_fd_sc_hd__decap_6 FILLER_18_73 ();
 sky130_fd_sc_hd__fill_1 FILLER_18_83 ();
 sky130_fd_sc_hd__decap_8 FILLER_18_85 ();
 sky130_fd_sc_hd__fill_2 FILLER_18_93 ();
 sky130_fd_sc_hd__decap_6 FILLER_19_106 ();
 sky130_fd_sc_hd__decap_8 FILLER_19_113 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_121 ();
 sky130_fd_sc_hd__fill_1 FILLER_19_156 ();
 sky130_fd_sc_hd__decap_12 FILLER_19_23 ();
 sky130_fd_sc_hd__decap_12 FILLER_19_3 ();
 sky130_fd_sc_hd__decap_8 FILLER_19_35 ();
 sky130_fd_sc_hd__fill_1 FILLER_19_43 ();
 sky130_fd_sc_hd__decap_12 FILLER_19_62 ();
 sky130_fd_sc_hd__decap_12 FILLER_19_74 ();
 sky130_fd_sc_hd__decap_12 FILLER_19_86 ();
 sky130_fd_sc_hd__decap_6 FILLER_1_105 ();
 sky130_fd_sc_hd__fill_1 FILLER_1_111 ();
 sky130_fd_sc_hd__decap_12 FILLER_1_113 ();
 sky130_fd_sc_hd__decap_12 FILLER_1_125 ();
 sky130_fd_sc_hd__decap_12 FILLER_1_137 ();
 sky130_fd_sc_hd__decap_8 FILLER_1_149 ();
 sky130_fd_sc_hd__decap_12 FILLER_1_15 ();
 sky130_fd_sc_hd__decap_12 FILLER_1_27 ();
 sky130_fd_sc_hd__decap_12 FILLER_1_3 ();
 sky130_fd_sc_hd__decap_12 FILLER_1_39 ();
 sky130_fd_sc_hd__decap_4 FILLER_1_51 ();
 sky130_fd_sc_hd__fill_1 FILLER_1_55 ();
 sky130_fd_sc_hd__decap_12 FILLER_1_57 ();
 sky130_fd_sc_hd__decap_12 FILLER_1_69 ();
 sky130_fd_sc_hd__decap_12 FILLER_1_81 ();
 sky130_fd_sc_hd__decap_12 FILLER_1_93 ();
 sky130_fd_sc_hd__fill_1 FILLER_20_103 ();
 sky130_fd_sc_hd__decap_6 FILLER_20_108 ();
 sky130_fd_sc_hd__decap_6 FILLER_20_134 ();
 sky130_fd_sc_hd__decap_12 FILLER_20_15 ();
 sky130_fd_sc_hd__decap_6 FILLER_20_150 ();
 sky130_fd_sc_hd__fill_1 FILLER_20_156 ();
 sky130_fd_sc_hd__fill_1 FILLER_20_27 ();
 sky130_fd_sc_hd__decap_12 FILLER_20_29 ();
 sky130_fd_sc_hd__decap_12 FILLER_20_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_41 ();
 sky130_fd_sc_hd__decap_8 FILLER_21_104 ();
 sky130_fd_sc_hd__decap_12 FILLER_21_113 ();
 sky130_fd_sc_hd__decap_12 FILLER_21_125 ();
 sky130_fd_sc_hd__decap_12 FILLER_21_137 ();
 sky130_fd_sc_hd__decap_8 FILLER_21_149 ();
 sky130_fd_sc_hd__decap_12 FILLER_21_15 ();
 sky130_fd_sc_hd__decap_12 FILLER_21_27 ();
 sky130_fd_sc_hd__decap_12 FILLER_21_3 ();
 sky130_fd_sc_hd__decap_12 FILLER_21_39 ();
 sky130_fd_sc_hd__decap_4 FILLER_21_51 ();
 sky130_fd_sc_hd__fill_1 FILLER_21_55 ();
 sky130_fd_sc_hd__decap_8 FILLER_21_57 ();
 sky130_fd_sc_hd__fill_2 FILLER_21_65 ();
 sky130_fd_sc_hd__decap_12 FILLER_21_76 ();
 sky130_fd_sc_hd__fill_2 FILLER_21_88 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_109 ();
 sky130_fd_sc_hd__decap_12 FILLER_22_113 ();
 sky130_fd_sc_hd__decap_12 FILLER_22_125 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_137 ();
 sky130_fd_sc_hd__decap_12 FILLER_22_141 ();
 sky130_fd_sc_hd__decap_12 FILLER_22_15 ();
 sky130_fd_sc_hd__decap_4 FILLER_22_153 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_27 ();
 sky130_fd_sc_hd__decap_12 FILLER_22_29 ();
 sky130_fd_sc_hd__decap_12 FILLER_22_3 ();
 sky130_fd_sc_hd__decap_12 FILLER_22_41 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_53 ();
 sky130_fd_sc_hd__decap_12 FILLER_22_61 ();
 sky130_fd_sc_hd__decap_6 FILLER_22_73 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_79 ();
 sky130_fd_sc_hd__fill_2 FILLER_22_85 ();
 sky130_fd_sc_hd__fill_2 FILLER_22_95 ();
 sky130_fd_sc_hd__decap_12 FILLER_2_109 ();
 sky130_fd_sc_hd__decap_12 FILLER_2_121 ();
 sky130_fd_sc_hd__decap_6 FILLER_2_133 ();
 sky130_fd_sc_hd__fill_1 FILLER_2_139 ();
 sky130_fd_sc_hd__decap_12 FILLER_2_141 ();
 sky130_fd_sc_hd__decap_12 FILLER_2_15 ();
 sky130_fd_sc_hd__decap_4 FILLER_2_153 ();
 sky130_fd_sc_hd__fill_1 FILLER_2_27 ();
 sky130_fd_sc_hd__decap_12 FILLER_2_29 ();
 sky130_fd_sc_hd__decap_12 FILLER_2_3 ();
 sky130_fd_sc_hd__decap_12 FILLER_2_41 ();
 sky130_fd_sc_hd__decap_12 FILLER_2_53 ();
 sky130_fd_sc_hd__decap_12 FILLER_2_65 ();
 sky130_fd_sc_hd__decap_6 FILLER_2_77 ();
 sky130_fd_sc_hd__fill_1 FILLER_2_83 ();
 sky130_fd_sc_hd__decap_12 FILLER_2_85 ();
 sky130_fd_sc_hd__decap_12 FILLER_2_97 ();
 sky130_fd_sc_hd__decap_6 FILLER_3_105 ();
 sky130_fd_sc_hd__fill_1 FILLER_3_111 ();
 sky130_fd_sc_hd__decap_12 FILLER_3_113 ();
 sky130_fd_sc_hd__decap_12 FILLER_3_125 ();
 sky130_fd_sc_hd__decap_12 FILLER_3_137 ();
 sky130_fd_sc_hd__decap_8 FILLER_3_149 ();
 sky130_fd_sc_hd__decap_12 FILLER_3_15 ();
 sky130_fd_sc_hd__decap_12 FILLER_3_27 ();
 sky130_fd_sc_hd__decap_12 FILLER_3_3 ();
 sky130_fd_sc_hd__decap_12 FILLER_3_39 ();
 sky130_fd_sc_hd__decap_4 FILLER_3_51 ();
 sky130_fd_sc_hd__fill_1 FILLER_3_55 ();
 sky130_fd_sc_hd__decap_12 FILLER_3_57 ();
 sky130_fd_sc_hd__decap_12 FILLER_3_69 ();
 sky130_fd_sc_hd__decap_12 FILLER_3_81 ();
 sky130_fd_sc_hd__decap_12 FILLER_3_93 ();
 sky130_fd_sc_hd__decap_12 FILLER_4_109 ();
 sky130_fd_sc_hd__decap_12 FILLER_4_121 ();
 sky130_fd_sc_hd__decap_6 FILLER_4_133 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_139 ();
 sky130_fd_sc_hd__decap_12 FILLER_4_141 ();
 sky130_fd_sc_hd__decap_12 FILLER_4_15 ();
 sky130_fd_sc_hd__decap_4 FILLER_4_153 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_27 ();
 sky130_fd_sc_hd__decap_12 FILLER_4_29 ();
 sky130_fd_sc_hd__decap_12 FILLER_4_3 ();
 sky130_fd_sc_hd__decap_12 FILLER_4_41 ();
 sky130_fd_sc_hd__decap_12 FILLER_4_53 ();
 sky130_fd_sc_hd__decap_12 FILLER_4_65 ();
 sky130_fd_sc_hd__decap_6 FILLER_4_77 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_83 ();
 sky130_fd_sc_hd__decap_12 FILLER_4_85 ();
 sky130_fd_sc_hd__decap_12 FILLER_4_97 ();
 sky130_fd_sc_hd__decap_6 FILLER_5_105 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_111 ();
 sky130_fd_sc_hd__decap_12 FILLER_5_113 ();
 sky130_fd_sc_hd__decap_12 FILLER_5_125 ();
 sky130_fd_sc_hd__decap_12 FILLER_5_137 ();
 sky130_fd_sc_hd__decap_4 FILLER_5_149 ();
 sky130_fd_sc_hd__decap_12 FILLER_5_15 ();
 sky130_fd_sc_hd__decap_12 FILLER_5_27 ();
 sky130_fd_sc_hd__decap_12 FILLER_5_3 ();
 sky130_fd_sc_hd__decap_8 FILLER_5_39 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_47 ();
 sky130_fd_sc_hd__decap_12 FILLER_5_57 ();
 sky130_fd_sc_hd__decap_12 FILLER_5_69 ();
 sky130_fd_sc_hd__decap_12 FILLER_5_81 ();
 sky130_fd_sc_hd__decap_12 FILLER_5_93 ();
 sky130_fd_sc_hd__decap_12 FILLER_6_107 ();
 sky130_fd_sc_hd__decap_12 FILLER_6_119 ();
 sky130_fd_sc_hd__decap_8 FILLER_6_131 ();
 sky130_fd_sc_hd__fill_1 FILLER_6_139 ();
 sky130_fd_sc_hd__decap_12 FILLER_6_141 ();
 sky130_fd_sc_hd__decap_12 FILLER_6_15 ();
 sky130_fd_sc_hd__decap_4 FILLER_6_153 ();
 sky130_fd_sc_hd__fill_1 FILLER_6_27 ();
 sky130_fd_sc_hd__decap_12 FILLER_6_29 ();
 sky130_fd_sc_hd__decap_12 FILLER_6_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_6_41 ();
 sky130_fd_sc_hd__decap_12 FILLER_6_63 ();
 sky130_fd_sc_hd__decap_8 FILLER_6_75 ();
 sky130_fd_sc_hd__fill_1 FILLER_6_83 ();
 sky130_fd_sc_hd__decap_12 FILLER_6_85 ();
 sky130_fd_sc_hd__fill_1 FILLER_6_97 ();
 sky130_fd_sc_hd__decap_12 FILLER_7_113 ();
 sky130_fd_sc_hd__decap_12 FILLER_7_125 ();
 sky130_fd_sc_hd__decap_12 FILLER_7_137 ();
 sky130_fd_sc_hd__decap_8 FILLER_7_149 ();
 sky130_fd_sc_hd__decap_12 FILLER_7_28 ();
 sky130_fd_sc_hd__decap_4 FILLER_7_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_40 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_65 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_7 ();
 sky130_fd_sc_hd__decap_12 FILLER_7_73 ();
 sky130_fd_sc_hd__decap_6 FILLER_7_85 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_91 ();
 sky130_fd_sc_hd__decap_6 FILLER_8_133 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_139 ();
 sky130_fd_sc_hd__decap_12 FILLER_8_141 ();
 sky130_fd_sc_hd__decap_4 FILLER_8_153 ();
 sky130_fd_sc_hd__decap_12 FILLER_8_29 ();
 sky130_fd_sc_hd__decap_4 FILLER_8_41 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_45 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_54 ();
 sky130_fd_sc_hd__fill_2 FILLER_8_62 ();
 sky130_fd_sc_hd__decap_12 FILLER_8_85 ();
 sky130_fd_sc_hd__decap_4 FILLER_8_97 ();
 sky130_fd_sc_hd__decap_8 FILLER_9_103 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_11 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_111 ();
 sky130_fd_sc_hd__decap_4 FILLER_9_113 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_117 ();
 sky130_fd_sc_hd__decap_12 FILLER_9_122 ();
 sky130_fd_sc_hd__fill_2 FILLER_9_134 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_156 ();
 sky130_fd_sc_hd__decap_12 FILLER_9_24 ();
 sky130_fd_sc_hd__decap_8 FILLER_9_3 ();
 sky130_fd_sc_hd__decap_4 FILLER_9_36 ();
 sky130_fd_sc_hd__fill_2 FILLER_9_49 ();
 sky130_fd_sc_hd__decap_4 FILLER_9_57 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_61 ();
 sky130_fd_sc_hd__decap_12 FILLER_9_67 ();
 sky130_fd_sc_hd__decap_12 FILLER_9_79 ();
 sky130_fd_sc_hd__decap_12 FILLER_9_91 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_0_Left_23 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_0_Right_0 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_10_Left_33 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_10_Right_10 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_11_Left_34 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_11_Right_11 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_12_Left_35 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_12_Right_12 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_13_Left_36 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_13_Right_13 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_14_Left_37 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_14_Right_14 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_15_Left_38 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_15_Right_15 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_16_Left_39 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_16_Right_16 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_17_Left_40 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_17_Right_17 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_18_Left_41 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_18_Right_18 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_19_Left_42 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_19_Right_19 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_1_Left_24 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_1_Right_1 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_20_Left_43 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_20_Right_20 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_21_Left_44 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_21_Right_21 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_22_Left_45 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_22_Right_22 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_2_Left_25 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_2_Right_2 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_3_Left_26 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_3_Right_3 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_4_Left_27 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_4_Right_4 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_5_Left_28 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_5_Right_5 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_6_Left_29 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_6_Right_6 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_7_Left_30 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_7_Right_7 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_8_Left_31 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_8_Right_8 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_9_Left_32 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_9_Right_9 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_46 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_47 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_48 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_49 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_50 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_73 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_74 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_75 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_76 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_77 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_78 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_79 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_80 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_81 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_82 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_83 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_84 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_85 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_86 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_87 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_88 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_89 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_90 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_91 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_92 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_93 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_94 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_95 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_96 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_97 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_51 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_52 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_100 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_98 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_99 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_101 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_102 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_103 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_104 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_105 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_106 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_107 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_53 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_54 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_55 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_56 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_57 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_58 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_59 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_60 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_61 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_62 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_63 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_64 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_65 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_66 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_67 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_68 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_69 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_70 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_71 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_72 ();
 sky130_fd_sc_hd__nand2b_1 _048_ (.A_N(\u_piso.active_q ),
    .B(\u_piso.bit_cnt_q[1] ),
    .Y(_018_));
 sky130_fd_sc_hd__xor2_1 _049_ (.A(\u_piso.bit_cnt_q[1] ),
    .B(\u_piso.bit_cnt_q[0] ),
    .X(_019_));
 sky130_fd_sc_hd__mux2i_1 _050_ (.A0(\u_piso.next_shift_w[1] ),
    .A1(net9),
    .S(net16),
    .Y(_025_));
 sky130_fd_sc_hd__nand2b_1 _051_ (.A_N(\u_piso.active_q ),
    .B(net28),
    .Y(_026_));
 sky130_fd_sc_hd__a2bb2oi_2 _052_ (.A1_N(net6),
    .A2_N(_024_),
    .B1(_025_),
    .B2(_026_),
    .Y(_016_));
 sky130_fd_sc_hd__nand2b_1 _053_ (.A_N(\u_piso.active_q ),
    .B(net17),
    .Y(_027_));
 sky130_fd_sc_hd__mux2i_1 _054_ (.A0(net28),
    .A1(net9),
    .S(net16),
    .Y(_028_));
 sky130_fd_sc_hd__a2bb2oi_2 _055_ (.A1_N(net5),
    .A2_N(_024_),
    .B1(_027_),
    .B2(_028_),
    .Y(_015_));
 sky130_fd_sc_hd__mux2_2 _056_ (.A0(\u_sipo.next_shift_w[1] ),
    .A1(\u_sipo.next_shift_w[0] ),
    .S(_021_),
    .X(_029_));
 sky130_fd_sc_hd__buf_2 _057_ (.A(_029_),
    .X(_014_));
 sky130_fd_sc_hd__nand2b_1 _058_ (.A_N(net9),
    .B(\u_piso.bit_cnt_q[0] ),
    .Y(_030_));
 sky130_fd_sc_hd__mux2i_1 _059_ (.A0(_030_),
    .A1(net25),
    .S(\u_piso.active_q ),
    .Y(_013_));
 sky130_fd_sc_hd__nand2_1 _060_ (.A(\u_piso.active_q ),
    .B(_019_),
    .Y(_020_));
 sky130_fd_sc_hd__xnor2_1 _061_ (.A(net22),
    .B(_021_),
    .Y(_012_));
 sky130_fd_sc_hd__mux2_4 _062_ (.A0(net10),
    .A1(\u_sipo.next_word_w[0] ),
    .S(_000_),
    .X(_031_));
 sky130_fd_sc_hd__buf_6 _063_ (.A(_031_),
    .X(_011_));
 sky130_fd_sc_hd__mux2_4 _064_ (.A0(net12),
    .A1(\u_sipo.next_shift_w[1] ),
    .S(_000_),
    .X(_032_));
 sky130_fd_sc_hd__buf_6 _065_ (.A(_032_),
    .X(_010_));
 sky130_fd_sc_hd__nand2b_1 _066_ (.A_N(_021_),
    .B(\u_sipo.bit_cnt_q[0] ),
    .Y(_033_));
 sky130_fd_sc_hd__xnor2_2 _067_ (.A(net23),
    .B(_033_),
    .Y(_009_));
 sky130_fd_sc_hd__mux2_4 _068_ (.A0(net11),
    .A1(\u_sipo.next_shift_w[0] ),
    .S(_000_),
    .X(_034_));
 sky130_fd_sc_hd__buf_6 _069_ (.A(_034_),
    .X(_008_));
 sky130_fd_sc_hd__mux2_2 _070_ (.A0(net3),
    .A1(net17),
    .S(net1),
    .X(_035_));
 sky130_fd_sc_hd__o21ai_1 _071_ (.A1(net9),
    .A2(_018_),
    .B1(_020_),
    .Y(_017_));
 sky130_fd_sc_hd__mux2_4 _072_ (.A0(net13),
    .A1(_035_),
    .S(_000_),
    .X(_036_));
 sky130_fd_sc_hd__buf_6 _073_ (.A(_036_),
    .X(_007_));
 sky130_fd_sc_hd__mux2_2 _074_ (.A0(\u_sipo.next_shift_w[0] ),
    .A1(\u_sipo.next_word_w[0] ),
    .S(_021_),
    .X(_037_));
 sky130_fd_sc_hd__buf_2 _075_ (.A(_037_),
    .X(_006_));
 sky130_fd_sc_hd__mux2i_1 _076_ (.A0(\u_sipo.next_shift_w[1] ),
    .A1(net17),
    .S(net18),
    .Y(_038_));
 sky130_fd_sc_hd__nor2b_1 _077_ (.A(net4),
    .B_N(\u_sipo.next_shift_w[1] ),
    .Y(_039_));
 sky130_fd_sc_hd__a211oi_1 _078_ (.A1(net4),
    .A2(net3),
    .B1(_039_),
    .C1(net1),
    .Y(_040_));
 sky130_fd_sc_hd__a21oi_1 _079_ (.A1(net1),
    .A2(_038_),
    .B1(_040_),
    .Y(_005_));
 sky130_fd_sc_hd__inv_1 _080_ (.A(net18),
    .Y(_041_));
 sky130_fd_sc_hd__and3_1 _081_ (.A(\u_piso.active_q ),
    .B(\u_piso.bit_cnt_q[1] ),
    .C(\u_piso.bit_cnt_q[0] ),
    .X(_042_));
 sky130_fd_sc_hd__mux2i_4 _082_ (.A0(net4),
    .A1(net18),
    .S(net1),
    .Y(_021_));
 sky130_fd_sc_hd__buf_1 _083_ (.A(_042_),
    .X(net15));
 sky130_fd_sc_hd__o21ai_2 _084_ (.A1(_041_),
    .A2(net15),
    .B1(_024_),
    .Y(_004_));
 sky130_fd_sc_hd__inv_1 _085_ (.A(net27),
    .Y(_043_));
 sky130_fd_sc_hd__nand3_1 _086_ (.A(net8),
    .B(net9),
    .C(net16),
    .Y(_044_));
 sky130_fd_sc_hd__o31ai_2 _087_ (.A1(\u_piso.active_q ),
    .A2(net9),
    .A3(_043_),
    .B1(_044_),
    .Y(_003_));
 sky130_fd_sc_hd__nand2b_1 _088_ (.A_N(\u_piso.active_q ),
    .B(net30),
    .Y(_045_));
 sky130_fd_sc_hd__mux2i_1 _089_ (.A0(net27),
    .A1(net9),
    .S(net16),
    .Y(_046_));
 sky130_fd_sc_hd__a2bb2oi_2 _090_ (.A1_N(net7),
    .A2_N(_024_),
    .B1(_045_),
    .B2(_046_),
    .Y(_002_));
 sky130_fd_sc_hd__nand2b_1 _091_ (.A_N(net9),
    .B(net16),
    .Y(_047_));
 sky130_fd_sc_hd__buf_2 _092_ (.A(_047_),
    .X(_001_));
 sky130_fd_sc_hd__nand2_1 _093_ (.A(\u_sipo.bit_cnt_q[1] ),
    .B(\u_sipo.bit_cnt_q[0] ),
    .Y(_022_));
 sky130_fd_sc_hd__nor2_8 _094_ (.A(_021_),
    .B(_022_),
    .Y(_000_));
 sky130_fd_sc_hd__a21bo_2 _095_ (.A1(\u_piso.bit_cnt_q[1] ),
    .A2(\u_piso.bit_cnt_q[0] ),
    .B1_N(\u_piso.active_q ),
    .X(_023_));
 sky130_fd_sc_hd__buf_6 _096_ (.A(_023_),
    .X(net16));
 sky130_fd_sc_hd__nand2_4 _097_ (.A(net9),
    .B(net16),
    .Y(_024_));
 sky130_fd_sc_hd__dfrtp_1 _098_ (.CLK(clknet_1_0__leaf_clk),
    .D(_001_),
    .RESET_B(net19),
    .Q(\u_piso.active_q ));
 sky130_fd_sc_hd__dfrtp_1 _099_ (.CLK(clknet_1_1__leaf_clk),
    .D(_000_),
    .RESET_B(net19),
    .Q(net14));
 sky130_fd_sc_hd__dfrtp_1 _100_ (.CLK(clknet_1_0__leaf_clk),
    .D(_012_),
    .RESET_B(net21),
    .Q(\u_sipo.bit_cnt_q[0] ));
 sky130_fd_sc_hd__dfrtp_1 _101_ (.CLK(clknet_1_1__leaf_clk),
    .D(net24),
    .RESET_B(net21),
    .Q(\u_sipo.bit_cnt_q[1] ));
 sky130_fd_sc_hd__dfrtp_1 _102_ (.CLK(clknet_1_1__leaf_clk),
    .D(_011_),
    .RESET_B(net21),
    .Q(net10));
 sky130_fd_sc_hd__dfrtp_1 _103_ (.CLK(clknet_1_1__leaf_clk),
    .D(_008_),
    .RESET_B(net21),
    .Q(net11));
 sky130_fd_sc_hd__dfrtp_1 _104_ (.CLK(clknet_1_1__leaf_clk),
    .D(_010_),
    .RESET_B(net21),
    .Q(net12));
 sky130_fd_sc_hd__dfrtp_1 _105_ (.CLK(clknet_1_0__leaf_clk),
    .D(_007_),
    .RESET_B(net20),
    .Q(net13));
 sky130_fd_sc_hd__dfrtp_1 _106_ (.CLK(clknet_1_1__leaf_clk),
    .D(_006_),
    .RESET_B(net21),
    .Q(\u_sipo.next_word_w[0] ));
 sky130_fd_sc_hd__dfrtp_1 _107_ (.CLK(clknet_1_1__leaf_clk),
    .D(_014_),
    .RESET_B(net21),
    .Q(\u_sipo.next_shift_w[0] ));
 sky130_fd_sc_hd__dfrtp_1 _108_ (.CLK(clknet_1_1__leaf_clk),
    .D(_005_),
    .RESET_B(net21),
    .Q(\u_sipo.next_shift_w[1] ));
 sky130_fd_sc_hd__dfrtp_1 _109_ (.CLK(clknet_1_0__leaf_clk),
    .D(_004_),
    .RESET_B(net19),
    .Q(net18));
 sky130_fd_sc_hd__dfrtp_1 _110_ (.CLK(clknet_1_0__leaf_clk),
    .D(net26),
    .RESET_B(net19),
    .Q(\u_piso.bit_cnt_q[0] ));
 sky130_fd_sc_hd__dfrtp_1 _111_ (.CLK(clknet_1_1__leaf_clk),
    .D(_017_),
    .RESET_B(net19),
    .Q(\u_piso.bit_cnt_q[1] ));
 sky130_fd_sc_hd__dfrtp_1 _112_ (.CLK(clknet_1_0__leaf_clk),
    .D(_015_),
    .RESET_B(net20),
    .Q(net17));
 sky130_fd_sc_hd__dfrtp_1 _113_ (.CLK(clknet_1_0__leaf_clk),
    .D(net29),
    .RESET_B(net20),
    .Q(\u_piso.next_shift_w[0] ));
 sky130_fd_sc_hd__dfrtp_1 _114_ (.CLK(clknet_1_0__leaf_clk),
    .D(_002_),
    .RESET_B(net20),
    .Q(\u_piso.next_shift_w[1] ));
 sky130_fd_sc_hd__dfrtp_1 _115_ (.CLK(clknet_1_0__leaf_clk),
    .D(_003_),
    .RESET_B(net20),
    .Q(\u_piso.next_shift_w[2] ));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_0_clk (.A(clk),
    .X(clknet_0_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_1_0__f_clk (.A(clknet_0_clk),
    .X(clknet_1_0__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_1_1__f_clk (.A(clknet_0_clk),
    .X(clknet_1_1__leaf_clk));
 sky130_fd_sc_hd__buf_1 fanout19 (.A(net2),
    .X(net19));
 sky130_fd_sc_hd__clkdlybuf4s50_1 fanout21 (.A(net2),
    .X(net21));
 sky130_fd_sc_hd__dlygate4sd3_1 hold22 (.A(\u_sipo.bit_cnt_q[0] ),
    .X(net22));
 sky130_fd_sc_hd__dlygate4sd3_1 hold23 (.A(\u_sipo.bit_cnt_q[1] ),
    .X(net23));
 sky130_fd_sc_hd__dlygate4sd3_1 hold24 (.A(_009_),
    .X(net24));
 sky130_fd_sc_hd__dlygate4sd3_1 hold25 (.A(\u_piso.bit_cnt_q[0] ),
    .X(net25));
 sky130_fd_sc_hd__dlygate4sd3_1 hold26 (.A(_013_),
    .X(net26));
 sky130_fd_sc_hd__dlygate4sd3_1 hold27 (.A(\u_piso.next_shift_w[2] ),
    .X(net27));
 sky130_fd_sc_hd__dlygate4sd3_1 hold28 (.A(\u_piso.next_shift_w[0] ),
    .X(net28));
 sky130_fd_sc_hd__dlygate4sd3_1 hold29 (.A(_016_),
    .X(net29));
 sky130_fd_sc_hd__dlygate4sd3_1 hold30 (.A(\u_piso.next_shift_w[1] ),
    .X(net30));
 sky130_fd_sc_hd__buf_2 input1 (.A(loopback_en_i),
    .X(net1));
 sky130_fd_sc_hd__buf_2 input2 (.A(rst_n),
    .X(net2));
 sky130_fd_sc_hd__buf_2 input3 (.A(rx_s_data_i),
    .X(net3));
 sky130_fd_sc_hd__buf_2 input4 (.A(rx_s_valid_i),
    .X(net4));
 sky130_fd_sc_hd__buf_2 input5 (.A(tx_p_data_i[0]),
    .X(net5));
 sky130_fd_sc_hd__buf_2 input6 (.A(tx_p_data_i[1]),
    .X(net6));
 sky130_fd_sc_hd__buf_2 input7 (.A(tx_p_data_i[2]),
    .X(net7));
 sky130_fd_sc_hd__buf_2 input8 (.A(tx_p_data_i[3]),
    .X(net8));
 sky130_fd_sc_hd__buf_2 input9 (.A(tx_p_valid_i),
    .X(net9));
 sky130_fd_sc_hd__clkbuf_2 max_cap20 (.A(net19),
    .X(net20));
 sky130_fd_sc_hd__buf_2 output10 (.A(net10),
    .X(rx_p_data_o[0]));
 sky130_fd_sc_hd__buf_2 output11 (.A(net11),
    .X(rx_p_data_o[1]));
 sky130_fd_sc_hd__buf_2 output12 (.A(net12),
    .X(rx_p_data_o[2]));
 sky130_fd_sc_hd__buf_2 output13 (.A(net13),
    .X(rx_p_data_o[3]));
 sky130_fd_sc_hd__buf_2 output14 (.A(net14),
    .X(rx_p_valid_o));
 sky130_fd_sc_hd__buf_2 output15 (.A(net15),
    .X(tx_done_o));
 sky130_fd_sc_hd__buf_2 output16 (.A(net16),
    .X(tx_p_ready_o));
 sky130_fd_sc_hd__buf_2 output17 (.A(net17),
    .X(tx_s_data_o));
 sky130_fd_sc_hd__buf_2 output18 (.A(net18),
    .X(tx_s_valid_o));
endmodule
