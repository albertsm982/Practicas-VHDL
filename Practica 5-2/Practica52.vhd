library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_unsigned.all;

-- En esta practica se compararán 8 elementos entre sí y se verá si
-- todas las comparaciones han dado afirmativo, en este caso, se
-- devolverá un uno, en caso contrario, un cero.
ENTITY comparador IS
	PORT (
		A0,A1,A2,A3 : IN std_logic_vector (3 downto 0);
		X : out STD_LOGIC
		);
END comparador;

ARCHITECTURE Combinacional OF comparador IS
-- DECLARACIÓN DE CONSTANTES
	signal C0: std_logic_vector(3 downto 0):="0000";
	signal C1: std_logic_vector(3 downto 0):="0001";
	signal C2: std_logic_vector(3 downto 0):="0010";
	signal C3: std_logic_vector(3 downto 0):="0011";
	
	signal A0x, A1x, A2x, A3x: std_logic_vector(3 downto 0);
-- DECLARACIÓN DE SEÑALES LÓGICAS
	signal V, W, Y, Z: std_logic:='0';

BEGIN
-- Conexión de los puertos de entrada a los "cables" Ax y Cx
	A0x <= A0;
	A1x <= A1;
	A2x <= A2;
	A3x <= A3;
	
-- PRIMER COMPARADOR
	Comp0: BLOCK
	PORT (
		A, C : IN std_logic_vector (3 DOWNTO 0 ) ;
		A_IGU_C : OUT std_logic
	);

	PORT MAP (A => A0x, C => C0, A_IGU_C => V ) ;
	BEGIN
		A_IGU_C <= '1' WHEN A = C ELSE '0';
	END BLOCK Comp0;

-- SEGUNDO COMPARADOR
	Comp1: BLOCK
	PORT (
		A, C : IN std_logic_vector (3 DOWNTO 0 ) ;
		A_IGU_C : OUT std_logic
	);

	PORT MAP (A => A1x, C => C1, A_IGU_C => W ) ;
	BEGIN
		A_IGU_C <= '1' WHEN A = C ELSE '0';
	END BLOCK Comp1;

-- TERCER COMPARADOR
	
	Comp2: BLOCK
	PORT (
		A, C : IN std_logic_vector (3 DOWNTO 0 ) ;
		A_IGU_C : OUT std_logic
	);

	PORT MAP (A => A2x, C => C2, A_IGU_C => Y ) ;
	BEGIN
		A_IGU_C <= '1' WHEN A = C ELSE '0';
	END BLOCK Comp2;

-- CUARTO COMPARADOR

	Comp3: BLOCK
	PORT (
		A, C : IN std_logic_vector (3 DOWNTO 0 ) ;
		A_IGU_C : OUT std_logic
	);

	PORT MAP (A => A3x, C => C3, A_IGU_C => Z ) ;
	BEGIN
		A_IGU_C <= '1' WHEN A = C ELSE '0';
	END BLOCK Comp3;
	
	X <= V and W and Y and Z;
	
	-- conexión final; si el valor mayor es C se activa esta señal binaria

END Combinacional;
