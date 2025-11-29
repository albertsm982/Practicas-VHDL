library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity LED is
    Port ( 
        CLK      : in STD_LOGIC;
        DIPs     : in STD_LOGIC_VECTOR(3 downto 0);
        Potencia : in STD_LOGIC_VECTOR(1 downto 0);
        Tiempo   : in STD_LOGIC_VECTOR(3 downto 0);
		  Tiempo_Out : out STD_LOGIC_VECTOR(3 downto 0);
		  Zona     : in STD_LOGIC_VECTOR(1 downto 0);
        LED      : out STD_LOGIC_VECTOR(7 downto 0)
    );
end LED;

architecture Behavioral of LED is
    signal led_output : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
	 signal pulsos : integer := 0;
	 signal segundos: integer:= 0;
	 signal T : integer := 1;
	 signal tiempo2: STD_LOGIC_VECTOR(3 downto 0);
begin
    process(CLK)
    begin
        if rising_edge(CLK) then
				pulsos <= pulsos + 1;
				segundos <= segundos + 1;
            if DIPs(0) = '0' then
					 tiempo2 <= Tiempo;
					 led_output <= "00000000";
					 T <= 1;
					 pulsos <= 0;
					 segundos <= 0;
            else
               led_output(0) <= '1';
					if DIPs = "0001" then
						led_output(7 downto 4) <= "00" & Potencia;
					else
						led_output(7 downto 4) <= tiempo2;
					end if;
					
					if Potencia = "01" then
						if T = 1 or T = 5 then
							if pulsos <= 4 then
								if Zona = "01" then
									led_output(1) <= '1';
								elsif Zona = "10" then
									led_output(2) <= '1';
								elsif Zona = "11" then
									led_output(3) <= '1';
								end if;
							else
								led_output(3 downto 1) <= "000";
							end if;
						elsif T = 2 or T = 4 then
							if pulsos <= 16 then
								if Zona = "01" then
									led_output(1) <= '1';
								elsif Zona = "10" then
									led_output(2) <= '1';
								elsif Zona = "11" then
									led_output(3) <= '1';
								end if;
							else
								led_output(3 downto 1) <= "000";
							end if;
						elsif T = 3 then
							if pulsos <= 32 then
								if Zona = "01" then
									led_output(1) <= '1';
								elsif Zona = "10" then
									led_output(2) <= '1';
								elsif Zona = "11" then
									led_output(3) <= '1';
								end if;
							else
								led_output(3 downto 1) <= "000";
							end if;
						end if;
						if pulsos >= 40 then
							pulsos <= 0;
							if T = 5 then
								T <= 1;
							else
								T <= T + 1;
							end if;
                  end if;
					elsif Potencia = "10" then
						if T = 1 or T = 5 then
							if pulsos <= 2 then
								if Zona = "01" then
									led_output(1) <= '1';
								elsif Zona = "10" then
									led_output(2) <= '1';
								elsif Zona = "11" then
									led_output(3) <= '1';
								end if;
							else
								led_output(3 downto 1) <= "000";
							end if;
						elsif T = 2 or T = 4 then
							if pulsos <= 8 then
								if Zona = "01" then
									led_output(1) <= '1';
								elsif Zona = "10" then
									led_output(2) <= '1';
								elsif Zona = "11" then
									led_output(3) <= '1';
								end if;
							else
								led_output(3 downto 1) <= "000";
							end if;
						elsif T = 3 then
							if pulsos <= 16 then
								if Zona = "01" then
									led_output(1) <= '1';
								elsif Zona = "10" then
									led_output(2) <= '1';
								elsif Zona = "11" then
									led_output(3) <= '1';
								end if;
							else
								led_output(3 downto 1) <= "000";
							end if;
						end if;						
						if pulsos >= 20 then
							pulsos <= 0;
                     if T = 5 then
								T <= 1;
							else
								T <= T + 1;
							end if;
                  end if;
					elsif Potencia = "11" then
						if T = 1 or T = 5 then
							if pulsos <= 1 then
								if Zona = "01" then
									led_output(1) <= '1';
								elsif Zona = "10" then
									led_output(2) <= '1';
								elsif Zona = "11" then
									led_output(3) <= '1';
								end if;
							else
								led_output(3 downto 1) <= "000";
							end if;
						elsif T = 2 or T = 4 then
							if pulsos <= 4 then
								if Zona = "01" then
									led_output(1) <= '1';
								elsif Zona = "10" then
									led_output(2) <= '1';
								elsif Zona = "11" then
									led_output(3) <= '1';
								end if;
							else
								led_output(3 downto 1) <= "000";
							end if;
						elsif T = 3 then
							if pulsos <= 8 then
								if Zona = "01" then
									led_output(1) <= '1';
								elsif Zona = "10" then
									led_output(2) <= '1';
								elsif Zona = "11" then
									led_output(3) <= '1';
								end if;
							else
								led_output(3 downto 1) <= "000";
							end if;
						end if;						
						if pulsos >= 10 then
							pulsos <= 0;
                     if T = 5 then
								T <= 1;
							else
								T <= T + 1;
							end if;
                  end if;
					else
						pulsos <= 0;
						T <= 1;
						led_output(3 downto 1) <= "000";
					end if;
					
					if segundos = 59 then
						segundos <= 0;
						if Tiempo /= "0000" then
							tiempo2 <= Tiempo - 1;
						else
							tiempo2 <= "0000";
						end if;
					else
						segundos <= segundos + 1;
					end if;
				end if;
        end if;
    end process;
	 
	 Tiempo_Out <= tiempo2;
    LED <= led_output;
end Behavioral;
