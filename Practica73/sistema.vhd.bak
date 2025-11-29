library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.STD_LOGIC_UNSIGNED.all;

entity sistema is
    port (
        A, Permiso, Avance_Retroceso, ResetExterno: in std_logic;
        Ok_posicion: out std_logic;
        Q : buffer std_logic_vector(3 downto 0)
    );
end entity sistema;

architecture contador of sistema is
    -- Declaración de señales
    signal pulsos : std_logic_vector(2 downto 0) := "000";
    signal vueltas : std_logic_vector(3 downto 0) := "0000";
begin
    process (A, Permiso, Avance_Retroceso, ResetExterno, pulsos, vueltas)
    begin
        if ResetExterno = '1' then
            Q <= (others => '0');
            vueltas <= (others => '0');
            pulsos <= (others => '0');
				
        elsif A = '1' and A'event then
		  
				if vueltas = "1010" then
					Ok_posicion <= '1';
				else
					Ok_posicion <= '0';
				end if;
				
				if Permiso = '1' then
                if Avance_Retroceso = '1' then
                    Q <= Q + 1;
                    pulsos <= pulsos + 1;
						  if pulsos = "011" then
								vueltas <= vueltas + 1;
								pulsos <= "000";
								if vueltas = "1010" then
									Ok_posicion <= '1';
								end if;
							end if;
                else
                    if Q > "0000" then
                        Q <= Q - 1;
								pulsos <= pulsos - 1;
								if pulsos = "000" then
									vueltas <= vueltas - 1;
									pulsos <= "100";
									if vueltas = "1010" then
										Ok_posicion <= '1';
									end if;
								end if;
                    else
                        Q <= (others => '0');
                        pulsos <= pulsos - 1;
                    end if;
                end if;
            end if;
        end if;
    end process;
end architecture contador;
