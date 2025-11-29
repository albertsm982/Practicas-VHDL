library IEEE;
use IEEE.std_logic_1164.all;
-- 1.- SE DECLARA UNA ENTIDAD VACÍA
entity mux_bp is
end;
architecture serie of mux_bp is
-- 2.- DECLARACIÓN DEL COMPONENTE A PROBAR
component MUX is
port (
en0 : in std_logic_vector(3 downto 0);
en1 : in std_logic_vector(3 downto 0);
Sel : in std_logic;
Z : out std_logic_vector(3 downto 0)
);
end component ;
-- 3.- DECLARACIÓN DE LAS SEÑALES (LOS CABLES) A CONECTAR
signal en0, en1, cable_Z: std_logic_vector(3 downto 0);
signal sel: std_logic;
begin
-- 4.- CONEXIÓN DEL COMPONENTE AL BANCO DE PRUEBA
conexion: mux port map(en0=>en0, en1=> en1, sel=> sel, Z => cable_Z);
-- 5.- GENERACIÓN DE ESTÍMULOS
Estimulo1: process
begin
sel <= '0'; en0 <= "0000"; en1 <= "1000"; wait for 30 ns;
en0 <= "0001"; en1 <= "1001"; wait for 30 ns;
sel <= '1'; en0 <= "0110"; en1 <= "1110"; wait for 30 ns;
en0 <= "0011"; en1 <= "1111"; wait for 30 ns;
wait;
end process;
notificaciones: process
 begin
wait for 8ns;
IF cable_Z="0000" then
 --ASSERT NOT(cable_Z="0000") REPORT "CORRECTO" SEVERITY WARNING;
END IF;
wait for 4ns;
ASSERT NOT(cable_Z="0011")REPORT "ELEGIDA ENTRADA en0" SEVERITY ERROR;
wait for 30ns;
end process;
end;
