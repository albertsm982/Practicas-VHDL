library IEEE;
use IEEE.STD_LOGIC_1164.all;

entity Testbench_CajaFuerte is
end entity Testbench_CajaFuerte;

architecture descripcion of Testbench_CajaFuerte is
	component sistema is
		port (
			CLK, Reset: in std_logic;
			Alarma, Motor_puerta, l0, l1, l2: out std_logic
		);
 end component;
 
signal CLK, Reset, Alarma, Motor_puerta, l0, l1, l2 : std_logic;

begin
 -- Inicialización de señales
Alarma <= '0';
Motor_puerta <= '0';
l0 <= '0';
l1 <= '0';
l2 <= '0';

 conexion: sistema port map(CLK, Reset, Alarma, Motor_puerta, l0, l1, l2);
 
 -- Simulación de entrada
CLK_in : process
	begin
	CLK <= '0';
	wait for 10 ns;
	CLK <= '1';
	wait for 10 ns;
	end process;

P_Reset : PROCESS
	Begin
	Reset <= '1';
	wait FOR 10 ns;
	Reset <= '0';
	wait FOR 400 ns;
	Reset <= '1';
	wait FOR 20 ns;
	Reset <= '0';
	wait;
END PROCESS P_Reset;

end architecture descripcion;
