library IEEE;
use IEEE.STD_LOGIC_1164.all;
entity prueba is
end prueba;
architecture descripcion of prueba is
component contador is
port (
CLK, Reset, Permiso, asc_desc, Carga: in std_logic;
Valor_precarga : in std_logic_vector(5 downto 0);
Q : buffer std_logic_vector(5 downto 0)
 );
end component;
signal CLK, Reset, Permiso, asc_desc, Carga: std_logic;
signal Valor_precarga: std_logic_vector (5 downto 0):="111100";
signal Q: std_logic_vector(5 downto 0);
Begin
conexion_prueba: contador PORT MAP(CLK, Reset, Permiso, asc_desc, Carga, Valor_precarga,Q);
-- CLOCK
clk_in:process
Begin
clk<='0';
wait for 2.5 ns;
clk <='1';
wait for 2.5 ns;
end process;
--Reset
P_Reset: PROCESS
Begin
Reset <= '1';
wait FOR 10 ns;
Reset <= '0';
wait FOR 310 ns;
Reset <= '1';
wait FOR 10 ns;
Reset <= '0';
wait;
END PROCESS P_Reset;
-- asc_desc
P_asc_desc: PROCESS
Begin
asc_desc <= '1';
wait FOR 75 ns;
asc_desc <= '0';
wait FOR 75 ns;
asc_desc <= '1';
wait FOR 75 ns;
asc_desc <= '0';
wait FOR 75 ns;
asc_desc <= '1';
wait FOR 75 ns;
asc_desc <= '0';
wait;
END PROCESS P_asc_desc;
-- Carga
P_Carga: PROCESS
Begin
Carga <= '0';
wait FOR 200 ns;
Carga <= '1';
wait FOR 10 ns;
Carga <= '0';
wait;
END PROCESS P_Carga;
-- Valor_precarga
P_Valor_precarga: PROCESS
Begin
Valor_precarga <= "010101"; --21d
wait;
END PROCESS P_Valor_precarga;
-- Permiso
P_Permiso: PROCESS
Begin
Permiso <= '1';
wait FOR 220 ns;
Permiso <= '0';
wait FOR 70ns;
Permiso <= '1';
wait;
END PROCESS P_Permiso;
-- Notificaciones
notificaciones :process
Begin
wait for 3 ns;
assert not(Q="000000") report "Puesta a cero" severity error;
wait for 17 ns;
IF (asc_desc='1') then report "Contaje ascendente" severity note; end if;
wait for 60 ns;
assert not(asc_desc='0') report "Contaje descendente" severity note;
wait for 100 ns;
--no se CUMPLE NO se EJECUTA
assert (asc_desc='1') report "Contaje ascendente" severity note;
wait for 50 ns;
assert not(Reset='0' and Q="000000") report "Puesta a cero" severity warning;
wait for 30 ns;
assert not(Permiso='0') report "Contador parado" severity warning;
wait; --para este proceso
end process;
end descripcion;