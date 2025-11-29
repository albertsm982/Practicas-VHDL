library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity KEY0 is
    Port ( KEY0 : in STD_LOGIC;
           DIPs : in STD_LOGIC_VECTOR (3 downto 0);
           Potencia : out STD_LOGIC_VECTOR (1 downto 0);
           Tiempo : out STD_LOGIC_VECTOR (3 downto 0));
end KEY0;

architecture Behavioral of KEY0 is
    signal Contador_Potencia : STD_LOGIC_VECTOR (1 downto 0) := "00";
    signal Contador_Tiempo : STD_LOGIC_VECTOR (3 downto 0) := "0000";
    signal Incrementar : boolean := true;
begin

    process(DIPs)
    begin
        if DIPs(0) = '0' then
            Incrementar <= true;
            Contador_Potencia <= "00";
            Contador_Tiempo <= "0000";
        else
            if rising_edge(KEY0) then
                if DIPs = "0001" then
                    if Incrementar then
                        if Contador_Potencia = "11" then
                            Incrementar <= false;
                        else
                            Contador_Potencia <= Contador_Potencia + 1;
                        end if;
                    else
                        if Contador_Potencia = "00" then
                            Incrementar <= true;
                        else
                            Contador_Potencia <= Contador_Potencia - 1;
                        end if;
                    end if;
                end if;
            end if;

            if rising_edge(KEY0) then
                if DIPs /= "0000" and DIPs /= "0001" then
                    if Contador_Tiempo = "1111" then
                        Contador_Tiempo <= "0000";
                    else
                        Contador_Tiempo <= Contador_Tiempo + 1;
                    end if;
                end if;
            end if;
        end if;
    end process;

    Potencia <= Contador_Potencia;
    Tiempo <= Contador_Tiempo;
end Behavioral;
