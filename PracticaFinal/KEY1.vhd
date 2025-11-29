library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity KEY1 is
    Port ( KEY1 : in STD_LOGIC;
           DIPs : in STD_LOGIC_VECTOR (3 downto 0);
           Zona : out STD_LOGIC_VECTOR (1 downto 0));
end KEY1;

architecture Behavioral of KEY1 is
    signal Zona_internal : STD_LOGIC_VECTOR (1 downto 0) := "00";
begin
    process(KEY1, DIPs)
    begin
		if DIPs(0) = '0' then
			Zona_internal <= "00";
		else
			  if rising_edge(KEY1) then
				 Zona_internal <= Zona_internal + 1;
				 
				 if Zona_internal = "11" then
					  Zona_internal <= "00";
				 end if;
			  end if;
		end if;

        Zona <= Zona_internal;
    end process;
end Behavioral;
