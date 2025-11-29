library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
entity placaDeInduccion is
	Port (
		DIP : in STD_LOGIC_VECTOR(3 downto 0);
		KEY0, KEY1 : in STD_LOGIC;
		LED : out STD_LOGIC_VECTOR(7 downto 0)
	);
end placaDeInduccion;
architecture selector of placaDeInduccion is
	signal Potencia : STD_LOGIC_VECTOR(1 downto 0) := "00"; -- Potencia de 0 a 3
	signal Tiempo : STD_LOGIC_VECTOR(3 downto 0) := "0000"; -- Tiempo de 0 a 15
	signal Zona : STD_LOGIC_VECTOR(1 downto 0) := "00"; -- Zona de cocción seleccionada
	signal ON_LED : STD_LOGIC := '0'; -- Indicador de encendido
begin
	process (DIP, KEY0, KEY1)
		begin
			if DIP(0) = '1' then
				 -- Placa encendida
				 ON_LED <= '1';
				 -- Cambiar zona de cocción
				 if KEY1 = '1' then

					 if Zona = "11" then
						Zona <= "00";
					 else
						Zona <= Zona + "01";
					 end if;
				 end if;

				case Zona is
					 when "00" =>
						LED <= "00000001"; -- Ninguna zona activada
					 when "01" =>
						LED <= "00000011"; -- Zona 1 seleccionada
					 when "10" =>
						LED <= "00000101"; -- Zona 2 seleccionada
					 when others =>
						LED <= "00001001"; -- Zona 3 seleccionada
					 end case;
				if KEY0 = '0' then
					 -- Aumentar/disminuir potencia y tiempo
					 if DIP(Zona) = '0' then
						 -- Ajustar potencia
						 if Potencia = "11" then
							Potencia <= "00";
						 else
							Potencia <= Potencia + "01";
						 end if;
					end if;
					if DIP(Zona) = '1' then
					 -- Ajustar tiempo
						if Tiempo = "1111" then
							Tiempo <= "0000";
						else
							Tiempo <= Tiempo + "0001";
						end if;
					end if;
				end if;
			else
			 -- Placa apagada
			 ON_LED <= '0';
			 LED <= "00000000";
			 Potencia <= "000";
			 Tiempo <= "0000";
			 Zona <= "00";
			end if;
		end process;
end selector;
