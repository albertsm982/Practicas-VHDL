-------------------------------------------------------------------------------
--
-- Title       : semaforo
-- Design      : semaforo
-- Author      : admin
-- Company     : Tecnolog�a Electr�nica
--
-------------------------------------------------------------------------------
--
-- File        : semaforo.vhd
-- Generated   : Wed Oct 17 11:12:58 2012
-- From        : interface description file
-- By          : Itf2Vhdl ver. 1.22
--
-------------------------------------------------------------------------------
--
-- Description : 
--
-------------------------------------------------------------------------------

--{{ Section below this comment is automatically maintained
--   and may be overwritten
--{entity {semaforo} architecture {descripcion}}

library IEEE;
use IEEE.STD_LOGIC_1164.all;

entity semaforo is
	 port(
		 reset : in STD_LOGIC;
		 clk : in STD_LOGIC;
		 sem_veh : out STD_LOGIC_VECTOR(0 to 2);
		 sem_peat : out STD_LOGIC;
		 boton: in std_logic 
	     );
end semaforo;

--}} End of automatically maintained section

architecture descripcion of semaforo is
	TYPE estado IS (inicial,verde, ambar,rojo);
	CONSTANT Luz_verde: std_logic_vector(0 TO 2):="001";
	CONSTANT Luz_ambar: std_logic_vector(0 TO 2):="010";
	CONSTANT Luz_roja: std_logic_vector(0 TO 2):="100";	
	constant luz_verde_peat: std_logic:='1';
	constant luz_roja_peat: std_logic:='0';
	SIGNAL presente: estado:=inicial;
	SIGNAL rst_cont: boolean:=false; -- Pone a cero la cuenta
	SIGNAL fin_verde: boolean;  -- Indica fin de cuenta
	SIGNAL fin_ambar: boolean;
	SIGNAL fin: boolean;
	SIGNAL cuenta: integer RANGE 0 TO 100;
	SIGNAL espera:std_logic:='0';
	
BEGIN
maquina: PROCESS(clk,reset) -- Lo primero es definir la secuencia mediante una m�quina de estados:
BEGIN
	IF reset='1' THEN
	presente<=inicial; 
	ELSIF clk='1' AND clk'event THEN
					 
		CASE presente IS
			WHEN inicial=>	  
			presente<=verde;
			WHEN verde=>   
				if boton='1' then espera<='1'; end if;
				IF fin_verde=true then 
				presente<=ambar;
				END IF;
			WHEN ambar=>
				IF fin_ambar=true then
				presente<=rojo;
				END IF;
			WHEN rojo=>
				IF fin=true then
				presente<=verde;espera<='0';
				END IF;
		END CASE;
	END IF;
END PROCESS maquina; 

salida: PROCESS(presente) -- Activaci�n de las salidas.
BEGIN
	CASE presente IS
		WHEN inicial=>
		sem_veh<= Luz_roja; sem_peat<=luz_roja_peat; rst_cont<=true;
		WHEN verde=>
		sem_veh<= Luz_verde; sem_peat<=luz_roja_peat;  rst_cont<=false;
		WHEN rojo=>
		sem_veh<= Luz_roja;	 sem_peat<=luz_verde_peat;
		if cuenta=49 THEN rst_cont<=true; END IF;
		WHEN ambar=>
		sem_veh<=Luz_ambar;	sem_peat<=luz_roja_peat;
	END CASE;
END PROCESS salida;

contador: PROCESS(clk,boton,espera) -- El siguiente proceso define el contador:
BEGIN 
	IF clk='1' AND clk'event THEN
		if espera='1' then		
			if fin=true THEN cuenta<=0;  ELSE cuenta<=cuenta+1; END IF;
		end if;
	END IF;
END PROCESS contador;  

-- Despu�s de los 10s, se manda una se�al.
fin_verde<=true when cuenta=29 else false;
fin_ambar<=true when cuenta=39 else false;
fin<=true when cuenta=50 else false; 
--rst_cont<=true WHEN cuenta=49 ELSE false;	  
	
END descripcion;

