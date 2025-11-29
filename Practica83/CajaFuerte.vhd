	library ieee;
	use ieee.std_logic_1164.all;

	entity CajaFuerte is
		 port (
			  CLK : in std_logic;
			  Reset : in std_logic;
			  Alarma : buffer std_logic;
			  Motor_puerta : out std_logic;
			  l0 : out std_logic;
			  l1 : out std_logic;
			  l2 : out std_logic
		 );
	end entity CajaFuerte;

	architecture Behavioral of CajaFuerte is
		 signal contador : integer range 0 to 60 := 0;
	begin
		 process (CLK, Reset)
		 begin
			  if Reset = '1' then
					contador <= 0;
					Alarma <= '0';
					Motor_puerta <= '0';
					l0 <= '0';
					l1 <= '0';
					l2 <= '0';
			  elsif rising_edge(CLK) then
			  
					case contador is
						 when 0 to 9 =>
							  l0 <= '0';
							  l1 <= '0';
							  l2 <= '0';
						 when 10 to 19 =>
							  l0 <= '1';
							  l1 <= '0';
							  l2 <= '0';
						 when 20 to 29 =>
							  l0 <= '1';
							  l1 <= '1';
							  l2 <= '0';
						 when others =>
							  l0 <= '1';
							  l1 <= '1';
							  l2 <= '1';
					end case;

					if contador >= 30 then
						 Alarma <= '1';
					else
						 Alarma <= '0';
					end if;

					if Reset = '0' and Alarma = '0' then
						 Motor_puerta <= '1';
					else
						 Motor_puerta <= '0';
					end if;

					contador <= contador + 2; -- contador + 2 debido a que así se actualiza una puerta en un multiplo de 10
			  end if;
		 end process;
	end architecture Behavioral;
