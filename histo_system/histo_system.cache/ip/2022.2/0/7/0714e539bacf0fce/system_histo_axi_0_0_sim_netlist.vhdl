-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
-- Date        : Sat Dec 12 11:50:19 2026
-- Host        : DESKTOP-PF5VF0I running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ system_histo_axi_0_0_sim_netlist.vhdl
-- Design      : system_histo_axi_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7a35ticsg324-1L
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_histo_core is
  port (
    SR : out STD_LOGIC_VECTOR ( 0 to 0 );
    \araddr_r_reg[6]\ : out STD_LOGIC;
    \araddr_r_reg[6]_0\ : out STD_LOGIC;
    D : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_valid_r_reg : out STD_LOGIC;
    s_axi_aclk : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 4 downto 0 );
    s_axi_aresetn : in STD_LOGIC;
    rstate : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rready : in STD_LOGIC;
    \FSM_sequential_rstate_reg[1]\ : in STD_LOGIC;
    \addr_a_reg[0]_0\ : in STD_LOGIC;
    p_3_in : in STD_LOGIC_VECTOR ( 0 to 0 );
    clear_p : in STD_LOGIC;
    \addr_a_reg[3]_0\ : in STD_LOGIC_VECTOR ( 7 downto 0 );
    \rdata_r_reg[31]\ : in STD_LOGIC;
    \rdata_r_reg[30]\ : in STD_LOGIC;
    \rdata_r_reg[6]\ : in STD_LOGIC;
    \rdata_r_reg[7]\ : in STD_LOGIC;
    E : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_histo_core;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_histo_core is
  signal \FSM_onehot_state[0]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[2]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[3]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[3]_i_2_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state_reg_n_0_[1]\ : STD_LOGIC;
  signal \FSM_onehot_state_reg_n_0_[2]\ : STD_LOGIC;
  signal \FSM_onehot_state_reg_n_0_[3]\ : STD_LOGIC;
  signal \FSM_sequential_rstate[1]_i_2_n_0\ : STD_LOGIC;
  signal \^sr\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal addr_a : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \addr_a[0]_i_1_n_0\ : STD_LOGIC;
  signal \addr_a[1]_i_1_n_0\ : STD_LOGIC;
  signal \addr_a[2]_i_1_n_0\ : STD_LOGIC;
  signal \addr_a[3]_i_1_n_0\ : STD_LOGIC;
  signal \addr_a[3]_i_2_n_0\ : STD_LOGIC;
  signal c_rd_data : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal c_sat : STD_LOGIC;
  signal clr_idx : STD_LOGIC;
  signal \clr_idx_reg_n_0_[0]\ : STD_LOGIC;
  signal \clr_idx_reg_n_0_[1]\ : STD_LOGIC;
  signal \clr_idx_reg_n_0_[2]\ : STD_LOGIC;
  signal \clr_idx_reg_n_0_[3]\ : STD_LOGIC;
  signal clr_pend_i_1_n_0 : STD_LOGIC;
  signal clr_pend_reg_n_0 : STD_LOGIC;
  signal din_a : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \din_a[31]_i_1_n_0\ : STD_LOGIC;
  signal \din_a[31]_i_2_n_0\ : STD_LOGIC;
  signal \din_a[3]_i_2_n_0\ : STD_LOGIC;
  signal \din_a[3]_i_3_n_0\ : STD_LOGIC;
  signal \din_a[3]_i_4_n_0\ : STD_LOGIC;
  signal \din_a_reg[11]_i_1_n_0\ : STD_LOGIC;
  signal \din_a_reg[11]_i_1_n_1\ : STD_LOGIC;
  signal \din_a_reg[11]_i_1_n_2\ : STD_LOGIC;
  signal \din_a_reg[11]_i_1_n_3\ : STD_LOGIC;
  signal \din_a_reg[15]_i_1_n_0\ : STD_LOGIC;
  signal \din_a_reg[15]_i_1_n_1\ : STD_LOGIC;
  signal \din_a_reg[15]_i_1_n_2\ : STD_LOGIC;
  signal \din_a_reg[15]_i_1_n_3\ : STD_LOGIC;
  signal \din_a_reg[19]_i_1_n_0\ : STD_LOGIC;
  signal \din_a_reg[19]_i_1_n_1\ : STD_LOGIC;
  signal \din_a_reg[19]_i_1_n_2\ : STD_LOGIC;
  signal \din_a_reg[19]_i_1_n_3\ : STD_LOGIC;
  signal \din_a_reg[23]_i_1_n_0\ : STD_LOGIC;
  signal \din_a_reg[23]_i_1_n_1\ : STD_LOGIC;
  signal \din_a_reg[23]_i_1_n_2\ : STD_LOGIC;
  signal \din_a_reg[23]_i_1_n_3\ : STD_LOGIC;
  signal \din_a_reg[27]_i_1_n_0\ : STD_LOGIC;
  signal \din_a_reg[27]_i_1_n_1\ : STD_LOGIC;
  signal \din_a_reg[27]_i_1_n_2\ : STD_LOGIC;
  signal \din_a_reg[27]_i_1_n_3\ : STD_LOGIC;
  signal \din_a_reg[31]_i_3_n_1\ : STD_LOGIC;
  signal \din_a_reg[31]_i_3_n_2\ : STD_LOGIC;
  signal \din_a_reg[31]_i_3_n_3\ : STD_LOGIC;
  signal \din_a_reg[3]_i_1_n_0\ : STD_LOGIC;
  signal \din_a_reg[3]_i_1_n_1\ : STD_LOGIC;
  signal \din_a_reg[3]_i_1_n_2\ : STD_LOGIC;
  signal \din_a_reg[3]_i_1_n_3\ : STD_LOGIC;
  signal \din_a_reg[7]_i_1_n_0\ : STD_LOGIC;
  signal \din_a_reg[7]_i_1_n_1\ : STD_LOGIC;
  signal \din_a_reg[7]_i_1_n_2\ : STD_LOGIC;
  signal \din_a_reg[7]_i_1_n_3\ : STD_LOGIC;
  signal dout_a : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal in3 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal in9 : STD_LOGIC_VECTOR ( 31 downto 1 );
  signal p_0_in : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \plusOp_inferred__0/i__carry__0_n_0\ : STD_LOGIC;
  signal \plusOp_inferred__0/i__carry__0_n_1\ : STD_LOGIC;
  signal \plusOp_inferred__0/i__carry__0_n_2\ : STD_LOGIC;
  signal \plusOp_inferred__0/i__carry__0_n_3\ : STD_LOGIC;
  signal \plusOp_inferred__0/i__carry__1_n_0\ : STD_LOGIC;
  signal \plusOp_inferred__0/i__carry__1_n_1\ : STD_LOGIC;
  signal \plusOp_inferred__0/i__carry__1_n_2\ : STD_LOGIC;
  signal \plusOp_inferred__0/i__carry__1_n_3\ : STD_LOGIC;
  signal \plusOp_inferred__0/i__carry__2_n_0\ : STD_LOGIC;
  signal \plusOp_inferred__0/i__carry__2_n_1\ : STD_LOGIC;
  signal \plusOp_inferred__0/i__carry__2_n_2\ : STD_LOGIC;
  signal \plusOp_inferred__0/i__carry__2_n_3\ : STD_LOGIC;
  signal \plusOp_inferred__0/i__carry__3_n_0\ : STD_LOGIC;
  signal \plusOp_inferred__0/i__carry__3_n_1\ : STD_LOGIC;
  signal \plusOp_inferred__0/i__carry__3_n_2\ : STD_LOGIC;
  signal \plusOp_inferred__0/i__carry__3_n_3\ : STD_LOGIC;
  signal \plusOp_inferred__0/i__carry__4_n_0\ : STD_LOGIC;
  signal \plusOp_inferred__0/i__carry__4_n_1\ : STD_LOGIC;
  signal \plusOp_inferred__0/i__carry__4_n_2\ : STD_LOGIC;
  signal \plusOp_inferred__0/i__carry__4_n_3\ : STD_LOGIC;
  signal \plusOp_inferred__0/i__carry__5_n_0\ : STD_LOGIC;
  signal \plusOp_inferred__0/i__carry__5_n_1\ : STD_LOGIC;
  signal \plusOp_inferred__0/i__carry__5_n_2\ : STD_LOGIC;
  signal \plusOp_inferred__0/i__carry__5_n_3\ : STD_LOGIC;
  signal \plusOp_inferred__0/i__carry__6_n_2\ : STD_LOGIC;
  signal \plusOp_inferred__0/i__carry__6_n_3\ : STD_LOGIC;
  signal \plusOp_inferred__0/i__carry_n_0\ : STD_LOGIC;
  signal \plusOp_inferred__0/i__carry_n_1\ : STD_LOGIC;
  signal \plusOp_inferred__0/i__carry_n_2\ : STD_LOGIC;
  signal \plusOp_inferred__0/i__carry_n_3\ : STD_LOGIC;
  signal \rdata_r[0]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_r[0]_i_3_n_0\ : STD_LOGIC;
  signal \rdata_r[1]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_r[2]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_r[4]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_r[6]_i_2_n_0\ : STD_LOGIC;
  signal sat_r_i_10_n_0 : STD_LOGIC;
  signal sat_r_i_1_n_0 : STD_LOGIC;
  signal sat_r_i_2_n_0 : STD_LOGIC;
  signal sat_r_i_3_n_0 : STD_LOGIC;
  signal sat_r_i_4_n_0 : STD_LOGIC;
  signal sat_r_i_5_n_0 : STD_LOGIC;
  signal sat_r_i_6_n_0 : STD_LOGIC;
  signal sat_r_i_7_n_0 : STD_LOGIC;
  signal sat_r_i_8_n_0 : STD_LOGIC;
  signal sat_r_i_9_n_0 : STD_LOGIC;
  signal total_r : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \total_r[0]_i_1_n_0\ : STD_LOGIC;
  signal \total_r[10]_i_1_n_0\ : STD_LOGIC;
  signal \total_r[11]_i_1_n_0\ : STD_LOGIC;
  signal \total_r[12]_i_1_n_0\ : STD_LOGIC;
  signal \total_r[13]_i_1_n_0\ : STD_LOGIC;
  signal \total_r[14]_i_1_n_0\ : STD_LOGIC;
  signal \total_r[15]_i_1_n_0\ : STD_LOGIC;
  signal \total_r[16]_i_1_n_0\ : STD_LOGIC;
  signal \total_r[17]_i_1_n_0\ : STD_LOGIC;
  signal \total_r[18]_i_1_n_0\ : STD_LOGIC;
  signal \total_r[19]_i_1_n_0\ : STD_LOGIC;
  signal \total_r[1]_i_1_n_0\ : STD_LOGIC;
  signal \total_r[20]_i_1_n_0\ : STD_LOGIC;
  signal \total_r[21]_i_1_n_0\ : STD_LOGIC;
  signal \total_r[22]_i_1_n_0\ : STD_LOGIC;
  signal \total_r[23]_i_1_n_0\ : STD_LOGIC;
  signal \total_r[24]_i_1_n_0\ : STD_LOGIC;
  signal \total_r[25]_i_1_n_0\ : STD_LOGIC;
  signal \total_r[26]_i_1_n_0\ : STD_LOGIC;
  signal \total_r[27]_i_1_n_0\ : STD_LOGIC;
  signal \total_r[28]_i_1_n_0\ : STD_LOGIC;
  signal \total_r[29]_i_1_n_0\ : STD_LOGIC;
  signal \total_r[2]_i_1_n_0\ : STD_LOGIC;
  signal \total_r[30]_i_1_n_0\ : STD_LOGIC;
  signal \total_r[31]_i_10_n_0\ : STD_LOGIC;
  signal \total_r[31]_i_2_n_0\ : STD_LOGIC;
  signal \total_r[31]_i_3_n_0\ : STD_LOGIC;
  signal \total_r[31]_i_4_n_0\ : STD_LOGIC;
  signal \total_r[31]_i_5_n_0\ : STD_LOGIC;
  signal \total_r[31]_i_6_n_0\ : STD_LOGIC;
  signal \total_r[31]_i_7_n_0\ : STD_LOGIC;
  signal \total_r[31]_i_8_n_0\ : STD_LOGIC;
  signal \total_r[31]_i_9_n_0\ : STD_LOGIC;
  signal \total_r[3]_i_1_n_0\ : STD_LOGIC;
  signal \total_r[4]_i_1_n_0\ : STD_LOGIC;
  signal \total_r[5]_i_1_n_0\ : STD_LOGIC;
  signal \total_r[6]_i_1_n_0\ : STD_LOGIC;
  signal \total_r[7]_i_1_n_0\ : STD_LOGIC;
  signal \total_r[8]_i_1_n_0\ : STD_LOGIC;
  signal \total_r[9]_i_1_n_0\ : STD_LOGIC;
  signal total_r_0 : STD_LOGIC;
  signal we_a : STD_LOGIC;
  signal we_a_reg_n_0 : STD_LOGIC;
  signal \NLW_din_a_reg[31]_i_3_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_plusOp_inferred__0/i__carry__6_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_plusOp_inferred__0/i__carry__6_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal NLW_ram_reg_CASCADEOUTA_UNCONNECTED : STD_LOGIC;
  signal NLW_ram_reg_CASCADEOUTB_UNCONNECTED : STD_LOGIC;
  signal NLW_ram_reg_DBITERR_UNCONNECTED : STD_LOGIC;
  signal NLW_ram_reg_INJECTDBITERR_UNCONNECTED : STD_LOGIC;
  signal NLW_ram_reg_INJECTSBITERR_UNCONNECTED : STD_LOGIC;
  signal NLW_ram_reg_SBITERR_UNCONNECTED : STD_LOGIC;
  signal NLW_ram_reg_DOPADOP_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_ram_reg_DOPBDOP_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_ram_reg_ECCPARITY_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal NLW_ram_reg_RDADDRECC_UNCONNECTED : STD_LOGIC_VECTOR ( 8 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_onehot_state[0]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \FSM_onehot_state[1]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \FSM_onehot_state[2]_i_1\ : label is "soft_lutpair5";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[0]\ : label is "s_idle:0010,s_write:1000,s_read:0100,s_clr:0001";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[1]\ : label is "s_idle:0010,s_write:1000,s_read:0100,s_clr:0001";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[2]\ : label is "s_idle:0010,s_write:1000,s_read:0100,s_clr:0001";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[3]\ : label is "s_idle:0010,s_write:1000,s_read:0100,s_clr:0001";
  attribute SOFT_HLUTNM of \FSM_sequential_rstate[1]_i_2\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \addr_a[3]_i_2\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \clr_idx[0]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \clr_idx[1]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \clr_idx[2]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \clr_idx[3]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \din_a[3]_i_3\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \din_a[3]_i_4\ : label is "soft_lutpair0";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \din_a_reg[11]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \din_a_reg[15]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \din_a_reg[19]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \din_a_reg[23]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \din_a_reg[27]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \din_a_reg[31]_i_3\ : label is 35;
  attribute ADDER_THRESHOLD of \din_a_reg[3]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \din_a_reg[7]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \plusOp_inferred__0/i__carry\ : label is 35;
  attribute ADDER_THRESHOLD of \plusOp_inferred__0/i__carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \plusOp_inferred__0/i__carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \plusOp_inferred__0/i__carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \plusOp_inferred__0/i__carry__3\ : label is 35;
  attribute ADDER_THRESHOLD of \plusOp_inferred__0/i__carry__4\ : label is 35;
  attribute ADDER_THRESHOLD of \plusOp_inferred__0/i__carry__5\ : label is 35;
  attribute ADDER_THRESHOLD of \plusOp_inferred__0/i__carry__6\ : label is 35;
  attribute \MEM.PORTA.DATA_BIT_LAYOUT\ : string;
  attribute \MEM.PORTA.DATA_BIT_LAYOUT\ of ram_reg : label is "p0_d32";
  attribute \MEM.PORTB.DATA_BIT_LAYOUT\ : string;
  attribute \MEM.PORTB.DATA_BIT_LAYOUT\ of ram_reg : label is "p0_d32";
  attribute METHODOLOGY_DRC_VIOS : string;
  attribute METHODOLOGY_DRC_VIOS of ram_reg : label is "{SYNTH-4 {cell *THIS*} {string 4}} {SYNTH-6 {cell *THIS*}}";
  attribute RTL_RAM_BITS : integer;
  attribute RTL_RAM_BITS of ram_reg : label is 512;
  attribute RTL_RAM_NAME : string;
  attribute RTL_RAM_NAME of ram_reg : label is "U0/u_core/ram_reg";
  attribute RTL_RAM_TYPE : string;
  attribute RTL_RAM_TYPE of ram_reg : label is "RAM_TDP";
  attribute ram_addr_begin : integer;
  attribute ram_addr_begin of ram_reg : label is 0;
  attribute ram_addr_end : integer;
  attribute ram_addr_end of ram_reg : label is 1023;
  attribute ram_offset : integer;
  attribute ram_offset of ram_reg : label is 0;
  attribute ram_slice_begin : integer;
  attribute ram_slice_begin of ram_reg : label is 0;
  attribute ram_slice_end : integer;
  attribute ram_slice_end of ram_reg : label is 31;
  attribute SOFT_HLUTNM of s_valid_r_i_1 : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of sat_r_i_10 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of sat_r_i_8 : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \total_r[0]_i_1\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \total_r[10]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \total_r[11]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \total_r[12]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \total_r[13]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \total_r[14]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \total_r[15]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \total_r[16]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \total_r[17]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \total_r[18]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \total_r[19]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \total_r[1]_i_1\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \total_r[20]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \total_r[21]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \total_r[22]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \total_r[23]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \total_r[24]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \total_r[25]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \total_r[26]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \total_r[27]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \total_r[28]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \total_r[29]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \total_r[2]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \total_r[30]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \total_r[31]_i_2\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \total_r[3]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \total_r[4]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \total_r[5]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \total_r[6]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \total_r[7]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \total_r[8]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \total_r[9]_i_1\ : label is "soft_lutpair18";
begin
  SR(0) <= \^sr\(0);
\FSM_onehot_state[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[1]\,
      I1 => clr_pend_reg_n_0,
      I2 => clear_p,
      O => \FSM_onehot_state[0]_i_1_n_0\
    );
\FSM_onehot_state[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => clr_idx,
      I1 => \FSM_onehot_state_reg_n_0_[3]\,
      O => we_a
    );
\FSM_onehot_state[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"02"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[1]\,
      I1 => clr_pend_reg_n_0,
      I2 => clear_p,
      O => \FSM_onehot_state[2]_i_1_n_0\
    );
\FSM_onehot_state[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF80000000"
    )
        port map (
      I0 => \clr_idx_reg_n_0_[2]\,
      I1 => \clr_idx_reg_n_0_[1]\,
      I2 => \clr_idx_reg_n_0_[0]\,
      I3 => clr_idx,
      I4 => \clr_idx_reg_n_0_[3]\,
      I5 => \FSM_onehot_state[3]_i_2_n_0\,
      O => \FSM_onehot_state[3]_i_1_n_0\
    );
\FSM_onehot_state[3]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFEAAA"
    )
        port map (
      I0 => \FSM_onehot_state[0]_i_1_n_0\,
      I1 => \FSM_onehot_state_reg_n_0_[1]\,
      I2 => \addr_a_reg[0]_0\,
      I3 => p_3_in(0),
      I4 => \FSM_onehot_state_reg_n_0_[3]\,
      I5 => \FSM_onehot_state_reg_n_0_[2]\,
      O => \FSM_onehot_state[3]_i_2_n_0\
    );
\FSM_onehot_state_reg[0]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s_axi_aclk,
      CE => \FSM_onehot_state[3]_i_1_n_0\,
      D => \FSM_onehot_state[0]_i_1_n_0\,
      Q => clr_idx,
      S => \^sr\(0)
    );
\FSM_onehot_state_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \FSM_onehot_state[3]_i_1_n_0\,
      D => we_a,
      Q => \FSM_onehot_state_reg_n_0_[1]\,
      R => \^sr\(0)
    );
\FSM_onehot_state_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \FSM_onehot_state[3]_i_1_n_0\,
      D => \FSM_onehot_state[2]_i_1_n_0\,
      Q => \FSM_onehot_state_reg_n_0_[2]\,
      R => \^sr\(0)
    );
\FSM_onehot_state_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \FSM_onehot_state[3]_i_1_n_0\,
      D => \FSM_onehot_state_reg_n_0_[2]\,
      Q => \FSM_onehot_state_reg_n_0_[3]\,
      R => \^sr\(0)
    );
\FSM_sequential_rstate[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0F0F5F5F0FFFD0D0"
    )
        port map (
      I0 => Q(4),
      I1 => \FSM_sequential_rstate[1]_i_2_n_0\,
      I2 => rstate(0),
      I3 => s_axi_rready,
      I4 => rstate(1),
      I5 => \FSM_sequential_rstate_reg[1]\,
      O => \araddr_r_reg[6]_0\
    );
\FSM_sequential_rstate[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0F0FF0F00FFF7070"
    )
        port map (
      I0 => Q(4),
      I1 => \FSM_sequential_rstate[1]_i_2_n_0\,
      I2 => rstate(0),
      I3 => s_axi_rready,
      I4 => rstate(1),
      I5 => \FSM_sequential_rstate_reg[1]\,
      O => \araddr_r_reg[6]\
    );
\FSM_sequential_rstate[1]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FB"
    )
        port map (
      I0 => clr_pend_reg_n_0,
      I1 => \FSM_onehot_state_reg_n_0_[1]\,
      I2 => we_a_reg_n_0,
      O => \FSM_sequential_rstate[1]_i_2_n_0\
    );
\addr_a[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \addr_a_reg[3]_0\(4),
      I1 => \FSM_onehot_state_reg_n_0_[1]\,
      I2 => \clr_idx_reg_n_0_[0]\,
      I3 => clr_idx,
      O => \addr_a[0]_i_1_n_0\
    );
\addr_a[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \addr_a_reg[3]_0\(5),
      I1 => \FSM_onehot_state_reg_n_0_[1]\,
      I2 => \clr_idx_reg_n_0_[1]\,
      I3 => clr_idx,
      O => \addr_a[1]_i_1_n_0\
    );
\addr_a[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \addr_a_reg[3]_0\(6),
      I1 => \FSM_onehot_state_reg_n_0_[1]\,
      I2 => \clr_idx_reg_n_0_[2]\,
      I3 => clr_idx,
      O => \addr_a[2]_i_1_n_0\
    );
\addr_a[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAA8000"
    )
        port map (
      I0 => s_axi_aresetn,
      I1 => \FSM_onehot_state[2]_i_1_n_0\,
      I2 => \addr_a_reg[0]_0\,
      I3 => p_3_in(0),
      I4 => clr_idx,
      O => \addr_a[3]_i_1_n_0\
    );
\addr_a[3]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \addr_a_reg[3]_0\(7),
      I1 => \FSM_onehot_state_reg_n_0_[1]\,
      I2 => \clr_idx_reg_n_0_[3]\,
      I3 => clr_idx,
      O => \addr_a[3]_i_2_n_0\
    );
\addr_a_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \addr_a[3]_i_1_n_0\,
      D => \addr_a[0]_i_1_n_0\,
      Q => addr_a(0),
      R => '0'
    );
\addr_a_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \addr_a[3]_i_1_n_0\,
      D => \addr_a[1]_i_1_n_0\,
      Q => addr_a(1),
      R => '0'
    );
\addr_a_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \addr_a[3]_i_1_n_0\,
      D => \addr_a[2]_i_1_n_0\,
      Q => addr_a(2),
      R => '0'
    );
\addr_a_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \addr_a[3]_i_1_n_0\,
      D => \addr_a[3]_i_2_n_0\,
      Q => addr_a(3),
      R => '0'
    );
awready_r_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => s_axi_aresetn,
      O => \^sr\(0)
    );
\clr_idx[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \clr_idx_reg_n_0_[0]\,
      O => p_0_in(0)
    );
\clr_idx[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \clr_idx_reg_n_0_[0]\,
      I1 => \clr_idx_reg_n_0_[1]\,
      O => p_0_in(1)
    );
\clr_idx[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => \clr_idx_reg_n_0_[0]\,
      I1 => \clr_idx_reg_n_0_[1]\,
      I2 => \clr_idx_reg_n_0_[2]\,
      O => p_0_in(2)
    );
\clr_idx[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6AAA"
    )
        port map (
      I0 => \clr_idx_reg_n_0_[3]\,
      I1 => \clr_idx_reg_n_0_[0]\,
      I2 => \clr_idx_reg_n_0_[1]\,
      I3 => \clr_idx_reg_n_0_[2]\,
      O => p_0_in(3)
    );
\clr_idx_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => clr_idx,
      D => p_0_in(0),
      Q => \clr_idx_reg_n_0_[0]\,
      R => \^sr\(0)
    );
\clr_idx_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => clr_idx,
      D => p_0_in(1),
      Q => \clr_idx_reg_n_0_[1]\,
      R => \^sr\(0)
    );
\clr_idx_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => clr_idx,
      D => p_0_in(2),
      Q => \clr_idx_reg_n_0_[2]\,
      R => \^sr\(0)
    );
\clr_idx_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => clr_idx,
      D => p_0_in(3),
      Q => \clr_idx_reg_n_0_[3]\,
      R => \^sr\(0)
    );
clr_pend_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFF222222222"
    )
        port map (
      I0 => clr_pend_reg_n_0,
      I1 => \FSM_onehot_state_reg_n_0_[1]\,
      I2 => clr_idx,
      I3 => \FSM_onehot_state_reg_n_0_[2]\,
      I4 => \FSM_onehot_state_reg_n_0_[3]\,
      I5 => clear_p,
      O => clr_pend_i_1_n_0
    );
clr_pend_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => clr_pend_i_1_n_0,
      Q => clr_pend_reg_n_0,
      R => \^sr\(0)
    );
\din_a[31]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"08"
    )
        port map (
      I0 => clr_idx,
      I1 => s_axi_aresetn,
      I2 => \FSM_onehot_state_reg_n_0_[3]\,
      O => \din_a[31]_i_1_n_0\
    );
\din_a[31]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A8"
    )
        port map (
      I0 => s_axi_aresetn,
      I1 => clr_idx,
      I2 => \FSM_onehot_state_reg_n_0_[3]\,
      O => \din_a[31]_i_2_n_0\
    );
\din_a[3]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"55555556"
    )
        port map (
      I0 => dout_a(0),
      I1 => \din_a[3]_i_3_n_0\,
      I2 => \din_a[3]_i_4_n_0\,
      I3 => sat_r_i_3_n_0,
      I4 => sat_r_i_2_n_0,
      O => \din_a[3]_i_2_n_0\
    );
\din_a[3]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF7FFF"
    )
        port map (
      I0 => dout_a(15),
      I1 => dout_a(27),
      I2 => dout_a(4),
      I3 => dout_a(8),
      I4 => sat_r_i_7_n_0,
      O => \din_a[3]_i_3_n_0\
    );
\din_a[3]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF7FFF"
    )
        port map (
      I0 => dout_a(22),
      I1 => dout_a(24),
      I2 => dout_a(3),
      I3 => dout_a(6),
      I4 => sat_r_i_9_n_0,
      O => \din_a[3]_i_4_n_0\
    );
\din_a_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \din_a[31]_i_2_n_0\,
      D => in3(0),
      Q => din_a(0),
      R => \din_a[31]_i_1_n_0\
    );
\din_a_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \din_a[31]_i_2_n_0\,
      D => in3(10),
      Q => din_a(10),
      R => \din_a[31]_i_1_n_0\
    );
\din_a_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \din_a[31]_i_2_n_0\,
      D => in3(11),
      Q => din_a(11),
      R => \din_a[31]_i_1_n_0\
    );
\din_a_reg[11]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \din_a_reg[7]_i_1_n_0\,
      CO(3) => \din_a_reg[11]_i_1_n_0\,
      CO(2) => \din_a_reg[11]_i_1_n_1\,
      CO(1) => \din_a_reg[11]_i_1_n_2\,
      CO(0) => \din_a_reg[11]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => in3(11 downto 8),
      S(3 downto 0) => dout_a(11 downto 8)
    );
\din_a_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \din_a[31]_i_2_n_0\,
      D => in3(12),
      Q => din_a(12),
      R => \din_a[31]_i_1_n_0\
    );
\din_a_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \din_a[31]_i_2_n_0\,
      D => in3(13),
      Q => din_a(13),
      R => \din_a[31]_i_1_n_0\
    );
\din_a_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \din_a[31]_i_2_n_0\,
      D => in3(14),
      Q => din_a(14),
      R => \din_a[31]_i_1_n_0\
    );
\din_a_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \din_a[31]_i_2_n_0\,
      D => in3(15),
      Q => din_a(15),
      R => \din_a[31]_i_1_n_0\
    );
\din_a_reg[15]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \din_a_reg[11]_i_1_n_0\,
      CO(3) => \din_a_reg[15]_i_1_n_0\,
      CO(2) => \din_a_reg[15]_i_1_n_1\,
      CO(1) => \din_a_reg[15]_i_1_n_2\,
      CO(0) => \din_a_reg[15]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => in3(15 downto 12),
      S(3 downto 0) => dout_a(15 downto 12)
    );
\din_a_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \din_a[31]_i_2_n_0\,
      D => in3(16),
      Q => din_a(16),
      R => \din_a[31]_i_1_n_0\
    );
\din_a_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \din_a[31]_i_2_n_0\,
      D => in3(17),
      Q => din_a(17),
      R => \din_a[31]_i_1_n_0\
    );
\din_a_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \din_a[31]_i_2_n_0\,
      D => in3(18),
      Q => din_a(18),
      R => \din_a[31]_i_1_n_0\
    );
\din_a_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \din_a[31]_i_2_n_0\,
      D => in3(19),
      Q => din_a(19),
      R => \din_a[31]_i_1_n_0\
    );
\din_a_reg[19]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \din_a_reg[15]_i_1_n_0\,
      CO(3) => \din_a_reg[19]_i_1_n_0\,
      CO(2) => \din_a_reg[19]_i_1_n_1\,
      CO(1) => \din_a_reg[19]_i_1_n_2\,
      CO(0) => \din_a_reg[19]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => in3(19 downto 16),
      S(3 downto 0) => dout_a(19 downto 16)
    );
\din_a_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \din_a[31]_i_2_n_0\,
      D => in3(1),
      Q => din_a(1),
      R => \din_a[31]_i_1_n_0\
    );
\din_a_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \din_a[31]_i_2_n_0\,
      D => in3(20),
      Q => din_a(20),
      R => \din_a[31]_i_1_n_0\
    );
\din_a_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \din_a[31]_i_2_n_0\,
      D => in3(21),
      Q => din_a(21),
      R => \din_a[31]_i_1_n_0\
    );
\din_a_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \din_a[31]_i_2_n_0\,
      D => in3(22),
      Q => din_a(22),
      R => \din_a[31]_i_1_n_0\
    );
\din_a_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \din_a[31]_i_2_n_0\,
      D => in3(23),
      Q => din_a(23),
      R => \din_a[31]_i_1_n_0\
    );
\din_a_reg[23]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \din_a_reg[19]_i_1_n_0\,
      CO(3) => \din_a_reg[23]_i_1_n_0\,
      CO(2) => \din_a_reg[23]_i_1_n_1\,
      CO(1) => \din_a_reg[23]_i_1_n_2\,
      CO(0) => \din_a_reg[23]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => in3(23 downto 20),
      S(3 downto 0) => dout_a(23 downto 20)
    );
\din_a_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \din_a[31]_i_2_n_0\,
      D => in3(24),
      Q => din_a(24),
      R => \din_a[31]_i_1_n_0\
    );
\din_a_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \din_a[31]_i_2_n_0\,
      D => in3(25),
      Q => din_a(25),
      R => \din_a[31]_i_1_n_0\
    );
\din_a_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \din_a[31]_i_2_n_0\,
      D => in3(26),
      Q => din_a(26),
      R => \din_a[31]_i_1_n_0\
    );
\din_a_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \din_a[31]_i_2_n_0\,
      D => in3(27),
      Q => din_a(27),
      R => \din_a[31]_i_1_n_0\
    );
\din_a_reg[27]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \din_a_reg[23]_i_1_n_0\,
      CO(3) => \din_a_reg[27]_i_1_n_0\,
      CO(2) => \din_a_reg[27]_i_1_n_1\,
      CO(1) => \din_a_reg[27]_i_1_n_2\,
      CO(0) => \din_a_reg[27]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => in3(27 downto 24),
      S(3 downto 0) => dout_a(27 downto 24)
    );
\din_a_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \din_a[31]_i_2_n_0\,
      D => in3(28),
      Q => din_a(28),
      R => \din_a[31]_i_1_n_0\
    );
\din_a_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \din_a[31]_i_2_n_0\,
      D => in3(29),
      Q => din_a(29),
      R => \din_a[31]_i_1_n_0\
    );
\din_a_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \din_a[31]_i_2_n_0\,
      D => in3(2),
      Q => din_a(2),
      R => \din_a[31]_i_1_n_0\
    );
\din_a_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \din_a[31]_i_2_n_0\,
      D => in3(30),
      Q => din_a(30),
      R => \din_a[31]_i_1_n_0\
    );
\din_a_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \din_a[31]_i_2_n_0\,
      D => in3(31),
      Q => din_a(31),
      R => \din_a[31]_i_1_n_0\
    );
\din_a_reg[31]_i_3\: unisim.vcomponents.CARRY4
     port map (
      CI => \din_a_reg[27]_i_1_n_0\,
      CO(3) => \NLW_din_a_reg[31]_i_3_CO_UNCONNECTED\(3),
      CO(2) => \din_a_reg[31]_i_3_n_1\,
      CO(1) => \din_a_reg[31]_i_3_n_2\,
      CO(0) => \din_a_reg[31]_i_3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => in3(31 downto 28),
      S(3 downto 0) => dout_a(31 downto 28)
    );
\din_a_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \din_a[31]_i_2_n_0\,
      D => in3(3),
      Q => din_a(3),
      R => \din_a[31]_i_1_n_0\
    );
\din_a_reg[3]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \din_a_reg[3]_i_1_n_0\,
      CO(2) => \din_a_reg[3]_i_1_n_1\,
      CO(1) => \din_a_reg[3]_i_1_n_2\,
      CO(0) => \din_a_reg[3]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => dout_a(0),
      O(3 downto 0) => in3(3 downto 0),
      S(3 downto 1) => dout_a(3 downto 1),
      S(0) => \din_a[3]_i_2_n_0\
    );
\din_a_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \din_a[31]_i_2_n_0\,
      D => in3(4),
      Q => din_a(4),
      R => \din_a[31]_i_1_n_0\
    );
\din_a_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \din_a[31]_i_2_n_0\,
      D => in3(5),
      Q => din_a(5),
      R => \din_a[31]_i_1_n_0\
    );
\din_a_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \din_a[31]_i_2_n_0\,
      D => in3(6),
      Q => din_a(6),
      R => \din_a[31]_i_1_n_0\
    );
\din_a_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \din_a[31]_i_2_n_0\,
      D => in3(7),
      Q => din_a(7),
      R => \din_a[31]_i_1_n_0\
    );
\din_a_reg[7]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \din_a_reg[3]_i_1_n_0\,
      CO(3) => \din_a_reg[7]_i_1_n_0\,
      CO(2) => \din_a_reg[7]_i_1_n_1\,
      CO(1) => \din_a_reg[7]_i_1_n_2\,
      CO(0) => \din_a_reg[7]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => in3(7 downto 4),
      S(3 downto 0) => dout_a(7 downto 4)
    );
\din_a_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \din_a[31]_i_2_n_0\,
      D => in3(8),
      Q => din_a(8),
      R => \din_a[31]_i_1_n_0\
    );
\din_a_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \din_a[31]_i_2_n_0\,
      D => in3(9),
      Q => din_a(9),
      R => \din_a[31]_i_1_n_0\
    );
\plusOp_inferred__0/i__carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \plusOp_inferred__0/i__carry_n_0\,
      CO(2) => \plusOp_inferred__0/i__carry_n_1\,
      CO(1) => \plusOp_inferred__0/i__carry_n_2\,
      CO(0) => \plusOp_inferred__0/i__carry_n_3\,
      CYINIT => total_r(0),
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => in9(4 downto 1),
      S(3 downto 0) => total_r(4 downto 1)
    );
\plusOp_inferred__0/i__carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \plusOp_inferred__0/i__carry_n_0\,
      CO(3) => \plusOp_inferred__0/i__carry__0_n_0\,
      CO(2) => \plusOp_inferred__0/i__carry__0_n_1\,
      CO(1) => \plusOp_inferred__0/i__carry__0_n_2\,
      CO(0) => \plusOp_inferred__0/i__carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => in9(8 downto 5),
      S(3 downto 0) => total_r(8 downto 5)
    );
\plusOp_inferred__0/i__carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \plusOp_inferred__0/i__carry__0_n_0\,
      CO(3) => \plusOp_inferred__0/i__carry__1_n_0\,
      CO(2) => \plusOp_inferred__0/i__carry__1_n_1\,
      CO(1) => \plusOp_inferred__0/i__carry__1_n_2\,
      CO(0) => \plusOp_inferred__0/i__carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => in9(12 downto 9),
      S(3 downto 0) => total_r(12 downto 9)
    );
\plusOp_inferred__0/i__carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \plusOp_inferred__0/i__carry__1_n_0\,
      CO(3) => \plusOp_inferred__0/i__carry__2_n_0\,
      CO(2) => \plusOp_inferred__0/i__carry__2_n_1\,
      CO(1) => \plusOp_inferred__0/i__carry__2_n_2\,
      CO(0) => \plusOp_inferred__0/i__carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => in9(16 downto 13),
      S(3 downto 0) => total_r(16 downto 13)
    );
\plusOp_inferred__0/i__carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \plusOp_inferred__0/i__carry__2_n_0\,
      CO(3) => \plusOp_inferred__0/i__carry__3_n_0\,
      CO(2) => \plusOp_inferred__0/i__carry__3_n_1\,
      CO(1) => \plusOp_inferred__0/i__carry__3_n_2\,
      CO(0) => \plusOp_inferred__0/i__carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => in9(20 downto 17),
      S(3 downto 0) => total_r(20 downto 17)
    );
\plusOp_inferred__0/i__carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \plusOp_inferred__0/i__carry__3_n_0\,
      CO(3) => \plusOp_inferred__0/i__carry__4_n_0\,
      CO(2) => \plusOp_inferred__0/i__carry__4_n_1\,
      CO(1) => \plusOp_inferred__0/i__carry__4_n_2\,
      CO(0) => \plusOp_inferred__0/i__carry__4_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => in9(24 downto 21),
      S(3 downto 0) => total_r(24 downto 21)
    );
\plusOp_inferred__0/i__carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \plusOp_inferred__0/i__carry__4_n_0\,
      CO(3) => \plusOp_inferred__0/i__carry__5_n_0\,
      CO(2) => \plusOp_inferred__0/i__carry__5_n_1\,
      CO(1) => \plusOp_inferred__0/i__carry__5_n_2\,
      CO(0) => \plusOp_inferred__0/i__carry__5_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => in9(28 downto 25),
      S(3 downto 0) => total_r(28 downto 25)
    );
\plusOp_inferred__0/i__carry__6\: unisim.vcomponents.CARRY4
     port map (
      CI => \plusOp_inferred__0/i__carry__5_n_0\,
      CO(3 downto 2) => \NLW_plusOp_inferred__0/i__carry__6_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \plusOp_inferred__0/i__carry__6_n_2\,
      CO(0) => \plusOp_inferred__0/i__carry__6_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \NLW_plusOp_inferred__0/i__carry__6_O_UNCONNECTED\(3),
      O(2 downto 0) => in9(31 downto 29),
      S(3) => '0',
      S(2 downto 0) => total_r(31 downto 29)
    );
ram_reg: unisim.vcomponents.RAMB36E1
    generic map(
      DOA_REG => 0,
      DOB_REG => 0,
      EN_ECC_READ => false,
      EN_ECC_WRITE => false,
      INITP_00 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_01 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_02 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_03 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_04 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_05 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_06 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_07 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_08 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_09 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_0A => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_0B => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_0C => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_0D => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_0E => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_0F => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_00 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_01 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_02 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_03 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_04 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_05 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_06 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_07 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_08 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_09 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_0A => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_0B => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_0C => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_0D => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_0E => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_0F => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_10 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_11 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_12 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_13 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_14 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_15 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_16 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_17 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_18 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_19 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_1A => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_1B => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_1C => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_1D => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_1E => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_1F => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_20 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_21 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_22 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_23 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_24 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_25 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_26 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_27 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_28 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_29 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_2A => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_2B => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_2C => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_2D => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_2E => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_2F => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_30 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_31 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_32 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_33 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_34 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_35 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_36 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_37 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_38 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_39 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_3A => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_3B => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_3C => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_3D => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_3E => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_3F => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_40 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_41 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_42 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_43 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_44 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_45 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_46 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_47 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_48 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_49 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_4A => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_4B => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_4C => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_4D => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_4E => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_4F => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_50 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_51 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_52 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_53 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_54 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_55 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_56 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_57 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_58 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_59 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_5A => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_5B => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_5C => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_5D => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_5E => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_5F => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_60 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_61 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_62 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_63 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_64 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_65 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_66 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_67 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_68 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_69 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_6A => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_6B => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_6C => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_6D => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_6E => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_6F => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_70 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_71 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_72 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_73 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_74 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_75 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_76 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_77 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_78 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_79 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_7A => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_7B => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_7C => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_7D => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_7E => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_7F => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_A => X"000000000",
      INIT_B => X"000000000",
      RAM_EXTENSION_A => "NONE",
      RAM_EXTENSION_B => "NONE",
      RAM_MODE => "TDP",
      RDADDR_COLLISION_HWCONFIG => "DELAYED_WRITE",
      READ_WIDTH_A => 36,
      READ_WIDTH_B => 36,
      RSTREG_PRIORITY_A => "RSTREG",
      RSTREG_PRIORITY_B => "RSTREG",
      SIM_COLLISION_CHECK => "ALL",
      SIM_DEVICE => "7SERIES",
      SRVAL_A => X"000000000",
      SRVAL_B => X"000000000",
      WRITE_MODE_A => "READ_FIRST",
      WRITE_MODE_B => "WRITE_FIRST",
      WRITE_WIDTH_A => 36,
      WRITE_WIDTH_B => 36
    )
        port map (
      ADDRARDADDR(15 downto 9) => B"1000000",
      ADDRARDADDR(8 downto 5) => addr_a(3 downto 0),
      ADDRARDADDR(4 downto 0) => B"00000",
      ADDRBWRADDR(15 downto 9) => B"1000000",
      ADDRBWRADDR(8 downto 5) => Q(3 downto 0),
      ADDRBWRADDR(4 downto 0) => B"00000",
      CASCADEINA => '1',
      CASCADEINB => '1',
      CASCADEOUTA => NLW_ram_reg_CASCADEOUTA_UNCONNECTED,
      CASCADEOUTB => NLW_ram_reg_CASCADEOUTB_UNCONNECTED,
      CLKARDCLK => s_axi_aclk,
      CLKBWRCLK => s_axi_aclk,
      DBITERR => NLW_ram_reg_DBITERR_UNCONNECTED,
      DIADI(31 downto 0) => din_a(31 downto 0),
      DIBDI(31 downto 0) => B"11111111111111111111111111111111",
      DIPADIP(3 downto 0) => B"0000",
      DIPBDIP(3 downto 0) => B"0000",
      DOADO(31 downto 0) => dout_a(31 downto 0),
      DOBDO(31 downto 0) => c_rd_data(31 downto 0),
      DOPADOP(3 downto 0) => NLW_ram_reg_DOPADOP_UNCONNECTED(3 downto 0),
      DOPBDOP(3 downto 0) => NLW_ram_reg_DOPBDOP_UNCONNECTED(3 downto 0),
      ECCPARITY(7 downto 0) => NLW_ram_reg_ECCPARITY_UNCONNECTED(7 downto 0),
      ENARDEN => '1',
      ENBWREN => '1',
      INJECTDBITERR => NLW_ram_reg_INJECTDBITERR_UNCONNECTED,
      INJECTSBITERR => NLW_ram_reg_INJECTSBITERR_UNCONNECTED,
      RDADDRECC(8 downto 0) => NLW_ram_reg_RDADDRECC_UNCONNECTED(8 downto 0),
      REGCEAREGCE => '0',
      REGCEB => '0',
      RSTRAMARSTRAM => '0',
      RSTRAMB => '0',
      RSTREGARSTREG => '0',
      RSTREGB => '0',
      SBITERR => NLW_ram_reg_SBITERR_UNCONNECTED,
      WEA(3) => we_a_reg_n_0,
      WEA(2) => we_a_reg_n_0,
      WEA(1) => we_a_reg_n_0,
      WEA(0) => we_a_reg_n_0,
      WEBWE(7 downto 0) => B"00000000"
    );
\rdata_r[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AA03AA00"
    )
        port map (
      I0 => c_rd_data(0),
      I1 => Q(2),
      I2 => Q(3),
      I3 => rstate(1),
      I4 => \rdata_r[0]_i_2_n_0\,
      O => D(0)
    );
\rdata_r[0]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8FFB800"
    )
        port map (
      I0 => total_r(0),
      I1 => Q(0),
      I2 => \addr_a_reg[3]_0\(0),
      I3 => Q(1),
      I4 => \rdata_r[0]_i_3_n_0\,
      O => \rdata_r[0]_i_2_n_0\
    );
\rdata_r[0]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EFE0"
    )
        port map (
      I0 => clr_pend_reg_n_0,
      I1 => clr_idx,
      I2 => Q(0),
      I3 => p_3_in(0),
      O => \rdata_r[0]_i_3_n_0\
    );
\rdata_r[10]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F88"
    )
        port map (
      I0 => c_rd_data(10),
      I1 => rstate(1),
      I2 => \rdata_r_reg[31]\,
      I3 => total_r(10),
      O => D(10)
    );
\rdata_r[11]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F88"
    )
        port map (
      I0 => c_rd_data(11),
      I1 => rstate(1),
      I2 => \rdata_r_reg[31]\,
      I3 => total_r(11),
      O => D(11)
    );
\rdata_r[12]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFF444"
    )
        port map (
      I0 => \rdata_r_reg[31]\,
      I1 => total_r(12),
      I2 => rstate(1),
      I3 => c_rd_data(12),
      I4 => \rdata_r_reg[30]\,
      O => D(12)
    );
\rdata_r[13]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F88"
    )
        port map (
      I0 => c_rd_data(13),
      I1 => rstate(1),
      I2 => \rdata_r_reg[31]\,
      I3 => total_r(13),
      O => D(13)
    );
\rdata_r[14]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFF444"
    )
        port map (
      I0 => \rdata_r_reg[31]\,
      I1 => total_r(14),
      I2 => rstate(1),
      I3 => c_rd_data(14),
      I4 => \rdata_r_reg[30]\,
      O => D(14)
    );
\rdata_r[15]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F88"
    )
        port map (
      I0 => c_rd_data(15),
      I1 => rstate(1),
      I2 => \rdata_r_reg[31]\,
      I3 => total_r(15),
      O => D(15)
    );
\rdata_r[16]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFF444"
    )
        port map (
      I0 => \rdata_r_reg[31]\,
      I1 => total_r(16),
      I2 => rstate(1),
      I3 => c_rd_data(16),
      I4 => \rdata_r_reg[30]\,
      O => D(16)
    );
\rdata_r[17]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F88"
    )
        port map (
      I0 => c_rd_data(17),
      I1 => rstate(1),
      I2 => \rdata_r_reg[31]\,
      I3 => total_r(17),
      O => D(17)
    );
\rdata_r[18]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F88"
    )
        port map (
      I0 => c_rd_data(18),
      I1 => rstate(1),
      I2 => \rdata_r_reg[31]\,
      I3 => total_r(18),
      O => D(18)
    );
\rdata_r[19]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFF444"
    )
        port map (
      I0 => \rdata_r_reg[31]\,
      I1 => total_r(19),
      I2 => rstate(1),
      I3 => c_rd_data(19),
      I4 => \rdata_r_reg[30]\,
      O => D(19)
    );
\rdata_r[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AA03AA00"
    )
        port map (
      I0 => c_rd_data(1),
      I1 => Q(2),
      I2 => Q(3),
      I3 => rstate(1),
      I4 => \rdata_r[1]_i_2_n_0\,
      O => D(1)
    );
\rdata_r[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AACC0000AACC0F00"
    )
        port map (
      I0 => total_r(1),
      I1 => \addr_a_reg[3]_0\(1),
      I2 => \addr_a_reg[0]_0\,
      I3 => Q(0),
      I4 => Q(1),
      I5 => \FSM_sequential_rstate[1]_i_2_n_0\,
      O => \rdata_r[1]_i_2_n_0\
    );
\rdata_r[20]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F88"
    )
        port map (
      I0 => c_rd_data(20),
      I1 => rstate(1),
      I2 => \rdata_r_reg[31]\,
      I3 => total_r(20),
      O => D(20)
    );
\rdata_r[21]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F88"
    )
        port map (
      I0 => c_rd_data(21),
      I1 => rstate(1),
      I2 => \rdata_r_reg[31]\,
      I3 => total_r(21),
      O => D(21)
    );
\rdata_r[22]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFF444"
    )
        port map (
      I0 => \rdata_r_reg[31]\,
      I1 => total_r(22),
      I2 => rstate(1),
      I3 => c_rd_data(22),
      I4 => \rdata_r_reg[30]\,
      O => D(22)
    );
\rdata_r[23]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F88"
    )
        port map (
      I0 => c_rd_data(23),
      I1 => rstate(1),
      I2 => \rdata_r_reg[31]\,
      I3 => total_r(23),
      O => D(23)
    );
\rdata_r[24]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F88"
    )
        port map (
      I0 => c_rd_data(24),
      I1 => rstate(1),
      I2 => \rdata_r_reg[31]\,
      I3 => total_r(24),
      O => D(24)
    );
\rdata_r[25]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F88"
    )
        port map (
      I0 => c_rd_data(25),
      I1 => rstate(1),
      I2 => \rdata_r_reg[31]\,
      I3 => total_r(25),
      O => D(25)
    );
\rdata_r[26]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F88"
    )
        port map (
      I0 => c_rd_data(26),
      I1 => rstate(1),
      I2 => \rdata_r_reg[31]\,
      I3 => total_r(26),
      O => D(26)
    );
\rdata_r[27]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFF444"
    )
        port map (
      I0 => \rdata_r_reg[31]\,
      I1 => total_r(27),
      I2 => rstate(1),
      I3 => c_rd_data(27),
      I4 => \rdata_r_reg[30]\,
      O => D(27)
    );
\rdata_r[28]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F88"
    )
        port map (
      I0 => c_rd_data(28),
      I1 => rstate(1),
      I2 => \rdata_r_reg[31]\,
      I3 => total_r(28),
      O => D(28)
    );
\rdata_r[29]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F88"
    )
        port map (
      I0 => c_rd_data(29),
      I1 => rstate(1),
      I2 => \rdata_r_reg[31]\,
      I3 => total_r(29),
      O => D(29)
    );
\rdata_r[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFF100010"
    )
        port map (
      I0 => Q(2),
      I1 => Q(3),
      I2 => \rdata_r[2]_i_2_n_0\,
      I3 => rstate(1),
      I4 => c_rd_data(2),
      I5 => \rdata_r_reg[30]\,
      O => D(2)
    );
\rdata_r[2]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AFC0A0C0"
    )
        port map (
      I0 => total_r(2),
      I1 => \addr_a_reg[3]_0\(2),
      I2 => Q(1),
      I3 => Q(0),
      I4 => c_sat,
      O => \rdata_r[2]_i_2_n_0\
    );
\rdata_r[30]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFF4F4F4"
    )
        port map (
      I0 => \rdata_r_reg[31]\,
      I1 => total_r(30),
      I2 => \rdata_r_reg[30]\,
      I3 => rstate(1),
      I4 => c_rd_data(30),
      O => D(30)
    );
\rdata_r[31]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F88"
    )
        port map (
      I0 => c_rd_data(31),
      I1 => rstate(1),
      I2 => \rdata_r_reg[31]\,
      I3 => total_r(31),
      O => D(31)
    );
\rdata_r[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F888F8F8F888888"
    )
        port map (
      I0 => c_rd_data(3),
      I1 => rstate(1),
      I2 => \rdata_r_reg[7]\,
      I3 => total_r(3),
      I4 => Q(0),
      I5 => \addr_a_reg[3]_0\(3),
      O => D(3)
    );
\rdata_r[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"A0A3"
    )
        port map (
      I0 => c_rd_data(4),
      I1 => \rdata_r[4]_i_2_n_0\,
      I2 => rstate(1),
      I3 => Q(3),
      O => D(4)
    );
\rdata_r[4]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"9D999DDD"
    )
        port map (
      I0 => Q(2),
      I1 => Q(1),
      I2 => total_r(4),
      I3 => Q(0),
      I4 => \addr_a_reg[3]_0\(4),
      O => \rdata_r[4]_i_2_n_0\
    );
\rdata_r[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F888F8F8F888888"
    )
        port map (
      I0 => c_rd_data(5),
      I1 => rstate(1),
      I2 => \rdata_r_reg[7]\,
      I3 => total_r(5),
      I4 => Q(0),
      I5 => \addr_a_reg[3]_0\(5),
      O => D(5)
    );
\rdata_r[6]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFEA"
    )
        port map (
      I0 => \rdata_r_reg[30]\,
      I1 => rstate(1),
      I2 => c_rd_data(6),
      I3 => \rdata_r[6]_i_2_n_0\,
      O => D(6)
    );
\rdata_r[6]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4400404000000000"
    )
        port map (
      I0 => Q(2),
      I1 => Q(1),
      I2 => \addr_a_reg[3]_0\(6),
      I3 => total_r(6),
      I4 => Q(0),
      I5 => \rdata_r_reg[6]\,
      O => \rdata_r[6]_i_2_n_0\
    );
\rdata_r[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F888F8F8F888888"
    )
        port map (
      I0 => c_rd_data(7),
      I1 => rstate(1),
      I2 => \rdata_r_reg[7]\,
      I3 => total_r(7),
      I4 => Q(0),
      I5 => \addr_a_reg[3]_0\(7),
      O => D(7)
    );
\rdata_r[8]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFF444"
    )
        port map (
      I0 => \rdata_r_reg[31]\,
      I1 => total_r(8),
      I2 => rstate(1),
      I3 => c_rd_data(8),
      I4 => \rdata_r_reg[30]\,
      O => D(8)
    );
\rdata_r[9]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFF444"
    )
        port map (
      I0 => \rdata_r_reg[31]\,
      I1 => total_r(9),
      I2 => rstate(1),
      I3 => c_rd_data(9),
      I4 => \rdata_r_reg[30]\,
      O => D(9)
    );
s_valid_r_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEEEEEAE"
    )
        port map (
      I0 => E(0),
      I1 => \addr_a_reg[0]_0\,
      I2 => \FSM_onehot_state_reg_n_0_[1]\,
      I3 => clr_pend_reg_n_0,
      I4 => clear_p,
      O => s_valid_r_reg
    );
sat_r_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF5555AAAB0000"
    )
        port map (
      I0 => \FSM_onehot_state[0]_i_1_n_0\,
      I1 => sat_r_i_2_n_0,
      I2 => sat_r_i_3_n_0,
      I3 => sat_r_i_4_n_0,
      I4 => \FSM_onehot_state_reg_n_0_[3]\,
      I5 => c_sat,
      O => sat_r_i_1_n_0
    );
sat_r_i_10: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => dout_a(6),
      I1 => dout_a(3),
      I2 => dout_a(24),
      I3 => dout_a(22),
      O => sat_r_i_10_n_0
    );
sat_r_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF7FFF"
    )
        port map (
      I0 => dout_a(16),
      I1 => dout_a(28),
      I2 => dout_a(12),
      I3 => dout_a(31),
      I4 => sat_r_i_5_n_0,
      O => sat_r_i_2_n_0
    );
sat_r_i_3: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF7FFF"
    )
        port map (
      I0 => dout_a(19),
      I1 => dout_a(21),
      I2 => dout_a(1),
      I3 => dout_a(9),
      I4 => sat_r_i_6_n_0,
      O => sat_r_i_3_n_0
    );
sat_r_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => sat_r_i_7_n_0,
      I1 => sat_r_i_8_n_0,
      I2 => sat_r_i_9_n_0,
      I3 => sat_r_i_10_n_0,
      O => sat_r_i_4_n_0
    );
sat_r_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => dout_a(11),
      I1 => dout_a(0),
      I2 => dout_a(23),
      I3 => dout_a(18),
      O => sat_r_i_5_n_0
    );
sat_r_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => dout_a(30),
      I1 => dout_a(13),
      I2 => dout_a(26),
      I3 => dout_a(14),
      O => sat_r_i_6_n_0
    );
sat_r_i_7: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => dout_a(7),
      I1 => dout_a(5),
      I2 => dout_a(25),
      I3 => dout_a(20),
      O => sat_r_i_7_n_0
    );
sat_r_i_8: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => dout_a(8),
      I1 => dout_a(4),
      I2 => dout_a(27),
      I3 => dout_a(15),
      O => sat_r_i_8_n_0
    );
sat_r_i_9: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => dout_a(10),
      I1 => dout_a(2),
      I2 => dout_a(29),
      I3 => dout_a(17),
      O => sat_r_i_9_n_0
    );
sat_r_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => sat_r_i_1_n_0,
      Q => c_sat,
      R => \^sr\(0)
    );
\total_r[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => total_r(0),
      O => \total_r[0]_i_1_n_0\
    );
\total_r[10]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in9(10),
      O => \total_r[10]_i_1_n_0\
    );
\total_r[11]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in9(11),
      O => \total_r[11]_i_1_n_0\
    );
\total_r[12]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in9(12),
      O => \total_r[12]_i_1_n_0\
    );
\total_r[13]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in9(13),
      O => \total_r[13]_i_1_n_0\
    );
\total_r[14]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in9(14),
      O => \total_r[14]_i_1_n_0\
    );
\total_r[15]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in9(15),
      O => \total_r[15]_i_1_n_0\
    );
\total_r[16]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in9(16),
      O => \total_r[16]_i_1_n_0\
    );
\total_r[17]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in9(17),
      O => \total_r[17]_i_1_n_0\
    );
\total_r[18]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in9(18),
      O => \total_r[18]_i_1_n_0\
    );
\total_r[19]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in9(19),
      O => \total_r[19]_i_1_n_0\
    );
\total_r[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in9(1),
      O => \total_r[1]_i_1_n_0\
    );
\total_r[20]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in9(20),
      O => \total_r[20]_i_1_n_0\
    );
\total_r[21]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in9(21),
      O => \total_r[21]_i_1_n_0\
    );
\total_r[22]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in9(22),
      O => \total_r[22]_i_1_n_0\
    );
\total_r[23]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in9(23),
      O => \total_r[23]_i_1_n_0\
    );
\total_r[24]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in9(24),
      O => \total_r[24]_i_1_n_0\
    );
\total_r[25]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in9(25),
      O => \total_r[25]_i_1_n_0\
    );
\total_r[26]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in9(26),
      O => \total_r[26]_i_1_n_0\
    );
\total_r[27]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in9(27),
      O => \total_r[27]_i_1_n_0\
    );
\total_r[28]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in9(28),
      O => \total_r[28]_i_1_n_0\
    );
\total_r[29]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in9(29),
      O => \total_r[29]_i_1_n_0\
    );
\total_r[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in9(2),
      O => \total_r[2]_i_1_n_0\
    );
\total_r[30]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in9(30),
      O => \total_r[30]_i_1_n_0\
    );
\total_r[31]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFE0FFE0E0E0E0"
    )
        port map (
      I0 => clear_p,
      I1 => clr_pend_reg_n_0,
      I2 => \FSM_onehot_state_reg_n_0_[1]\,
      I3 => \total_r[31]_i_3_n_0\,
      I4 => \total_r[31]_i_4_n_0\,
      I5 => \FSM_onehot_state_reg_n_0_[3]\,
      O => total_r_0
    );
\total_r[31]_i_10\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => total_r(12),
      I1 => total_r(15),
      I2 => total_r(5),
      I3 => total_r(6),
      O => \total_r[31]_i_10_n_0\
    );
\total_r[31]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in9(31),
      O => \total_r[31]_i_2_n_0\
    );
\total_r[31]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000040000000"
    )
        port map (
      I0 => \total_r[31]_i_5_n_0\,
      I1 => total_r(17),
      I2 => total_r(18),
      I3 => total_r(29),
      I4 => total_r(31),
      I5 => \total_r[31]_i_6_n_0\,
      O => \total_r[31]_i_3_n_0\
    );
\total_r[31]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFBFFFFFFF"
    )
        port map (
      I0 => \total_r[31]_i_7_n_0\,
      I1 => total_r(1),
      I2 => total_r(2),
      I3 => total_r(13),
      I4 => total_r(14),
      I5 => \total_r[31]_i_8_n_0\,
      O => \total_r[31]_i_4_n_0\
    );
\total_r[31]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => total_r(28),
      I1 => total_r(30),
      I2 => total_r(21),
      I3 => total_r(22),
      O => \total_r[31]_i_5_n_0\
    );
\total_r[31]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF7FFF"
    )
        port map (
      I0 => total_r(7),
      I1 => total_r(4),
      I2 => total_r(0),
      I3 => total_r(3),
      I4 => \total_r[31]_i_9_n_0\,
      O => \total_r[31]_i_6_n_0\
    );
\total_r[31]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => total_r(8),
      I1 => total_r(11),
      I2 => total_r(9),
      I3 => total_r(10),
      O => \total_r[31]_i_7_n_0\
    );
\total_r[31]_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF7FFF"
    )
        port map (
      I0 => total_r(26),
      I1 => total_r(25),
      I2 => total_r(27),
      I3 => total_r(24),
      I4 => \total_r[31]_i_10_n_0\,
      O => \total_r[31]_i_8_n_0\
    );
\total_r[31]_i_9\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => total_r(16),
      I1 => total_r(19),
      I2 => total_r(20),
      I3 => total_r(23),
      O => \total_r[31]_i_9_n_0\
    );
\total_r[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in9(3),
      O => \total_r[3]_i_1_n_0\
    );
\total_r[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in9(4),
      O => \total_r[4]_i_1_n_0\
    );
\total_r[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in9(5),
      O => \total_r[5]_i_1_n_0\
    );
\total_r[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in9(6),
      O => \total_r[6]_i_1_n_0\
    );
\total_r[7]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in9(7),
      O => \total_r[7]_i_1_n_0\
    );
\total_r[8]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in9(8),
      O => \total_r[8]_i_1_n_0\
    );
\total_r[9]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in9(9),
      O => \total_r[9]_i_1_n_0\
    );
\total_r_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_r_0,
      D => \total_r[0]_i_1_n_0\,
      Q => total_r(0),
      R => \^sr\(0)
    );
\total_r_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_r_0,
      D => \total_r[10]_i_1_n_0\,
      Q => total_r(10),
      R => \^sr\(0)
    );
\total_r_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_r_0,
      D => \total_r[11]_i_1_n_0\,
      Q => total_r(11),
      R => \^sr\(0)
    );
\total_r_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_r_0,
      D => \total_r[12]_i_1_n_0\,
      Q => total_r(12),
      R => \^sr\(0)
    );
\total_r_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_r_0,
      D => \total_r[13]_i_1_n_0\,
      Q => total_r(13),
      R => \^sr\(0)
    );
\total_r_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_r_0,
      D => \total_r[14]_i_1_n_0\,
      Q => total_r(14),
      R => \^sr\(0)
    );
\total_r_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_r_0,
      D => \total_r[15]_i_1_n_0\,
      Q => total_r(15),
      R => \^sr\(0)
    );
\total_r_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_r_0,
      D => \total_r[16]_i_1_n_0\,
      Q => total_r(16),
      R => \^sr\(0)
    );
\total_r_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_r_0,
      D => \total_r[17]_i_1_n_0\,
      Q => total_r(17),
      R => \^sr\(0)
    );
\total_r_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_r_0,
      D => \total_r[18]_i_1_n_0\,
      Q => total_r(18),
      R => \^sr\(0)
    );
\total_r_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_r_0,
      D => \total_r[19]_i_1_n_0\,
      Q => total_r(19),
      R => \^sr\(0)
    );
\total_r_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_r_0,
      D => \total_r[1]_i_1_n_0\,
      Q => total_r(1),
      R => \^sr\(0)
    );
\total_r_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_r_0,
      D => \total_r[20]_i_1_n_0\,
      Q => total_r(20),
      R => \^sr\(0)
    );
\total_r_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_r_0,
      D => \total_r[21]_i_1_n_0\,
      Q => total_r(21),
      R => \^sr\(0)
    );
\total_r_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_r_0,
      D => \total_r[22]_i_1_n_0\,
      Q => total_r(22),
      R => \^sr\(0)
    );
\total_r_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_r_0,
      D => \total_r[23]_i_1_n_0\,
      Q => total_r(23),
      R => \^sr\(0)
    );
\total_r_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_r_0,
      D => \total_r[24]_i_1_n_0\,
      Q => total_r(24),
      R => \^sr\(0)
    );
\total_r_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_r_0,
      D => \total_r[25]_i_1_n_0\,
      Q => total_r(25),
      R => \^sr\(0)
    );
\total_r_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_r_0,
      D => \total_r[26]_i_1_n_0\,
      Q => total_r(26),
      R => \^sr\(0)
    );
\total_r_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_r_0,
      D => \total_r[27]_i_1_n_0\,
      Q => total_r(27),
      R => \^sr\(0)
    );
\total_r_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_r_0,
      D => \total_r[28]_i_1_n_0\,
      Q => total_r(28),
      R => \^sr\(0)
    );
\total_r_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_r_0,
      D => \total_r[29]_i_1_n_0\,
      Q => total_r(29),
      R => \^sr\(0)
    );
\total_r_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_r_0,
      D => \total_r[2]_i_1_n_0\,
      Q => total_r(2),
      R => \^sr\(0)
    );
\total_r_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_r_0,
      D => \total_r[30]_i_1_n_0\,
      Q => total_r(30),
      R => \^sr\(0)
    );
\total_r_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_r_0,
      D => \total_r[31]_i_2_n_0\,
      Q => total_r(31),
      R => \^sr\(0)
    );
\total_r_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_r_0,
      D => \total_r[3]_i_1_n_0\,
      Q => total_r(3),
      R => \^sr\(0)
    );
\total_r_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_r_0,
      D => \total_r[4]_i_1_n_0\,
      Q => total_r(4),
      R => \^sr\(0)
    );
\total_r_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_r_0,
      D => \total_r[5]_i_1_n_0\,
      Q => total_r(5),
      R => \^sr\(0)
    );
\total_r_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_r_0,
      D => \total_r[6]_i_1_n_0\,
      Q => total_r(6),
      R => \^sr\(0)
    );
\total_r_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_r_0,
      D => \total_r[7]_i_1_n_0\,
      Q => total_r(7),
      R => \^sr\(0)
    );
\total_r_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_r_0,
      D => \total_r[8]_i_1_n_0\,
      Q => total_r(8),
      R => \^sr\(0)
    );
\total_r_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_r_0,
      D => \total_r[9]_i_1_n_0\,
      Q => total_r(9),
      R => \^sr\(0)
    );
we_a_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => we_a,
      Q => we_a_reg_n_0,
      R => \^sr\(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_histo_axi is
  port (
    s_axi_arready : out STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_rvalid : out STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    s_axi_arvalid : in STD_LOGIC;
    s_axi_aclk : in STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 4 downto 0 );
    s_axi_wdata : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 4 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_wvalid : in STD_LOGIC;
    s_axi_bready : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_histo_axi;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_histo_axi is
  signal \FSM_sequential_rstate[1]_i_3_n_0\ : STD_LOGIC;
  signal \araddr_r[6]_i_1_n_0\ : STD_LOGIC;
  signal arready_r : STD_LOGIC;
  signal awready_r0 : STD_LOGIC;
  signal bvalid_r_i_1_n_0 : STD_LOGIC;
  signal clear_p : STD_LOGIC;
  signal clear_p_i_1_n_0 : STD_LOGIC;
  signal data_r : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \data_r[7]_i_2_n_0\ : STD_LOGIC;
  signal en_r4_out : STD_LOGIC;
  signal en_r_i_1_n_0 : STD_LOGIC;
  signal is_bin : STD_LOGIC;
  signal p_0_in_0 : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal p_1_in : STD_LOGIC_VECTOR ( 7 downto 4 );
  signal p_3_in : STD_LOGIC_VECTOR ( 0 to 0 );
  signal rdata_r0_in : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \rdata_r[30]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_r[31]_i_1_n_0\ : STD_LOGIC;
  signal \rdata_r[31]_i_3_n_0\ : STD_LOGIC;
  signal \rdata_r[6]_i_3_n_0\ : STD_LOGIC;
  signal \rdata_r[7]_i_2_n_0\ : STD_LOGIC;
  signal rst : STD_LOGIC;
  signal rstate : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal rvalid_r_i_1_n_0 : STD_LOGIC;
  signal \^s_axi_arready\ : STD_LOGIC;
  signal \^s_axi_awready\ : STD_LOGIC;
  signal \^s_axi_bvalid\ : STD_LOGIC;
  signal \^s_axi_rvalid\ : STD_LOGIC;
  signal s_valid_r : STD_LOGIC;
  signal s_valid_r_reg_n_0 : STD_LOGIC;
  signal u_core_n_1 : STD_LOGIC;
  signal u_core_n_2 : STD_LOGIC;
  signal u_core_n_35 : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_rstate[1]_i_3\ : label is "soft_lutpair25";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_rstate_reg[0]\ : label is "r_idle:00,r_wait:01,r_resp:11,r_lat:10";
  attribute FSM_ENCODED_STATES of \FSM_sequential_rstate_reg[1]\ : label is "r_idle:00,r_wait:01,r_resp:11,r_lat:10";
  attribute SOFT_HLUTNM of arready_r_i_1 : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \rdata_r[30]_i_2\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \rdata_r[31]_i_3\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \rdata_r[6]_i_3\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \rdata_r[7]_i_2\ : label is "soft_lutpair24";
begin
  s_axi_arready <= \^s_axi_arready\;
  s_axi_awready <= \^s_axi_awready\;
  s_axi_bvalid <= \^s_axi_bvalid\;
  s_axi_rvalid <= \^s_axi_rvalid\;
\FSM_sequential_rstate[1]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => rstate(0),
      I1 => s_axi_arvalid,
      I2 => \^s_axi_arready\,
      O => \FSM_sequential_rstate[1]_i_3_n_0\
    );
\FSM_sequential_rstate_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => u_core_n_2,
      Q => rstate(0),
      R => rst
    );
\FSM_sequential_rstate_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => u_core_n_1,
      Q => rstate(1),
      R => rst
    );
\araddr_r[6]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00100000"
    )
        port map (
      I0 => rstate(1),
      I1 => rstate(0),
      I2 => s_axi_arvalid,
      I3 => \^s_axi_arready\,
      I4 => s_axi_aresetn,
      O => \araddr_r[6]_i_1_n_0\
    );
\araddr_r_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \araddr_r[6]_i_1_n_0\,
      D => s_axi_araddr(0),
      Q => p_0_in_0(0),
      R => '0'
    );
\araddr_r_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \araddr_r[6]_i_1_n_0\,
      D => s_axi_araddr(1),
      Q => p_0_in_0(1),
      R => '0'
    );
\araddr_r_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \araddr_r[6]_i_1_n_0\,
      D => s_axi_araddr(2),
      Q => p_0_in_0(2),
      R => '0'
    );
\araddr_r_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \araddr_r[6]_i_1_n_0\,
      D => s_axi_araddr(3),
      Q => p_0_in_0(3),
      R => '0'
    );
\araddr_r_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \araddr_r[6]_i_1_n_0\,
      D => s_axi_araddr(4),
      Q => is_bin,
      R => '0'
    );
arready_r_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0004"
    )
        port map (
      I0 => \^s_axi_arready\,
      I1 => s_axi_arvalid,
      I2 => rstate(0),
      I3 => rstate(1),
      O => arready_r
    );
arready_r_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => arready_r,
      Q => \^s_axi_arready\,
      R => rst
    );
awready_r_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00040000"
    )
        port map (
      I0 => \^s_axi_bvalid\,
      I1 => s_axi_awvalid,
      I2 => s_valid_r_reg_n_0,
      I3 => \^s_axi_awready\,
      I4 => s_axi_wvalid,
      O => awready_r0
    );
awready_r_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => awready_r0,
      Q => \^s_axi_awready\,
      R => rst
    );
bvalid_r_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"55555555000C0000"
    )
        port map (
      I0 => s_axi_bready,
      I1 => s_axi_wvalid,
      I2 => \^s_axi_awready\,
      I3 => s_valid_r_reg_n_0,
      I4 => s_axi_awvalid,
      I5 => \^s_axi_bvalid\,
      O => bvalid_r_i_1_n_0
    );
bvalid_r_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => bvalid_r_i_1_n_0,
      Q => \^s_axi_bvalid\,
      R => rst
    );
clear_p_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => en_r4_out,
      I1 => s_axi_wdata(1),
      I2 => s_axi_aresetn,
      O => clear_p_i_1_n_0
    );
clear_p_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => clear_p_i_1_n_0,
      Q => clear_p,
      R => '0'
    );
\data_r[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000020"
    )
        port map (
      I0 => \data_r[7]_i_2_n_0\,
      I1 => s_axi_awaddr(0),
      I2 => s_axi_awaddr(1),
      I3 => s_axi_awaddr(2),
      I4 => s_axi_awaddr(3),
      O => s_valid_r
    );
\data_r[7]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"08"
    )
        port map (
      I0 => awready_r0,
      I1 => s_axi_wstrb(0),
      I2 => s_axi_awaddr(4),
      O => \data_r[7]_i_2_n_0\
    );
\data_r_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => s_valid_r,
      D => s_axi_wdata(0),
      Q => data_r(0),
      R => rst
    );
\data_r_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => s_valid_r,
      D => s_axi_wdata(1),
      Q => data_r(1),
      R => rst
    );
\data_r_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => s_valid_r,
      D => s_axi_wdata(2),
      Q => data_r(2),
      R => rst
    );
\data_r_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => s_valid_r,
      D => s_axi_wdata(3),
      Q => data_r(3),
      R => rst
    );
\data_r_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => s_valid_r,
      D => s_axi_wdata(4),
      Q => p_1_in(4),
      R => rst
    );
\data_r_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => s_valid_r,
      D => s_axi_wdata(5),
      Q => p_1_in(5),
      R => rst
    );
\data_r_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => s_valid_r,
      D => s_axi_wdata(6),
      Q => p_1_in(6),
      R => rst
    );
\data_r_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => s_valid_r,
      D => s_axi_wdata(7),
      Q => p_1_in(7),
      R => rst
    );
en_r_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => s_axi_wdata(0),
      I1 => en_r4_out,
      I2 => p_3_in(0),
      O => en_r_i_1_n_0
    );
en_r_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000002"
    )
        port map (
      I0 => \data_r[7]_i_2_n_0\,
      I1 => s_axi_awaddr(0),
      I2 => s_axi_awaddr(1),
      I3 => s_axi_awaddr(2),
      I4 => s_axi_awaddr(3),
      O => en_r4_out
    );
en_r_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => en_r_i_1_n_0,
      Q => p_3_in(0),
      R => rst
    );
\rdata_r[30]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00010000"
    )
        port map (
      I0 => p_0_in_0(3),
      I1 => rstate(1),
      I2 => p_0_in_0(1),
      I3 => p_0_in_0(0),
      I4 => p_0_in_0(2),
      O => \rdata_r[30]_i_2_n_0\
    );
\rdata_r[31]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2208"
    )
        port map (
      I0 => s_axi_aresetn,
      I1 => rstate(0),
      I2 => is_bin,
      I3 => rstate(1),
      O => \rdata_r[31]_i_1_n_0\
    );
\rdata_r[31]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFDF"
    )
        port map (
      I0 => p_0_in_0(0),
      I1 => p_0_in_0(2),
      I2 => p_0_in_0(1),
      I3 => p_0_in_0(3),
      I4 => rstate(1),
      O => \rdata_r[31]_i_3_n_0\
    );
\rdata_r[6]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => rstate(1),
      I1 => p_0_in_0(3),
      O => \rdata_r[6]_i_3_n_0\
    );
\rdata_r[7]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FEFF"
    )
        port map (
      I0 => rstate(1),
      I1 => p_0_in_0(3),
      I2 => p_0_in_0(2),
      I3 => p_0_in_0(1),
      O => \rdata_r[7]_i_2_n_0\
    );
\rdata_r_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_r[31]_i_1_n_0\,
      D => rdata_r0_in(0),
      Q => s_axi_rdata(0),
      R => '0'
    );
\rdata_r_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_r[31]_i_1_n_0\,
      D => rdata_r0_in(10),
      Q => s_axi_rdata(10),
      R => '0'
    );
\rdata_r_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_r[31]_i_1_n_0\,
      D => rdata_r0_in(11),
      Q => s_axi_rdata(11),
      R => '0'
    );
\rdata_r_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_r[31]_i_1_n_0\,
      D => rdata_r0_in(12),
      Q => s_axi_rdata(12),
      R => '0'
    );
\rdata_r_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_r[31]_i_1_n_0\,
      D => rdata_r0_in(13),
      Q => s_axi_rdata(13),
      R => '0'
    );
\rdata_r_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_r[31]_i_1_n_0\,
      D => rdata_r0_in(14),
      Q => s_axi_rdata(14),
      R => '0'
    );
\rdata_r_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_r[31]_i_1_n_0\,
      D => rdata_r0_in(15),
      Q => s_axi_rdata(15),
      R => '0'
    );
\rdata_r_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_r[31]_i_1_n_0\,
      D => rdata_r0_in(16),
      Q => s_axi_rdata(16),
      R => '0'
    );
\rdata_r_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_r[31]_i_1_n_0\,
      D => rdata_r0_in(17),
      Q => s_axi_rdata(17),
      R => '0'
    );
\rdata_r_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_r[31]_i_1_n_0\,
      D => rdata_r0_in(18),
      Q => s_axi_rdata(18),
      R => '0'
    );
\rdata_r_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_r[31]_i_1_n_0\,
      D => rdata_r0_in(19),
      Q => s_axi_rdata(19),
      R => '0'
    );
\rdata_r_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_r[31]_i_1_n_0\,
      D => rdata_r0_in(1),
      Q => s_axi_rdata(1),
      R => '0'
    );
\rdata_r_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_r[31]_i_1_n_0\,
      D => rdata_r0_in(20),
      Q => s_axi_rdata(20),
      R => '0'
    );
\rdata_r_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_r[31]_i_1_n_0\,
      D => rdata_r0_in(21),
      Q => s_axi_rdata(21),
      R => '0'
    );
\rdata_r_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_r[31]_i_1_n_0\,
      D => rdata_r0_in(22),
      Q => s_axi_rdata(22),
      R => '0'
    );
\rdata_r_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_r[31]_i_1_n_0\,
      D => rdata_r0_in(23),
      Q => s_axi_rdata(23),
      R => '0'
    );
\rdata_r_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_r[31]_i_1_n_0\,
      D => rdata_r0_in(24),
      Q => s_axi_rdata(24),
      R => '0'
    );
\rdata_r_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_r[31]_i_1_n_0\,
      D => rdata_r0_in(25),
      Q => s_axi_rdata(25),
      R => '0'
    );
\rdata_r_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_r[31]_i_1_n_0\,
      D => rdata_r0_in(26),
      Q => s_axi_rdata(26),
      R => '0'
    );
\rdata_r_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_r[31]_i_1_n_0\,
      D => rdata_r0_in(27),
      Q => s_axi_rdata(27),
      R => '0'
    );
\rdata_r_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_r[31]_i_1_n_0\,
      D => rdata_r0_in(28),
      Q => s_axi_rdata(28),
      R => '0'
    );
\rdata_r_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_r[31]_i_1_n_0\,
      D => rdata_r0_in(29),
      Q => s_axi_rdata(29),
      R => '0'
    );
\rdata_r_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_r[31]_i_1_n_0\,
      D => rdata_r0_in(2),
      Q => s_axi_rdata(2),
      R => '0'
    );
\rdata_r_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_r[31]_i_1_n_0\,
      D => rdata_r0_in(30),
      Q => s_axi_rdata(30),
      R => '0'
    );
\rdata_r_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_r[31]_i_1_n_0\,
      D => rdata_r0_in(31),
      Q => s_axi_rdata(31),
      R => '0'
    );
\rdata_r_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_r[31]_i_1_n_0\,
      D => rdata_r0_in(3),
      Q => s_axi_rdata(3),
      R => '0'
    );
\rdata_r_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_r[31]_i_1_n_0\,
      D => rdata_r0_in(4),
      Q => s_axi_rdata(4),
      R => '0'
    );
\rdata_r_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_r[31]_i_1_n_0\,
      D => rdata_r0_in(5),
      Q => s_axi_rdata(5),
      R => '0'
    );
\rdata_r_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_r[31]_i_1_n_0\,
      D => rdata_r0_in(6),
      Q => s_axi_rdata(6),
      R => '0'
    );
\rdata_r_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_r[31]_i_1_n_0\,
      D => rdata_r0_in(7),
      Q => s_axi_rdata(7),
      R => '0'
    );
\rdata_r_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_r[31]_i_1_n_0\,
      D => rdata_r0_in(8),
      Q => s_axi_rdata(8),
      R => '0'
    );
\rdata_r_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_r[31]_i_1_n_0\,
      D => rdata_r0_in(9),
      Q => s_axi_rdata(9),
      R => '0'
    );
rvalid_r_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"3FFF11CC"
    )
        port map (
      I0 => is_bin,
      I1 => rstate(1),
      I2 => s_axi_rready,
      I3 => rstate(0),
      I4 => \^s_axi_rvalid\,
      O => rvalid_r_i_1_n_0
    );
rvalid_r_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => rvalid_r_i_1_n_0,
      Q => \^s_axi_rvalid\,
      R => rst
    );
s_valid_r_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => u_core_n_35,
      Q => s_valid_r_reg_n_0,
      R => rst
    );
u_core: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_histo_core
     port map (
      D(31 downto 0) => rdata_r0_in(31 downto 0),
      E(0) => s_valid_r,
      \FSM_sequential_rstate_reg[1]\ => \FSM_sequential_rstate[1]_i_3_n_0\,
      Q(4) => is_bin,
      Q(3 downto 0) => p_0_in_0(3 downto 0),
      SR(0) => rst,
      \addr_a_reg[0]_0\ => s_valid_r_reg_n_0,
      \addr_a_reg[3]_0\(7 downto 4) => p_1_in(7 downto 4),
      \addr_a_reg[3]_0\(3 downto 0) => data_r(3 downto 0),
      \araddr_r_reg[6]\ => u_core_n_1,
      \araddr_r_reg[6]_0\ => u_core_n_2,
      clear_p => clear_p,
      p_3_in(0) => p_3_in(0),
      \rdata_r_reg[30]\ => \rdata_r[30]_i_2_n_0\,
      \rdata_r_reg[31]\ => \rdata_r[31]_i_3_n_0\,
      \rdata_r_reg[6]\ => \rdata_r[6]_i_3_n_0\,
      \rdata_r_reg[7]\ => \rdata_r[7]_i_2_n_0\,
      rstate(1 downto 0) => rstate(1 downto 0),
      s_axi_aclk => s_axi_aclk,
      s_axi_aresetn => s_axi_aresetn,
      s_axi_rready => s_axi_rready,
      s_valid_r_reg => u_core_n_35
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  port (
    s_axi_aclk : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 6 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 6 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "system_histo_axi_0_0,histo_axi,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "package_project";
  attribute x_core_info : string;
  attribute x_core_info of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "histo_axi,Vivado 2022.2";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  signal \<const0>\ : STD_LOGIC;
  signal \^s_axi_awready\ : STD_LOGIC;
  attribute x_interface_info : string;
  attribute x_interface_info of s_axi_aclk : signal is "xilinx.com:signal:clock:1.0 s_axi_aclk CLK";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of s_axi_aclk : signal is "XIL_INTERFACENAME s_axi_aclk, ASSOCIATED_BUSIF s_axi, ASSOCIATED_RESET s_axi_aresetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
  attribute x_interface_info of s_axi_aresetn : signal is "xilinx.com:signal:reset:1.0 s_axi_aresetn RST";
  attribute x_interface_parameter of s_axi_aresetn : signal is "XIL_INTERFACENAME s_axi_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute x_interface_info of s_axi_arready : signal is "xilinx.com:interface:aximm:1.0 s_axi ARREADY";
  attribute x_interface_info of s_axi_arvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi ARVALID";
  attribute x_interface_info of s_axi_awready : signal is "xilinx.com:interface:aximm:1.0 s_axi AWREADY";
  attribute x_interface_info of s_axi_awvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi AWVALID";
  attribute x_interface_info of s_axi_bready : signal is "xilinx.com:interface:aximm:1.0 s_axi BREADY";
  attribute x_interface_info of s_axi_bvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi BVALID";
  attribute x_interface_info of s_axi_rready : signal is "xilinx.com:interface:aximm:1.0 s_axi RREADY";
  attribute x_interface_info of s_axi_rvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi RVALID";
  attribute x_interface_info of s_axi_wready : signal is "xilinx.com:interface:aximm:1.0 s_axi WREADY";
  attribute x_interface_info of s_axi_wvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi WVALID";
  attribute x_interface_info of s_axi_araddr : signal is "xilinx.com:interface:aximm:1.0 s_axi ARADDR";
  attribute x_interface_info of s_axi_arprot : signal is "xilinx.com:interface:aximm:1.0 s_axi ARPROT";
  attribute x_interface_info of s_axi_awaddr : signal is "xilinx.com:interface:aximm:1.0 s_axi AWADDR";
  attribute x_interface_parameter of s_axi_awaddr : signal is "XIL_INTERFACENAME s_axi, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 7, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute x_interface_info of s_axi_awprot : signal is "xilinx.com:interface:aximm:1.0 s_axi AWPROT";
  attribute x_interface_info of s_axi_bresp : signal is "xilinx.com:interface:aximm:1.0 s_axi BRESP";
  attribute x_interface_info of s_axi_rdata : signal is "xilinx.com:interface:aximm:1.0 s_axi RDATA";
  attribute x_interface_info of s_axi_rresp : signal is "xilinx.com:interface:aximm:1.0 s_axi RRESP";
  attribute x_interface_info of s_axi_wdata : signal is "xilinx.com:interface:aximm:1.0 s_axi WDATA";
  attribute x_interface_info of s_axi_wstrb : signal is "xilinx.com:interface:aximm:1.0 s_axi WSTRB";
begin
  s_axi_awready <= \^s_axi_awready\;
  s_axi_bresp(1) <= \<const0>\;
  s_axi_bresp(0) <= \<const0>\;
  s_axi_rresp(1) <= \<const0>\;
  s_axi_rresp(0) <= \<const0>\;
  s_axi_wready <= \^s_axi_awready\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
U0: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_histo_axi
     port map (
      s_axi_aclk => s_axi_aclk,
      s_axi_araddr(4 downto 0) => s_axi_araddr(6 downto 2),
      s_axi_aresetn => s_axi_aresetn,
      s_axi_arready => s_axi_arready,
      s_axi_arvalid => s_axi_arvalid,
      s_axi_awaddr(4 downto 0) => s_axi_awaddr(6 downto 2),
      s_axi_awready => \^s_axi_awready\,
      s_axi_awvalid => s_axi_awvalid,
      s_axi_bready => s_axi_bready,
      s_axi_bvalid => s_axi_bvalid,
      s_axi_rdata(31 downto 0) => s_axi_rdata(31 downto 0),
      s_axi_rready => s_axi_rready,
      s_axi_rvalid => s_axi_rvalid,
      s_axi_wdata(7 downto 0) => s_axi_wdata(7 downto 0),
      s_axi_wstrb(0) => s_axi_wstrb(0),
      s_axi_wvalid => s_axi_wvalid
    );
end STRUCTURE;
