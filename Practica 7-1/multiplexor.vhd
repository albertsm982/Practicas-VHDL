library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_unsigned.all;
entity mux is
port (
en0 : in std_logic_vector(3 downto 0);
en1 : in std_logic_vector(3 downto 0);
Sel : in std_logic;
Z : out std_logic_vector(3 downto 0)
);
end entity;
architecture mux_arch of mux is
begin
process (Sel, en0, en1)
begin
if Sel = '0' then
Z <= en0;
else
Z <= en1;
end if;
end process;
end architecture;