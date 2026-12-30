// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Sat Dec 12 11:50:19 2026
// Host        : DESKTOP-PF5VF0I running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ system_histo_axi_0_0_sim_netlist.v
// Design      : system_histo_axi_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35ticsg324-1L
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_histo_axi
   (s_axi_arready,
    s_axi_awready,
    s_axi_rdata,
    s_axi_bvalid,
    s_axi_rvalid,
    s_axi_aresetn,
    s_axi_arvalid,
    s_axi_aclk,
    s_axi_rready,
    s_axi_araddr,
    s_axi_wdata,
    s_axi_awaddr,
    s_axi_wstrb,
    s_axi_awvalid,
    s_axi_wvalid,
    s_axi_bready);
  output s_axi_arready;
  output s_axi_awready;
  output [31:0]s_axi_rdata;
  output s_axi_bvalid;
  output s_axi_rvalid;
  input s_axi_aresetn;
  input s_axi_arvalid;
  input s_axi_aclk;
  input s_axi_rready;
  input [4:0]s_axi_araddr;
  input [7:0]s_axi_wdata;
  input [4:0]s_axi_awaddr;
  input [0:0]s_axi_wstrb;
  input s_axi_awvalid;
  input s_axi_wvalid;
  input s_axi_bready;

  wire \FSM_sequential_rstate[1]_i_3_n_0 ;
  wire \araddr_r[6]_i_1_n_0 ;
  wire arready_r;
  wire awready_r0;
  wire bvalid_r_i_1_n_0;
  wire clear_p;
  wire clear_p_i_1_n_0;
  wire [3:0]data_r;
  wire \data_r[7]_i_2_n_0 ;
  wire en_r4_out;
  wire en_r_i_1_n_0;
  wire is_bin;
  wire [3:0]p_0_in_0;
  wire [7:4]p_1_in;
  wire [0:0]p_3_in;
  wire [31:0]rdata_r0_in;
  wire \rdata_r[30]_i_2_n_0 ;
  wire \rdata_r[31]_i_1_n_0 ;
  wire \rdata_r[31]_i_3_n_0 ;
  wire \rdata_r[6]_i_3_n_0 ;
  wire \rdata_r[7]_i_2_n_0 ;
  wire rst;
  wire [1:0]rstate;
  wire rvalid_r_i_1_n_0;
  wire s_axi_aclk;
  wire [4:0]s_axi_araddr;
  wire s_axi_aresetn;
  wire s_axi_arready;
  wire s_axi_arvalid;
  wire [4:0]s_axi_awaddr;
  wire s_axi_awready;
  wire s_axi_awvalid;
  wire s_axi_bready;
  wire s_axi_bvalid;
  wire [31:0]s_axi_rdata;
  wire s_axi_rready;
  wire s_axi_rvalid;
  wire [7:0]s_axi_wdata;
  wire [0:0]s_axi_wstrb;
  wire s_axi_wvalid;
  wire s_valid_r;
  wire s_valid_r_reg_n_0;
  wire u_core_n_1;
  wire u_core_n_2;
  wire u_core_n_35;

  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \FSM_sequential_rstate[1]_i_3 
       (.I0(rstate[0]),
        .I1(s_axi_arvalid),
        .I2(s_axi_arready),
        .O(\FSM_sequential_rstate[1]_i_3_n_0 ));
  (* FSM_ENCODED_STATES = "r_idle:00,r_wait:01,r_resp:11,r_lat:10" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_rstate_reg[0] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(u_core_n_2),
        .Q(rstate[0]),
        .R(rst));
  (* FSM_ENCODED_STATES = "r_idle:00,r_wait:01,r_resp:11,r_lat:10" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_rstate_reg[1] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(u_core_n_1),
        .Q(rstate[1]),
        .R(rst));
  LUT5 #(
    .INIT(32'h00100000)) 
    \araddr_r[6]_i_1 
       (.I0(rstate[1]),
        .I1(rstate[0]),
        .I2(s_axi_arvalid),
        .I3(s_axi_arready),
        .I4(s_axi_aresetn),
        .O(\araddr_r[6]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \araddr_r_reg[2] 
       (.C(s_axi_aclk),
        .CE(\araddr_r[6]_i_1_n_0 ),
        .D(s_axi_araddr[0]),
        .Q(p_0_in_0[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \araddr_r_reg[3] 
       (.C(s_axi_aclk),
        .CE(\araddr_r[6]_i_1_n_0 ),
        .D(s_axi_araddr[1]),
        .Q(p_0_in_0[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \araddr_r_reg[4] 
       (.C(s_axi_aclk),
        .CE(\araddr_r[6]_i_1_n_0 ),
        .D(s_axi_araddr[2]),
        .Q(p_0_in_0[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \araddr_r_reg[5] 
       (.C(s_axi_aclk),
        .CE(\araddr_r[6]_i_1_n_0 ),
        .D(s_axi_araddr[3]),
        .Q(p_0_in_0[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \araddr_r_reg[6] 
       (.C(s_axi_aclk),
        .CE(\araddr_r[6]_i_1_n_0 ),
        .D(s_axi_araddr[4]),
        .Q(is_bin),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT4 #(
    .INIT(16'h0004)) 
    arready_r_i_1
       (.I0(s_axi_arready),
        .I1(s_axi_arvalid),
        .I2(rstate[0]),
        .I3(rstate[1]),
        .O(arready_r));
  FDRE #(
    .INIT(1'b0)) 
    arready_r_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(arready_r),
        .Q(s_axi_arready),
        .R(rst));
  LUT5 #(
    .INIT(32'h00040000)) 
    awready_r_i_2
       (.I0(s_axi_bvalid),
        .I1(s_axi_awvalid),
        .I2(s_valid_r_reg_n_0),
        .I3(s_axi_awready),
        .I4(s_axi_wvalid),
        .O(awready_r0));
  FDRE #(
    .INIT(1'b0)) 
    awready_r_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(awready_r0),
        .Q(s_axi_awready),
        .R(rst));
  LUT6 #(
    .INIT(64'h55555555000C0000)) 
    bvalid_r_i_1
       (.I0(s_axi_bready),
        .I1(s_axi_wvalid),
        .I2(s_axi_awready),
        .I3(s_valid_r_reg_n_0),
        .I4(s_axi_awvalid),
        .I5(s_axi_bvalid),
        .O(bvalid_r_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    bvalid_r_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(bvalid_r_i_1_n_0),
        .Q(s_axi_bvalid),
        .R(rst));
  LUT3 #(
    .INIT(8'h80)) 
    clear_p_i_1
       (.I0(en_r4_out),
        .I1(s_axi_wdata[1]),
        .I2(s_axi_aresetn),
        .O(clear_p_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    clear_p_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(clear_p_i_1_n_0),
        .Q(clear_p),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h00000020)) 
    \data_r[7]_i_1 
       (.I0(\data_r[7]_i_2_n_0 ),
        .I1(s_axi_awaddr[0]),
        .I2(s_axi_awaddr[1]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .O(s_valid_r));
  LUT3 #(
    .INIT(8'h08)) 
    \data_r[7]_i_2 
       (.I0(awready_r0),
        .I1(s_axi_wstrb),
        .I2(s_axi_awaddr[4]),
        .O(\data_r[7]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \data_r_reg[0] 
       (.C(s_axi_aclk),
        .CE(s_valid_r),
        .D(s_axi_wdata[0]),
        .Q(data_r[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \data_r_reg[1] 
       (.C(s_axi_aclk),
        .CE(s_valid_r),
        .D(s_axi_wdata[1]),
        .Q(data_r[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \data_r_reg[2] 
       (.C(s_axi_aclk),
        .CE(s_valid_r),
        .D(s_axi_wdata[2]),
        .Q(data_r[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \data_r_reg[3] 
       (.C(s_axi_aclk),
        .CE(s_valid_r),
        .D(s_axi_wdata[3]),
        .Q(data_r[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \data_r_reg[4] 
       (.C(s_axi_aclk),
        .CE(s_valid_r),
        .D(s_axi_wdata[4]),
        .Q(p_1_in[4]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \data_r_reg[5] 
       (.C(s_axi_aclk),
        .CE(s_valid_r),
        .D(s_axi_wdata[5]),
        .Q(p_1_in[5]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \data_r_reg[6] 
       (.C(s_axi_aclk),
        .CE(s_valid_r),
        .D(s_axi_wdata[6]),
        .Q(p_1_in[6]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \data_r_reg[7] 
       (.C(s_axi_aclk),
        .CE(s_valid_r),
        .D(s_axi_wdata[7]),
        .Q(p_1_in[7]),
        .R(rst));
  LUT3 #(
    .INIT(8'hB8)) 
    en_r_i_1
       (.I0(s_axi_wdata[0]),
        .I1(en_r4_out),
        .I2(p_3_in),
        .O(en_r_i_1_n_0));
  LUT5 #(
    .INIT(32'h00000002)) 
    en_r_i_2
       (.I0(\data_r[7]_i_2_n_0 ),
        .I1(s_axi_awaddr[0]),
        .I2(s_axi_awaddr[1]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .O(en_r4_out));
  FDRE #(
    .INIT(1'b0)) 
    en_r_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(en_r_i_1_n_0),
        .Q(p_3_in),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT5 #(
    .INIT(32'h00010000)) 
    \rdata_r[30]_i_2 
       (.I0(p_0_in_0[3]),
        .I1(rstate[1]),
        .I2(p_0_in_0[1]),
        .I3(p_0_in_0[0]),
        .I4(p_0_in_0[2]),
        .O(\rdata_r[30]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h2208)) 
    \rdata_r[31]_i_1 
       (.I0(s_axi_aresetn),
        .I1(rstate[0]),
        .I2(is_bin),
        .I3(rstate[1]),
        .O(\rdata_r[31]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT5 #(
    .INIT(32'hFFFFFFDF)) 
    \rdata_r[31]_i_3 
       (.I0(p_0_in_0[0]),
        .I1(p_0_in_0[2]),
        .I2(p_0_in_0[1]),
        .I3(p_0_in_0[3]),
        .I4(rstate[1]),
        .O(\rdata_r[31]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \rdata_r[6]_i_3 
       (.I0(rstate[1]),
        .I1(p_0_in_0[3]),
        .O(\rdata_r[6]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT4 #(
    .INIT(16'hFEFF)) 
    \rdata_r[7]_i_2 
       (.I0(rstate[1]),
        .I1(p_0_in_0[3]),
        .I2(p_0_in_0[2]),
        .I3(p_0_in_0[1]),
        .O(\rdata_r[7]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_r_reg[0] 
       (.C(s_axi_aclk),
        .CE(\rdata_r[31]_i_1_n_0 ),
        .D(rdata_r0_in[0]),
        .Q(s_axi_rdata[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_r_reg[10] 
       (.C(s_axi_aclk),
        .CE(\rdata_r[31]_i_1_n_0 ),
        .D(rdata_r0_in[10]),
        .Q(s_axi_rdata[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_r_reg[11] 
       (.C(s_axi_aclk),
        .CE(\rdata_r[31]_i_1_n_0 ),
        .D(rdata_r0_in[11]),
        .Q(s_axi_rdata[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_r_reg[12] 
       (.C(s_axi_aclk),
        .CE(\rdata_r[31]_i_1_n_0 ),
        .D(rdata_r0_in[12]),
        .Q(s_axi_rdata[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_r_reg[13] 
       (.C(s_axi_aclk),
        .CE(\rdata_r[31]_i_1_n_0 ),
        .D(rdata_r0_in[13]),
        .Q(s_axi_rdata[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_r_reg[14] 
       (.C(s_axi_aclk),
        .CE(\rdata_r[31]_i_1_n_0 ),
        .D(rdata_r0_in[14]),
        .Q(s_axi_rdata[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_r_reg[15] 
       (.C(s_axi_aclk),
        .CE(\rdata_r[31]_i_1_n_0 ),
        .D(rdata_r0_in[15]),
        .Q(s_axi_rdata[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_r_reg[16] 
       (.C(s_axi_aclk),
        .CE(\rdata_r[31]_i_1_n_0 ),
        .D(rdata_r0_in[16]),
        .Q(s_axi_rdata[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_r_reg[17] 
       (.C(s_axi_aclk),
        .CE(\rdata_r[31]_i_1_n_0 ),
        .D(rdata_r0_in[17]),
        .Q(s_axi_rdata[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_r_reg[18] 
       (.C(s_axi_aclk),
        .CE(\rdata_r[31]_i_1_n_0 ),
        .D(rdata_r0_in[18]),
        .Q(s_axi_rdata[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_r_reg[19] 
       (.C(s_axi_aclk),
        .CE(\rdata_r[31]_i_1_n_0 ),
        .D(rdata_r0_in[19]),
        .Q(s_axi_rdata[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_r_reg[1] 
       (.C(s_axi_aclk),
        .CE(\rdata_r[31]_i_1_n_0 ),
        .D(rdata_r0_in[1]),
        .Q(s_axi_rdata[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_r_reg[20] 
       (.C(s_axi_aclk),
        .CE(\rdata_r[31]_i_1_n_0 ),
        .D(rdata_r0_in[20]),
        .Q(s_axi_rdata[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_r_reg[21] 
       (.C(s_axi_aclk),
        .CE(\rdata_r[31]_i_1_n_0 ),
        .D(rdata_r0_in[21]),
        .Q(s_axi_rdata[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_r_reg[22] 
       (.C(s_axi_aclk),
        .CE(\rdata_r[31]_i_1_n_0 ),
        .D(rdata_r0_in[22]),
        .Q(s_axi_rdata[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_r_reg[23] 
       (.C(s_axi_aclk),
        .CE(\rdata_r[31]_i_1_n_0 ),
        .D(rdata_r0_in[23]),
        .Q(s_axi_rdata[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_r_reg[24] 
       (.C(s_axi_aclk),
        .CE(\rdata_r[31]_i_1_n_0 ),
        .D(rdata_r0_in[24]),
        .Q(s_axi_rdata[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_r_reg[25] 
       (.C(s_axi_aclk),
        .CE(\rdata_r[31]_i_1_n_0 ),
        .D(rdata_r0_in[25]),
        .Q(s_axi_rdata[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_r_reg[26] 
       (.C(s_axi_aclk),
        .CE(\rdata_r[31]_i_1_n_0 ),
        .D(rdata_r0_in[26]),
        .Q(s_axi_rdata[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_r_reg[27] 
       (.C(s_axi_aclk),
        .CE(\rdata_r[31]_i_1_n_0 ),
        .D(rdata_r0_in[27]),
        .Q(s_axi_rdata[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_r_reg[28] 
       (.C(s_axi_aclk),
        .CE(\rdata_r[31]_i_1_n_0 ),
        .D(rdata_r0_in[28]),
        .Q(s_axi_rdata[28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_r_reg[29] 
       (.C(s_axi_aclk),
        .CE(\rdata_r[31]_i_1_n_0 ),
        .D(rdata_r0_in[29]),
        .Q(s_axi_rdata[29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_r_reg[2] 
       (.C(s_axi_aclk),
        .CE(\rdata_r[31]_i_1_n_0 ),
        .D(rdata_r0_in[2]),
        .Q(s_axi_rdata[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_r_reg[30] 
       (.C(s_axi_aclk),
        .CE(\rdata_r[31]_i_1_n_0 ),
        .D(rdata_r0_in[30]),
        .Q(s_axi_rdata[30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_r_reg[31] 
       (.C(s_axi_aclk),
        .CE(\rdata_r[31]_i_1_n_0 ),
        .D(rdata_r0_in[31]),
        .Q(s_axi_rdata[31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_r_reg[3] 
       (.C(s_axi_aclk),
        .CE(\rdata_r[31]_i_1_n_0 ),
        .D(rdata_r0_in[3]),
        .Q(s_axi_rdata[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_r_reg[4] 
       (.C(s_axi_aclk),
        .CE(\rdata_r[31]_i_1_n_0 ),
        .D(rdata_r0_in[4]),
        .Q(s_axi_rdata[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_r_reg[5] 
       (.C(s_axi_aclk),
        .CE(\rdata_r[31]_i_1_n_0 ),
        .D(rdata_r0_in[5]),
        .Q(s_axi_rdata[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_r_reg[6] 
       (.C(s_axi_aclk),
        .CE(\rdata_r[31]_i_1_n_0 ),
        .D(rdata_r0_in[6]),
        .Q(s_axi_rdata[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_r_reg[7] 
       (.C(s_axi_aclk),
        .CE(\rdata_r[31]_i_1_n_0 ),
        .D(rdata_r0_in[7]),
        .Q(s_axi_rdata[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_r_reg[8] 
       (.C(s_axi_aclk),
        .CE(\rdata_r[31]_i_1_n_0 ),
        .D(rdata_r0_in[8]),
        .Q(s_axi_rdata[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_r_reg[9] 
       (.C(s_axi_aclk),
        .CE(\rdata_r[31]_i_1_n_0 ),
        .D(rdata_r0_in[9]),
        .Q(s_axi_rdata[9]),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h3FFF11CC)) 
    rvalid_r_i_1
       (.I0(is_bin),
        .I1(rstate[1]),
        .I2(s_axi_rready),
        .I3(rstate[0]),
        .I4(s_axi_rvalid),
        .O(rvalid_r_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    rvalid_r_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(rvalid_r_i_1_n_0),
        .Q(s_axi_rvalid),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    s_valid_r_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(u_core_n_35),
        .Q(s_valid_r_reg_n_0),
        .R(rst));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_histo_core u_core
       (.D(rdata_r0_in),
        .E(s_valid_r),
        .\FSM_sequential_rstate_reg[1] (\FSM_sequential_rstate[1]_i_3_n_0 ),
        .Q({is_bin,p_0_in_0}),
        .SR(rst),
        .\addr_a_reg[0]_0 (s_valid_r_reg_n_0),
        .\addr_a_reg[3]_0 ({p_1_in,data_r}),
        .\araddr_r_reg[6] (u_core_n_1),
        .\araddr_r_reg[6]_0 (u_core_n_2),
        .clear_p(clear_p),
        .p_3_in(p_3_in),
        .\rdata_r_reg[30] (\rdata_r[30]_i_2_n_0 ),
        .\rdata_r_reg[31] (\rdata_r[31]_i_3_n_0 ),
        .\rdata_r_reg[6] (\rdata_r[6]_i_3_n_0 ),
        .\rdata_r_reg[7] (\rdata_r[7]_i_2_n_0 ),
        .rstate(rstate),
        .s_axi_aclk(s_axi_aclk),
        .s_axi_aresetn(s_axi_aresetn),
        .s_axi_rready(s_axi_rready),
        .s_valid_r_reg(u_core_n_35));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_histo_core
   (SR,
    \araddr_r_reg[6] ,
    \araddr_r_reg[6]_0 ,
    D,
    s_valid_r_reg,
    s_axi_aclk,
    Q,
    s_axi_aresetn,
    rstate,
    s_axi_rready,
    \FSM_sequential_rstate_reg[1] ,
    \addr_a_reg[0]_0 ,
    p_3_in,
    clear_p,
    \addr_a_reg[3]_0 ,
    \rdata_r_reg[31] ,
    \rdata_r_reg[30] ,
    \rdata_r_reg[6] ,
    \rdata_r_reg[7] ,
    E);
  output [0:0]SR;
  output \araddr_r_reg[6] ;
  output \araddr_r_reg[6]_0 ;
  output [31:0]D;
  output s_valid_r_reg;
  input s_axi_aclk;
  input [4:0]Q;
  input s_axi_aresetn;
  input [1:0]rstate;
  input s_axi_rready;
  input \FSM_sequential_rstate_reg[1] ;
  input \addr_a_reg[0]_0 ;
  input [0:0]p_3_in;
  input clear_p;
  input [7:0]\addr_a_reg[3]_0 ;
  input \rdata_r_reg[31] ;
  input \rdata_r_reg[30] ;
  input \rdata_r_reg[6] ;
  input \rdata_r_reg[7] ;
  input [0:0]E;

  wire [31:0]D;
  wire [0:0]E;
  wire \FSM_onehot_state[0]_i_1_n_0 ;
  wire \FSM_onehot_state[2]_i_1_n_0 ;
  wire \FSM_onehot_state[3]_i_1_n_0 ;
  wire \FSM_onehot_state[3]_i_2_n_0 ;
  wire \FSM_onehot_state_reg_n_0_[1] ;
  wire \FSM_onehot_state_reg_n_0_[2] ;
  wire \FSM_onehot_state_reg_n_0_[3] ;
  wire \FSM_sequential_rstate[1]_i_2_n_0 ;
  wire \FSM_sequential_rstate_reg[1] ;
  wire [4:0]Q;
  wire [0:0]SR;
  wire [3:0]addr_a;
  wire \addr_a[0]_i_1_n_0 ;
  wire \addr_a[1]_i_1_n_0 ;
  wire \addr_a[2]_i_1_n_0 ;
  wire \addr_a[3]_i_1_n_0 ;
  wire \addr_a[3]_i_2_n_0 ;
  wire \addr_a_reg[0]_0 ;
  wire [7:0]\addr_a_reg[3]_0 ;
  wire \araddr_r_reg[6] ;
  wire \araddr_r_reg[6]_0 ;
  wire [31:0]c_rd_data;
  wire c_sat;
  wire clear_p;
  wire clr_idx;
  wire \clr_idx_reg_n_0_[0] ;
  wire \clr_idx_reg_n_0_[1] ;
  wire \clr_idx_reg_n_0_[2] ;
  wire \clr_idx_reg_n_0_[3] ;
  wire clr_pend_i_1_n_0;
  wire clr_pend_reg_n_0;
  wire [31:0]din_a;
  wire \din_a[31]_i_1_n_0 ;
  wire \din_a[31]_i_2_n_0 ;
  wire \din_a[3]_i_2_n_0 ;
  wire \din_a[3]_i_3_n_0 ;
  wire \din_a[3]_i_4_n_0 ;
  wire \din_a_reg[11]_i_1_n_0 ;
  wire \din_a_reg[11]_i_1_n_1 ;
  wire \din_a_reg[11]_i_1_n_2 ;
  wire \din_a_reg[11]_i_1_n_3 ;
  wire \din_a_reg[15]_i_1_n_0 ;
  wire \din_a_reg[15]_i_1_n_1 ;
  wire \din_a_reg[15]_i_1_n_2 ;
  wire \din_a_reg[15]_i_1_n_3 ;
  wire \din_a_reg[19]_i_1_n_0 ;
  wire \din_a_reg[19]_i_1_n_1 ;
  wire \din_a_reg[19]_i_1_n_2 ;
  wire \din_a_reg[19]_i_1_n_3 ;
  wire \din_a_reg[23]_i_1_n_0 ;
  wire \din_a_reg[23]_i_1_n_1 ;
  wire \din_a_reg[23]_i_1_n_2 ;
  wire \din_a_reg[23]_i_1_n_3 ;
  wire \din_a_reg[27]_i_1_n_0 ;
  wire \din_a_reg[27]_i_1_n_1 ;
  wire \din_a_reg[27]_i_1_n_2 ;
  wire \din_a_reg[27]_i_1_n_3 ;
  wire \din_a_reg[31]_i_3_n_1 ;
  wire \din_a_reg[31]_i_3_n_2 ;
  wire \din_a_reg[31]_i_3_n_3 ;
  wire \din_a_reg[3]_i_1_n_0 ;
  wire \din_a_reg[3]_i_1_n_1 ;
  wire \din_a_reg[3]_i_1_n_2 ;
  wire \din_a_reg[3]_i_1_n_3 ;
  wire \din_a_reg[7]_i_1_n_0 ;
  wire \din_a_reg[7]_i_1_n_1 ;
  wire \din_a_reg[7]_i_1_n_2 ;
  wire \din_a_reg[7]_i_1_n_3 ;
  wire [31:0]dout_a;
  wire [31:0]in3;
  wire [31:1]in9;
  wire [3:0]p_0_in;
  wire [0:0]p_3_in;
  wire \plusOp_inferred__0/i__carry__0_n_0 ;
  wire \plusOp_inferred__0/i__carry__0_n_1 ;
  wire \plusOp_inferred__0/i__carry__0_n_2 ;
  wire \plusOp_inferred__0/i__carry__0_n_3 ;
  wire \plusOp_inferred__0/i__carry__1_n_0 ;
  wire \plusOp_inferred__0/i__carry__1_n_1 ;
  wire \plusOp_inferred__0/i__carry__1_n_2 ;
  wire \plusOp_inferred__0/i__carry__1_n_3 ;
  wire \plusOp_inferred__0/i__carry__2_n_0 ;
  wire \plusOp_inferred__0/i__carry__2_n_1 ;
  wire \plusOp_inferred__0/i__carry__2_n_2 ;
  wire \plusOp_inferred__0/i__carry__2_n_3 ;
  wire \plusOp_inferred__0/i__carry__3_n_0 ;
  wire \plusOp_inferred__0/i__carry__3_n_1 ;
  wire \plusOp_inferred__0/i__carry__3_n_2 ;
  wire \plusOp_inferred__0/i__carry__3_n_3 ;
  wire \plusOp_inferred__0/i__carry__4_n_0 ;
  wire \plusOp_inferred__0/i__carry__4_n_1 ;
  wire \plusOp_inferred__0/i__carry__4_n_2 ;
  wire \plusOp_inferred__0/i__carry__4_n_3 ;
  wire \plusOp_inferred__0/i__carry__5_n_0 ;
  wire \plusOp_inferred__0/i__carry__5_n_1 ;
  wire \plusOp_inferred__0/i__carry__5_n_2 ;
  wire \plusOp_inferred__0/i__carry__5_n_3 ;
  wire \plusOp_inferred__0/i__carry__6_n_2 ;
  wire \plusOp_inferred__0/i__carry__6_n_3 ;
  wire \plusOp_inferred__0/i__carry_n_0 ;
  wire \plusOp_inferred__0/i__carry_n_1 ;
  wire \plusOp_inferred__0/i__carry_n_2 ;
  wire \plusOp_inferred__0/i__carry_n_3 ;
  wire \rdata_r[0]_i_2_n_0 ;
  wire \rdata_r[0]_i_3_n_0 ;
  wire \rdata_r[1]_i_2_n_0 ;
  wire \rdata_r[2]_i_2_n_0 ;
  wire \rdata_r[4]_i_2_n_0 ;
  wire \rdata_r[6]_i_2_n_0 ;
  wire \rdata_r_reg[30] ;
  wire \rdata_r_reg[31] ;
  wire \rdata_r_reg[6] ;
  wire \rdata_r_reg[7] ;
  wire [1:0]rstate;
  wire s_axi_aclk;
  wire s_axi_aresetn;
  wire s_axi_rready;
  wire s_valid_r_reg;
  wire sat_r_i_10_n_0;
  wire sat_r_i_1_n_0;
  wire sat_r_i_2_n_0;
  wire sat_r_i_3_n_0;
  wire sat_r_i_4_n_0;
  wire sat_r_i_5_n_0;
  wire sat_r_i_6_n_0;
  wire sat_r_i_7_n_0;
  wire sat_r_i_8_n_0;
  wire sat_r_i_9_n_0;
  wire [31:0]total_r;
  wire \total_r[0]_i_1_n_0 ;
  wire \total_r[10]_i_1_n_0 ;
  wire \total_r[11]_i_1_n_0 ;
  wire \total_r[12]_i_1_n_0 ;
  wire \total_r[13]_i_1_n_0 ;
  wire \total_r[14]_i_1_n_0 ;
  wire \total_r[15]_i_1_n_0 ;
  wire \total_r[16]_i_1_n_0 ;
  wire \total_r[17]_i_1_n_0 ;
  wire \total_r[18]_i_1_n_0 ;
  wire \total_r[19]_i_1_n_0 ;
  wire \total_r[1]_i_1_n_0 ;
  wire \total_r[20]_i_1_n_0 ;
  wire \total_r[21]_i_1_n_0 ;
  wire \total_r[22]_i_1_n_0 ;
  wire \total_r[23]_i_1_n_0 ;
  wire \total_r[24]_i_1_n_0 ;
  wire \total_r[25]_i_1_n_0 ;
  wire \total_r[26]_i_1_n_0 ;
  wire \total_r[27]_i_1_n_0 ;
  wire \total_r[28]_i_1_n_0 ;
  wire \total_r[29]_i_1_n_0 ;
  wire \total_r[2]_i_1_n_0 ;
  wire \total_r[30]_i_1_n_0 ;
  wire \total_r[31]_i_10_n_0 ;
  wire \total_r[31]_i_2_n_0 ;
  wire \total_r[31]_i_3_n_0 ;
  wire \total_r[31]_i_4_n_0 ;
  wire \total_r[31]_i_5_n_0 ;
  wire \total_r[31]_i_6_n_0 ;
  wire \total_r[31]_i_7_n_0 ;
  wire \total_r[31]_i_8_n_0 ;
  wire \total_r[31]_i_9_n_0 ;
  wire \total_r[3]_i_1_n_0 ;
  wire \total_r[4]_i_1_n_0 ;
  wire \total_r[5]_i_1_n_0 ;
  wire \total_r[6]_i_1_n_0 ;
  wire \total_r[7]_i_1_n_0 ;
  wire \total_r[8]_i_1_n_0 ;
  wire \total_r[9]_i_1_n_0 ;
  wire total_r_0;
  wire we_a;
  wire we_a_reg_n_0;
  wire [3:3]\NLW_din_a_reg[31]_i_3_CO_UNCONNECTED ;
  wire [3:2]\NLW_plusOp_inferred__0/i__carry__6_CO_UNCONNECTED ;
  wire [3:3]\NLW_plusOp_inferred__0/i__carry__6_O_UNCONNECTED ;
  wire NLW_ram_reg_CASCADEOUTA_UNCONNECTED;
  wire NLW_ram_reg_CASCADEOUTB_UNCONNECTED;
  wire NLW_ram_reg_DBITERR_UNCONNECTED;
  wire NLW_ram_reg_INJECTDBITERR_UNCONNECTED;
  wire NLW_ram_reg_INJECTSBITERR_UNCONNECTED;
  wire NLW_ram_reg_SBITERR_UNCONNECTED;
  wire [3:0]NLW_ram_reg_DOPADOP_UNCONNECTED;
  wire [3:0]NLW_ram_reg_DOPBDOP_UNCONNECTED;
  wire [7:0]NLW_ram_reg_ECCPARITY_UNCONNECTED;
  wire [8:0]NLW_ram_reg_RDADDRECC_UNCONNECTED;

  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hA8)) 
    \FSM_onehot_state[0]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(clr_pend_reg_n_0),
        .I2(clear_p),
        .O(\FSM_onehot_state[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \FSM_onehot_state[1]_i_1 
       (.I0(clr_idx),
        .I1(\FSM_onehot_state_reg_n_0_[3] ),
        .O(we_a));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \FSM_onehot_state[2]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(clr_pend_reg_n_0),
        .I2(clear_p),
        .O(\FSM_onehot_state[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF80000000)) 
    \FSM_onehot_state[3]_i_1 
       (.I0(\clr_idx_reg_n_0_[2] ),
        .I1(\clr_idx_reg_n_0_[1] ),
        .I2(\clr_idx_reg_n_0_[0] ),
        .I3(clr_idx),
        .I4(\clr_idx_reg_n_0_[3] ),
        .I5(\FSM_onehot_state[3]_i_2_n_0 ),
        .O(\FSM_onehot_state[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFEAAA)) 
    \FSM_onehot_state[3]_i_2 
       (.I0(\FSM_onehot_state[0]_i_1_n_0 ),
        .I1(\FSM_onehot_state_reg_n_0_[1] ),
        .I2(\addr_a_reg[0]_0 ),
        .I3(p_3_in),
        .I4(\FSM_onehot_state_reg_n_0_[3] ),
        .I5(\FSM_onehot_state_reg_n_0_[2] ),
        .O(\FSM_onehot_state[3]_i_2_n_0 ));
  (* FSM_ENCODED_STATES = "s_idle:0010,s_write:1000,s_read:0100,s_clr:0001" *) 
  FDSE #(
    .INIT(1'b1)) 
    \FSM_onehot_state_reg[0] 
       (.C(s_axi_aclk),
        .CE(\FSM_onehot_state[3]_i_1_n_0 ),
        .D(\FSM_onehot_state[0]_i_1_n_0 ),
        .Q(clr_idx),
        .S(SR));
  (* FSM_ENCODED_STATES = "s_idle:0010,s_write:1000,s_read:0100,s_clr:0001" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[1] 
       (.C(s_axi_aclk),
        .CE(\FSM_onehot_state[3]_i_1_n_0 ),
        .D(we_a),
        .Q(\FSM_onehot_state_reg_n_0_[1] ),
        .R(SR));
  (* FSM_ENCODED_STATES = "s_idle:0010,s_write:1000,s_read:0100,s_clr:0001" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[2] 
       (.C(s_axi_aclk),
        .CE(\FSM_onehot_state[3]_i_1_n_0 ),
        .D(\FSM_onehot_state[2]_i_1_n_0 ),
        .Q(\FSM_onehot_state_reg_n_0_[2] ),
        .R(SR));
  (* FSM_ENCODED_STATES = "s_idle:0010,s_write:1000,s_read:0100,s_clr:0001" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[3] 
       (.C(s_axi_aclk),
        .CE(\FSM_onehot_state[3]_i_1_n_0 ),
        .D(\FSM_onehot_state_reg_n_0_[2] ),
        .Q(\FSM_onehot_state_reg_n_0_[3] ),
        .R(SR));
  LUT6 #(
    .INIT(64'h0F0F5F5F0FFFD0D0)) 
    \FSM_sequential_rstate[0]_i_1 
       (.I0(Q[4]),
        .I1(\FSM_sequential_rstate[1]_i_2_n_0 ),
        .I2(rstate[0]),
        .I3(s_axi_rready),
        .I4(rstate[1]),
        .I5(\FSM_sequential_rstate_reg[1] ),
        .O(\araddr_r_reg[6]_0 ));
  LUT6 #(
    .INIT(64'h0F0FF0F00FFF7070)) 
    \FSM_sequential_rstate[1]_i_1 
       (.I0(Q[4]),
        .I1(\FSM_sequential_rstate[1]_i_2_n_0 ),
        .I2(rstate[0]),
        .I3(s_axi_rready),
        .I4(rstate[1]),
        .I5(\FSM_sequential_rstate_reg[1] ),
        .O(\araddr_r_reg[6] ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hFB)) 
    \FSM_sequential_rstate[1]_i_2 
       (.I0(clr_pend_reg_n_0),
        .I1(\FSM_onehot_state_reg_n_0_[1] ),
        .I2(we_a_reg_n_0),
        .O(\FSM_sequential_rstate[1]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hF888)) 
    \addr_a[0]_i_1 
       (.I0(\addr_a_reg[3]_0 [4]),
        .I1(\FSM_onehot_state_reg_n_0_[1] ),
        .I2(\clr_idx_reg_n_0_[0] ),
        .I3(clr_idx),
        .O(\addr_a[0]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hF888)) 
    \addr_a[1]_i_1 
       (.I0(\addr_a_reg[3]_0 [5]),
        .I1(\FSM_onehot_state_reg_n_0_[1] ),
        .I2(\clr_idx_reg_n_0_[1] ),
        .I3(clr_idx),
        .O(\addr_a[1]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hF888)) 
    \addr_a[2]_i_1 
       (.I0(\addr_a_reg[3]_0 [6]),
        .I1(\FSM_onehot_state_reg_n_0_[1] ),
        .I2(\clr_idx_reg_n_0_[2] ),
        .I3(clr_idx),
        .O(\addr_a[2]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hAAAA8000)) 
    \addr_a[3]_i_1 
       (.I0(s_axi_aresetn),
        .I1(\FSM_onehot_state[2]_i_1_n_0 ),
        .I2(\addr_a_reg[0]_0 ),
        .I3(p_3_in),
        .I4(clr_idx),
        .O(\addr_a[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \addr_a[3]_i_2 
       (.I0(\addr_a_reg[3]_0 [7]),
        .I1(\FSM_onehot_state_reg_n_0_[1] ),
        .I2(\clr_idx_reg_n_0_[3] ),
        .I3(clr_idx),
        .O(\addr_a[3]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \addr_a_reg[0] 
       (.C(s_axi_aclk),
        .CE(\addr_a[3]_i_1_n_0 ),
        .D(\addr_a[0]_i_1_n_0 ),
        .Q(addr_a[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \addr_a_reg[1] 
       (.C(s_axi_aclk),
        .CE(\addr_a[3]_i_1_n_0 ),
        .D(\addr_a[1]_i_1_n_0 ),
        .Q(addr_a[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \addr_a_reg[2] 
       (.C(s_axi_aclk),
        .CE(\addr_a[3]_i_1_n_0 ),
        .D(\addr_a[2]_i_1_n_0 ),
        .Q(addr_a[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \addr_a_reg[3] 
       (.C(s_axi_aclk),
        .CE(\addr_a[3]_i_1_n_0 ),
        .D(\addr_a[3]_i_2_n_0 ),
        .Q(addr_a[3]),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    awready_r_i_1
       (.I0(s_axi_aresetn),
        .O(SR));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \clr_idx[0]_i_1 
       (.I0(\clr_idx_reg_n_0_[0] ),
        .O(p_0_in[0]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \clr_idx[1]_i_1 
       (.I0(\clr_idx_reg_n_0_[0] ),
        .I1(\clr_idx_reg_n_0_[1] ),
        .O(p_0_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \clr_idx[2]_i_1 
       (.I0(\clr_idx_reg_n_0_[0] ),
        .I1(\clr_idx_reg_n_0_[1] ),
        .I2(\clr_idx_reg_n_0_[2] ),
        .O(p_0_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \clr_idx[3]_i_1 
       (.I0(\clr_idx_reg_n_0_[3] ),
        .I1(\clr_idx_reg_n_0_[0] ),
        .I2(\clr_idx_reg_n_0_[1] ),
        .I3(\clr_idx_reg_n_0_[2] ),
        .O(p_0_in[3]));
  FDRE #(
    .INIT(1'b0)) 
    \clr_idx_reg[0] 
       (.C(s_axi_aclk),
        .CE(clr_idx),
        .D(p_0_in[0]),
        .Q(\clr_idx_reg_n_0_[0] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \clr_idx_reg[1] 
       (.C(s_axi_aclk),
        .CE(clr_idx),
        .D(p_0_in[1]),
        .Q(\clr_idx_reg_n_0_[1] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \clr_idx_reg[2] 
       (.C(s_axi_aclk),
        .CE(clr_idx),
        .D(p_0_in[2]),
        .Q(\clr_idx_reg_n_0_[2] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \clr_idx_reg[3] 
       (.C(s_axi_aclk),
        .CE(clr_idx),
        .D(p_0_in[3]),
        .Q(\clr_idx_reg_n_0_[3] ),
        .R(SR));
  LUT6 #(
    .INIT(64'hFFFFFFF222222222)) 
    clr_pend_i_1
       (.I0(clr_pend_reg_n_0),
        .I1(\FSM_onehot_state_reg_n_0_[1] ),
        .I2(clr_idx),
        .I3(\FSM_onehot_state_reg_n_0_[2] ),
        .I4(\FSM_onehot_state_reg_n_0_[3] ),
        .I5(clear_p),
        .O(clr_pend_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    clr_pend_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(clr_pend_i_1_n_0),
        .Q(clr_pend_reg_n_0),
        .R(SR));
  LUT3 #(
    .INIT(8'h08)) 
    \din_a[31]_i_1 
       (.I0(clr_idx),
        .I1(s_axi_aresetn),
        .I2(\FSM_onehot_state_reg_n_0_[3] ),
        .O(\din_a[31]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hA8)) 
    \din_a[31]_i_2 
       (.I0(s_axi_aresetn),
        .I1(clr_idx),
        .I2(\FSM_onehot_state_reg_n_0_[3] ),
        .O(\din_a[31]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h55555556)) 
    \din_a[3]_i_2 
       (.I0(dout_a[0]),
        .I1(\din_a[3]_i_3_n_0 ),
        .I2(\din_a[3]_i_4_n_0 ),
        .I3(sat_r_i_3_n_0),
        .I4(sat_r_i_2_n_0),
        .O(\din_a[3]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hFFFF7FFF)) 
    \din_a[3]_i_3 
       (.I0(dout_a[15]),
        .I1(dout_a[27]),
        .I2(dout_a[4]),
        .I3(dout_a[8]),
        .I4(sat_r_i_7_n_0),
        .O(\din_a[3]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hFFFF7FFF)) 
    \din_a[3]_i_4 
       (.I0(dout_a[22]),
        .I1(dout_a[24]),
        .I2(dout_a[3]),
        .I3(dout_a[6]),
        .I4(sat_r_i_9_n_0),
        .O(\din_a[3]_i_4_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \din_a_reg[0] 
       (.C(s_axi_aclk),
        .CE(\din_a[31]_i_2_n_0 ),
        .D(in3[0]),
        .Q(din_a[0]),
        .R(\din_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \din_a_reg[10] 
       (.C(s_axi_aclk),
        .CE(\din_a[31]_i_2_n_0 ),
        .D(in3[10]),
        .Q(din_a[10]),
        .R(\din_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \din_a_reg[11] 
       (.C(s_axi_aclk),
        .CE(\din_a[31]_i_2_n_0 ),
        .D(in3[11]),
        .Q(din_a[11]),
        .R(\din_a[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \din_a_reg[11]_i_1 
       (.CI(\din_a_reg[7]_i_1_n_0 ),
        .CO({\din_a_reg[11]_i_1_n_0 ,\din_a_reg[11]_i_1_n_1 ,\din_a_reg[11]_i_1_n_2 ,\din_a_reg[11]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in3[11:8]),
        .S(dout_a[11:8]));
  FDRE #(
    .INIT(1'b0)) 
    \din_a_reg[12] 
       (.C(s_axi_aclk),
        .CE(\din_a[31]_i_2_n_0 ),
        .D(in3[12]),
        .Q(din_a[12]),
        .R(\din_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \din_a_reg[13] 
       (.C(s_axi_aclk),
        .CE(\din_a[31]_i_2_n_0 ),
        .D(in3[13]),
        .Q(din_a[13]),
        .R(\din_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \din_a_reg[14] 
       (.C(s_axi_aclk),
        .CE(\din_a[31]_i_2_n_0 ),
        .D(in3[14]),
        .Q(din_a[14]),
        .R(\din_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \din_a_reg[15] 
       (.C(s_axi_aclk),
        .CE(\din_a[31]_i_2_n_0 ),
        .D(in3[15]),
        .Q(din_a[15]),
        .R(\din_a[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \din_a_reg[15]_i_1 
       (.CI(\din_a_reg[11]_i_1_n_0 ),
        .CO({\din_a_reg[15]_i_1_n_0 ,\din_a_reg[15]_i_1_n_1 ,\din_a_reg[15]_i_1_n_2 ,\din_a_reg[15]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in3[15:12]),
        .S(dout_a[15:12]));
  FDRE #(
    .INIT(1'b0)) 
    \din_a_reg[16] 
       (.C(s_axi_aclk),
        .CE(\din_a[31]_i_2_n_0 ),
        .D(in3[16]),
        .Q(din_a[16]),
        .R(\din_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \din_a_reg[17] 
       (.C(s_axi_aclk),
        .CE(\din_a[31]_i_2_n_0 ),
        .D(in3[17]),
        .Q(din_a[17]),
        .R(\din_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \din_a_reg[18] 
       (.C(s_axi_aclk),
        .CE(\din_a[31]_i_2_n_0 ),
        .D(in3[18]),
        .Q(din_a[18]),
        .R(\din_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \din_a_reg[19] 
       (.C(s_axi_aclk),
        .CE(\din_a[31]_i_2_n_0 ),
        .D(in3[19]),
        .Q(din_a[19]),
        .R(\din_a[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \din_a_reg[19]_i_1 
       (.CI(\din_a_reg[15]_i_1_n_0 ),
        .CO({\din_a_reg[19]_i_1_n_0 ,\din_a_reg[19]_i_1_n_1 ,\din_a_reg[19]_i_1_n_2 ,\din_a_reg[19]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in3[19:16]),
        .S(dout_a[19:16]));
  FDRE #(
    .INIT(1'b0)) 
    \din_a_reg[1] 
       (.C(s_axi_aclk),
        .CE(\din_a[31]_i_2_n_0 ),
        .D(in3[1]),
        .Q(din_a[1]),
        .R(\din_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \din_a_reg[20] 
       (.C(s_axi_aclk),
        .CE(\din_a[31]_i_2_n_0 ),
        .D(in3[20]),
        .Q(din_a[20]),
        .R(\din_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \din_a_reg[21] 
       (.C(s_axi_aclk),
        .CE(\din_a[31]_i_2_n_0 ),
        .D(in3[21]),
        .Q(din_a[21]),
        .R(\din_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \din_a_reg[22] 
       (.C(s_axi_aclk),
        .CE(\din_a[31]_i_2_n_0 ),
        .D(in3[22]),
        .Q(din_a[22]),
        .R(\din_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \din_a_reg[23] 
       (.C(s_axi_aclk),
        .CE(\din_a[31]_i_2_n_0 ),
        .D(in3[23]),
        .Q(din_a[23]),
        .R(\din_a[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \din_a_reg[23]_i_1 
       (.CI(\din_a_reg[19]_i_1_n_0 ),
        .CO({\din_a_reg[23]_i_1_n_0 ,\din_a_reg[23]_i_1_n_1 ,\din_a_reg[23]_i_1_n_2 ,\din_a_reg[23]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in3[23:20]),
        .S(dout_a[23:20]));
  FDRE #(
    .INIT(1'b0)) 
    \din_a_reg[24] 
       (.C(s_axi_aclk),
        .CE(\din_a[31]_i_2_n_0 ),
        .D(in3[24]),
        .Q(din_a[24]),
        .R(\din_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \din_a_reg[25] 
       (.C(s_axi_aclk),
        .CE(\din_a[31]_i_2_n_0 ),
        .D(in3[25]),
        .Q(din_a[25]),
        .R(\din_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \din_a_reg[26] 
       (.C(s_axi_aclk),
        .CE(\din_a[31]_i_2_n_0 ),
        .D(in3[26]),
        .Q(din_a[26]),
        .R(\din_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \din_a_reg[27] 
       (.C(s_axi_aclk),
        .CE(\din_a[31]_i_2_n_0 ),
        .D(in3[27]),
        .Q(din_a[27]),
        .R(\din_a[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \din_a_reg[27]_i_1 
       (.CI(\din_a_reg[23]_i_1_n_0 ),
        .CO({\din_a_reg[27]_i_1_n_0 ,\din_a_reg[27]_i_1_n_1 ,\din_a_reg[27]_i_1_n_2 ,\din_a_reg[27]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in3[27:24]),
        .S(dout_a[27:24]));
  FDRE #(
    .INIT(1'b0)) 
    \din_a_reg[28] 
       (.C(s_axi_aclk),
        .CE(\din_a[31]_i_2_n_0 ),
        .D(in3[28]),
        .Q(din_a[28]),
        .R(\din_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \din_a_reg[29] 
       (.C(s_axi_aclk),
        .CE(\din_a[31]_i_2_n_0 ),
        .D(in3[29]),
        .Q(din_a[29]),
        .R(\din_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \din_a_reg[2] 
       (.C(s_axi_aclk),
        .CE(\din_a[31]_i_2_n_0 ),
        .D(in3[2]),
        .Q(din_a[2]),
        .R(\din_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \din_a_reg[30] 
       (.C(s_axi_aclk),
        .CE(\din_a[31]_i_2_n_0 ),
        .D(in3[30]),
        .Q(din_a[30]),
        .R(\din_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \din_a_reg[31] 
       (.C(s_axi_aclk),
        .CE(\din_a[31]_i_2_n_0 ),
        .D(in3[31]),
        .Q(din_a[31]),
        .R(\din_a[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \din_a_reg[31]_i_3 
       (.CI(\din_a_reg[27]_i_1_n_0 ),
        .CO({\NLW_din_a_reg[31]_i_3_CO_UNCONNECTED [3],\din_a_reg[31]_i_3_n_1 ,\din_a_reg[31]_i_3_n_2 ,\din_a_reg[31]_i_3_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in3[31:28]),
        .S(dout_a[31:28]));
  FDRE #(
    .INIT(1'b0)) 
    \din_a_reg[3] 
       (.C(s_axi_aclk),
        .CE(\din_a[31]_i_2_n_0 ),
        .D(in3[3]),
        .Q(din_a[3]),
        .R(\din_a[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \din_a_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\din_a_reg[3]_i_1_n_0 ,\din_a_reg[3]_i_1_n_1 ,\din_a_reg[3]_i_1_n_2 ,\din_a_reg[3]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,dout_a[0]}),
        .O(in3[3:0]),
        .S({dout_a[3:1],\din_a[3]_i_2_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \din_a_reg[4] 
       (.C(s_axi_aclk),
        .CE(\din_a[31]_i_2_n_0 ),
        .D(in3[4]),
        .Q(din_a[4]),
        .R(\din_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \din_a_reg[5] 
       (.C(s_axi_aclk),
        .CE(\din_a[31]_i_2_n_0 ),
        .D(in3[5]),
        .Q(din_a[5]),
        .R(\din_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \din_a_reg[6] 
       (.C(s_axi_aclk),
        .CE(\din_a[31]_i_2_n_0 ),
        .D(in3[6]),
        .Q(din_a[6]),
        .R(\din_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \din_a_reg[7] 
       (.C(s_axi_aclk),
        .CE(\din_a[31]_i_2_n_0 ),
        .D(in3[7]),
        .Q(din_a[7]),
        .R(\din_a[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \din_a_reg[7]_i_1 
       (.CI(\din_a_reg[3]_i_1_n_0 ),
        .CO({\din_a_reg[7]_i_1_n_0 ,\din_a_reg[7]_i_1_n_1 ,\din_a_reg[7]_i_1_n_2 ,\din_a_reg[7]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in3[7:4]),
        .S(dout_a[7:4]));
  FDRE #(
    .INIT(1'b0)) 
    \din_a_reg[8] 
       (.C(s_axi_aclk),
        .CE(\din_a[31]_i_2_n_0 ),
        .D(in3[8]),
        .Q(din_a[8]),
        .R(\din_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \din_a_reg[9] 
       (.C(s_axi_aclk),
        .CE(\din_a[31]_i_2_n_0 ),
        .D(in3[9]),
        .Q(din_a[9]),
        .R(\din_a[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \plusOp_inferred__0/i__carry 
       (.CI(1'b0),
        .CO({\plusOp_inferred__0/i__carry_n_0 ,\plusOp_inferred__0/i__carry_n_1 ,\plusOp_inferred__0/i__carry_n_2 ,\plusOp_inferred__0/i__carry_n_3 }),
        .CYINIT(total_r[0]),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in9[4:1]),
        .S(total_r[4:1]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \plusOp_inferred__0/i__carry__0 
       (.CI(\plusOp_inferred__0/i__carry_n_0 ),
        .CO({\plusOp_inferred__0/i__carry__0_n_0 ,\plusOp_inferred__0/i__carry__0_n_1 ,\plusOp_inferred__0/i__carry__0_n_2 ,\plusOp_inferred__0/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in9[8:5]),
        .S(total_r[8:5]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \plusOp_inferred__0/i__carry__1 
       (.CI(\plusOp_inferred__0/i__carry__0_n_0 ),
        .CO({\plusOp_inferred__0/i__carry__1_n_0 ,\plusOp_inferred__0/i__carry__1_n_1 ,\plusOp_inferred__0/i__carry__1_n_2 ,\plusOp_inferred__0/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in9[12:9]),
        .S(total_r[12:9]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \plusOp_inferred__0/i__carry__2 
       (.CI(\plusOp_inferred__0/i__carry__1_n_0 ),
        .CO({\plusOp_inferred__0/i__carry__2_n_0 ,\plusOp_inferred__0/i__carry__2_n_1 ,\plusOp_inferred__0/i__carry__2_n_2 ,\plusOp_inferred__0/i__carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in9[16:13]),
        .S(total_r[16:13]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \plusOp_inferred__0/i__carry__3 
       (.CI(\plusOp_inferred__0/i__carry__2_n_0 ),
        .CO({\plusOp_inferred__0/i__carry__3_n_0 ,\plusOp_inferred__0/i__carry__3_n_1 ,\plusOp_inferred__0/i__carry__3_n_2 ,\plusOp_inferred__0/i__carry__3_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in9[20:17]),
        .S(total_r[20:17]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \plusOp_inferred__0/i__carry__4 
       (.CI(\plusOp_inferred__0/i__carry__3_n_0 ),
        .CO({\plusOp_inferred__0/i__carry__4_n_0 ,\plusOp_inferred__0/i__carry__4_n_1 ,\plusOp_inferred__0/i__carry__4_n_2 ,\plusOp_inferred__0/i__carry__4_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in9[24:21]),
        .S(total_r[24:21]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \plusOp_inferred__0/i__carry__5 
       (.CI(\plusOp_inferred__0/i__carry__4_n_0 ),
        .CO({\plusOp_inferred__0/i__carry__5_n_0 ,\plusOp_inferred__0/i__carry__5_n_1 ,\plusOp_inferred__0/i__carry__5_n_2 ,\plusOp_inferred__0/i__carry__5_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in9[28:25]),
        .S(total_r[28:25]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \plusOp_inferred__0/i__carry__6 
       (.CI(\plusOp_inferred__0/i__carry__5_n_0 ),
        .CO({\NLW_plusOp_inferred__0/i__carry__6_CO_UNCONNECTED [3:2],\plusOp_inferred__0/i__carry__6_n_2 ,\plusOp_inferred__0/i__carry__6_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_plusOp_inferred__0/i__carry__6_O_UNCONNECTED [3],in9[31:29]}),
        .S({1'b0,total_r[31:29]}));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p0_d32" *) 
  (* \MEM.PORTB.DATA_BIT_LAYOUT  = "p0_d32" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-4 {cell *THIS*} {string 4}} {SYNTH-6 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "512" *) 
  (* RTL_RAM_NAME = "U0/u_core/ram_reg" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "31" *) 
  RAMB36E1 #(
    .DOA_REG(0),
    .DOB_REG(0),
    .EN_ECC_READ("FALSE"),
    .EN_ECC_WRITE("FALSE"),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_10(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_11(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_12(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_13(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_16(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_19(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_21(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_22(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_23(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_24(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_25(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_26(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_27(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_28(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_29(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_32(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_36(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_40(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_41(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_42(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_43(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_44(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_45(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_46(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_47(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_48(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_49(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_50(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_51(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_52(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_53(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_54(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_55(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_56(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_57(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_58(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_59(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_60(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_61(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_62(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_63(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_64(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_65(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_66(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_67(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_68(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_69(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_70(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_71(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_72(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_73(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_74(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_75(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_76(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_77(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_78(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_79(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_A(36'h000000000),
    .INIT_B(36'h000000000),
    .RAM_EXTENSION_A("NONE"),
    .RAM_EXTENSION_B("NONE"),
    .RAM_MODE("TDP"),
    .RDADDR_COLLISION_HWCONFIG("DELAYED_WRITE"),
    .READ_WIDTH_A(36),
    .READ_WIDTH_B(36),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SIM_DEVICE("7SERIES"),
    .SRVAL_A(36'h000000000),
    .SRVAL_B(36'h000000000),
    .WRITE_MODE_A("READ_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(36),
    .WRITE_WIDTH_B(36)) 
    ram_reg
       (.ADDRARDADDR({1'b1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,addr_a,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ADDRBWRADDR({1'b1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,Q[3:0],1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CASCADEINA(1'b1),
        .CASCADEINB(1'b1),
        .CASCADEOUTA(NLW_ram_reg_CASCADEOUTA_UNCONNECTED),
        .CASCADEOUTB(NLW_ram_reg_CASCADEOUTB_UNCONNECTED),
        .CLKARDCLK(s_axi_aclk),
        .CLKBWRCLK(s_axi_aclk),
        .DBITERR(NLW_ram_reg_DBITERR_UNCONNECTED),
        .DIADI(din_a),
        .DIBDI({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DIPADIP({1'b0,1'b0,1'b0,1'b0}),
        .DIPBDIP({1'b0,1'b0,1'b0,1'b0}),
        .DOADO(dout_a),
        .DOBDO(c_rd_data),
        .DOPADOP(NLW_ram_reg_DOPADOP_UNCONNECTED[3:0]),
        .DOPBDOP(NLW_ram_reg_DOPBDOP_UNCONNECTED[3:0]),
        .ECCPARITY(NLW_ram_reg_ECCPARITY_UNCONNECTED[7:0]),
        .ENARDEN(1'b1),
        .ENBWREN(1'b1),
        .INJECTDBITERR(NLW_ram_reg_INJECTDBITERR_UNCONNECTED),
        .INJECTSBITERR(NLW_ram_reg_INJECTSBITERR_UNCONNECTED),
        .RDADDRECC(NLW_ram_reg_RDADDRECC_UNCONNECTED[8:0]),
        .REGCEAREGCE(1'b0),
        .REGCEB(1'b0),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .SBITERR(NLW_ram_reg_SBITERR_UNCONNECTED),
        .WEA({we_a_reg_n_0,we_a_reg_n_0,we_a_reg_n_0,we_a_reg_n_0}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}));
  LUT5 #(
    .INIT(32'hAA03AA00)) 
    \rdata_r[0]_i_1 
       (.I0(c_rd_data[0]),
        .I1(Q[2]),
        .I2(Q[3]),
        .I3(rstate[1]),
        .I4(\rdata_r[0]_i_2_n_0 ),
        .O(D[0]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \rdata_r[0]_i_2 
       (.I0(total_r[0]),
        .I1(Q[0]),
        .I2(\addr_a_reg[3]_0 [0]),
        .I3(Q[1]),
        .I4(\rdata_r[0]_i_3_n_0 ),
        .O(\rdata_r[0]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hEFE0)) 
    \rdata_r[0]_i_3 
       (.I0(clr_pend_reg_n_0),
        .I1(clr_idx),
        .I2(Q[0]),
        .I3(p_3_in),
        .O(\rdata_r[0]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h8F88)) 
    \rdata_r[10]_i_1 
       (.I0(c_rd_data[10]),
        .I1(rstate[1]),
        .I2(\rdata_r_reg[31] ),
        .I3(total_r[10]),
        .O(D[10]));
  LUT4 #(
    .INIT(16'h8F88)) 
    \rdata_r[11]_i_1 
       (.I0(c_rd_data[11]),
        .I1(rstate[1]),
        .I2(\rdata_r_reg[31] ),
        .I3(total_r[11]),
        .O(D[11]));
  LUT5 #(
    .INIT(32'hFFFFF444)) 
    \rdata_r[12]_i_1 
       (.I0(\rdata_r_reg[31] ),
        .I1(total_r[12]),
        .I2(rstate[1]),
        .I3(c_rd_data[12]),
        .I4(\rdata_r_reg[30] ),
        .O(D[12]));
  LUT4 #(
    .INIT(16'h8F88)) 
    \rdata_r[13]_i_1 
       (.I0(c_rd_data[13]),
        .I1(rstate[1]),
        .I2(\rdata_r_reg[31] ),
        .I3(total_r[13]),
        .O(D[13]));
  LUT5 #(
    .INIT(32'hFFFFF444)) 
    \rdata_r[14]_i_1 
       (.I0(\rdata_r_reg[31] ),
        .I1(total_r[14]),
        .I2(rstate[1]),
        .I3(c_rd_data[14]),
        .I4(\rdata_r_reg[30] ),
        .O(D[14]));
  LUT4 #(
    .INIT(16'h8F88)) 
    \rdata_r[15]_i_1 
       (.I0(c_rd_data[15]),
        .I1(rstate[1]),
        .I2(\rdata_r_reg[31] ),
        .I3(total_r[15]),
        .O(D[15]));
  LUT5 #(
    .INIT(32'hFFFFF444)) 
    \rdata_r[16]_i_1 
       (.I0(\rdata_r_reg[31] ),
        .I1(total_r[16]),
        .I2(rstate[1]),
        .I3(c_rd_data[16]),
        .I4(\rdata_r_reg[30] ),
        .O(D[16]));
  LUT4 #(
    .INIT(16'h8F88)) 
    \rdata_r[17]_i_1 
       (.I0(c_rd_data[17]),
        .I1(rstate[1]),
        .I2(\rdata_r_reg[31] ),
        .I3(total_r[17]),
        .O(D[17]));
  LUT4 #(
    .INIT(16'h8F88)) 
    \rdata_r[18]_i_1 
       (.I0(c_rd_data[18]),
        .I1(rstate[1]),
        .I2(\rdata_r_reg[31] ),
        .I3(total_r[18]),
        .O(D[18]));
  LUT5 #(
    .INIT(32'hFFFFF444)) 
    \rdata_r[19]_i_1 
       (.I0(\rdata_r_reg[31] ),
        .I1(total_r[19]),
        .I2(rstate[1]),
        .I3(c_rd_data[19]),
        .I4(\rdata_r_reg[30] ),
        .O(D[19]));
  LUT5 #(
    .INIT(32'hAA03AA00)) 
    \rdata_r[1]_i_1 
       (.I0(c_rd_data[1]),
        .I1(Q[2]),
        .I2(Q[3]),
        .I3(rstate[1]),
        .I4(\rdata_r[1]_i_2_n_0 ),
        .O(D[1]));
  LUT6 #(
    .INIT(64'hAACC0000AACC0F00)) 
    \rdata_r[1]_i_2 
       (.I0(total_r[1]),
        .I1(\addr_a_reg[3]_0 [1]),
        .I2(\addr_a_reg[0]_0 ),
        .I3(Q[0]),
        .I4(Q[1]),
        .I5(\FSM_sequential_rstate[1]_i_2_n_0 ),
        .O(\rdata_r[1]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h8F88)) 
    \rdata_r[20]_i_1 
       (.I0(c_rd_data[20]),
        .I1(rstate[1]),
        .I2(\rdata_r_reg[31] ),
        .I3(total_r[20]),
        .O(D[20]));
  LUT4 #(
    .INIT(16'h8F88)) 
    \rdata_r[21]_i_1 
       (.I0(c_rd_data[21]),
        .I1(rstate[1]),
        .I2(\rdata_r_reg[31] ),
        .I3(total_r[21]),
        .O(D[21]));
  LUT5 #(
    .INIT(32'hFFFFF444)) 
    \rdata_r[22]_i_1 
       (.I0(\rdata_r_reg[31] ),
        .I1(total_r[22]),
        .I2(rstate[1]),
        .I3(c_rd_data[22]),
        .I4(\rdata_r_reg[30] ),
        .O(D[22]));
  LUT4 #(
    .INIT(16'h8F88)) 
    \rdata_r[23]_i_1 
       (.I0(c_rd_data[23]),
        .I1(rstate[1]),
        .I2(\rdata_r_reg[31] ),
        .I3(total_r[23]),
        .O(D[23]));
  LUT4 #(
    .INIT(16'h8F88)) 
    \rdata_r[24]_i_1 
       (.I0(c_rd_data[24]),
        .I1(rstate[1]),
        .I2(\rdata_r_reg[31] ),
        .I3(total_r[24]),
        .O(D[24]));
  LUT4 #(
    .INIT(16'h8F88)) 
    \rdata_r[25]_i_1 
       (.I0(c_rd_data[25]),
        .I1(rstate[1]),
        .I2(\rdata_r_reg[31] ),
        .I3(total_r[25]),
        .O(D[25]));
  LUT4 #(
    .INIT(16'h8F88)) 
    \rdata_r[26]_i_1 
       (.I0(c_rd_data[26]),
        .I1(rstate[1]),
        .I2(\rdata_r_reg[31] ),
        .I3(total_r[26]),
        .O(D[26]));
  LUT5 #(
    .INIT(32'hFFFFF444)) 
    \rdata_r[27]_i_1 
       (.I0(\rdata_r_reg[31] ),
        .I1(total_r[27]),
        .I2(rstate[1]),
        .I3(c_rd_data[27]),
        .I4(\rdata_r_reg[30] ),
        .O(D[27]));
  LUT4 #(
    .INIT(16'h8F88)) 
    \rdata_r[28]_i_1 
       (.I0(c_rd_data[28]),
        .I1(rstate[1]),
        .I2(\rdata_r_reg[31] ),
        .I3(total_r[28]),
        .O(D[28]));
  LUT4 #(
    .INIT(16'h8F88)) 
    \rdata_r[29]_i_1 
       (.I0(c_rd_data[29]),
        .I1(rstate[1]),
        .I2(\rdata_r_reg[31] ),
        .I3(total_r[29]),
        .O(D[29]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFF100010)) 
    \rdata_r[2]_i_1 
       (.I0(Q[2]),
        .I1(Q[3]),
        .I2(\rdata_r[2]_i_2_n_0 ),
        .I3(rstate[1]),
        .I4(c_rd_data[2]),
        .I5(\rdata_r_reg[30] ),
        .O(D[2]));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    \rdata_r[2]_i_2 
       (.I0(total_r[2]),
        .I1(\addr_a_reg[3]_0 [2]),
        .I2(Q[1]),
        .I3(Q[0]),
        .I4(c_sat),
        .O(\rdata_r[2]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFFF4F4F4)) 
    \rdata_r[30]_i_1 
       (.I0(\rdata_r_reg[31] ),
        .I1(total_r[30]),
        .I2(\rdata_r_reg[30] ),
        .I3(rstate[1]),
        .I4(c_rd_data[30]),
        .O(D[30]));
  LUT4 #(
    .INIT(16'h8F88)) 
    \rdata_r[31]_i_2 
       (.I0(c_rd_data[31]),
        .I1(rstate[1]),
        .I2(\rdata_r_reg[31] ),
        .I3(total_r[31]),
        .O(D[31]));
  LUT6 #(
    .INIT(64'h8F888F8F8F888888)) 
    \rdata_r[3]_i_1 
       (.I0(c_rd_data[3]),
        .I1(rstate[1]),
        .I2(\rdata_r_reg[7] ),
        .I3(total_r[3]),
        .I4(Q[0]),
        .I5(\addr_a_reg[3]_0 [3]),
        .O(D[3]));
  LUT4 #(
    .INIT(16'hA0A3)) 
    \rdata_r[4]_i_1 
       (.I0(c_rd_data[4]),
        .I1(\rdata_r[4]_i_2_n_0 ),
        .I2(rstate[1]),
        .I3(Q[3]),
        .O(D[4]));
  LUT5 #(
    .INIT(32'h9D999DDD)) 
    \rdata_r[4]_i_2 
       (.I0(Q[2]),
        .I1(Q[1]),
        .I2(total_r[4]),
        .I3(Q[0]),
        .I4(\addr_a_reg[3]_0 [4]),
        .O(\rdata_r[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8F888F8F8F888888)) 
    \rdata_r[5]_i_1 
       (.I0(c_rd_data[5]),
        .I1(rstate[1]),
        .I2(\rdata_r_reg[7] ),
        .I3(total_r[5]),
        .I4(Q[0]),
        .I5(\addr_a_reg[3]_0 [5]),
        .O(D[5]));
  LUT4 #(
    .INIT(16'hFFEA)) 
    \rdata_r[6]_i_1 
       (.I0(\rdata_r_reg[30] ),
        .I1(rstate[1]),
        .I2(c_rd_data[6]),
        .I3(\rdata_r[6]_i_2_n_0 ),
        .O(D[6]));
  LUT6 #(
    .INIT(64'h4400404000000000)) 
    \rdata_r[6]_i_2 
       (.I0(Q[2]),
        .I1(Q[1]),
        .I2(\addr_a_reg[3]_0 [6]),
        .I3(total_r[6]),
        .I4(Q[0]),
        .I5(\rdata_r_reg[6] ),
        .O(\rdata_r[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8F888F8F8F888888)) 
    \rdata_r[7]_i_1 
       (.I0(c_rd_data[7]),
        .I1(rstate[1]),
        .I2(\rdata_r_reg[7] ),
        .I3(total_r[7]),
        .I4(Q[0]),
        .I5(\addr_a_reg[3]_0 [7]),
        .O(D[7]));
  LUT5 #(
    .INIT(32'hFFFFF444)) 
    \rdata_r[8]_i_1 
       (.I0(\rdata_r_reg[31] ),
        .I1(total_r[8]),
        .I2(rstate[1]),
        .I3(c_rd_data[8]),
        .I4(\rdata_r_reg[30] ),
        .O(D[8]));
  LUT5 #(
    .INIT(32'hFFFFF444)) 
    \rdata_r[9]_i_1 
       (.I0(\rdata_r_reg[31] ),
        .I1(total_r[9]),
        .I2(rstate[1]),
        .I3(c_rd_data[9]),
        .I4(\rdata_r_reg[30] ),
        .O(D[9]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hEEEEEEAE)) 
    s_valid_r_i_1
       (.I0(E),
        .I1(\addr_a_reg[0]_0 ),
        .I2(\FSM_onehot_state_reg_n_0_[1] ),
        .I3(clr_pend_reg_n_0),
        .I4(clear_p),
        .O(s_valid_r_reg));
  LUT6 #(
    .INIT(64'hFFFF5555AAAB0000)) 
    sat_r_i_1
       (.I0(\FSM_onehot_state[0]_i_1_n_0 ),
        .I1(sat_r_i_2_n_0),
        .I2(sat_r_i_3_n_0),
        .I3(sat_r_i_4_n_0),
        .I4(\FSM_onehot_state_reg_n_0_[3] ),
        .I5(c_sat),
        .O(sat_r_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h7FFF)) 
    sat_r_i_10
       (.I0(dout_a[6]),
        .I1(dout_a[3]),
        .I2(dout_a[24]),
        .I3(dout_a[22]),
        .O(sat_r_i_10_n_0));
  LUT5 #(
    .INIT(32'hFFFF7FFF)) 
    sat_r_i_2
       (.I0(dout_a[16]),
        .I1(dout_a[28]),
        .I2(dout_a[12]),
        .I3(dout_a[31]),
        .I4(sat_r_i_5_n_0),
        .O(sat_r_i_2_n_0));
  LUT5 #(
    .INIT(32'hFFFF7FFF)) 
    sat_r_i_3
       (.I0(dout_a[19]),
        .I1(dout_a[21]),
        .I2(dout_a[1]),
        .I3(dout_a[9]),
        .I4(sat_r_i_6_n_0),
        .O(sat_r_i_3_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    sat_r_i_4
       (.I0(sat_r_i_7_n_0),
        .I1(sat_r_i_8_n_0),
        .I2(sat_r_i_9_n_0),
        .I3(sat_r_i_10_n_0),
        .O(sat_r_i_4_n_0));
  LUT4 #(
    .INIT(16'h7FFF)) 
    sat_r_i_5
       (.I0(dout_a[11]),
        .I1(dout_a[0]),
        .I2(dout_a[23]),
        .I3(dout_a[18]),
        .O(sat_r_i_5_n_0));
  LUT4 #(
    .INIT(16'h7FFF)) 
    sat_r_i_6
       (.I0(dout_a[30]),
        .I1(dout_a[13]),
        .I2(dout_a[26]),
        .I3(dout_a[14]),
        .O(sat_r_i_6_n_0));
  LUT4 #(
    .INIT(16'h7FFF)) 
    sat_r_i_7
       (.I0(dout_a[7]),
        .I1(dout_a[5]),
        .I2(dout_a[25]),
        .I3(dout_a[20]),
        .O(sat_r_i_7_n_0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h7FFF)) 
    sat_r_i_8
       (.I0(dout_a[8]),
        .I1(dout_a[4]),
        .I2(dout_a[27]),
        .I3(dout_a[15]),
        .O(sat_r_i_8_n_0));
  LUT4 #(
    .INIT(16'h7FFF)) 
    sat_r_i_9
       (.I0(dout_a[10]),
        .I1(dout_a[2]),
        .I2(dout_a[29]),
        .I3(dout_a[17]),
        .O(sat_r_i_9_n_0));
  FDRE #(
    .INIT(1'b0)) 
    sat_r_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(sat_r_i_1_n_0),
        .Q(c_sat),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \total_r[0]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(total_r[0]),
        .O(\total_r[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \total_r[10]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in9[10]),
        .O(\total_r[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \total_r[11]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in9[11]),
        .O(\total_r[11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \total_r[12]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in9[12]),
        .O(\total_r[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \total_r[13]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in9[13]),
        .O(\total_r[13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \total_r[14]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in9[14]),
        .O(\total_r[14]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \total_r[15]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in9[15]),
        .O(\total_r[15]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \total_r[16]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in9[16]),
        .O(\total_r[16]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \total_r[17]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in9[17]),
        .O(\total_r[17]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \total_r[18]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in9[18]),
        .O(\total_r[18]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \total_r[19]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in9[19]),
        .O(\total_r[19]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \total_r[1]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in9[1]),
        .O(\total_r[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \total_r[20]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in9[20]),
        .O(\total_r[20]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \total_r[21]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in9[21]),
        .O(\total_r[21]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \total_r[22]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in9[22]),
        .O(\total_r[22]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \total_r[23]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in9[23]),
        .O(\total_r[23]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \total_r[24]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in9[24]),
        .O(\total_r[24]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \total_r[25]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in9[25]),
        .O(\total_r[25]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \total_r[26]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in9[26]),
        .O(\total_r[26]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \total_r[27]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in9[27]),
        .O(\total_r[27]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \total_r[28]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in9[28]),
        .O(\total_r[28]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \total_r[29]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in9[29]),
        .O(\total_r[29]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \total_r[2]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in9[2]),
        .O(\total_r[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \total_r[30]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in9[30]),
        .O(\total_r[30]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFE0FFE0E0E0E0)) 
    \total_r[31]_i_1 
       (.I0(clear_p),
        .I1(clr_pend_reg_n_0),
        .I2(\FSM_onehot_state_reg_n_0_[1] ),
        .I3(\total_r[31]_i_3_n_0 ),
        .I4(\total_r[31]_i_4_n_0 ),
        .I5(\FSM_onehot_state_reg_n_0_[3] ),
        .O(total_r_0));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \total_r[31]_i_10 
       (.I0(total_r[12]),
        .I1(total_r[15]),
        .I2(total_r[5]),
        .I3(total_r[6]),
        .O(\total_r[31]_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \total_r[31]_i_2 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in9[31]),
        .O(\total_r[31]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000040000000)) 
    \total_r[31]_i_3 
       (.I0(\total_r[31]_i_5_n_0 ),
        .I1(total_r[17]),
        .I2(total_r[18]),
        .I3(total_r[29]),
        .I4(total_r[31]),
        .I5(\total_r[31]_i_6_n_0 ),
        .O(\total_r[31]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFBFFFFFFF)) 
    \total_r[31]_i_4 
       (.I0(\total_r[31]_i_7_n_0 ),
        .I1(total_r[1]),
        .I2(total_r[2]),
        .I3(total_r[13]),
        .I4(total_r[14]),
        .I5(\total_r[31]_i_8_n_0 ),
        .O(\total_r[31]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \total_r[31]_i_5 
       (.I0(total_r[28]),
        .I1(total_r[30]),
        .I2(total_r[21]),
        .I3(total_r[22]),
        .O(\total_r[31]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hFFFF7FFF)) 
    \total_r[31]_i_6 
       (.I0(total_r[7]),
        .I1(total_r[4]),
        .I2(total_r[0]),
        .I3(total_r[3]),
        .I4(\total_r[31]_i_9_n_0 ),
        .O(\total_r[31]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \total_r[31]_i_7 
       (.I0(total_r[8]),
        .I1(total_r[11]),
        .I2(total_r[9]),
        .I3(total_r[10]),
        .O(\total_r[31]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'hFFFF7FFF)) 
    \total_r[31]_i_8 
       (.I0(total_r[26]),
        .I1(total_r[25]),
        .I2(total_r[27]),
        .I3(total_r[24]),
        .I4(\total_r[31]_i_10_n_0 ),
        .O(\total_r[31]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \total_r[31]_i_9 
       (.I0(total_r[16]),
        .I1(total_r[19]),
        .I2(total_r[20]),
        .I3(total_r[23]),
        .O(\total_r[31]_i_9_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \total_r[3]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in9[3]),
        .O(\total_r[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \total_r[4]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in9[4]),
        .O(\total_r[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \total_r[5]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in9[5]),
        .O(\total_r[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \total_r[6]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in9[6]),
        .O(\total_r[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \total_r[7]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in9[7]),
        .O(\total_r[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \total_r[8]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in9[8]),
        .O(\total_r[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \total_r[9]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in9[9]),
        .O(\total_r[9]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \total_r_reg[0] 
       (.C(s_axi_aclk),
        .CE(total_r_0),
        .D(\total_r[0]_i_1_n_0 ),
        .Q(total_r[0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \total_r_reg[10] 
       (.C(s_axi_aclk),
        .CE(total_r_0),
        .D(\total_r[10]_i_1_n_0 ),
        .Q(total_r[10]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \total_r_reg[11] 
       (.C(s_axi_aclk),
        .CE(total_r_0),
        .D(\total_r[11]_i_1_n_0 ),
        .Q(total_r[11]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \total_r_reg[12] 
       (.C(s_axi_aclk),
        .CE(total_r_0),
        .D(\total_r[12]_i_1_n_0 ),
        .Q(total_r[12]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \total_r_reg[13] 
       (.C(s_axi_aclk),
        .CE(total_r_0),
        .D(\total_r[13]_i_1_n_0 ),
        .Q(total_r[13]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \total_r_reg[14] 
       (.C(s_axi_aclk),
        .CE(total_r_0),
        .D(\total_r[14]_i_1_n_0 ),
        .Q(total_r[14]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \total_r_reg[15] 
       (.C(s_axi_aclk),
        .CE(total_r_0),
        .D(\total_r[15]_i_1_n_0 ),
        .Q(total_r[15]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \total_r_reg[16] 
       (.C(s_axi_aclk),
        .CE(total_r_0),
        .D(\total_r[16]_i_1_n_0 ),
        .Q(total_r[16]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \total_r_reg[17] 
       (.C(s_axi_aclk),
        .CE(total_r_0),
        .D(\total_r[17]_i_1_n_0 ),
        .Q(total_r[17]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \total_r_reg[18] 
       (.C(s_axi_aclk),
        .CE(total_r_0),
        .D(\total_r[18]_i_1_n_0 ),
        .Q(total_r[18]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \total_r_reg[19] 
       (.C(s_axi_aclk),
        .CE(total_r_0),
        .D(\total_r[19]_i_1_n_0 ),
        .Q(total_r[19]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \total_r_reg[1] 
       (.C(s_axi_aclk),
        .CE(total_r_0),
        .D(\total_r[1]_i_1_n_0 ),
        .Q(total_r[1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \total_r_reg[20] 
       (.C(s_axi_aclk),
        .CE(total_r_0),
        .D(\total_r[20]_i_1_n_0 ),
        .Q(total_r[20]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \total_r_reg[21] 
       (.C(s_axi_aclk),
        .CE(total_r_0),
        .D(\total_r[21]_i_1_n_0 ),
        .Q(total_r[21]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \total_r_reg[22] 
       (.C(s_axi_aclk),
        .CE(total_r_0),
        .D(\total_r[22]_i_1_n_0 ),
        .Q(total_r[22]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \total_r_reg[23] 
       (.C(s_axi_aclk),
        .CE(total_r_0),
        .D(\total_r[23]_i_1_n_0 ),
        .Q(total_r[23]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \total_r_reg[24] 
       (.C(s_axi_aclk),
        .CE(total_r_0),
        .D(\total_r[24]_i_1_n_0 ),
        .Q(total_r[24]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \total_r_reg[25] 
       (.C(s_axi_aclk),
        .CE(total_r_0),
        .D(\total_r[25]_i_1_n_0 ),
        .Q(total_r[25]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \total_r_reg[26] 
       (.C(s_axi_aclk),
        .CE(total_r_0),
        .D(\total_r[26]_i_1_n_0 ),
        .Q(total_r[26]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \total_r_reg[27] 
       (.C(s_axi_aclk),
        .CE(total_r_0),
        .D(\total_r[27]_i_1_n_0 ),
        .Q(total_r[27]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \total_r_reg[28] 
       (.C(s_axi_aclk),
        .CE(total_r_0),
        .D(\total_r[28]_i_1_n_0 ),
        .Q(total_r[28]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \total_r_reg[29] 
       (.C(s_axi_aclk),
        .CE(total_r_0),
        .D(\total_r[29]_i_1_n_0 ),
        .Q(total_r[29]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \total_r_reg[2] 
       (.C(s_axi_aclk),
        .CE(total_r_0),
        .D(\total_r[2]_i_1_n_0 ),
        .Q(total_r[2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \total_r_reg[30] 
       (.C(s_axi_aclk),
        .CE(total_r_0),
        .D(\total_r[30]_i_1_n_0 ),
        .Q(total_r[30]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \total_r_reg[31] 
       (.C(s_axi_aclk),
        .CE(total_r_0),
        .D(\total_r[31]_i_2_n_0 ),
        .Q(total_r[31]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \total_r_reg[3] 
       (.C(s_axi_aclk),
        .CE(total_r_0),
        .D(\total_r[3]_i_1_n_0 ),
        .Q(total_r[3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \total_r_reg[4] 
       (.C(s_axi_aclk),
        .CE(total_r_0),
        .D(\total_r[4]_i_1_n_0 ),
        .Q(total_r[4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \total_r_reg[5] 
       (.C(s_axi_aclk),
        .CE(total_r_0),
        .D(\total_r[5]_i_1_n_0 ),
        .Q(total_r[5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \total_r_reg[6] 
       (.C(s_axi_aclk),
        .CE(total_r_0),
        .D(\total_r[6]_i_1_n_0 ),
        .Q(total_r[6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \total_r_reg[7] 
       (.C(s_axi_aclk),
        .CE(total_r_0),
        .D(\total_r[7]_i_1_n_0 ),
        .Q(total_r[7]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \total_r_reg[8] 
       (.C(s_axi_aclk),
        .CE(total_r_0),
        .D(\total_r[8]_i_1_n_0 ),
        .Q(total_r[8]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \total_r_reg[9] 
       (.C(s_axi_aclk),
        .CE(total_r_0),
        .D(\total_r[9]_i_1_n_0 ),
        .Q(total_r[9]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    we_a_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(we_a),
        .Q(we_a_reg_n_0),
        .R(SR));
endmodule

(* CHECK_LICENSE_TYPE = "system_histo_axi_0_0,histo_axi,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "package_project" *) 
(* x_core_info = "histo_axi,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (s_axi_aclk,
    s_axi_aresetn,
    s_axi_awaddr,
    s_axi_awprot,
    s_axi_awvalid,
    s_axi_awready,
    s_axi_wdata,
    s_axi_wstrb,
    s_axi_wvalid,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_bready,
    s_axi_araddr,
    s_axi_arprot,
    s_axi_arvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    s_axi_rready);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 s_axi_aclk CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME s_axi_aclk, ASSOCIATED_BUSIF s_axi, ASSOCIATED_RESET s_axi_aresetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input s_axi_aclk;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 s_axi_aresetn RST" *) (* x_interface_parameter = "XIL_INTERFACENAME s_axi_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input s_axi_aresetn;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_axi AWADDR" *) (* x_interface_parameter = "XIL_INTERFACENAME s_axi, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 7, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) input [6:0]s_axi_awaddr;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_axi AWPROT" *) input [2:0]s_axi_awprot;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_axi AWVALID" *) input s_axi_awvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_axi AWREADY" *) output s_axi_awready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_axi WDATA" *) input [31:0]s_axi_wdata;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_axi WSTRB" *) input [3:0]s_axi_wstrb;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_axi WVALID" *) input s_axi_wvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_axi WREADY" *) output s_axi_wready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_axi BRESP" *) output [1:0]s_axi_bresp;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_axi BVALID" *) output s_axi_bvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_axi BREADY" *) input s_axi_bready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_axi ARADDR" *) input [6:0]s_axi_araddr;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_axi ARPROT" *) input [2:0]s_axi_arprot;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_axi ARVALID" *) input s_axi_arvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_axi ARREADY" *) output s_axi_arready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_axi RDATA" *) output [31:0]s_axi_rdata;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_axi RRESP" *) output [1:0]s_axi_rresp;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_axi RVALID" *) output s_axi_rvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_axi RREADY" *) input s_axi_rready;

  wire \<const0> ;
  wire s_axi_aclk;
  wire [6:0]s_axi_araddr;
  wire s_axi_aresetn;
  wire s_axi_arready;
  wire s_axi_arvalid;
  wire [6:0]s_axi_awaddr;
  wire s_axi_awready;
  wire s_axi_awvalid;
  wire s_axi_bready;
  wire s_axi_bvalid;
  wire [31:0]s_axi_rdata;
  wire s_axi_rready;
  wire s_axi_rvalid;
  wire [31:0]s_axi_wdata;
  wire [3:0]s_axi_wstrb;
  wire s_axi_wvalid;

  assign s_axi_bresp[1] = \<const0> ;
  assign s_axi_bresp[0] = \<const0> ;
  assign s_axi_rresp[1] = \<const0> ;
  assign s_axi_rresp[0] = \<const0> ;
  assign s_axi_wready = s_axi_awready;
  GND GND
       (.G(\<const0> ));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_histo_axi U0
       (.s_axi_aclk(s_axi_aclk),
        .s_axi_araddr(s_axi_araddr[6:2]),
        .s_axi_aresetn(s_axi_aresetn),
        .s_axi_arready(s_axi_arready),
        .s_axi_arvalid(s_axi_arvalid),
        .s_axi_awaddr(s_axi_awaddr[6:2]),
        .s_axi_awready(s_axi_awready),
        .s_axi_awvalid(s_axi_awvalid),
        .s_axi_bready(s_axi_bready),
        .s_axi_bvalid(s_axi_bvalid),
        .s_axi_rdata(s_axi_rdata),
        .s_axi_rready(s_axi_rready),
        .s_axi_rvalid(s_axi_rvalid),
        .s_axi_wdata(s_axi_wdata[7:0]),
        .s_axi_wstrb(s_axi_wstrb[0]),
        .s_axi_wvalid(s_axi_wvalid));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
