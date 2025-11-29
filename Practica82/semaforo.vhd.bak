LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE IEEE.STD_LOGIC_UNSIGNED.all;

ENTITY semaforo IS
PORT (reset,clk: IN std_logic;
	sem_veh: OUT std_logic_vector(0 TO 2));
END semaforo;

ARCHITECTURE descripcion OF semaforo
	IS TYPE estado IS (inicial,verde,ambar,rojo);
	CONSTANT Luz_verde: std_logic_vector(0 TO 2):="001";
	CONSTANT Luz_ambar: std_logic_vector(0 TO 2):="010";
	CONSTANT Luz_roja: std_logic_vector(0 TO 2):="100";
	SIGNAL presente: estado:=inicial;
	SIGNAL fin: boolean; -- Indica fin de cuenta
	SIGNAL cuenta: integer RANGE 0 TO 9;

BEGIN

maquina: PROCESS(clk,reset) -- Lo primero es definir la secuencia mediante una máquina de estados: 
BEGIN
	IF reset='1' THEN
		presente<=inicial;
	ELSIF clk='1' AND clk'event
		THEN CASE presente IS
	WHEN inicial=>
		presente<=rojo; 
	WHEN verde=>
		IF fin=true THEN
			presente<=ambar; 
		END IF;
	WHEN ambar=>
		IF fin= true THEN
			presente<=rojo;
		END IF;
	WHEN rojo=>
		IF fin= true THEN
			presente<=verde; 
		END IF;
	END
CASE;
END IF;
END PROCESS maquina;

salida: PROCESS(presente) -- Activación de las salidas. 
BEGIN
	CASE presente
		IS WHEN inicial=>
			sem_veh<=Luz_roja; 
		WHEN verde=>
			sem_veh<= Luz_verde;
		WHEN rojo=>
			sem_veh<= Luz_roja;
		WHEN ambar=>
			sem_veh<=Luz_ambar; 
	END CASE;
END PROCESS salida;

contador: PROCESS(clk) -- El siguiente proceso define el contador BCD:
BEGIN
	IF clk='1' AND clk'event THEN
		IF cuenta=9 THEN 
			cuenta<=0; 
		ELSE 
			cuenta<=cuenta+1;
		END IF;
	END IF;
END PROCESS contador;
-- Después de los 10s, se manda una señal.
fin<=true WHEN cuenta=9 ELSE false;
END descripcion;