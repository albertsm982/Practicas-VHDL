library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_unsigned.all;
-- Esta es la solución al ejercicio 1 de la práctica, que combina multiplexores
-- y comparadores, formados por bloques concurrentes.
-- SELECTOR DEL VALOR MAYOR DE TRES DATOS DADOS A,B y C DE 4 Bits.
ENTITY selec_mayor IS
PORT (
A,B,C : IN std_logic_vector (3 downto 0);
Valor_mayor : OUT std_logic_vector(3 downto 0);
C_mayor : out STD_LOGIC
);
END selec_mayor;
ARCHITECTURE Combinacional OF selec_mayor IS
-- DECLARACIÓN DE CONSTANTES, en este ejemplo no hay.
-- Declaración e inicialización de las señales Ax, Bx, may, men, igu
signal Ax, Bx, Cx, ABx: std_logic_vector(3 downto 0):="0000";
signal men1, men2: std_logic:='0';
BEGIN
-- conexión de los puertos de entrada a los "cables" Ax y Bx
Ax<=A; --no necesario se pueden llevar las señales A, B y C directamente.
Bx<=B;
Cx<=C;
 Comp1:BLOCK
PORT (
X, Y : IN std_logic_vector (3 DOWNTO 0 ) ;
X_may_Y, X_men_Y, X_igu_Y : OUT std_logic
);
-- conexión de los "cables" Ax y Bx a los puertos de entrada y las salidas en el bloque
PORT MAP (X => Ax, Y => Bx, X_men_Y=>men1 ) ;
BEGIN
X_MAY_Y<='1' WHEN X>Y ELSE '0';
X_IGU_Y<='1' WHEN X=Y ELSE '0';
X_MEN_Y<='1' WHEN X<Y ELSE '0';
END BLOCK comp1;
 Comp2:BLOCK
PORT (
X, Y : IN std_logic_vector (3 DOWNTO 0 ) ;
X_may_Y, X_men_Y, X_igu_Y : OUT std_logic
);
-- conexión de los "cables" ABx y Cx a los puertos de entrada y las salidas en el bloque
PORT MAP (X => ABx, Y => Cx, X_men_Y=>men2 ) ;
BEGIN
X_MAY_Y<='1' WHEN X>Y ELSE '0';
X_IGU_Y<='1' WHEN X=Y ELSE '0';
X_MEN_Y<='1' WHEN X<Y ELSE '0';
END BLOCK comp2;
 Mux1:BLOCK
PORT (
X, Y : IN std_logic_vector (3 DOWNTO 0 ) ;
S : IN std_logic ;
Z : OUT std_logic_vector (3 DOWNTO 0 )
);
-- conexión de los "cables" Ax y Bx y S a los puertos de entrada y a la salida Z en el bloque
PORT MAP (X => Ax, Y => Bx, S => men1, Z=>ABx ) ;
BEGIN
Z<=Y WHEN S='1' ELSE X;
END BLOCK Mux1;
 Mux2:BLOCK
PORT (
X, Y : IN std_logic_vector (3 DOWNTO 0 ) ;
S : IN std_logic ;
Z : OUT std_logic_vector (3 DOWNTO 0 )
);
-- conexión de los "cables" ABx y Cx y S a los puertos de entrada y a la salida Z en el bloque
PORT MAP (X => ABx, Y => Cx, S => men2, Z=>Valor_mayor ) ;
BEGIN
Z<=Y WHEN S='1' ELSE X;
END BLOCK Mux2;
C_mayor<=men2; -- conexión final, Si el valor mayor es C se active esta señal binaria
END Combinacional;