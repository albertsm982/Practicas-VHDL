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

-- DATE "11/14/2023 17:27:24"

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
	ALARMA : OUT std_logic;
	Motor_Puerta : OUT std_logic;
	l0 : OUT std_logic;
	l1 : OUT std_logic;
	l2 : OUT std_logic
	);
END CajaFuerte;

-- Design Ports Information
-- ALARMA	=>  Location: PIN_L4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Motor_Puerta	=>  Location: PIN_N4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- l0	=>  Location: PIN_L7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- l1	=>  Location: PIN_N6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- l2	=>  Location: PIN_M6,	 I/O Standard: 2.5 V,	 Current Strength: Default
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
SIGNAL ww_ALARMA : std_logic;
SIGNAL ww_Motor_Puerta : std_logic;
SIGNAL ww_l0 : std_logic;
SIGNAL ww_l1 : std_logic;
SIGNAL ww_l2 : std_logic;
SIGNAL \Reset~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \CLK~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \tiempo_acceso[3]~35_combout\ : std_logic;
SIGNAL \tiempo_acceso[15]~59_combout\ : std_logic;
SIGNAL \tiempo_acceso[21]~71_combout\ : std_logic;
SIGNAL \tiempo_acceso[22]~73_combout\ : std_logic;
SIGNAL \tiempo_acceso[30]~90\ : std_logic;
SIGNAL \tiempo_acceso[31]~91_combout\ : std_logic;
SIGNAL \contador[6]~41_combout\ : std_logic;
SIGNAL \contador[15]~59_combout\ : std_logic;
SIGNAL \contador[19]~67_combout\ : std_logic;
SIGNAL \contador[21]~71_combout\ : std_logic;
SIGNAL \contador[29]~87_combout\ : std_logic;
SIGNAL \LessThan2~0_combout\ : std_logic;
SIGNAL \LessThan2~6_combout\ : std_logic;
SIGNAL \Equal0~3_combout\ : std_logic;
SIGNAL \tiempo_acceso[19]~93_combout\ : std_logic;
SIGNAL \ALARMA~output_o\ : std_logic;
SIGNAL \Motor_Puerta~output_o\ : std_logic;
SIGNAL \l0~output_o\ : std_logic;
SIGNAL \l1~output_o\ : std_logic;
SIGNAL \l2~output_o\ : std_logic;
SIGNAL \CLK~input_o\ : std_logic;
SIGNAL \CLK~inputclkctrl_outclk\ : std_logic;
SIGNAL \tiempo_acceso[1]~31_combout\ : std_logic;
SIGNAL \Reset~input_o\ : std_logic;
SIGNAL \Reset~inputclkctrl_outclk\ : std_logic;
SIGNAL \contador[0]~93_combout\ : std_logic;
SIGNAL \contador[1]~31_combout\ : std_logic;
SIGNAL \contador[1]~32\ : std_logic;
SIGNAL \contador[2]~33_combout\ : std_logic;
SIGNAL \contador[2]~34\ : std_logic;
SIGNAL \contador[3]~36\ : std_logic;
SIGNAL \contador[4]~37_combout\ : std_logic;
SIGNAL \contador[4]~38\ : std_logic;
SIGNAL \contador[5]~40\ : std_logic;
SIGNAL \contador[6]~42\ : std_logic;
SIGNAL \contador[7]~43_combout\ : std_logic;
SIGNAL \contador[7]~44\ : std_logic;
SIGNAL \contador[8]~45_combout\ : std_logic;
SIGNAL \contador[8]~46\ : std_logic;
SIGNAL \contador[9]~47_combout\ : std_logic;
SIGNAL \contador[9]~48\ : std_logic;
SIGNAL \contador[10]~49_combout\ : std_logic;
SIGNAL \contador[10]~50\ : std_logic;
SIGNAL \contador[11]~52\ : std_logic;
SIGNAL \contador[12]~53_combout\ : std_logic;
SIGNAL \contador[12]~54\ : std_logic;
SIGNAL \contador[13]~56\ : std_logic;
SIGNAL \contador[14]~57_combout\ : std_logic;
SIGNAL \contador[14]~58\ : std_logic;
SIGNAL \contador[15]~60\ : std_logic;
SIGNAL \contador[16]~61_combout\ : std_logic;
SIGNAL \contador[16]~62\ : std_logic;
SIGNAL \contador[17]~63_combout\ : std_logic;
SIGNAL \contador[17]~64\ : std_logic;
SIGNAL \contador[18]~65_combout\ : std_logic;
SIGNAL \contador[18]~66\ : std_logic;
SIGNAL \contador[19]~68\ : std_logic;
SIGNAL \contador[20]~69_combout\ : std_logic;
SIGNAL \contador[20]~70\ : std_logic;
SIGNAL \contador[21]~72\ : std_logic;
SIGNAL \contador[22]~74\ : std_logic;
SIGNAL \contador[23]~75_combout\ : std_logic;
SIGNAL \contador[23]~76\ : std_logic;
SIGNAL \contador[24]~77_combout\ : std_logic;
SIGNAL \contador[24]~78\ : std_logic;
SIGNAL \contador[25]~79_combout\ : std_logic;
SIGNAL \contador[25]~80\ : std_logic;
SIGNAL \contador[26]~81_combout\ : std_logic;
SIGNAL \contador[26]~82\ : std_logic;
SIGNAL \contador[27]~84\ : std_logic;
SIGNAL \contador[28]~85_combout\ : std_logic;
SIGNAL \contador[28]~86\ : std_logic;
SIGNAL \contador[29]~88\ : std_logic;
SIGNAL \contador[30]~89_combout\ : std_logic;
SIGNAL \contador[30]~90\ : std_logic;
SIGNAL \contador[31]~91_combout\ : std_logic;
SIGNAL \Equal0~9_combout\ : std_logic;
SIGNAL \contador[27]~83_combout\ : std_logic;
SIGNAL \Equal0~6_combout\ : std_logic;
SIGNAL \contador[22]~73_combout\ : std_logic;
SIGNAL \Equal0~5_combout\ : std_logic;
SIGNAL \Equal0~7_combout\ : std_logic;
SIGNAL \contador[5]~39_combout\ : std_logic;
SIGNAL \Equal0~0_combout\ : std_logic;
SIGNAL \contador[13]~55_combout\ : std_logic;
SIGNAL \Equal0~2_combout\ : std_logic;
SIGNAL \contador[11]~51_combout\ : std_logic;
SIGNAL \Equal0~1_combout\ : std_logic;
SIGNAL \Equal0~4_combout\ : std_logic;
SIGNAL \Equal0~8_combout\ : std_logic;
SIGNAL \Equal0~10_combout\ : std_logic;
SIGNAL \contador[3]~35_combout\ : std_logic;
SIGNAL \LessThan0~0_combout\ : std_logic;
SIGNAL \LessThan0~1_combout\ : std_logic;
SIGNAL \Selector1~0_combout\ : std_logic;
SIGNAL \estado_siguiente.Esperando_Puerta~q\ : std_logic;
SIGNAL \estado_actual.Esperando_Puerta~q\ : std_logic;
SIGNAL \LessThan1~0_combout\ : std_logic;
SIGNAL \LessThan1~1_combout\ : std_logic;
SIGNAL \estado_siguiente.Paso_l2~1_combout\ : std_logic;
SIGNAL \estado_siguiente.Paso_l2~q\ : std_logic;
SIGNAL \estado_actual.Paso_l2~q\ : std_logic;
SIGNAL \Selector0~2_combout\ : std_logic;
SIGNAL \estado_siguiente.Inicial~q\ : std_logic;
SIGNAL \estado_actual.Inicial~q\ : std_logic;
SIGNAL \tiempo_acceso[19]~94_combout\ : std_logic;
SIGNAL \tiempo_acceso[1]~32\ : std_logic;
SIGNAL \tiempo_acceso[2]~33_combout\ : std_logic;
SIGNAL \tiempo_acceso[2]~34\ : std_logic;
SIGNAL \tiempo_acceso[3]~36\ : std_logic;
SIGNAL \tiempo_acceso[4]~37_combout\ : std_logic;
SIGNAL \tiempo_acceso[4]~38\ : std_logic;
SIGNAL \tiempo_acceso[5]~40\ : std_logic;
SIGNAL \tiempo_acceso[6]~42\ : std_logic;
SIGNAL \tiempo_acceso[7]~43_combout\ : std_logic;
SIGNAL \tiempo_acceso[7]~44\ : std_logic;
SIGNAL \tiempo_acceso[8]~45_combout\ : std_logic;
SIGNAL \tiempo_acceso[8]~46\ : std_logic;
SIGNAL \tiempo_acceso[9]~47_combout\ : std_logic;
SIGNAL \tiempo_acceso[9]~48\ : std_logic;
SIGNAL \tiempo_acceso[10]~49_combout\ : std_logic;
SIGNAL \tiempo_acceso[10]~50\ : std_logic;
SIGNAL \tiempo_acceso[11]~52\ : std_logic;
SIGNAL \tiempo_acceso[12]~53_combout\ : std_logic;
SIGNAL \tiempo_acceso[12]~54\ : std_logic;
SIGNAL \tiempo_acceso[13]~56\ : std_logic;
SIGNAL \tiempo_acceso[14]~57_combout\ : std_logic;
SIGNAL \tiempo_acceso[14]~58\ : std_logic;
SIGNAL \tiempo_acceso[15]~60\ : std_logic;
SIGNAL \tiempo_acceso[16]~61_combout\ : std_logic;
SIGNAL \tiempo_acceso[16]~62\ : std_logic;
SIGNAL \tiempo_acceso[17]~63_combout\ : std_logic;
SIGNAL \tiempo_acceso[17]~64\ : std_logic;
SIGNAL \tiempo_acceso[18]~65_combout\ : std_logic;
SIGNAL \tiempo_acceso[18]~66\ : std_logic;
SIGNAL \tiempo_acceso[19]~68\ : std_logic;
SIGNAL \tiempo_acceso[20]~69_combout\ : std_logic;
SIGNAL \tiempo_acceso[19]~67_combout\ : std_logic;
SIGNAL \LessThan2~5_combout\ : std_logic;
SIGNAL \tiempo_acceso[13]~55_combout\ : std_logic;
SIGNAL \LessThan2~3_combout\ : std_logic;
SIGNAL \tiempo_acceso[6]~41_combout\ : std_logic;
SIGNAL \tiempo_acceso[5]~39_combout\ : std_logic;
SIGNAL \LessThan2~1_combout\ : std_logic;
SIGNAL \tiempo_acceso[11]~51_combout\ : std_logic;
SIGNAL \LessThan2~2_combout\ : std_logic;
SIGNAL \LessThan2~4_combout\ : std_logic;
SIGNAL \tiempo_acceso[20]~70\ : std_logic;
SIGNAL \tiempo_acceso[21]~72\ : std_logic;
SIGNAL \tiempo_acceso[22]~74\ : std_logic;
SIGNAL \tiempo_acceso[23]~75_combout\ : std_logic;
SIGNAL \tiempo_acceso[23]~76\ : std_logic;
SIGNAL \tiempo_acceso[24]~77_combout\ : std_logic;
SIGNAL \tiempo_acceso[24]~78\ : std_logic;
SIGNAL \tiempo_acceso[25]~79_combout\ : std_logic;
SIGNAL \tiempo_acceso[25]~80\ : std_logic;
SIGNAL \tiempo_acceso[26]~81_combout\ : std_logic;
SIGNAL \tiempo_acceso[26]~82\ : std_logic;
SIGNAL \tiempo_acceso[27]~84\ : std_logic;
SIGNAL \tiempo_acceso[28]~85_combout\ : std_logic;
SIGNAL \tiempo_acceso[28]~86\ : std_logic;
SIGNAL \tiempo_acceso[29]~88\ : std_logic;
SIGNAL \tiempo_acceso[30]~89_combout\ : std_logic;
SIGNAL \tiempo_acceso[27]~83_combout\ : std_logic;
SIGNAL \LessThan2~7_combout\ : std_logic;
SIGNAL \tiempo_acceso[29]~87_combout\ : std_logic;
SIGNAL \LessThan2~8_combout\ : std_logic;
SIGNAL \LessThan2~9_combout\ : std_logic;
SIGNAL \ALARMA~0_combout\ : std_logic;
SIGNAL \ALARMA~1_combout\ : std_logic;
SIGNAL \ALARMA~reg0_q\ : std_logic;
SIGNAL \Motor_Puerta~2_combout\ : std_logic;
SIGNAL \Motor_Puerta~reg0_q\ : std_logic;
SIGNAL \Selector2~0_combout\ : std_logic;
SIGNAL \estado_siguiente.Paso_l0~q\ : std_logic;
SIGNAL \estado_actual.Paso_l0~feeder_combout\ : std_logic;
SIGNAL \estado_actual.Paso_l0~q\ : std_logic;
SIGNAL \Selector36~0_combout\ : std_logic;
SIGNAL \l0~reg0_q\ : std_logic;
SIGNAL \estado_siguiente.Paso_l1~1_combout\ : std_logic;
SIGNAL \estado_siguiente.Paso_l1~q\ : std_logic;
SIGNAL \estado_actual.Paso_l1~feeder_combout\ : std_logic;
SIGNAL \estado_actual.Paso_l1~q\ : std_logic;
SIGNAL \Selector37~0_combout\ : std_logic;
SIGNAL \l1~reg0_q\ : std_logic;
SIGNAL \Selector38~0_combout\ : std_logic;
SIGNAL \l2~reg0_q\ : std_logic;
SIGNAL tiempo_acceso : std_logic_vector(31 DOWNTO 0);
SIGNAL contador : std_logic_vector(31 DOWNTO 0);
SIGNAL \ALT_INV_Reset~inputclkctrl_outclk\ : std_logic;
SIGNAL \ALT_INV_Reset~input_o\ : std_logic;

BEGIN

ww_CLK <= CLK;
ww_Reset <= Reset;
ALARMA <= ww_ALARMA;
Motor_Puerta <= ww_Motor_Puerta;
l0 <= ww_l0;
l1 <= ww_l1;
l2 <= ww_l2;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\Reset~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \Reset~input_o\);

\CLK~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \CLK~input_o\);
\ALT_INV_Reset~inputclkctrl_outclk\ <= NOT \Reset~inputclkctrl_outclk\;
\ALT_INV_Reset~input_o\ <= NOT \Reset~input_o\;

-- Location: FF_X12_Y5_N31
\tiempo_acceso[31]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \tiempo_acceso[31]~91_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	sclr => \estado_actual.Esperando_Puerta~q\,
	ena => \tiempo_acceso[19]~94_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_acceso(31));

-- Location: FF_X12_Y6_N7
\tiempo_acceso[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \tiempo_acceso[3]~35_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	sclr => \estado_actual.Esperando_Puerta~q\,
	ena => \tiempo_acceso[19]~94_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_acceso(3));

-- Location: FF_X12_Y6_N31
\tiempo_acceso[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \tiempo_acceso[15]~59_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	sclr => \estado_actual.Esperando_Puerta~q\,
	ena => \tiempo_acceso[19]~94_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_acceso(15));

-- Location: FF_X12_Y5_N11
\tiempo_acceso[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \tiempo_acceso[21]~71_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	sclr => \estado_actual.Esperando_Puerta~q\,
	ena => \tiempo_acceso[19]~94_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_acceso(21));

-- Location: FF_X12_Y5_N13
\tiempo_acceso[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \tiempo_acceso[22]~73_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	sclr => \estado_actual.Esperando_Puerta~q\,
	ena => \tiempo_acceso[19]~94_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_acceso(22));

-- Location: FF_X14_Y6_N13
\contador[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[6]~41_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(6));

-- Location: FF_X14_Y6_N31
\contador[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[15]~59_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(15));

-- Location: FF_X14_Y5_N7
\contador[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[19]~67_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(19));

-- Location: FF_X14_Y5_N11
\contador[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[21]~71_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(21));

-- Location: FF_X14_Y5_N27
\contador[29]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[29]~87_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(29));

-- Location: LCCOMB_X12_Y6_N6
\tiempo_acceso[3]~35\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tiempo_acceso[3]~35_combout\ = (tiempo_acceso(3) & ((GND) # (!\tiempo_acceso[2]~34\))) # (!tiempo_acceso(3) & (\tiempo_acceso[2]~34\ $ (GND)))
-- \tiempo_acceso[3]~36\ = CARRY((tiempo_acceso(3)) # (!\tiempo_acceso[2]~34\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_acceso(3),
	datad => VCC,
	cin => \tiempo_acceso[2]~34\,
	combout => \tiempo_acceso[3]~35_combout\,
	cout => \tiempo_acceso[3]~36\);

-- Location: LCCOMB_X12_Y6_N30
\tiempo_acceso[15]~59\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tiempo_acceso[15]~59_combout\ = (tiempo_acceso(15) & (\tiempo_acceso[14]~58\ $ (GND))) # (!tiempo_acceso(15) & (!\tiempo_acceso[14]~58\ & VCC))
-- \tiempo_acceso[15]~60\ = CARRY((tiempo_acceso(15) & !\tiempo_acceso[14]~58\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_acceso(15),
	datad => VCC,
	cin => \tiempo_acceso[14]~58\,
	combout => \tiempo_acceso[15]~59_combout\,
	cout => \tiempo_acceso[15]~60\);

-- Location: LCCOMB_X12_Y5_N10
\tiempo_acceso[21]~71\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tiempo_acceso[21]~71_combout\ = (tiempo_acceso(21) & (\tiempo_acceso[20]~70\ $ (GND))) # (!tiempo_acceso(21) & (!\tiempo_acceso[20]~70\ & VCC))
-- \tiempo_acceso[21]~72\ = CARRY((tiempo_acceso(21) & !\tiempo_acceso[20]~70\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_acceso(21),
	datad => VCC,
	cin => \tiempo_acceso[20]~70\,
	combout => \tiempo_acceso[21]~71_combout\,
	cout => \tiempo_acceso[21]~72\);

-- Location: LCCOMB_X12_Y5_N12
\tiempo_acceso[22]~73\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tiempo_acceso[22]~73_combout\ = (tiempo_acceso(22) & (!\tiempo_acceso[21]~72\)) # (!tiempo_acceso(22) & ((\tiempo_acceso[21]~72\) # (GND)))
-- \tiempo_acceso[22]~74\ = CARRY((!\tiempo_acceso[21]~72\) # (!tiempo_acceso(22)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_acceso(22),
	datad => VCC,
	cin => \tiempo_acceso[21]~72\,
	combout => \tiempo_acceso[22]~73_combout\,
	cout => \tiempo_acceso[22]~74\);

-- Location: LCCOMB_X12_Y5_N28
\tiempo_acceso[30]~89\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tiempo_acceso[30]~89_combout\ = (tiempo_acceso(30) & (!\tiempo_acceso[29]~88\)) # (!tiempo_acceso(30) & ((\tiempo_acceso[29]~88\) # (GND)))
-- \tiempo_acceso[30]~90\ = CARRY((!\tiempo_acceso[29]~88\) # (!tiempo_acceso(30)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tiempo_acceso(30),
	datad => VCC,
	cin => \tiempo_acceso[29]~88\,
	combout => \tiempo_acceso[30]~89_combout\,
	cout => \tiempo_acceso[30]~90\);

-- Location: LCCOMB_X12_Y5_N30
\tiempo_acceso[31]~91\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tiempo_acceso[31]~91_combout\ = tiempo_acceso(31) $ (!\tiempo_acceso[30]~90\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110100101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_acceso(31),
	cin => \tiempo_acceso[30]~90\,
	combout => \tiempo_acceso[31]~91_combout\);

-- Location: LCCOMB_X14_Y6_N12
\contador[6]~41\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[6]~41_combout\ = (contador(6) & (!\contador[5]~40\)) # (!contador(6) & ((\contador[5]~40\) # (GND)))
-- \contador[6]~42\ = CARRY((!\contador[5]~40\) # (!contador(6)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => contador(6),
	datad => VCC,
	cin => \contador[5]~40\,
	combout => \contador[6]~41_combout\,
	cout => \contador[6]~42\);

-- Location: LCCOMB_X14_Y6_N30
\contador[15]~59\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[15]~59_combout\ = (contador(15) & (\contador[14]~58\ $ (GND))) # (!contador(15) & (!\contador[14]~58\ & VCC))
-- \contador[15]~60\ = CARRY((contador(15) & !\contador[14]~58\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => contador(15),
	datad => VCC,
	cin => \contador[14]~58\,
	combout => \contador[15]~59_combout\,
	cout => \contador[15]~60\);

-- Location: LCCOMB_X14_Y5_N6
\contador[19]~67\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[19]~67_combout\ = (contador(19) & (\contador[18]~66\ $ (GND))) # (!contador(19) & (!\contador[18]~66\ & VCC))
-- \contador[19]~68\ = CARRY((contador(19) & !\contador[18]~66\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => contador(19),
	datad => VCC,
	cin => \contador[18]~66\,
	combout => \contador[19]~67_combout\,
	cout => \contador[19]~68\);

-- Location: LCCOMB_X14_Y5_N10
\contador[21]~71\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[21]~71_combout\ = (contador(21) & (\contador[20]~70\ $ (GND))) # (!contador(21) & (!\contador[20]~70\ & VCC))
-- \contador[21]~72\ = CARRY((contador(21) & !\contador[20]~70\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => contador(21),
	datad => VCC,
	cin => \contador[20]~70\,
	combout => \contador[21]~71_combout\,
	cout => \contador[21]~72\);

-- Location: LCCOMB_X14_Y5_N26
\contador[29]~87\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[29]~87_combout\ = (contador(29) & (\contador[28]~86\ $ (GND))) # (!contador(29) & (!\contador[28]~86\ & VCC))
-- \contador[29]~88\ = CARRY((contador(29) & !\contador[28]~86\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => contador(29),
	datad => VCC,
	cin => \contador[28]~86\,
	combout => \contador[29]~87_combout\,
	cout => \contador[29]~88\);

-- Location: LCCOMB_X11_Y6_N18
\LessThan2~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan2~0_combout\ = (((!tiempo_acceso(3)) # (!tiempo_acceso(1))) # (!tiempo_acceso(4))) # (!tiempo_acceso(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_acceso(2),
	datab => tiempo_acceso(4),
	datac => tiempo_acceso(1),
	datad => tiempo_acceso(3),
	combout => \LessThan2~0_combout\);

-- Location: LCCOMB_X11_Y5_N18
\LessThan2~6\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan2~6_combout\ = (!tiempo_acceso(24) & (!tiempo_acceso(21) & (!tiempo_acceso(22) & !tiempo_acceso(23))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_acceso(24),
	datab => tiempo_acceso(21),
	datac => tiempo_acceso(22),
	datad => tiempo_acceso(23),
	combout => \LessThan2~6_combout\);

-- Location: LCCOMB_X13_Y5_N10
\Equal0~3\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Equal0~3_combout\ = (!contador(19) & (!contador(20) & (!contador(18) & !contador(17))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => contador(19),
	datab => contador(20),
	datac => contador(18),
	datad => contador(17),
	combout => \Equal0~3_combout\);

-- Location: LCCOMB_X11_Y5_N12
\tiempo_acceso[19]~93\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tiempo_acceso[19]~93_combout\ = (\estado_actual.Paso_l0~q\) # ((\estado_actual.Paso_l1~q\) # (\estado_actual.Paso_l2~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \estado_actual.Paso_l0~q\,
	datac => \estado_actual.Paso_l1~q\,
	datad => \estado_actual.Paso_l2~q\,
	combout => \tiempo_acceso[19]~93_combout\);

-- Location: IOOBUF_X8_Y0_N9
\ALARMA~output\ : cycloneiv_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALARMA~reg0_q\,
	devoe => ww_devoe,
	o => \ALARMA~output_o\);

-- Location: IOOBUF_X10_Y0_N9
\Motor_Puerta~output\ : cycloneiv_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Motor_Puerta~reg0_q\,
	devoe => ww_devoe,
	o => \Motor_Puerta~output_o\);

-- Location: IOOBUF_X14_Y0_N2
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

-- Location: IOOBUF_X12_Y0_N2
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

-- Location: IOOBUF_X12_Y0_N9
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

-- Location: LCCOMB_X12_Y6_N2
\tiempo_acceso[1]~31\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tiempo_acceso[1]~31_combout\ = tiempo_acceso(1) $ (VCC)
-- \tiempo_acceso[1]~32\ = CARRY(tiempo_acceso(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => tiempo_acceso(1),
	datad => VCC,
	combout => \tiempo_acceso[1]~31_combout\,
	cout => \tiempo_acceso[1]~32\);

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

-- Location: LCCOMB_X13_Y6_N26
\contador[0]~93\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[0]~93_combout\ = !contador(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => contador(0),
	combout => \contador[0]~93_combout\);

-- Location: FF_X13_Y6_N27
\contador[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[0]~93_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(0));

-- Location: LCCOMB_X14_Y6_N2
\contador[1]~31\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[1]~31_combout\ = (contador(0) & (contador(1) $ (VCC))) # (!contador(0) & (contador(1) & VCC))
-- \contador[1]~32\ = CARRY((contador(0) & contador(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => contador(0),
	datab => contador(1),
	datad => VCC,
	combout => \contador[1]~31_combout\,
	cout => \contador[1]~32\);

-- Location: FF_X14_Y6_N3
\contador[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[1]~31_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(1));

-- Location: LCCOMB_X14_Y6_N4
\contador[2]~33\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[2]~33_combout\ = (contador(2) & (!\contador[1]~32\)) # (!contador(2) & ((\contador[1]~32\) # (GND)))
-- \contador[2]~34\ = CARRY((!\contador[1]~32\) # (!contador(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador(2),
	datad => VCC,
	cin => \contador[1]~32\,
	combout => \contador[2]~33_combout\,
	cout => \contador[2]~34\);

-- Location: FF_X14_Y6_N5
\contador[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[2]~33_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(2));

-- Location: LCCOMB_X14_Y6_N6
\contador[3]~35\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[3]~35_combout\ = (contador(3) & (\contador[2]~34\ $ (GND))) # (!contador(3) & (!\contador[2]~34\ & VCC))
-- \contador[3]~36\ = CARRY((contador(3) & !\contador[2]~34\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => contador(3),
	datad => VCC,
	cin => \contador[2]~34\,
	combout => \contador[3]~35_combout\,
	cout => \contador[3]~36\);

-- Location: LCCOMB_X14_Y6_N8
\contador[4]~37\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[4]~37_combout\ = (contador(4) & (!\contador[3]~36\)) # (!contador(4) & ((\contador[3]~36\) # (GND)))
-- \contador[4]~38\ = CARRY((!\contador[3]~36\) # (!contador(4)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador(4),
	datad => VCC,
	cin => \contador[3]~36\,
	combout => \contador[4]~37_combout\,
	cout => \contador[4]~38\);

-- Location: FF_X14_Y6_N9
\contador[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[4]~37_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(4));

-- Location: LCCOMB_X14_Y6_N10
\contador[5]~39\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[5]~39_combout\ = (contador(5) & (\contador[4]~38\ $ (GND))) # (!contador(5) & (!\contador[4]~38\ & VCC))
-- \contador[5]~40\ = CARRY((contador(5) & !\contador[4]~38\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => contador(5),
	datad => VCC,
	cin => \contador[4]~38\,
	combout => \contador[5]~39_combout\,
	cout => \contador[5]~40\);

-- Location: LCCOMB_X14_Y6_N14
\contador[7]~43\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[7]~43_combout\ = (contador(7) & (\contador[6]~42\ $ (GND))) # (!contador(7) & (!\contador[6]~42\ & VCC))
-- \contador[7]~44\ = CARRY((contador(7) & !\contador[6]~42\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador(7),
	datad => VCC,
	cin => \contador[6]~42\,
	combout => \contador[7]~43_combout\,
	cout => \contador[7]~44\);

-- Location: FF_X14_Y6_N15
\contador[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[7]~43_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(7));

-- Location: LCCOMB_X14_Y6_N16
\contador[8]~45\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[8]~45_combout\ = (contador(8) & (!\contador[7]~44\)) # (!contador(8) & ((\contador[7]~44\) # (GND)))
-- \contador[8]~46\ = CARRY((!\contador[7]~44\) # (!contador(8)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador(8),
	datad => VCC,
	cin => \contador[7]~44\,
	combout => \contador[8]~45_combout\,
	cout => \contador[8]~46\);

-- Location: FF_X14_Y6_N17
\contador[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[8]~45_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(8));

-- Location: LCCOMB_X14_Y6_N18
\contador[9]~47\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[9]~47_combout\ = (contador(9) & (\contador[8]~46\ $ (GND))) # (!contador(9) & (!\contador[8]~46\ & VCC))
-- \contador[9]~48\ = CARRY((contador(9) & !\contador[8]~46\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador(9),
	datad => VCC,
	cin => \contador[8]~46\,
	combout => \contador[9]~47_combout\,
	cout => \contador[9]~48\);

-- Location: FF_X14_Y6_N19
\contador[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[9]~47_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(9));

-- Location: LCCOMB_X14_Y6_N20
\contador[10]~49\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[10]~49_combout\ = (contador(10) & (!\contador[9]~48\)) # (!contador(10) & ((\contador[9]~48\) # (GND)))
-- \contador[10]~50\ = CARRY((!\contador[9]~48\) # (!contador(10)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador(10),
	datad => VCC,
	cin => \contador[9]~48\,
	combout => \contador[10]~49_combout\,
	cout => \contador[10]~50\);

-- Location: FF_X14_Y6_N21
\contador[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[10]~49_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(10));

-- Location: LCCOMB_X14_Y6_N22
\contador[11]~51\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[11]~51_combout\ = (contador(11) & (\contador[10]~50\ $ (GND))) # (!contador(11) & (!\contador[10]~50\ & VCC))
-- \contador[11]~52\ = CARRY((contador(11) & !\contador[10]~50\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => contador(11),
	datad => VCC,
	cin => \contador[10]~50\,
	combout => \contador[11]~51_combout\,
	cout => \contador[11]~52\);

-- Location: LCCOMB_X14_Y6_N24
\contador[12]~53\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[12]~53_combout\ = (contador(12) & (!\contador[11]~52\)) # (!contador(12) & ((\contador[11]~52\) # (GND)))
-- \contador[12]~54\ = CARRY((!\contador[11]~52\) # (!contador(12)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador(12),
	datad => VCC,
	cin => \contador[11]~52\,
	combout => \contador[12]~53_combout\,
	cout => \contador[12]~54\);

-- Location: FF_X14_Y6_N25
\contador[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[12]~53_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(12));

-- Location: LCCOMB_X14_Y6_N26
\contador[13]~55\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[13]~55_combout\ = (contador(13) & (\contador[12]~54\ $ (GND))) # (!contador(13) & (!\contador[12]~54\ & VCC))
-- \contador[13]~56\ = CARRY((contador(13) & !\contador[12]~54\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => contador(13),
	datad => VCC,
	cin => \contador[12]~54\,
	combout => \contador[13]~55_combout\,
	cout => \contador[13]~56\);

-- Location: LCCOMB_X14_Y6_N28
\contador[14]~57\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[14]~57_combout\ = (contador(14) & (!\contador[13]~56\)) # (!contador(14) & ((\contador[13]~56\) # (GND)))
-- \contador[14]~58\ = CARRY((!\contador[13]~56\) # (!contador(14)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador(14),
	datad => VCC,
	cin => \contador[13]~56\,
	combout => \contador[14]~57_combout\,
	cout => \contador[14]~58\);

-- Location: FF_X14_Y6_N29
\contador[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[14]~57_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(14));

-- Location: LCCOMB_X14_Y5_N0
\contador[16]~61\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[16]~61_combout\ = (contador(16) & (!\contador[15]~60\)) # (!contador(16) & ((\contador[15]~60\) # (GND)))
-- \contador[16]~62\ = CARRY((!\contador[15]~60\) # (!contador(16)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador(16),
	datad => VCC,
	cin => \contador[15]~60\,
	combout => \contador[16]~61_combout\,
	cout => \contador[16]~62\);

-- Location: FF_X14_Y5_N1
\contador[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[16]~61_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(16));

-- Location: LCCOMB_X14_Y5_N2
\contador[17]~63\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[17]~63_combout\ = (contador(17) & (\contador[16]~62\ $ (GND))) # (!contador(17) & (!\contador[16]~62\ & VCC))
-- \contador[17]~64\ = CARRY((contador(17) & !\contador[16]~62\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador(17),
	datad => VCC,
	cin => \contador[16]~62\,
	combout => \contador[17]~63_combout\,
	cout => \contador[17]~64\);

-- Location: FF_X14_Y5_N3
\contador[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[17]~63_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(17));

-- Location: LCCOMB_X14_Y5_N4
\contador[18]~65\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[18]~65_combout\ = (contador(18) & (!\contador[17]~64\)) # (!contador(18) & ((\contador[17]~64\) # (GND)))
-- \contador[18]~66\ = CARRY((!\contador[17]~64\) # (!contador(18)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador(18),
	datad => VCC,
	cin => \contador[17]~64\,
	combout => \contador[18]~65_combout\,
	cout => \contador[18]~66\);

-- Location: FF_X14_Y5_N5
\contador[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[18]~65_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(18));

-- Location: LCCOMB_X14_Y5_N8
\contador[20]~69\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[20]~69_combout\ = (contador(20) & (!\contador[19]~68\)) # (!contador(20) & ((\contador[19]~68\) # (GND)))
-- \contador[20]~70\ = CARRY((!\contador[19]~68\) # (!contador(20)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador(20),
	datad => VCC,
	cin => \contador[19]~68\,
	combout => \contador[20]~69_combout\,
	cout => \contador[20]~70\);

-- Location: FF_X14_Y5_N9
\contador[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[20]~69_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(20));

-- Location: LCCOMB_X14_Y5_N12
\contador[22]~73\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[22]~73_combout\ = (contador(22) & (!\contador[21]~72\)) # (!contador(22) & ((\contador[21]~72\) # (GND)))
-- \contador[22]~74\ = CARRY((!\contador[21]~72\) # (!contador(22)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => contador(22),
	datad => VCC,
	cin => \contador[21]~72\,
	combout => \contador[22]~73_combout\,
	cout => \contador[22]~74\);

-- Location: LCCOMB_X14_Y5_N14
\contador[23]~75\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[23]~75_combout\ = (contador(23) & (\contador[22]~74\ $ (GND))) # (!contador(23) & (!\contador[22]~74\ & VCC))
-- \contador[23]~76\ = CARRY((contador(23) & !\contador[22]~74\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador(23),
	datad => VCC,
	cin => \contador[22]~74\,
	combout => \contador[23]~75_combout\,
	cout => \contador[23]~76\);

-- Location: FF_X14_Y5_N15
\contador[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[23]~75_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(23));

-- Location: LCCOMB_X14_Y5_N16
\contador[24]~77\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[24]~77_combout\ = (contador(24) & (!\contador[23]~76\)) # (!contador(24) & ((\contador[23]~76\) # (GND)))
-- \contador[24]~78\ = CARRY((!\contador[23]~76\) # (!contador(24)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador(24),
	datad => VCC,
	cin => \contador[23]~76\,
	combout => \contador[24]~77_combout\,
	cout => \contador[24]~78\);

-- Location: FF_X14_Y5_N17
\contador[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[24]~77_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(24));

-- Location: LCCOMB_X14_Y5_N18
\contador[25]~79\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[25]~79_combout\ = (contador(25) & (\contador[24]~78\ $ (GND))) # (!contador(25) & (!\contador[24]~78\ & VCC))
-- \contador[25]~80\ = CARRY((contador(25) & !\contador[24]~78\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador(25),
	datad => VCC,
	cin => \contador[24]~78\,
	combout => \contador[25]~79_combout\,
	cout => \contador[25]~80\);

-- Location: FF_X14_Y5_N19
\contador[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[25]~79_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(25));

-- Location: LCCOMB_X14_Y5_N20
\contador[26]~81\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[26]~81_combout\ = (contador(26) & (!\contador[25]~80\)) # (!contador(26) & ((\contador[25]~80\) # (GND)))
-- \contador[26]~82\ = CARRY((!\contador[25]~80\) # (!contador(26)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador(26),
	datad => VCC,
	cin => \contador[25]~80\,
	combout => \contador[26]~81_combout\,
	cout => \contador[26]~82\);

-- Location: FF_X14_Y5_N21
\contador[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[26]~81_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(26));

-- Location: LCCOMB_X14_Y5_N22
\contador[27]~83\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[27]~83_combout\ = (contador(27) & (\contador[26]~82\ $ (GND))) # (!contador(27) & (!\contador[26]~82\ & VCC))
-- \contador[27]~84\ = CARRY((contador(27) & !\contador[26]~82\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => contador(27),
	datad => VCC,
	cin => \contador[26]~82\,
	combout => \contador[27]~83_combout\,
	cout => \contador[27]~84\);

-- Location: LCCOMB_X14_Y5_N24
\contador[28]~85\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[28]~85_combout\ = (contador(28) & (!\contador[27]~84\)) # (!contador(28) & ((\contador[27]~84\) # (GND)))
-- \contador[28]~86\ = CARRY((!\contador[27]~84\) # (!contador(28)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador(28),
	datad => VCC,
	cin => \contador[27]~84\,
	combout => \contador[28]~85_combout\,
	cout => \contador[28]~86\);

-- Location: FF_X14_Y5_N25
\contador[28]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[28]~85_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(28));

-- Location: LCCOMB_X14_Y5_N28
\contador[30]~89\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[30]~89_combout\ = (contador(30) & (!\contador[29]~88\)) # (!contador(30) & ((\contador[29]~88\) # (GND)))
-- \contador[30]~90\ = CARRY((!\contador[29]~88\) # (!contador(30)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador(30),
	datad => VCC,
	cin => \contador[29]~88\,
	combout => \contador[30]~89_combout\,
	cout => \contador[30]~90\);

-- Location: FF_X14_Y5_N29
\contador[30]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[30]~89_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(30));

-- Location: LCCOMB_X14_Y5_N30
\contador[31]~91\ : cycloneiv_lcell_comb
-- Equation(s):
-- \contador[31]~91_combout\ = contador(31) $ (!\contador[30]~90\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110100101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => contador(31),
	cin => \contador[30]~90\,
	combout => \contador[31]~91_combout\);

-- Location: FF_X14_Y5_N31
\contador[31]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[31]~91_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(31));

-- Location: LCCOMB_X13_Y5_N14
\Equal0~9\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Equal0~9_combout\ = (!contador(3) & (!contador(0) & (!contador(31) & !contador(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => contador(3),
	datab => contador(0),
	datac => contador(31),
	datad => contador(2),
	combout => \Equal0~9_combout\);

-- Location: FF_X14_Y5_N23
\contador[27]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[27]~83_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(27));

-- Location: LCCOMB_X13_Y5_N30
\Equal0~6\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Equal0~6_combout\ = (!contador(26) & (!contador(28) & (!contador(25) & !contador(27))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => contador(26),
	datab => contador(28),
	datac => contador(25),
	datad => contador(27),
	combout => \Equal0~6_combout\);

-- Location: FF_X14_Y5_N13
\contador[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[22]~73_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(22));

-- Location: LCCOMB_X13_Y5_N28
\Equal0~5\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Equal0~5_combout\ = (!contador(21) & (!contador(22) & (!contador(23) & !contador(24))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => contador(21),
	datab => contador(22),
	datac => contador(23),
	datad => contador(24),
	combout => \Equal0~5_combout\);

-- Location: LCCOMB_X13_Y5_N4
\Equal0~7\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Equal0~7_combout\ = (!contador(29) & (!contador(30) & (\Equal0~6_combout\ & \Equal0~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => contador(29),
	datab => contador(30),
	datac => \Equal0~6_combout\,
	datad => \Equal0~5_combout\,
	combout => \Equal0~7_combout\);

-- Location: FF_X14_Y6_N11
\contador[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[5]~39_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(5));

-- Location: LCCOMB_X14_Y6_N0
\Equal0~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Equal0~0_combout\ = (!contador(6) & (!contador(8) & (!contador(7) & !contador(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => contador(6),
	datab => contador(8),
	datac => contador(7),
	datad => contador(5),
	combout => \Equal0~0_combout\);

-- Location: FF_X14_Y6_N27
\contador[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[13]~55_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(13));

-- Location: LCCOMB_X13_Y5_N8
\Equal0~2\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Equal0~2_combout\ = (!contador(15) & (!contador(13) & (!contador(16) & !contador(14))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => contador(15),
	datab => contador(13),
	datac => contador(16),
	datad => contador(14),
	combout => \Equal0~2_combout\);

-- Location: FF_X14_Y6_N23
\contador[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[11]~51_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(11));

-- Location: LCCOMB_X13_Y6_N16
\Equal0~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Equal0~1_combout\ = (!contador(9) & (!contador(12) & (!contador(10) & !contador(11))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => contador(9),
	datab => contador(12),
	datac => contador(10),
	datad => contador(11),
	combout => \Equal0~1_combout\);

-- Location: LCCOMB_X13_Y5_N20
\Equal0~4\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Equal0~4_combout\ = (\Equal0~3_combout\ & (\Equal0~0_combout\ & (\Equal0~2_combout\ & \Equal0~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal0~3_combout\,
	datab => \Equal0~0_combout\,
	datac => \Equal0~2_combout\,
	datad => \Equal0~1_combout\,
	combout => \Equal0~4_combout\);

-- Location: LCCOMB_X13_Y5_N16
\Equal0~8\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Equal0~8_combout\ = (!contador(4) & (\Equal0~7_combout\ & \Equal0~4_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => contador(4),
	datac => \Equal0~7_combout\,
	datad => \Equal0~4_combout\,
	combout => \Equal0~8_combout\);

-- Location: LCCOMB_X13_Y5_N18
\Equal0~10\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Equal0~10_combout\ = (!contador(1) & (\Equal0~9_combout\ & \Equal0~8_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => contador(1),
	datac => \Equal0~9_combout\,
	datad => \Equal0~8_combout\,
	combout => \Equal0~10_combout\);

-- Location: FF_X14_Y6_N7
\contador[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \contador[3]~35_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(3));

-- Location: LCCOMB_X13_Y6_N20
\LessThan0~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan0~0_combout\ = ((!contador(1) & !contador(2))) # (!contador(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111101011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => contador(1),
	datac => contador(3),
	datad => contador(2),
	combout => \LessThan0~0_combout\);

-- Location: LCCOMB_X13_Y5_N2
\LessThan0~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan0~1_combout\ = (contador(31)) # ((\LessThan0~0_combout\ & \Equal0~8_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => contador(31),
	datac => \LessThan0~0_combout\,
	datad => \Equal0~8_combout\,
	combout => \LessThan0~1_combout\);

-- Location: LCCOMB_X13_Y5_N22
\Selector1~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector1~0_combout\ = (\estado_actual.Inicial~q\ & (((\estado_actual.Esperando_Puerta~q\ & \LessThan0~1_combout\)))) # (!\estado_actual.Inicial~q\ & ((\Equal0~10_combout\) # ((\estado_actual.Esperando_Puerta~q\ & \LessThan0~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \estado_actual.Inicial~q\,
	datab => \Equal0~10_combout\,
	datac => \estado_actual.Esperando_Puerta~q\,
	datad => \LessThan0~1_combout\,
	combout => \Selector1~0_combout\);

-- Location: FF_X13_Y5_N23
\estado_siguiente.Esperando_Puerta\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \Selector1~0_combout\,
	ena => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \estado_siguiente.Esperando_Puerta~q\);

-- Location: FF_X13_Y5_N25
\estado_actual.Esperando_Puerta\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	asdata => \estado_siguiente.Esperando_Puerta~q\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \estado_actual.Esperando_Puerta~q\);

-- Location: LCCOMB_X13_Y5_N24
\LessThan1~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan1~0_combout\ = ((!contador(2) & !contador(3))) # (!contador(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010101110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => contador(4),
	datab => contador(2),
	datad => contador(3),
	combout => \LessThan1~0_combout\);

-- Location: LCCOMB_X13_Y5_N12
\LessThan1~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan1~1_combout\ = (contador(31)) # ((\LessThan1~0_combout\ & (\Equal0~7_combout\ & \Equal0~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => contador(31),
	datab => \LessThan1~0_combout\,
	datac => \Equal0~7_combout\,
	datad => \Equal0~4_combout\,
	combout => \LessThan1~1_combout\);

-- Location: LCCOMB_X11_Y5_N26
\estado_siguiente.Paso_l2~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \estado_siguiente.Paso_l2~1_combout\ = (\LessThan1~1_combout\ & ((\estado_actual.Paso_l2~q\))) # (!\LessThan1~1_combout\ & (\estado_actual.Paso_l1~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \estado_actual.Paso_l1~q\,
	datab => \estado_actual.Paso_l2~q\,
	datac => \LessThan1~1_combout\,
	combout => \estado_siguiente.Paso_l2~1_combout\);

-- Location: FF_X11_Y5_N27
\estado_siguiente.Paso_l2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \estado_siguiente.Paso_l2~1_combout\,
	ena => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \estado_siguiente.Paso_l2~q\);

-- Location: FF_X11_Y5_N3
\estado_actual.Paso_l2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	asdata => \estado_siguiente.Paso_l2~q\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \estado_actual.Paso_l2~q\);

-- Location: LCCOMB_X13_Y5_N26
\Selector0~2\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector0~2_combout\ = (\estado_actual.Inicial~q\ & ((\LessThan1~1_combout\) # ((!\estado_actual.Paso_l2~q\)))) # (!\estado_actual.Inicial~q\ & (\Equal0~10_combout\ & ((\LessThan1~1_combout\) # (!\estado_actual.Paso_l2~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111110001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \estado_actual.Inicial~q\,
	datab => \LessThan1~1_combout\,
	datac => \estado_actual.Paso_l2~q\,
	datad => \Equal0~10_combout\,
	combout => \Selector0~2_combout\);

-- Location: FF_X13_Y5_N27
\estado_siguiente.Inicial\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \Selector0~2_combout\,
	ena => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \estado_siguiente.Inicial~q\);

-- Location: FF_X13_Y5_N1
\estado_actual.Inicial\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	asdata => \estado_siguiente.Inicial~q\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \estado_actual.Inicial~q\);

-- Location: LCCOMB_X13_Y5_N0
\tiempo_acceso[19]~94\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tiempo_acceso[19]~94_combout\ = (\estado_actual.Inicial~q\ & ((!\LessThan1~1_combout\) # (!\tiempo_acceso[19]~93_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tiempo_acceso[19]~93_combout\,
	datac => \estado_actual.Inicial~q\,
	datad => \LessThan1~1_combout\,
	combout => \tiempo_acceso[19]~94_combout\);

-- Location: FF_X12_Y6_N3
\tiempo_acceso[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \tiempo_acceso[1]~31_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	sclr => \estado_actual.Esperando_Puerta~q\,
	ena => \tiempo_acceso[19]~94_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_acceso(1));

-- Location: LCCOMB_X12_Y6_N4
\tiempo_acceso[2]~33\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tiempo_acceso[2]~33_combout\ = (tiempo_acceso(2) & (!\tiempo_acceso[1]~32\)) # (!tiempo_acceso(2) & ((\tiempo_acceso[1]~32\) # (GND)))
-- \tiempo_acceso[2]~34\ = CARRY((!\tiempo_acceso[1]~32\) # (!tiempo_acceso(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tiempo_acceso(2),
	datad => VCC,
	cin => \tiempo_acceso[1]~32\,
	combout => \tiempo_acceso[2]~33_combout\,
	cout => \tiempo_acceso[2]~34\);

-- Location: FF_X12_Y6_N5
\tiempo_acceso[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \tiempo_acceso[2]~33_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	sclr => \estado_actual.Esperando_Puerta~q\,
	ena => \tiempo_acceso[19]~94_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_acceso(2));

-- Location: LCCOMB_X12_Y6_N8
\tiempo_acceso[4]~37\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tiempo_acceso[4]~37_combout\ = (tiempo_acceso(4) & (!\tiempo_acceso[3]~36\)) # (!tiempo_acceso(4) & ((\tiempo_acceso[3]~36\) # (GND)))
-- \tiempo_acceso[4]~38\ = CARRY((!\tiempo_acceso[3]~36\) # (!tiempo_acceso(4)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tiempo_acceso(4),
	datad => VCC,
	cin => \tiempo_acceso[3]~36\,
	combout => \tiempo_acceso[4]~37_combout\,
	cout => \tiempo_acceso[4]~38\);

-- Location: FF_X12_Y6_N9
\tiempo_acceso[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \tiempo_acceso[4]~37_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	sclr => \estado_actual.Esperando_Puerta~q\,
	ena => \tiempo_acceso[19]~94_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_acceso(4));

-- Location: LCCOMB_X12_Y6_N10
\tiempo_acceso[5]~39\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tiempo_acceso[5]~39_combout\ = (tiempo_acceso(5) & (\tiempo_acceso[4]~38\ $ (GND))) # (!tiempo_acceso(5) & (!\tiempo_acceso[4]~38\ & VCC))
-- \tiempo_acceso[5]~40\ = CARRY((tiempo_acceso(5) & !\tiempo_acceso[4]~38\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_acceso(5),
	datad => VCC,
	cin => \tiempo_acceso[4]~38\,
	combout => \tiempo_acceso[5]~39_combout\,
	cout => \tiempo_acceso[5]~40\);

-- Location: LCCOMB_X12_Y6_N12
\tiempo_acceso[6]~41\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tiempo_acceso[6]~41_combout\ = (tiempo_acceso(6) & (!\tiempo_acceso[5]~40\)) # (!tiempo_acceso(6) & ((\tiempo_acceso[5]~40\) # (GND)))
-- \tiempo_acceso[6]~42\ = CARRY((!\tiempo_acceso[5]~40\) # (!tiempo_acceso(6)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_acceso(6),
	datad => VCC,
	cin => \tiempo_acceso[5]~40\,
	combout => \tiempo_acceso[6]~41_combout\,
	cout => \tiempo_acceso[6]~42\);

-- Location: LCCOMB_X12_Y6_N14
\tiempo_acceso[7]~43\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tiempo_acceso[7]~43_combout\ = (tiempo_acceso(7) & (\tiempo_acceso[6]~42\ $ (GND))) # (!tiempo_acceso(7) & (!\tiempo_acceso[6]~42\ & VCC))
-- \tiempo_acceso[7]~44\ = CARRY((tiempo_acceso(7) & !\tiempo_acceso[6]~42\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tiempo_acceso(7),
	datad => VCC,
	cin => \tiempo_acceso[6]~42\,
	combout => \tiempo_acceso[7]~43_combout\,
	cout => \tiempo_acceso[7]~44\);

-- Location: FF_X12_Y6_N15
\tiempo_acceso[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \tiempo_acceso[7]~43_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	sclr => \estado_actual.Esperando_Puerta~q\,
	ena => \tiempo_acceso[19]~94_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_acceso(7));

-- Location: LCCOMB_X12_Y6_N16
\tiempo_acceso[8]~45\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tiempo_acceso[8]~45_combout\ = (tiempo_acceso(8) & (!\tiempo_acceso[7]~44\)) # (!tiempo_acceso(8) & ((\tiempo_acceso[7]~44\) # (GND)))
-- \tiempo_acceso[8]~46\ = CARRY((!\tiempo_acceso[7]~44\) # (!tiempo_acceso(8)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tiempo_acceso(8),
	datad => VCC,
	cin => \tiempo_acceso[7]~44\,
	combout => \tiempo_acceso[8]~45_combout\,
	cout => \tiempo_acceso[8]~46\);

-- Location: FF_X12_Y6_N17
\tiempo_acceso[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \tiempo_acceso[8]~45_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	sclr => \estado_actual.Esperando_Puerta~q\,
	ena => \tiempo_acceso[19]~94_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_acceso(8));

-- Location: LCCOMB_X12_Y6_N18
\tiempo_acceso[9]~47\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tiempo_acceso[9]~47_combout\ = (tiempo_acceso(9) & (\tiempo_acceso[8]~46\ $ (GND))) # (!tiempo_acceso(9) & (!\tiempo_acceso[8]~46\ & VCC))
-- \tiempo_acceso[9]~48\ = CARRY((tiempo_acceso(9) & !\tiempo_acceso[8]~46\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tiempo_acceso(9),
	datad => VCC,
	cin => \tiempo_acceso[8]~46\,
	combout => \tiempo_acceso[9]~47_combout\,
	cout => \tiempo_acceso[9]~48\);

-- Location: FF_X12_Y6_N19
\tiempo_acceso[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \tiempo_acceso[9]~47_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	sclr => \estado_actual.Esperando_Puerta~q\,
	ena => \tiempo_acceso[19]~94_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_acceso(9));

-- Location: LCCOMB_X12_Y6_N20
\tiempo_acceso[10]~49\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tiempo_acceso[10]~49_combout\ = (tiempo_acceso(10) & (!\tiempo_acceso[9]~48\)) # (!tiempo_acceso(10) & ((\tiempo_acceso[9]~48\) # (GND)))
-- \tiempo_acceso[10]~50\ = CARRY((!\tiempo_acceso[9]~48\) # (!tiempo_acceso(10)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tiempo_acceso(10),
	datad => VCC,
	cin => \tiempo_acceso[9]~48\,
	combout => \tiempo_acceso[10]~49_combout\,
	cout => \tiempo_acceso[10]~50\);

-- Location: FF_X12_Y6_N21
\tiempo_acceso[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \tiempo_acceso[10]~49_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	sclr => \estado_actual.Esperando_Puerta~q\,
	ena => \tiempo_acceso[19]~94_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_acceso(10));

-- Location: LCCOMB_X12_Y6_N22
\tiempo_acceso[11]~51\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tiempo_acceso[11]~51_combout\ = (tiempo_acceso(11) & (\tiempo_acceso[10]~50\ $ (GND))) # (!tiempo_acceso(11) & (!\tiempo_acceso[10]~50\ & VCC))
-- \tiempo_acceso[11]~52\ = CARRY((tiempo_acceso(11) & !\tiempo_acceso[10]~50\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_acceso(11),
	datad => VCC,
	cin => \tiempo_acceso[10]~50\,
	combout => \tiempo_acceso[11]~51_combout\,
	cout => \tiempo_acceso[11]~52\);

-- Location: LCCOMB_X12_Y6_N24
\tiempo_acceso[12]~53\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tiempo_acceso[12]~53_combout\ = (tiempo_acceso(12) & (!\tiempo_acceso[11]~52\)) # (!tiempo_acceso(12) & ((\tiempo_acceso[11]~52\) # (GND)))
-- \tiempo_acceso[12]~54\ = CARRY((!\tiempo_acceso[11]~52\) # (!tiempo_acceso(12)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tiempo_acceso(12),
	datad => VCC,
	cin => \tiempo_acceso[11]~52\,
	combout => \tiempo_acceso[12]~53_combout\,
	cout => \tiempo_acceso[12]~54\);

-- Location: FF_X12_Y6_N25
\tiempo_acceso[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \tiempo_acceso[12]~53_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	sclr => \estado_actual.Esperando_Puerta~q\,
	ena => \tiempo_acceso[19]~94_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_acceso(12));

-- Location: LCCOMB_X12_Y6_N26
\tiempo_acceso[13]~55\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tiempo_acceso[13]~55_combout\ = (tiempo_acceso(13) & (\tiempo_acceso[12]~54\ $ (GND))) # (!tiempo_acceso(13) & (!\tiempo_acceso[12]~54\ & VCC))
-- \tiempo_acceso[13]~56\ = CARRY((tiempo_acceso(13) & !\tiempo_acceso[12]~54\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_acceso(13),
	datad => VCC,
	cin => \tiempo_acceso[12]~54\,
	combout => \tiempo_acceso[13]~55_combout\,
	cout => \tiempo_acceso[13]~56\);

-- Location: LCCOMB_X12_Y6_N28
\tiempo_acceso[14]~57\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tiempo_acceso[14]~57_combout\ = (tiempo_acceso(14) & (!\tiempo_acceso[13]~56\)) # (!tiempo_acceso(14) & ((\tiempo_acceso[13]~56\) # (GND)))
-- \tiempo_acceso[14]~58\ = CARRY((!\tiempo_acceso[13]~56\) # (!tiempo_acceso(14)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tiempo_acceso(14),
	datad => VCC,
	cin => \tiempo_acceso[13]~56\,
	combout => \tiempo_acceso[14]~57_combout\,
	cout => \tiempo_acceso[14]~58\);

-- Location: FF_X12_Y6_N29
\tiempo_acceso[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \tiempo_acceso[14]~57_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	sclr => \estado_actual.Esperando_Puerta~q\,
	ena => \tiempo_acceso[19]~94_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_acceso(14));

-- Location: LCCOMB_X12_Y5_N0
\tiempo_acceso[16]~61\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tiempo_acceso[16]~61_combout\ = (tiempo_acceso(16) & (!\tiempo_acceso[15]~60\)) # (!tiempo_acceso(16) & ((\tiempo_acceso[15]~60\) # (GND)))
-- \tiempo_acceso[16]~62\ = CARRY((!\tiempo_acceso[15]~60\) # (!tiempo_acceso(16)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tiempo_acceso(16),
	datad => VCC,
	cin => \tiempo_acceso[15]~60\,
	combout => \tiempo_acceso[16]~61_combout\,
	cout => \tiempo_acceso[16]~62\);

-- Location: FF_X12_Y5_N1
\tiempo_acceso[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \tiempo_acceso[16]~61_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	sclr => \estado_actual.Esperando_Puerta~q\,
	ena => \tiempo_acceso[19]~94_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_acceso(16));

-- Location: LCCOMB_X12_Y5_N2
\tiempo_acceso[17]~63\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tiempo_acceso[17]~63_combout\ = (tiempo_acceso(17) & (\tiempo_acceso[16]~62\ $ (GND))) # (!tiempo_acceso(17) & (!\tiempo_acceso[16]~62\ & VCC))
-- \tiempo_acceso[17]~64\ = CARRY((tiempo_acceso(17) & !\tiempo_acceso[16]~62\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tiempo_acceso(17),
	datad => VCC,
	cin => \tiempo_acceso[16]~62\,
	combout => \tiempo_acceso[17]~63_combout\,
	cout => \tiempo_acceso[17]~64\);

-- Location: FF_X12_Y5_N3
\tiempo_acceso[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \tiempo_acceso[17]~63_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	sclr => \estado_actual.Esperando_Puerta~q\,
	ena => \tiempo_acceso[19]~94_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_acceso(17));

-- Location: LCCOMB_X12_Y5_N4
\tiempo_acceso[18]~65\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tiempo_acceso[18]~65_combout\ = (tiempo_acceso(18) & (!\tiempo_acceso[17]~64\)) # (!tiempo_acceso(18) & ((\tiempo_acceso[17]~64\) # (GND)))
-- \tiempo_acceso[18]~66\ = CARRY((!\tiempo_acceso[17]~64\) # (!tiempo_acceso(18)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tiempo_acceso(18),
	datad => VCC,
	cin => \tiempo_acceso[17]~64\,
	combout => \tiempo_acceso[18]~65_combout\,
	cout => \tiempo_acceso[18]~66\);

-- Location: FF_X12_Y5_N5
\tiempo_acceso[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \tiempo_acceso[18]~65_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	sclr => \estado_actual.Esperando_Puerta~q\,
	ena => \tiempo_acceso[19]~94_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_acceso(18));

-- Location: LCCOMB_X12_Y5_N6
\tiempo_acceso[19]~67\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tiempo_acceso[19]~67_combout\ = (tiempo_acceso(19) & (\tiempo_acceso[18]~66\ $ (GND))) # (!tiempo_acceso(19) & (!\tiempo_acceso[18]~66\ & VCC))
-- \tiempo_acceso[19]~68\ = CARRY((tiempo_acceso(19) & !\tiempo_acceso[18]~66\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_acceso(19),
	datad => VCC,
	cin => \tiempo_acceso[18]~66\,
	combout => \tiempo_acceso[19]~67_combout\,
	cout => \tiempo_acceso[19]~68\);

-- Location: LCCOMB_X12_Y5_N8
\tiempo_acceso[20]~69\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tiempo_acceso[20]~69_combout\ = (tiempo_acceso(20) & (!\tiempo_acceso[19]~68\)) # (!tiempo_acceso(20) & ((\tiempo_acceso[19]~68\) # (GND)))
-- \tiempo_acceso[20]~70\ = CARRY((!\tiempo_acceso[19]~68\) # (!tiempo_acceso(20)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tiempo_acceso(20),
	datad => VCC,
	cin => \tiempo_acceso[19]~68\,
	combout => \tiempo_acceso[20]~69_combout\,
	cout => \tiempo_acceso[20]~70\);

-- Location: FF_X12_Y5_N9
\tiempo_acceso[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \tiempo_acceso[20]~69_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	sclr => \estado_actual.Esperando_Puerta~q\,
	ena => \tiempo_acceso[19]~94_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_acceso(20));

-- Location: FF_X12_Y5_N7
\tiempo_acceso[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \tiempo_acceso[19]~67_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	sclr => \estado_actual.Esperando_Puerta~q\,
	ena => \tiempo_acceso[19]~94_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_acceso(19));

-- Location: LCCOMB_X11_Y5_N28
\LessThan2~5\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan2~5_combout\ = (!tiempo_acceso(18) & (!tiempo_acceso(20) & (!tiempo_acceso(19) & !tiempo_acceso(17))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_acceso(18),
	datab => tiempo_acceso(20),
	datac => tiempo_acceso(19),
	datad => tiempo_acceso(17),
	combout => \LessThan2~5_combout\);

-- Location: FF_X12_Y6_N27
\tiempo_acceso[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \tiempo_acceso[13]~55_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	sclr => \estado_actual.Esperando_Puerta~q\,
	ena => \tiempo_acceso[19]~94_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_acceso(13));

-- Location: LCCOMB_X12_Y4_N2
\LessThan2~3\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan2~3_combout\ = (!tiempo_acceso(15) & (!tiempo_acceso(14) & (!tiempo_acceso(16) & !tiempo_acceso(13))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_acceso(15),
	datab => tiempo_acceso(14),
	datac => tiempo_acceso(16),
	datad => tiempo_acceso(13),
	combout => \LessThan2~3_combout\);

-- Location: FF_X12_Y6_N13
\tiempo_acceso[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \tiempo_acceso[6]~41_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	sclr => \estado_actual.Esperando_Puerta~q\,
	ena => \tiempo_acceso[19]~94_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_acceso(6));

-- Location: FF_X12_Y6_N11
\tiempo_acceso[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \tiempo_acceso[5]~39_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	sclr => \estado_actual.Esperando_Puerta~q\,
	ena => \tiempo_acceso[19]~94_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_acceso(5));

-- Location: LCCOMB_X12_Y4_N8
\LessThan2~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan2~1_combout\ = (!tiempo_acceso(8) & (!tiempo_acceso(7) & (!tiempo_acceso(6) & !tiempo_acceso(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_acceso(8),
	datab => tiempo_acceso(7),
	datac => tiempo_acceso(6),
	datad => tiempo_acceso(5),
	combout => \LessThan2~1_combout\);

-- Location: FF_X12_Y6_N23
\tiempo_acceso[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \tiempo_acceso[11]~51_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	sclr => \estado_actual.Esperando_Puerta~q\,
	ena => \tiempo_acceso[19]~94_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_acceso(11));

-- Location: LCCOMB_X11_Y6_N4
\LessThan2~2\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan2~2_combout\ = (!tiempo_acceso(10) & (!tiempo_acceso(9) & (!tiempo_acceso(11) & !tiempo_acceso(12))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_acceso(10),
	datab => tiempo_acceso(9),
	datac => tiempo_acceso(11),
	datad => tiempo_acceso(12),
	combout => \LessThan2~2_combout\);

-- Location: LCCOMB_X12_Y4_N4
\LessThan2~4\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan2~4_combout\ = (\LessThan2~0_combout\ & (\LessThan2~3_combout\ & (\LessThan2~1_combout\ & \LessThan2~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LessThan2~0_combout\,
	datab => \LessThan2~3_combout\,
	datac => \LessThan2~1_combout\,
	datad => \LessThan2~2_combout\,
	combout => \LessThan2~4_combout\);

-- Location: LCCOMB_X12_Y5_N14
\tiempo_acceso[23]~75\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tiempo_acceso[23]~75_combout\ = (tiempo_acceso(23) & (\tiempo_acceso[22]~74\ $ (GND))) # (!tiempo_acceso(23) & (!\tiempo_acceso[22]~74\ & VCC))
-- \tiempo_acceso[23]~76\ = CARRY((tiempo_acceso(23) & !\tiempo_acceso[22]~74\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tiempo_acceso(23),
	datad => VCC,
	cin => \tiempo_acceso[22]~74\,
	combout => \tiempo_acceso[23]~75_combout\,
	cout => \tiempo_acceso[23]~76\);

-- Location: FF_X12_Y5_N15
\tiempo_acceso[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \tiempo_acceso[23]~75_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	sclr => \estado_actual.Esperando_Puerta~q\,
	ena => \tiempo_acceso[19]~94_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_acceso(23));

-- Location: LCCOMB_X12_Y5_N16
\tiempo_acceso[24]~77\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tiempo_acceso[24]~77_combout\ = (tiempo_acceso(24) & (!\tiempo_acceso[23]~76\)) # (!tiempo_acceso(24) & ((\tiempo_acceso[23]~76\) # (GND)))
-- \tiempo_acceso[24]~78\ = CARRY((!\tiempo_acceso[23]~76\) # (!tiempo_acceso(24)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tiempo_acceso(24),
	datad => VCC,
	cin => \tiempo_acceso[23]~76\,
	combout => \tiempo_acceso[24]~77_combout\,
	cout => \tiempo_acceso[24]~78\);

-- Location: FF_X12_Y5_N17
\tiempo_acceso[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \tiempo_acceso[24]~77_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	sclr => \estado_actual.Esperando_Puerta~q\,
	ena => \tiempo_acceso[19]~94_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_acceso(24));

-- Location: LCCOMB_X12_Y5_N18
\tiempo_acceso[25]~79\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tiempo_acceso[25]~79_combout\ = (tiempo_acceso(25) & (\tiempo_acceso[24]~78\ $ (GND))) # (!tiempo_acceso(25) & (!\tiempo_acceso[24]~78\ & VCC))
-- \tiempo_acceso[25]~80\ = CARRY((tiempo_acceso(25) & !\tiempo_acceso[24]~78\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tiempo_acceso(25),
	datad => VCC,
	cin => \tiempo_acceso[24]~78\,
	combout => \tiempo_acceso[25]~79_combout\,
	cout => \tiempo_acceso[25]~80\);

-- Location: FF_X12_Y5_N19
\tiempo_acceso[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \tiempo_acceso[25]~79_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	sclr => \estado_actual.Esperando_Puerta~q\,
	ena => \tiempo_acceso[19]~94_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_acceso(25));

-- Location: LCCOMB_X12_Y5_N20
\tiempo_acceso[26]~81\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tiempo_acceso[26]~81_combout\ = (tiempo_acceso(26) & (!\tiempo_acceso[25]~80\)) # (!tiempo_acceso(26) & ((\tiempo_acceso[25]~80\) # (GND)))
-- \tiempo_acceso[26]~82\ = CARRY((!\tiempo_acceso[25]~80\) # (!tiempo_acceso(26)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tiempo_acceso(26),
	datad => VCC,
	cin => \tiempo_acceso[25]~80\,
	combout => \tiempo_acceso[26]~81_combout\,
	cout => \tiempo_acceso[26]~82\);

-- Location: FF_X12_Y5_N21
\tiempo_acceso[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \tiempo_acceso[26]~81_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	sclr => \estado_actual.Esperando_Puerta~q\,
	ena => \tiempo_acceso[19]~94_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_acceso(26));

-- Location: LCCOMB_X12_Y5_N22
\tiempo_acceso[27]~83\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tiempo_acceso[27]~83_combout\ = (tiempo_acceso(27) & (\tiempo_acceso[26]~82\ $ (GND))) # (!tiempo_acceso(27) & (!\tiempo_acceso[26]~82\ & VCC))
-- \tiempo_acceso[27]~84\ = CARRY((tiempo_acceso(27) & !\tiempo_acceso[26]~82\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_acceso(27),
	datad => VCC,
	cin => \tiempo_acceso[26]~82\,
	combout => \tiempo_acceso[27]~83_combout\,
	cout => \tiempo_acceso[27]~84\);

-- Location: LCCOMB_X12_Y5_N24
\tiempo_acceso[28]~85\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tiempo_acceso[28]~85_combout\ = (tiempo_acceso(28) & (!\tiempo_acceso[27]~84\)) # (!tiempo_acceso(28) & ((\tiempo_acceso[27]~84\) # (GND)))
-- \tiempo_acceso[28]~86\ = CARRY((!\tiempo_acceso[27]~84\) # (!tiempo_acceso(28)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tiempo_acceso(28),
	datad => VCC,
	cin => \tiempo_acceso[27]~84\,
	combout => \tiempo_acceso[28]~85_combout\,
	cout => \tiempo_acceso[28]~86\);

-- Location: FF_X12_Y5_N25
\tiempo_acceso[28]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \tiempo_acceso[28]~85_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	sclr => \estado_actual.Esperando_Puerta~q\,
	ena => \tiempo_acceso[19]~94_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_acceso(28));

-- Location: LCCOMB_X12_Y5_N26
\tiempo_acceso[29]~87\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tiempo_acceso[29]~87_combout\ = (tiempo_acceso(29) & (\tiempo_acceso[28]~86\ $ (GND))) # (!tiempo_acceso(29) & (!\tiempo_acceso[28]~86\ & VCC))
-- \tiempo_acceso[29]~88\ = CARRY((tiempo_acceso(29) & !\tiempo_acceso[28]~86\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_acceso(29),
	datad => VCC,
	cin => \tiempo_acceso[28]~86\,
	combout => \tiempo_acceso[29]~87_combout\,
	cout => \tiempo_acceso[29]~88\);

-- Location: FF_X12_Y5_N29
\tiempo_acceso[30]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \tiempo_acceso[30]~89_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	sclr => \estado_actual.Esperando_Puerta~q\,
	ena => \tiempo_acceso[19]~94_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_acceso(30));

-- Location: FF_X12_Y5_N23
\tiempo_acceso[27]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \tiempo_acceso[27]~83_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	sclr => \estado_actual.Esperando_Puerta~q\,
	ena => \tiempo_acceso[19]~94_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_acceso(27));

-- Location: LCCOMB_X11_Y5_N20
\LessThan2~7\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan2~7_combout\ = (!tiempo_acceso(26) & (!tiempo_acceso(27) & (!tiempo_acceso(28) & !tiempo_acceso(25))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_acceso(26),
	datab => tiempo_acceso(27),
	datac => tiempo_acceso(28),
	datad => tiempo_acceso(25),
	combout => \LessThan2~7_combout\);

-- Location: FF_X12_Y5_N27
\tiempo_acceso[29]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \tiempo_acceso[29]~87_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	sclr => \estado_actual.Esperando_Puerta~q\,
	ena => \tiempo_acceso[19]~94_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_acceso(29));

-- Location: LCCOMB_X12_Y4_N10
\LessThan2~8\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan2~8_combout\ = (!tiempo_acceso(30) & (\LessThan2~7_combout\ & !tiempo_acceso(29)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => tiempo_acceso(30),
	datac => \LessThan2~7_combout\,
	datad => tiempo_acceso(29),
	combout => \LessThan2~8_combout\);

-- Location: LCCOMB_X12_Y4_N28
\LessThan2~9\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan2~9_combout\ = (\LessThan2~6_combout\ & (\LessThan2~5_combout\ & (\LessThan2~4_combout\ & \LessThan2~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LessThan2~6_combout\,
	datab => \LessThan2~5_combout\,
	datac => \LessThan2~4_combout\,
	datad => \LessThan2~8_combout\,
	combout => \LessThan2~9_combout\);

-- Location: LCCOMB_X11_Y6_N2
\ALARMA~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \ALARMA~0_combout\ = (\estado_actual.Paso_l2~q\ & !\LessThan1~1_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \estado_actual.Paso_l2~q\,
	datad => \LessThan1~1_combout\,
	combout => \ALARMA~0_combout\);

-- Location: LCCOMB_X11_Y6_N0
\ALARMA~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \ALARMA~1_combout\ = (\ALARMA~0_combout\ & (!tiempo_acceso(31) & (!\LessThan2~9_combout\))) # (!\ALARMA~0_combout\ & (((\ALARMA~reg0_q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_acceso(31),
	datab => \LessThan2~9_combout\,
	datac => \ALARMA~reg0_q\,
	datad => \ALARMA~0_combout\,
	combout => \ALARMA~1_combout\);

-- Location: FF_X11_Y6_N1
\ALARMA~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \ALARMA~1_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ALARMA~reg0_q\);

-- Location: LCCOMB_X11_Y5_N8
\Motor_Puerta~2\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Motor_Puerta~2_combout\ = (\estado_actual.Esperando_Puerta~q\) # ((\Motor_Puerta~reg0_q\) # (!\estado_actual.Inicial~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \estado_actual.Esperando_Puerta~q\,
	datac => \Motor_Puerta~reg0_q\,
	datad => \estado_actual.Inicial~q\,
	combout => \Motor_Puerta~2_combout\);

-- Location: FF_X11_Y5_N9
\Motor_Puerta~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \Motor_Puerta~2_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Motor_Puerta~reg0_q\);

-- Location: LCCOMB_X13_Y5_N6
\Selector2~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector2~0_combout\ = (\estado_actual.Paso_l0~q\ & ((\LessThan1~1_combout\) # ((\estado_actual.Esperando_Puerta~q\ & !\LessThan0~1_combout\)))) # (!\estado_actual.Paso_l0~q\ & (((\estado_actual.Esperando_Puerta~q\ & !\LessThan0~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \estado_actual.Paso_l0~q\,
	datab => \LessThan1~1_combout\,
	datac => \estado_actual.Esperando_Puerta~q\,
	datad => \LessThan0~1_combout\,
	combout => \Selector2~0_combout\);

-- Location: FF_X13_Y5_N7
\estado_siguiente.Paso_l0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \Selector2~0_combout\,
	ena => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \estado_siguiente.Paso_l0~q\);

-- Location: LCCOMB_X11_Y5_N24
\estado_actual.Paso_l0~feeder\ : cycloneiv_lcell_comb
-- Equation(s):
-- \estado_actual.Paso_l0~feeder_combout\ = \estado_siguiente.Paso_l0~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \estado_siguiente.Paso_l0~q\,
	combout => \estado_actual.Paso_l0~feeder_combout\);

-- Location: FF_X11_Y5_N25
\estado_actual.Paso_l0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \estado_actual.Paso_l0~feeder_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \estado_actual.Paso_l0~q\);

-- Location: LCCOMB_X15_Y5_N20
\Selector36~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector36~0_combout\ = (\estado_actual.Paso_l0~q\ & (((\LessThan1~1_combout\)))) # (!\estado_actual.Paso_l0~q\ & (!\estado_actual.Esperando_Puerta~q\ & (\l0~reg0_q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \estado_actual.Esperando_Puerta~q\,
	datab => \estado_actual.Paso_l0~q\,
	datac => \l0~reg0_q\,
	datad => \LessThan1~1_combout\,
	combout => \Selector36~0_combout\);

-- Location: FF_X15_Y5_N21
\l0~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \Selector36~0_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \l0~reg0_q\);

-- Location: LCCOMB_X11_Y5_N0
\estado_siguiente.Paso_l1~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \estado_siguiente.Paso_l1~1_combout\ = (\LessThan1~1_combout\ & (\estado_actual.Paso_l1~q\)) # (!\LessThan1~1_combout\ & ((\estado_actual.Paso_l0~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \estado_actual.Paso_l1~q\,
	datab => \estado_actual.Paso_l0~q\,
	datac => \LessThan1~1_combout\,
	combout => \estado_siguiente.Paso_l1~1_combout\);

-- Location: FF_X11_Y5_N1
\estado_siguiente.Paso_l1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \estado_siguiente.Paso_l1~1_combout\,
	ena => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \estado_siguiente.Paso_l1~q\);

-- Location: LCCOMB_X11_Y5_N22
\estado_actual.Paso_l1~feeder\ : cycloneiv_lcell_comb
-- Equation(s):
-- \estado_actual.Paso_l1~feeder_combout\ = \estado_siguiente.Paso_l1~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \estado_siguiente.Paso_l1~q\,
	combout => \estado_actual.Paso_l1~feeder_combout\);

-- Location: FF_X11_Y5_N23
\estado_actual.Paso_l1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \estado_actual.Paso_l1~feeder_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \estado_actual.Paso_l1~q\);

-- Location: LCCOMB_X11_Y5_N30
\Selector37~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector37~0_combout\ = (\estado_actual.Paso_l1~q\ & (\LessThan1~1_combout\)) # (!\estado_actual.Paso_l1~q\ & (((!\estado_actual.Esperando_Puerta~q\ & \l1~reg0_q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LessThan1~1_combout\,
	datab => \estado_actual.Esperando_Puerta~q\,
	datac => \l1~reg0_q\,
	datad => \estado_actual.Paso_l1~q\,
	combout => \Selector37~0_combout\);

-- Location: FF_X11_Y5_N31
\l1~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \Selector37~0_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \l1~reg0_q\);

-- Location: LCCOMB_X12_Y6_N0
\Selector38~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector38~0_combout\ = (\estado_actual.Paso_l2~q\ & (((\LessThan1~1_combout\)))) # (!\estado_actual.Paso_l2~q\ & (!\estado_actual.Esperando_Puerta~q\ & (\l2~reg0_q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \estado_actual.Esperando_Puerta~q\,
	datab => \estado_actual.Paso_l2~q\,
	datac => \l2~reg0_q\,
	datad => \LessThan1~1_combout\,
	combout => \Selector38~0_combout\);

-- Location: FF_X12_Y6_N1
\l2~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \Selector38~0_combout\,
	clrn => \ALT_INV_Reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \l2~reg0_q\);

ww_ALARMA <= \ALARMA~output_o\;

ww_Motor_Puerta <= \Motor_Puerta~output_o\;

ww_l0 <= \l0~output_o\;

ww_l1 <= \l1~output_o\;

ww_l2 <= \l2~output_o\;
END structure;


