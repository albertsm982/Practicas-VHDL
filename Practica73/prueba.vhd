library IEEE;
use IEEE.STD_LOGIC_1164.all;

entity prueba is
end entity prueba;

architecture descripcion of prueba is
  component sistema is
    port (
      A, Permiso, Avance_Retroceso, ResetExterno: in std_logic;
      Ok_posicion: out std_logic;
      Q: out std_logic_vector(3 downto 0)
    );
  end component;

  signal A, Permiso, Avance_Retroceso, ResetExterno, Ok_posicion: std_logic;
  signal Q: std_logic_vector(3 downto 0);

begin
  conexion: sistema port map(A, Permiso, Avance_Retroceso, ResetExterno, Ok_posicion, Q);


  
  -- Simulación de entrada
	A_in:process
		begin
			A <= '0';
			wait for 2.5 ns;
			A <= '1';
			wait for 2.5 ns;
		end process;
  
	P_Permiso: PROCESS
		Begin
			Permiso <= '1';
			wait FOR 210 ns;
			Permiso <= '0';
			wait FOR 20 ns;
			Permiso <= '1';
			wait FOR 170 ns;
			Permiso <= '1';
			wait;
		END PROCESS P_Permiso;


	P_Avance_Retroceso: PROCESS
		Begin
			Avance_Retroceso <= '1';
			wait FOR 75 ns;
			Avance_Retroceso <= '0';
			wait FOR 25 ns;
			Avance_Retroceso <= '1';
			wait FOR 75 ns;
			Avance_Retroceso <= '0';
			wait FOR 25 ns;
			Avance_Retroceso <= '1';
			wait;
		END PROCESS P_Avance_Retroceso;

		
	P_ResetExterno: PROCESS
		Begin
			ResetExterno <= '1';
			wait FOR 10 ns;
			ResetExterno <= '0';
			wait FOR 380 ns;
			ResetExterno <= '1';
			wait FOR 20 ns;
			ResetExterno <= '0';
			wait;
		END PROCESS P_ResetExterno;


  -- Notificaciones
	notificaciones: process
		begin
			wait for 5 ns;
			assert not(Q="0000") report "Reset puesta a cero" severity error;
			
			wait for 15 ns;
			IF (Avance_Retroceso='1') then report "Cuenta bien ascendente" severity note; end if;
			
			wait for 70 ns;
			assert not(Avance_Retroceso='0') report "Cuenta bien descendente" severity note;
			
			wait for 90 ns;
			assert (Avance_Retroceso='1') report "Contaje ascendente" severity note;
			
			wait for 50 ns;
			assert not(ResetExterno='0' and Q="0000") report "Puesta a cero" severity warning;
			
			wait for 30 ns;
			assert not(Permiso='0') report "Contador parado" severity warning; 
			
			wait;
	end process;

end architecture descripcion;
