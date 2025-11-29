library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.STD_LOGIC_UNSIGNED.all; -- se usa para poder sumar datos std_logic_vect....
entity contador1 is
port(
clk : in STD_LOGIC;
Q : out STD_LOGIC_VECTOR(5 downto 0)
 );
end contador1;
architecture contador_asc of contador1 is
 SIGNAL count: STD_LOGIC_VECTOR(5 downto 0):="000000"; -- iniciar señal
begin
upcount: process (clk)
begin
if (clk'event and clk= '1') then
count <= count + 1;
end if;
end process upcount;
Q<=count;
end contador_asc;