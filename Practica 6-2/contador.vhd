library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_unsigned.all;
entity contador is
port (
CLK, Reset, Permiso, asc_desc, Carga: in std_logic;
Valor_precarga : in std_logic_vector(5 downto 0);
Q : buffer std_logic_vector(5 downto 0)
);
end entity;
architecture fun_contador of contador is
-- signal aux_Q : std_logic_vector(5 downto 0); -- si la salida Q es out
begin
process(CLK) -- MEJOR (clk,reset) que tiene en cuenta el reset para ejecutar el process
begin
if Reset = '1' then
Q <= (others => '0'); -- equivale a q<="000000";
elsif clk='1' and clk'event then -- Se evalúa el flanco de subida
if Permiso = '1' then -- Y si hay permiso
if Carga = '1' then
Q <= Valor_precarga; -- carga
else
if asc_desc = '1' then -- o cuenta
Q <= Q + 1; -- ascendente o
else
Q <= Q - 1; -- descendente
end if;
end if;
end if;
end if;
end process;
end architecture; 