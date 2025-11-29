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

-- DATE "11/14/2023 23:51:56"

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

ENTITY 	CajaFuerte IS
    PORT (
	CLK : IN std_logic;
	Reset : IN std_logic;
	Alarma : BUFFER std_logic;
	Motor_puerta : OUT std_logic;
	l0 : OUT std_logic;
	l1 : OUT std_logic;
	l2 : OUT std_logic
	);
END CajaFuerte;

-- Design Ports Information
-- Alarma	=>  Location: PIN_K9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Motor_puerta	=>  Location: PIN_K8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- l0	=>  Location: PIN_N9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- l1	=>  Location: PIN_M9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- l2	=>  Location: PIN_L9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- CLK	=>  Location: PIN_J7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Reset	=>  Location: PIN_J6,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF CajaFuerte IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_CLK : std_logic;
SIGNAL ww_Reset : std_logic;
SIGNAL ww_Alarma : std_logic;
SIGNAL ww_Motor_puerta : std_logic;
SIGNAL ww_l0 : std_logic;
SIGNAL ww_l1 : std_logic;
SIGNAL ww_l2 : std_logic;
SIGNAL \Reset~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \CLK~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \contador[1]~12_combout\ : std_logic;
SIGNAL \Alarma~output_o\ : std_logic;
SIGNAL \Motor_puerta~output_o\ : std_logic;
SIGNAL \l0~output_o\ : std_logic;
SIGNAL \l1~output_o\ : std_logic;
SIGNAL \l2~output_o\ : std_logic;
SIGNAL \CLK~input_o\ : std_logic;
SIGNAL \CLK~inputclkctrl_outclk\ : std_logic;
SIGNAL \contador[2]~4_combout\ : std_logic;
SIGNAL \Reset~input_o\ : std_logic;
SIGNAL \Reset~inputclkctrl_outclk\ : std_logic;
SIGNAL \contador[2]~5\ : std_logic;
SIGNAL \contador[3]~6_combout\ : std_logic;
SIGNAL \contador[3]~7\ : std_logic;
SIGNAL \contador[4]~8_combout\ : std_logic;
SIGNAL \contador[4]~9\ : std_logic;
SIGNAL \contador[5]~10_combout\ : std_logic;
SIGNAL \LessThan6~0_combout\ : std_logic;
SIGNAL \LessThan6~1_combout\ : std_logic;
SIGNAL \Alarma~reg0_q\ : std_logic;
SIGNAL \Motor_puerta~0_combout\ : std_logic;
SIGNAL \Motor_puerta~reg0_q\ : std_logic;
SIGNAL \LessThan1~0_combout\ : std_logic;
SIGNAL \LessThan1~1_combout\ : std_logic;
SIGNAL \l0~reg0_q\ : std_logic;
SIGNAL \l1~0_combout\ : std_logic;
SIGNAL \l1~reg0_q\ : std_logic;
SIGNAL \l2~reg0feeder_combout\ : std_logic;
SIGNAL \l2~reg0_q\ : std_logic;
SIGNAL contador : std_logic_vector(5 DOWNTO 0);
SIGNAL \ALT_INV_Reset~inputclkctrl_outclk\ : std_logic;

BEGIN

ww_CLK <= CLK;
ww_Reset <= Reset;
Alarma <= ww_Alarma;
Motor_puerta <= ww_Motor_puerta;
l0 <= ww_l0;
l1 <= ww_l1;
l2 <= ww_l2;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\Reset~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \Reset~input_o\);

\CLK~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \CLK~input_o\);
\ALT_INV_Reset~inputclkctrl_outclk\ <= NOT \Reset~inputclkctrl_outclk\;

-- Location: FF_X24_Y1_N31
\contador[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[1]~12_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(1));

-- Location: LCCOMB_X24_Y1_N30
\contador[1]~12\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[1]~12_combout\ = !contador(1)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => contador(1),
	combout => \contador[1]~12_combout\);

-- Location: IOOBUF_X22_Y0_N2
\Alarma~output\ : cycloneiv_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Alarma~reg0_q\,
	devoe => ww_devoe,
	o => \Alarma~output_o\);

-- Location: IOOBUF_X22_Y0_N9
\Motor_puerta~output\ : cycloneiv_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Motor_puerta~reg0_q\,
	devoe => ww_devoe,
	o => \Motor_puerta~output_o\);

-- Location: IOOBUF_X20_Y0_N2
\l0~output\ : cycloneiv_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \l0~reg0_q\,
	devoe => ww_devoe,
	o => \l0~output_o\);

-- Location: IOOBUF_X24_Y0_N2
\l1~output\ : cycloneiv_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \l1~reg0_q\,
	devoe => ww_devoe,
	o => \l1~output_o\);

-- Location: IOOBUF_X24_Y0_N9
\l2~output\ : cycloneiv_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \l2~reg0_q\,
	devoe => ww_devoe,
	o => \l2~output_o\);

-- Location: IOIBUF_X16_Y0_N15
\CLK~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_CLK,
	o => \CLK~input_o\);

-- Location: CLKCTRL_G17
\CLK~inputclkctrl\ : cycloneiv_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \CLK~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \CLK~inputclkctrl_outclk\);

-- Location: LCCOMB_X24_Y1_N16
\contador[2]~4\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[2]~4_combout\ = (contador(1) & (contador(2) $ (VCC))) # (!contador(1) & (contador(2) & VCC))
-- \contador[2]~5\ = CARRY((contador(1) & contador(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => contador(1),
	datab => contador(2),
	datad => VCC,
	combout => \contador[2]~4_combout\,
	cout => \contador[2]~5\);

-- Location: IOIBUF_X16_Y0_N22
\Reset~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Reset,
	o => \Reset~input_o\);

-- Location: CLKCTRL_G19
\Reset~inputclkctrl\ : cycloneiv_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \Reset~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \Reset~inputclkctrl_outclk\);

-- Location: FF_X24_Y1_N17
\contador[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[2]~4_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(2));

-- Location: LCCOMB_X24_Y1_N18
\contador[3]~6\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[3]~6_combout\ = (contador(3) & (!\contador[2]~5\)) # (!contador(3) & ((\contador[2]~5\) # (GND)))
-- \contador[3]~7\ = CARRY((!\contador[2]~5\) # (!contador(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador(3),
	datad => VCC,
	cin => \contador[2]~5\,
	combout => \contador[3]~6_combout\,
	cout => \contador[3]~7\);

-- Location: FF_X24_Y1_N19
\contador[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[3]~6_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(3));

-- Location: LCCOMB_X24_Y1_N20
\contador[4]~8\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[4]~8_combout\ = (contador(4) & (\contador[3]~7\ $ (GND))) # (!contador(4) & (!\contador[3]~7\ & VCC))
-- \contador[4]~9\ = CARRY((contador(4) & !\contador[3]~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador(4),
	datad => VCC,
	cin => \contador[3]~7\,
	combout => \contador[4]~8_combout\,
	cout => \contador[4]~9\);

-- Location: FF_X24_Y1_N21
\contador[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[4]~8_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(4));

-- Location: LCCOMB_X24_Y1_N22
\contador[5]~10\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[5]~10_combout\ = contador(5) $ (\contador[4]~9\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => contador(5),
	cin => \contador[4]~9\,
	combout => \contador[5]~10_combout\);

-- Location: FF_X24_Y1_N23
\contador[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[5]~10_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(5));

-- Location: LCCOMB_X24_Y1_N24
\LessThan6~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan6~0_combout\ = (((!contador(4)) # (!contador(2))) # (!contador(3))) # (!contador(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => contador(1),
	datab => contador(3),
	datac => contador(2),
	datad => contador(4),
	combout => \LessThan6~0_combout\);

-- Location: LCCOMB_X24_Y1_N0
\LessThan6~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan6~1_combout\ = (contador(5)) # (!\LessThan6~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => contador(5),
	datad => \LessThan6~0_combout\,
	combout => \LessThan6~1_combout\);

-- Location: FF_X24_Y1_N1
\Alarma~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \LessThan6~1_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Alarma~reg0_q\);

-- Location: LCCOMB_X24_Y1_N26
\Motor_puerta~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Motor_puerta~0_combout\ = !\Alarma~reg0_q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Alarma~reg0_q\,
	combout => \Motor_puerta~0_combout\);

-- Location: FF_X24_Y1_N27
\Motor_puerta~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \Motor_puerta~0_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Motor_puerta~reg0_q\);

-- Location: LCCOMB_X24_Y1_N6
\LessThan1~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan1~0_combout\ = (contador(4)) # ((contador(3) & ((contador(1)) # (contador(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => contador(1),
	datab => contador(3),
	datac => contador(4),
	datad => contador(2),
	combout => \LessThan1~0_combout\);

-- Location: LCCOMB_X24_Y1_N12
\LessThan1~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan1~1_combout\ = (contador(5)) # (\LessThan1~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => contador(5),
	datad => \LessThan1~0_combout\,
	combout => \LessThan1~1_combout\);

-- Location: FF_X24_Y1_N13
\l0~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \LessThan1~1_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \l0~reg0_q\);

-- Location: LCCOMB_X24_Y1_N14
\l1~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \l1~0_combout\ = (contador(5)) # ((contador(4) & ((contador(2)) # (contador(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => contador(4),
	datab => contador(2),
	datac => contador(5),
	datad => contador(3),
	combout => \l1~0_combout\);

-- Location: FF_X24_Y1_N15
\l1~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \l1~0_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \l1~reg0_q\);

-- Location: LCCOMB_X24_Y1_N28
\l2~reg0feeder\ : cycloneiv_lcell_comb
-- Equation(s):
-- \l2~reg0feeder_combout\ = \LessThan6~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \LessThan6~1_combout\,
	combout => \l2~reg0feeder_combout\);

-- Location: FF_X24_Y1_N29
\l2~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \l2~reg0feeder_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \l2~reg0_q\);

ww_Alarma <= \Alarma~output_o\;

ww_Motor_puerta <= \Motor_puerta~output_o\;

ww_l0 <= \l0~output_o\;

ww_l1 <= \l1~output_o\;

ww_l2 <= \l2~output_o\;
END structure;


