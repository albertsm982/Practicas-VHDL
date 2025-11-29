library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity DIP is
    Port ( DIPs : in STD_LOGIC_VECTOR (3 downto 0);
           Signal_DIPs : out STD_LOGIC_VECTOR (3 downto 0));
end DIP;

architecture Behavioral of DIP is
begin
    process(DIPs)
    begin
        Signal_DIPs <= DIPs;
    end process;
end Behavioral;
