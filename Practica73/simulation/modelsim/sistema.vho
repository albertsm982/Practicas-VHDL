-- Copyright (C) 1991-2013 Altera Corporation
-- Your use of Altera Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Altera Program License 
-- Subscription Agreement, Altera MegaCore Function License 
-- Agreement, or other applicable license agreement, including, 
-- without limitation, that your use is for the sole purpose of 
-- programming logic devices manufactured by Altera and sold by 
-- Altera or its authorized distributors.  Please refer to the 
-- applicable agreement for further details.

-- VENDOR "Altera"
-- PROGRAM "Quartus II 64-Bit"
-- VERSION "Version 13.0.1 Build 232 06/12/2013 Service Pack 1 SJ Web Edition"

-- DATE "11/07/2023 01:02:50"

-- 
-- Device: Altera EP4CGX15BF14C6 Package FBGA169
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY ALTERA;
LIBRARY CYCLONEIV;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE CYCLONEIV.CYCLONEIV_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	sistema IS
    PORT (
	A : IN std_logic;
	Permiso : IN std_logic;
	Avance_Retroceso : IN std_logic;
	ResetExterno : IN std_logic;
	Ok_posicion : OUT std_logic;
	Q : BUFFER std_logic_vector(3 DOWNTO 0)
	);
END sistema;

-- Design Ports Information
-- Ok_posicion	=>  Location: PIN_L7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Q[0]	=>  Location: PIN_N9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Q[1]	=>  Location: PIN_K9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Q[2]	=>  Location: PIN_N8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Q[3]	=>  Location: PIN_K8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ResetExterno	=>  Location: PIN_J6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- A	=>  Location: PIN_J7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Avance_Retroceso	=>  Location: PIN_L9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Permiso	=>  Location: PIN_M9,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF sistema IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_A : std_logic;
SIGNAL ww_Permiso : std_logic;
SIGNAL ww_Avance_Retroceso : std_logic;
SIGNAL ww_ResetExterno : std_logic;
SIGNAL ww_Ok_posicion : std_logic;
SIGNAL ww_Q : std_logic_vector(3 DOWNTO 0);
SIGNAL \ResetExterno~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \A~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \Q~2_combout\ : std_logic;
SIGNAL \vueltas[3]~2_combout\ : std_logic;
SIGNAL \vueltas~5_combout\ : std_logic;
SIGNAL \vueltas[2]~7_combout\ : std_logic;
SIGNAL \Ok_posicion~output_o\ : std_logic;
SIGNAL \Q[0]~output_o\ : std_logic;
SIGNAL \Q[1]~output_o\ : std_logic;
SIGNAL \Q[2]~output_o\ : std_logic;
SIGNAL \Q[3]~output_o\ : std_logic;
SIGNAL \A~input_o\ : std_logic;
SIGNAL \A~inputclkctrl_outclk\ : std_logic;
SIGNAL \Equal2~1_combout\ : std_logic;
SIGNAL \Avance_Retroceso~input_o\ : std_logic;
SIGNAL \Q~0_combout\ : std_logic;
SIGNAL \ResetExterno~input_o\ : std_logic;
SIGNAL \ResetExterno~inputclkctrl_outclk\ : std_logic;
SIGNAL \Permiso~input_o\ : std_logic;
SIGNAL \Q[0]~reg0_q\ : std_logic;
SIGNAL \Q~3_combout\ : std_logic;
SIGNAL \Q[2]~reg0_q\ : std_logic;
SIGNAL \Q~4_combout\ : std_logic;
SIGNAL \Q~5_combout\ : std_logic;
SIGNAL \Q[3]~reg0_q\ : std_logic;
SIGNAL \LessThan0~0_combout\ : std_logic;
SIGNAL \pulsos~1_combout\ : std_logic;
SIGNAL \pulsos~3_combout\ : std_logic;
SIGNAL \pulsos[2]~0_combout\ : std_logic;
SIGNAL \pulsos~4_combout\ : std_logic;
SIGNAL \Equal2~0_combout\ : std_logic;
SIGNAL \Add5~0_combout\ : std_logic;
SIGNAL \pulsos~2_combout\ : std_logic;
SIGNAL \vueltas~9_combout\ : std_logic;
SIGNAL \vueltas[0]~0_combout\ : std_logic;
SIGNAL \vueltas~10_combout\ : std_logic;
SIGNAL \vueltas[3]~3_combout\ : std_logic;
SIGNAL \vueltas[1]~6_combout\ : std_logic;
SIGNAL \vueltas[2]~8_combout\ : std_logic;
SIGNAL \vueltas[3]~1_combout\ : std_logic;
SIGNAL \vueltas[3]~4_combout\ : std_logic;
SIGNAL \Ok_posicion~0_combout\ : std_logic;
SIGNAL \Ok_posicion~1_combout\ : std_logic;
SIGNAL \Ok_posicion~reg0_q\ : std_logic;
SIGNAL \Q~1_combout\ : std_logic;
SIGNAL \Q[1]~reg0_q\ : std_logic;
SIGNAL vueltas : std_logic_vector(3 DOWNTO 0);
SIGNAL pulsos : std_logic_vector(2 DOWNTO 0);
SIGNAL \ALT_INV_ResetExterno~inputclkctrl_outclk\ : std_logic;

BEGIN

ww_A <= A;
ww_Permiso <= Permiso;
ww_Avance_Retroceso <= Avance_Retroceso;
ww_ResetExterno <= ResetExterno;
Ok_posicion <= ww_Ok_posicion;
Q <= ww_Q;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\ResetExterno~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \ResetExterno~input_o\);

\A~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \A~input_o\);
\ALT_INV_ResetExterno~inputclkctrl_outclk\ <= NOT \ResetExterno~inputclkctrl_outclk\;

-- Location: LCCOMB_X23_Y1_N12
\Q~2\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Q~2_combout\ = (\Avance_Retroceso~input_o\ & (\Q[0]~reg0_q\ & \Q[1]~reg0_q\)) # (!\Avance_Retroceso~input_o\ & ((\Q[0]~reg0_q\) # (\Q[1]~reg0_q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Avance_Retroceso~input_o\,
	datac => \Q[0]~reg0_q\,
	datad => \Q[1]~reg0_q\,
	combout => \Q~2_combout\);

-- Location: LCCOMB_X24_Y1_N26
\vueltas[3]~2\ : cycloneiv_lcell_comb
-- Equation(s):
-- \vueltas[3]~2_combout\ = ((pulsos(0) & (pulsos(1) & !pulsos(2)))) # (!\Avance_Retroceso~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010111010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Avance_Retroceso~input_o\,
	datab => pulsos(0),
	datac => pulsos(1),
	datad => pulsos(2),
	combout => \vueltas[3]~2_combout\);

-- Location: LCCOMB_X24_Y1_N12
\vueltas~5\ : cycloneiv_lcell_comb
-- Equation(s):
-- \vueltas~5_combout\ = \Avance_Retroceso~input_o\ $ (vueltas(1) $ (vueltas(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001100101100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Avance_Retroceso~input_o\,
	datab => vueltas(1),
	datad => vueltas(0),
	combout => \vueltas~5_combout\);

-- Location: LCCOMB_X24_Y1_N6
\vueltas[2]~7\ : cycloneiv_lcell_comb
-- Equation(s):
-- \vueltas[2]~7_combout\ = (\Avance_Retroceso~input_o\ & (vueltas(1) & vueltas(0))) # (!\Avance_Retroceso~input_o\ & (!vueltas(1) & !vueltas(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100000010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Avance_Retroceso~input_o\,
	datab => vueltas(1),
	datad => vueltas(0),
	combout => \vueltas[2]~7_combout\);

-- Location: IOOBUF_X14_Y0_N2
\Ok_posicion~output\ : cycloneiv_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Ok_posicion~reg0_q\,
	devoe => ww_devoe,
	o => \Ok_posicion~output_o\);

-- Location: IOOBUF_X20_Y0_N2
\Q[0]~output\ : cycloneiv_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Q[0]~reg0_q\,
	devoe => ww_devoe,
	o => \Q[0]~output_o\);

-- Location: IOOBUF_X22_Y0_N2
\Q[1]~output\ : cycloneiv_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Q[1]~reg0_q\,
	devoe => ww_devoe,
	o => \Q[1]~output_o\);

-- Location: IOOBUF_X20_Y0_N9
\Q[2]~output\ : cycloneiv_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Q[2]~reg0_q\,
	devoe => ww_devoe,
	o => \Q[2]~output_o\);

-- Location: IOOBUF_X22_Y0_N9
\Q[3]~output\ : cycloneiv_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Q[3]~reg0_q\,
	devoe => ww_devoe,
	o => \Q[3]~output_o\);

-- Location: IOIBUF_X16_Y0_N15
\A~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_A,
	o => \A~input_o\);

-- Location: CLKCTRL_G17
\A~inputclkctrl\ : cycloneiv_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \A~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \A~inputclkctrl_outclk\);

-- Location: LCCOMB_X24_Y1_N28
\Equal2~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Equal2~1_combout\ = (!pulsos(1) & !pulsos(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => pulsos(1),
	datad => pulsos(2),
	combout => \Equal2~1_combout\);

-- Location: IOIBUF_X24_Y0_N8
\Avance_Retroceso~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Avance_Retroceso,
	o => \Avance_Retroceso~input_o\);

-- Location: LCCOMB_X23_Y1_N8
\Q~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Q~0_combout\ = (!\Q[0]~reg0_q\ & ((\Avance_Retroceso~input_o\) # (\LessThan0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Avance_Retroceso~input_o\,
	datac => \Q[0]~reg0_q\,
	datad => \LessThan0~0_combout\,
	combout => \Q~0_combout\);

-- Location: IOIBUF_X16_Y0_N22
\ResetExterno~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ResetExterno,
	o => \ResetExterno~input_o\);

-- Location: CLKCTRL_G19
\ResetExterno~inputclkctrl\ : cycloneiv_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \ResetExterno~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \ResetExterno~inputclkctrl_outclk\);

-- Location: IOIBUF_X24_Y0_N1
\Permiso~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Permiso,
	o => \Permiso~input_o\);

-- Location: FF_X23_Y1_N9
\Q[0]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \A~inputclkctrl_outclk\,
	d => \Q~0_combout\,
	clrn => \ALT_INV_ResetExterno~inputclkctrl_outclk\,
	ena => \Permiso~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Q[0]~reg0_q\);

-- Location: LCCOMB_X23_Y1_N28
\Q~3\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Q~3_combout\ = (\Avance_Retroceso~input_o\ & (\Q~2_combout\ $ ((\Q[2]~reg0_q\)))) # (!\Avance_Retroceso~input_o\ & (\LessThan0~0_combout\ & (\Q~2_combout\ $ (!\Q[2]~reg0_q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100101001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Q~2_combout\,
	datab => \Avance_Retroceso~input_o\,
	datac => \Q[2]~reg0_q\,
	datad => \LessThan0~0_combout\,
	combout => \Q~3_combout\);

-- Location: FF_X23_Y1_N29
\Q[2]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \A~inputclkctrl_outclk\,
	d => \Q~3_combout\,
	clrn => \ALT_INV_ResetExterno~inputclkctrl_outclk\,
	ena => \Permiso~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Q[2]~reg0_q\);

-- Location: LCCOMB_X23_Y1_N22
\Q~4\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Q~4_combout\ = (\Q[1]~reg0_q\ & ((\Q[2]~reg0_q\) # (!\Q[0]~reg0_q\))) # (!\Q[1]~reg0_q\ & (!\Q[0]~reg0_q\ & \Q[2]~reg0_q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101100100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Q[1]~reg0_q\,
	datab => \Q[0]~reg0_q\,
	datad => \Q[2]~reg0_q\,
	combout => \Q~4_combout\);

-- Location: LCCOMB_X23_Y1_N14
\Q~5\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Q~5_combout\ = (\Q[0]~reg0_q\ & (\Q[3]~reg0_q\ $ (((\Avance_Retroceso~input_o\ & \Q~4_combout\))))) # (!\Q[0]~reg0_q\ & (\Q[3]~reg0_q\ & ((\Avance_Retroceso~input_o\) # (\Q~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100011100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Q[0]~reg0_q\,
	datab => \Avance_Retroceso~input_o\,
	datac => \Q[3]~reg0_q\,
	datad => \Q~4_combout\,
	combout => \Q~5_combout\);

-- Location: FF_X23_Y1_N15
\Q[3]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \A~inputclkctrl_outclk\,
	d => \Q~5_combout\,
	clrn => \ALT_INV_ResetExterno~inputclkctrl_outclk\,
	ena => \Permiso~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Q[3]~reg0_q\);

-- Location: LCCOMB_X23_Y1_N10
\LessThan0~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan0~0_combout\ = (\Q[1]~reg0_q\) # ((\Q[3]~reg0_q\) # ((\Q[0]~reg0_q\) # (\Q[2]~reg0_q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Q[1]~reg0_q\,
	datab => \Q[3]~reg0_q\,
	datac => \Q[0]~reg0_q\,
	datad => \Q[2]~reg0_q\,
	combout => \LessThan0~0_combout\);

-- Location: LCCOMB_X24_Y1_N2
\pulsos~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \pulsos~1_combout\ = (!pulsos(0) & ((\Avance_Retroceso~input_o\) # ((!\LessThan0~0_combout\) # (!\Equal2~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Avance_Retroceso~input_o\,
	datab => \Equal2~1_combout\,
	datac => pulsos(0),
	datad => \LessThan0~0_combout\,
	combout => \pulsos~1_combout\);

-- Location: FF_X24_Y1_N3
\pulsos[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \A~inputclkctrl_outclk\,
	d => \pulsos~1_combout\,
	clrn => \ALT_INV_ResetExterno~inputclkctrl_outclk\,
	ena => \Permiso~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => pulsos(0));

-- Location: LCCOMB_X24_Y1_N16
\pulsos~3\ : cycloneiv_lcell_comb
-- Equation(s):
-- \pulsos~3_combout\ = pulsos(2) $ (pulsos(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => pulsos(2),
	datad => pulsos(0),
	combout => \pulsos~3_combout\);

-- Location: LCCOMB_X24_Y1_N20
\pulsos[2]~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \pulsos[2]~0_combout\ = (pulsos(1) & (pulsos(2))) # (!pulsos(1) & ((!\pulsos~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => pulsos(1),
	datac => pulsos(2),
	datad => \pulsos~3_combout\,
	combout => \pulsos[2]~0_combout\);

-- Location: LCCOMB_X24_Y1_N14
\pulsos~4\ : cycloneiv_lcell_comb
-- Equation(s):
-- \pulsos~4_combout\ = (pulsos(2) & ((!pulsos(1)) # (!pulsos(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => pulsos(0),
	datac => pulsos(1),
	datad => pulsos(2),
	combout => \pulsos~4_combout\);

-- Location: FF_X24_Y1_N21
\pulsos[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \A~inputclkctrl_outclk\,
	d => \pulsos[2]~0_combout\,
	asdata => \pulsos~4_combout\,
	clrn => \ALT_INV_ResetExterno~inputclkctrl_outclk\,
	sload => \Avance_Retroceso~input_o\,
	ena => \Permiso~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => pulsos(2));

-- Location: LCCOMB_X24_Y1_N4
\Equal2~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Equal2~0_combout\ = (pulsos(2)) # ((pulsos(1)) # (pulsos(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => pulsos(2),
	datac => pulsos(1),
	datad => pulsos(0),
	combout => \Equal2~0_combout\);

-- Location: LCCOMB_X24_Y1_N22
\Add5~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Add5~0_combout\ = pulsos(1) $ (pulsos(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => pulsos(1),
	datad => pulsos(0),
	combout => \Add5~0_combout\);

-- Location: LCCOMB_X24_Y1_N8
\pulsos~2\ : cycloneiv_lcell_comb
-- Equation(s):
-- \pulsos~2_combout\ = (\Avance_Retroceso~input_o\ & (((\Add5~0_combout\)))) # (!\Avance_Retroceso~input_o\ & (!\Add5~0_combout\ & ((\Equal2~0_combout\) # (!\LessThan0~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010010100101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Avance_Retroceso~input_o\,
	datab => \Equal2~0_combout\,
	datac => \Add5~0_combout\,
	datad => \LessThan0~0_combout\,
	combout => \pulsos~2_combout\);

-- Location: FF_X24_Y1_N9
\pulsos[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \A~inputclkctrl_outclk\,
	d => \pulsos~2_combout\,
	clrn => \ALT_INV_ResetExterno~inputclkctrl_outclk\,
	ena => \Permiso~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => pulsos(1));

-- Location: LCCOMB_X23_Y1_N16
\vueltas~9\ : cycloneiv_lcell_comb
-- Equation(s):
-- \vueltas~9_combout\ = vueltas(0) $ (((pulsos(0)) # ((pulsos(1)) # (pulsos(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => pulsos(0),
	datab => pulsos(1),
	datac => pulsos(2),
	datad => vueltas(0),
	combout => \vueltas~9_combout\);

-- Location: LCCOMB_X23_Y1_N24
\vueltas[0]~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \vueltas[0]~0_combout\ = (\LessThan0~0_combout\ & ((!\vueltas~9_combout\))) # (!\LessThan0~0_combout\ & (vueltas(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LessThan0~0_combout\,
	datac => vueltas(0),
	datad => \vueltas~9_combout\,
	combout => \vueltas[0]~0_combout\);

-- Location: LCCOMB_X23_Y1_N30
\vueltas~10\ : cycloneiv_lcell_comb
-- Equation(s):
-- \vueltas~10_combout\ = vueltas(0) $ (((!pulsos(2) & (pulsos(1) & pulsos(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => pulsos(2),
	datab => vueltas(0),
	datac => pulsos(1),
	datad => pulsos(0),
	combout => \vueltas~10_combout\);

-- Location: FF_X23_Y1_N25
\vueltas[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \A~inputclkctrl_outclk\,
	d => \vueltas[0]~0_combout\,
	asdata => \vueltas~10_combout\,
	clrn => \ALT_INV_ResetExterno~inputclkctrl_outclk\,
	sload => \Avance_Retroceso~input_o\,
	ena => \Permiso~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => vueltas(0));

-- Location: LCCOMB_X24_Y1_N10
\vueltas[3]~3\ : cycloneiv_lcell_comb
-- Equation(s):
-- \vueltas[3]~3_combout\ = (\vueltas[3]~2_combout\ & ((\Avance_Retroceso~input_o\) # ((!\Equal2~0_combout\ & \LessThan0~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000101010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \vueltas[3]~2_combout\,
	datab => \Avance_Retroceso~input_o\,
	datac => \Equal2~0_combout\,
	datad => \LessThan0~0_combout\,
	combout => \vueltas[3]~3_combout\);

-- Location: LCCOMB_X24_Y1_N0
\vueltas[1]~6\ : cycloneiv_lcell_comb
-- Equation(s):
-- \vueltas[1]~6_combout\ = (\Permiso~input_o\ & ((\vueltas[3]~3_combout\ & (!\vueltas~5_combout\)) # (!\vueltas[3]~3_combout\ & ((vueltas(1)))))) # (!\Permiso~input_o\ & (((vueltas(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111010011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \vueltas~5_combout\,
	datab => \Permiso~input_o\,
	datac => vueltas(1),
	datad => \vueltas[3]~3_combout\,
	combout => \vueltas[1]~6_combout\);

-- Location: FF_X24_Y1_N1
\vueltas[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \A~inputclkctrl_outclk\,
	d => \vueltas[1]~6_combout\,
	clrn => \ALT_INV_ResetExterno~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => vueltas(1));

-- Location: LCCOMB_X24_Y1_N30
\vueltas[2]~8\ : cycloneiv_lcell_comb
-- Equation(s):
-- \vueltas[2]~8_combout\ = vueltas(2) $ (((\vueltas[2]~7_combout\ & (\Permiso~input_o\ & \vueltas[3]~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \vueltas[2]~7_combout\,
	datab => \Permiso~input_o\,
	datac => vueltas(2),
	datad => \vueltas[3]~3_combout\,
	combout => \vueltas[2]~8_combout\);

-- Location: FF_X24_Y1_N31
\vueltas[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \A~inputclkctrl_outclk\,
	d => \vueltas[2]~8_combout\,
	clrn => \ALT_INV_ResetExterno~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => vueltas(2));

-- Location: LCCOMB_X24_Y1_N24
\vueltas[3]~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \vueltas[3]~1_combout\ = (\Avance_Retroceso~input_o\ & (vueltas(1) & (vueltas(2) & vueltas(0)))) # (!\Avance_Retroceso~input_o\ & (!vueltas(1) & (!vueltas(2) & !vueltas(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Avance_Retroceso~input_o\,
	datab => vueltas(1),
	datac => vueltas(2),
	datad => vueltas(0),
	combout => \vueltas[3]~1_combout\);

-- Location: LCCOMB_X24_Y1_N18
\vueltas[3]~4\ : cycloneiv_lcell_comb
-- Equation(s):
-- \vueltas[3]~4_combout\ = vueltas(3) $ (((\Permiso~input_o\ & (\vueltas[3]~1_combout\ & \vueltas[3]~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Permiso~input_o\,
	datab => \vueltas[3]~1_combout\,
	datac => vueltas(3),
	datad => \vueltas[3]~3_combout\,
	combout => \vueltas[3]~4_combout\);

-- Location: FF_X24_Y1_N19
\vueltas[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \A~inputclkctrl_outclk\,
	d => \vueltas[3]~4_combout\,
	clrn => \ALT_INV_ResetExterno~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => vueltas(3));

-- Location: LCCOMB_X23_Y1_N20
\Ok_posicion~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Ok_posicion~0_combout\ = (!\ResetExterno~input_o\ & (vueltas(1) & (!vueltas(2) & vueltas(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ResetExterno~input_o\,
	datab => vueltas(1),
	datac => vueltas(2),
	datad => vueltas(3),
	combout => \Ok_posicion~0_combout\);

-- Location: LCCOMB_X23_Y1_N18
\Ok_posicion~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Ok_posicion~1_combout\ = (\ResetExterno~input_o\ & ((\Ok_posicion~reg0_q\) # ((!vueltas(0) & \Ok_posicion~0_combout\)))) # (!\ResetExterno~input_o\ & (!vueltas(0) & ((\Ok_posicion~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011001110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ResetExterno~input_o\,
	datab => vueltas(0),
	datac => \Ok_posicion~reg0_q\,
	datad => \Ok_posicion~0_combout\,
	combout => \Ok_posicion~1_combout\);

-- Location: FF_X23_Y1_N19
\Ok_posicion~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \A~inputclkctrl_outclk\,
	d => \Ok_posicion~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Ok_posicion~reg0_q\);

-- Location: LCCOMB_X23_Y1_N26
\Q~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Q~1_combout\ = (\Avance_Retroceso~input_o\ & (\Q[0]~reg0_q\ $ ((\Q[1]~reg0_q\)))) # (!\Avance_Retroceso~input_o\ & (\LessThan0~0_combout\ & (\Q[0]~reg0_q\ $ (!\Q[1]~reg0_q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100101001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Q[0]~reg0_q\,
	datab => \Avance_Retroceso~input_o\,
	datac => \Q[1]~reg0_q\,
	datad => \LessThan0~0_combout\,
	combout => \Q~1_combout\);

-- Location: FF_X23_Y1_N27
\Q[1]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \A~inputclkctrl_outclk\,
	d => \Q~1_combout\,
	clrn => \ALT_INV_ResetExterno~inputclkctrl_outclk\,
	ena => \Permiso~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Q[1]~reg0_q\);

ww_Ok_posicion <= \Ok_posicion~output_o\;

ww_Q(0) <= \Q[0]~output_o\;

ww_Q(1) <= \Q[1]~output_o\;

ww_Q(2) <= \Q[2]~output_o\;

ww_Q(3) <= \Q[3]~output_o\;
END structure;


