-- Copyright (C) 2023  Intel Corporation. All rights reserved.
-- Your use of Intel Corporation's design tools, logic functions 
-- and other software and tools, and any partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Intel Program License 
-- Subscription Agreement, the Intel Quartus Prime License Agreement,
-- the Intel FPGA IP License Agreement, or other applicable license
-- agreement, including, without limitation, that your use is for
-- the sole purpose of programming logic devices manufactured by
-- Intel and sold by Intel or its authorized distributors.  Please
-- refer to the applicable agreement for further details, at
-- https://fpgasoftware.intel.com/eula.

-- VENDOR "Altera"
-- PROGRAM "Quartus Prime"
-- VERSION "Version 22.1std.1 Build 917 02/14/2023 SC Lite Edition"

-- DATE "10/19/2023 13:28:19"

-- 
-- Device: Altera 5CGXFC7C7F23C8 Package FBGA484
-- 

-- 
-- This VHDL file should be used for Questa Intel FPGA (VHDL) only
-- 

LIBRARY ALTERA_LNSIM;
LIBRARY CYCLONEV;
LIBRARY IEEE;
USE ALTERA_LNSIM.ALTERA_LNSIM_COMPONENTS.ALL;
USE CYCLONEV.CYCLONEV_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	selec_mayor IS
    PORT (
	A : IN std_logic_vector(3 DOWNTO 0);
	B : IN std_logic_vector(3 DOWNTO 0);
	C : IN std_logic_vector(3 DOWNTO 0);
	Valor_mayor : BUFFER std_logic_vector(3 DOWNTO 0);
	C_mayor : BUFFER std_logic
	);
END selec_mayor;

-- Design Ports Information
-- Valor_mayor[0]	=>  Location: PIN_T18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Valor_mayor[1]	=>  Location: PIN_T19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Valor_mayor[2]	=>  Location: PIN_U16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Valor_mayor[3]	=>  Location: PIN_P16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- C_mayor	=>  Location: PIN_P17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- C[0]	=>  Location: PIN_R22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- A[0]	=>  Location: PIN_T20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- B[0]	=>  Location: PIN_R16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- A[1]	=>  Location: PIN_R15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- B[1]	=>  Location: PIN_R21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- B[3]	=>  Location: PIN_T22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- A[3]	=>  Location: PIN_T15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- A[2]	=>  Location: PIN_P19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- B[2]	=>  Location: PIN_R17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- C[1]	=>  Location: PIN_P22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- C[3]	=>  Location: PIN_P18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- C[2]	=>  Location: PIN_T17,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF selec_mayor IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_A : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_B : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_C : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_Valor_mayor : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_C_mayor : std_logic;
SIGNAL \~QUARTUS_CREATED_GND~I_combout\ : std_logic;
SIGNAL \B[2]~input_o\ : std_logic;
SIGNAL \B[3]~input_o\ : std_logic;
SIGNAL \A[3]~input_o\ : std_logic;
SIGNAL \A[2]~input_o\ : std_logic;
SIGNAL \ABx[2]~1_combout\ : std_logic;
SIGNAL \ABx[3]~0_combout\ : std_logic;
SIGNAL \C[2]~input_o\ : std_logic;
SIGNAL \C[3]~input_o\ : std_logic;
SIGNAL \LessThan1~1_combout\ : std_logic;
SIGNAL \LessThan1~2_combout\ : std_logic;
SIGNAL \C[0]~input_o\ : std_logic;
SIGNAL \C[1]~input_o\ : std_logic;
SIGNAL \A[1]~input_o\ : std_logic;
SIGNAL \LessThan0~1_combout\ : std_logic;
SIGNAL \LessThan0~0_combout\ : std_logic;
SIGNAL \B[1]~input_o\ : std_logic;
SIGNAL \ABx[1]~2_combout\ : std_logic;
SIGNAL \A[0]~input_o\ : std_logic;
SIGNAL \B[0]~input_o\ : std_logic;
SIGNAL \ABx[0]~3_combout\ : std_logic;
SIGNAL \LessThan1~0_combout\ : std_logic;
SIGNAL \Z~0_combout\ : std_logic;
SIGNAL \Z~3_combout\ : std_logic;
SIGNAL \Z~1_combout\ : std_logic;
SIGNAL \Z~2_combout\ : std_logic;
SIGNAL \LessThan1~3_combout\ : std_logic;
SIGNAL \ALT_INV_A[1]~input_o\ : std_logic;
SIGNAL \ALT_INV_B[3]~input_o\ : std_logic;
SIGNAL \ALT_INV_B[1]~input_o\ : std_logic;
SIGNAL \ALT_INV_A[3]~input_o\ : std_logic;
SIGNAL \ALT_INV_A[2]~input_o\ : std_logic;
SIGNAL \ALT_INV_B[2]~input_o\ : std_logic;
SIGNAL \ALT_INV_C[1]~input_o\ : std_logic;
SIGNAL \ALT_INV_C[3]~input_o\ : std_logic;
SIGNAL \ALT_INV_C[2]~input_o\ : std_logic;
SIGNAL \ALT_INV_B[0]~input_o\ : std_logic;
SIGNAL \ALT_INV_A[0]~input_o\ : std_logic;
SIGNAL \ALT_INV_C[0]~input_o\ : std_logic;
SIGNAL \ALT_INV_ABx[0]~3_combout\ : std_logic;
SIGNAL \ALT_INV_ABx[1]~2_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan1~2_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan1~1_combout\ : std_logic;
SIGNAL \ALT_INV_ABx[2]~1_combout\ : std_logic;
SIGNAL \ALT_INV_ABx[3]~0_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan1~0_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~1_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~0_combout\ : std_logic;

BEGIN

ww_A <= A;
ww_B <= B;
ww_C <= C;
Valor_mayor <= ww_Valor_mayor;
C_mayor <= ww_C_mayor;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
\ALT_INV_A[1]~input_o\ <= NOT \A[1]~input_o\;
\ALT_INV_B[3]~input_o\ <= NOT \B[3]~input_o\;
\ALT_INV_B[1]~input_o\ <= NOT \B[1]~input_o\;
\ALT_INV_A[3]~input_o\ <= NOT \A[3]~input_o\;
\ALT_INV_A[2]~input_o\ <= NOT \A[2]~input_o\;
\ALT_INV_B[2]~input_o\ <= NOT \B[2]~input_o\;
\ALT_INV_C[1]~input_o\ <= NOT \C[1]~input_o\;
\ALT_INV_C[3]~input_o\ <= NOT \C[3]~input_o\;
\ALT_INV_C[2]~input_o\ <= NOT \C[2]~input_o\;
\ALT_INV_B[0]~input_o\ <= NOT \B[0]~input_o\;
\ALT_INV_A[0]~input_o\ <= NOT \A[0]~input_o\;
\ALT_INV_C[0]~input_o\ <= NOT \C[0]~input_o\;
\ALT_INV_ABx[0]~3_combout\ <= NOT \ABx[0]~3_combout\;
\ALT_INV_ABx[1]~2_combout\ <= NOT \ABx[1]~2_combout\;
\ALT_INV_LessThan1~2_combout\ <= NOT \LessThan1~2_combout\;
\ALT_INV_LessThan1~1_combout\ <= NOT \LessThan1~1_combout\;
\ALT_INV_ABx[2]~1_combout\ <= NOT \ABx[2]~1_combout\;
\ALT_INV_ABx[3]~0_combout\ <= NOT \ABx[3]~0_combout\;
\ALT_INV_LessThan1~0_combout\ <= NOT \LessThan1~0_combout\;
\ALT_INV_LessThan0~1_combout\ <= NOT \LessThan0~1_combout\;
\ALT_INV_LessThan0~0_combout\ <= NOT \LessThan0~0_combout\;

-- Location: IOOBUF_X89_Y4_N45
\Valor_mayor[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Z~0_combout\,
	devoe => ww_devoe,
	o => ww_Valor_mayor(0));

-- Location: IOOBUF_X89_Y4_N79
\Valor_mayor[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Z~3_combout\,
	devoe => ww_devoe,
	o => ww_Valor_mayor(1));

-- Location: IOOBUF_X72_Y0_N19
\Valor_mayor[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Z~1_combout\,
	devoe => ww_devoe,
	o => ww_Valor_mayor(2));

-- Location: IOOBUF_X89_Y9_N5
\Valor_mayor[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Z~2_combout\,
	devoe => ww_devoe,
	o => ww_Valor_mayor(3));

-- Location: IOOBUF_X89_Y9_N22
\C_mayor~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \LessThan1~3_combout\,
	devoe => ww_devoe,
	o => ww_C_mayor);

-- Location: IOIBUF_X89_Y8_N21
\B[2]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_B(2),
	o => \B[2]~input_o\);

-- Location: IOIBUF_X89_Y6_N38
\B[3]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_B(3),
	o => \B[3]~input_o\);

-- Location: IOIBUF_X89_Y6_N4
\A[3]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_A(3),
	o => \A[3]~input_o\);

-- Location: IOIBUF_X89_Y9_N38
\A[2]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_A(2),
	o => \A[2]~input_o\);

-- Location: LABCELL_X88_Y6_N48
\ABx[2]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ABx[2]~1_combout\ = ( \A[2]~input_o\ & ( (!\B[2]~input_o\ & (\B[3]~input_o\ & !\A[3]~input_o\)) ) ) # ( !\A[2]~input_o\ & ( (!\B[2]~input_o\) # ((!\B[3]~input_o\ & \A[3]~input_o\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010111010101110101011101010111000100000001000000010000000100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_B[2]~input_o\,
	datab => \ALT_INV_B[3]~input_o\,
	datac => \ALT_INV_A[3]~input_o\,
	dataf => \ALT_INV_A[2]~input_o\,
	combout => \ABx[2]~1_combout\);

-- Location: LABCELL_X88_Y6_N15
\ABx[3]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ABx[3]~0_combout\ = ( !\B[3]~input_o\ & ( !\A[3]~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101010101010101010101010101000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_A[3]~input_o\,
	dataf => \ALT_INV_B[3]~input_o\,
	combout => \ABx[3]~0_combout\);

-- Location: IOIBUF_X89_Y4_N61
\C[2]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_C(2),
	o => \C[2]~input_o\);

-- Location: IOIBUF_X89_Y9_N55
\C[3]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_C(3),
	o => \C[3]~input_o\);

-- Location: LABCELL_X88_Y6_N57
\LessThan1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan1~1_combout\ = ( \C[3]~input_o\ & ( (!\ABx[3]~0_combout\ & (!\ABx[2]~1_combout\ $ (!\C[2]~input_o\))) ) ) # ( !\C[3]~input_o\ & ( (\ABx[3]~0_combout\ & (!\ABx[2]~1_combout\ $ (!\C[2]~input_o\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010100001010000001010000101001010000101000000101000010100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_ABx[2]~1_combout\,
	datac => \ALT_INV_ABx[3]~0_combout\,
	datad => \ALT_INV_C[2]~input_o\,
	dataf => \ALT_INV_C[3]~input_o\,
	combout => \LessThan1~1_combout\);

-- Location: LABCELL_X88_Y6_N0
\LessThan1~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan1~2_combout\ = ( \C[3]~input_o\ & ( ((\C[2]~input_o\ & \ABx[2]~1_combout\)) # (\ABx[3]~0_combout\) ) ) # ( !\C[3]~input_o\ & ( (\C[2]~input_o\ & (\ABx[3]~0_combout\ & \ABx[2]~1_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000100000001000000010000000100110111001101110011011100110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_C[2]~input_o\,
	datab => \ALT_INV_ABx[3]~0_combout\,
	datac => \ALT_INV_ABx[2]~1_combout\,
	dataf => \ALT_INV_C[3]~input_o\,
	combout => \LessThan1~2_combout\);

-- Location: IOIBUF_X89_Y6_N55
\C[0]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_C(0),
	o => \C[0]~input_o\);

-- Location: IOIBUF_X89_Y8_N55
\C[1]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_C(1),
	o => \C[1]~input_o\);

-- Location: IOIBUF_X89_Y6_N21
\A[1]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_A(1),
	o => \A[1]~input_o\);

-- Location: LABCELL_X88_Y6_N33
\LessThan0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~1_combout\ = ( \A[3]~input_o\ & ( (\B[2]~input_o\ & (\B[3]~input_o\ & !\A[2]~input_o\)) ) ) # ( !\A[3]~input_o\ & ( ((\B[2]~input_o\ & !\A[2]~input_o\)) # (\B[3]~input_o\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0111001101110011011100110111001100010000000100000001000000010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_B[2]~input_o\,
	datab => \ALT_INV_B[3]~input_o\,
	datac => \ALT_INV_A[2]~input_o\,
	dataf => \ALT_INV_A[3]~input_o\,
	combout => \LessThan0~1_combout\);

-- Location: LABCELL_X88_Y6_N30
\LessThan0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~0_combout\ = ( \A[2]~input_o\ & ( (\B[2]~input_o\ & (!\B[3]~input_o\ $ (\A[3]~input_o\))) ) ) # ( !\A[2]~input_o\ & ( (!\B[2]~input_o\ & (!\B[3]~input_o\ $ (\A[3]~input_o\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000001010000010100000101000001001000001010000010100000101000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_B[2]~input_o\,
	datab => \ALT_INV_B[3]~input_o\,
	datac => \ALT_INV_A[3]~input_o\,
	dataf => \ALT_INV_A[2]~input_o\,
	combout => \LessThan0~0_combout\);

-- Location: IOIBUF_X89_Y8_N38
\B[1]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_B(1),
	o => \B[1]~input_o\);

-- Location: LABCELL_X88_Y6_N36
\ABx[1]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \ABx[1]~2_combout\ = ( \B[1]~input_o\ & ( (!\A[1]~input_o\ & (!\LessThan0~1_combout\ & !\LessThan0~0_combout\)) ) ) # ( !\B[1]~input_o\ & ( (!\A[1]~input_o\) # (\LessThan0~1_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100111111001111110011111100111111000000000000001100000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_A[1]~input_o\,
	datac => \ALT_INV_LessThan0~1_combout\,
	datad => \ALT_INV_LessThan0~0_combout\,
	dataf => \ALT_INV_B[1]~input_o\,
	combout => \ABx[1]~2_combout\);

-- Location: IOIBUF_X89_Y4_N95
\A[0]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_A(0),
	o => \A[0]~input_o\);

-- Location: IOIBUF_X89_Y8_N4
\B[0]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_B(0),
	o => \B[0]~input_o\);

-- Location: LABCELL_X88_Y6_N24
\ABx[0]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \ABx[0]~3_combout\ = ( \LessThan0~0_combout\ & ( \B[1]~input_o\ & ( (!\B[0]~input_o\ & ((!\A[0]~input_o\) # ((!\A[1]~input_o\) # (\LessThan0~1_combout\)))) ) ) ) # ( !\LessThan0~0_combout\ & ( \B[1]~input_o\ & ( (!\LessThan0~1_combout\ & 
-- (!\A[0]~input_o\)) # (\LessThan0~1_combout\ & ((!\B[0]~input_o\))) ) ) ) # ( \LessThan0~0_combout\ & ( !\B[1]~input_o\ & ( (!\LessThan0~1_combout\ & (!\A[0]~input_o\ & ((!\B[0]~input_o\) # (\A[1]~input_o\)))) # (\LessThan0~1_combout\ & 
-- (((!\B[0]~input_o\)))) ) ) ) # ( !\LessThan0~0_combout\ & ( !\B[1]~input_o\ & ( (!\LessThan0~1_combout\ & (!\A[0]~input_o\)) # (\LessThan0~1_combout\ & ((!\B[0]~input_o\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010111110100000101011110010000010101111101000001110111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_A[0]~input_o\,
	datab => \ALT_INV_A[1]~input_o\,
	datac => \ALT_INV_LessThan0~1_combout\,
	datad => \ALT_INV_B[0]~input_o\,
	datae => \ALT_INV_LessThan0~0_combout\,
	dataf => \ALT_INV_B[1]~input_o\,
	combout => \ABx[0]~3_combout\);

-- Location: LABCELL_X88_Y6_N39
\LessThan1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan1~0_combout\ = ( \ABx[0]~3_combout\ & ( (!\C[0]~input_o\ & (\C[1]~input_o\ & \ABx[1]~2_combout\)) # (\C[0]~input_o\ & ((\ABx[1]~2_combout\) # (\C[1]~input_o\))) ) ) # ( !\ABx[0]~3_combout\ & ( (\C[1]~input_o\ & \ABx[1]~2_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111100000101010111110000010101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_C[0]~input_o\,
	datac => \ALT_INV_C[1]~input_o\,
	datad => \ALT_INV_ABx[1]~2_combout\,
	dataf => \ALT_INV_ABx[0]~3_combout\,
	combout => \LessThan1~0_combout\);

-- Location: LABCELL_X88_Y6_N6
\Z~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Z~0_combout\ = ( \ABx[0]~3_combout\ & ( (\C[0]~input_o\ & (((\LessThan1~1_combout\ & \LessThan1~0_combout\)) # (\LessThan1~2_combout\))) ) ) # ( !\ABx[0]~3_combout\ & ( ((!\LessThan1~2_combout\ & ((!\LessThan1~1_combout\) # (!\LessThan1~0_combout\)))) # 
-- (\C[0]~input_o\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100111110001111110011111000111100000011000001110000001100000111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan1~1_combout\,
	datab => \ALT_INV_LessThan1~2_combout\,
	datac => \ALT_INV_C[0]~input_o\,
	datad => \ALT_INV_LessThan1~0_combout\,
	dataf => \ALT_INV_ABx[0]~3_combout\,
	combout => \Z~0_combout\);

-- Location: LABCELL_X88_Y6_N9
\Z~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \Z~3_combout\ = ( \C[1]~input_o\ & ( ((!\ABx[1]~2_combout\) # (\LessThan1~2_combout\)) # (\LessThan1~1_combout\) ) ) # ( !\C[1]~input_o\ & ( (!\LessThan1~2_combout\ & !\ABx[1]~2_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110000000000110011000000000011111111011101111111111101110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan1~1_combout\,
	datab => \ALT_INV_LessThan1~2_combout\,
	datad => \ALT_INV_ABx[1]~2_combout\,
	dataf => \ALT_INV_C[1]~input_o\,
	combout => \Z~3_combout\);

-- Location: LABCELL_X88_Y6_N3
\Z~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Z~1_combout\ = ( \C[3]~input_o\ & ( ((!\ABx[3]~0_combout\ & !\ABx[2]~1_combout\)) # (\C[2]~input_o\) ) ) # ( !\C[3]~input_o\ & ( (!\ABx[2]~1_combout\) # ((\C[2]~input_o\ & \ABx[3]~0_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000111110001111100011111000111010101110101011101010111010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_C[2]~input_o\,
	datab => \ALT_INV_ABx[3]~0_combout\,
	datac => \ALT_INV_ABx[2]~1_combout\,
	dataf => \ALT_INV_C[3]~input_o\,
	combout => \Z~1_combout\);

-- Location: LABCELL_X88_Y6_N42
\Z~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Z~2_combout\ = ( \C[3]~input_o\ ) # ( !\C[3]~input_o\ & ( !\ABx[3]~0_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011001100110011001100110011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_ABx[3]~0_combout\,
	dataf => \ALT_INV_C[3]~input_o\,
	combout => \Z~2_combout\);

-- Location: LABCELL_X88_Y6_N18
\LessThan1~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan1~3_combout\ = ( \LessThan1~1_combout\ & ( \LessThan1~2_combout\ ) ) # ( !\LessThan1~1_combout\ & ( \LessThan1~2_combout\ ) ) # ( \LessThan1~1_combout\ & ( !\LessThan1~2_combout\ & ( \LessThan1~0_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100110011001111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_LessThan1~0_combout\,
	datae => \ALT_INV_LessThan1~1_combout\,
	dataf => \ALT_INV_LessThan1~2_combout\,
	combout => \LessThan1~3_combout\);

-- Location: LABCELL_X12_Y57_N0
\~QUARTUS_CREATED_GND~I\ : cyclonev_lcell_comb
-- Equation(s):

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
;
END structure;


