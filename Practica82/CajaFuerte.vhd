library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity CajaFuerte is
    Port ( CLK : in STD_LOGIC;
           Reset : in STD_LOGIC;
           ALARMA : out STD_LOGIC;
           Motor_Puerta : out STD_LOGIC;
           l0, l1, l2 : out STD_LOGIC);
end CajaFuerte;

architecture Behavioral of CajaFuerte is
    type Estado is (Inicial, Esperando_Puerta, Paso_l0, Paso_l1, Paso_l2, Alarma_Activada);
    signal estado_actual, estado_siguiente : Estado;
    signal contador, tiempo_acceso : integer := 0;

begin
    process (CLK, Reset)
    begin
        if Reset = '1' then
            estado_actual <= Inicial;
            contador <= 0;
            tiempo_acceso <= 0;
            ALARMA <= '0';
            Motor_Puerta <= '0';
            l0 <= '0';
            l1 <= '0';
            l2 <= '0';
        elsif rising_edge(CLK) then
            estado_actual <= estado_siguiente;
            contador <= contador + 1;

            case estado_actual is
                when Inicial =>
                    Motor_Puerta <= '1';
                    if contador = 0 then
                        estado_siguiente <= Esperando_Puerta;
                    else
                        estado_siguiente <= Inicial;
                    end if;

                when Esperando_Puerta =>
                    Motor_Puerta <= '1';
                    tiempo_acceso <= 0;
                    l0 <= '0';
                    l1 <= '0';
                    l2 <= '0';
                    if contador >= 10 then
                        estado_siguiente <= Paso_l0;
                    else
                        estado_siguiente <= Esperando_Puerta;
                    end if;

                when Paso_l0 =>
                    l0 <= '1';
                    if contador >= 20 then
                        l0 <= '0';
                        tiempo_acceso <= tiempo_acceso + 10;
                        estado_siguiente <= Paso_l1;
                    else
                        estado_siguiente <= Paso_l0;
                    end if;

                when Paso_l1 =>
                    l1 <= '1';
                    if contador >= 20 then
                        l1 <= '0';
                        tiempo_acceso <= tiempo_acceso + 10;
                        estado_siguiente <= Paso_l2;
                    else
                        estado_siguiente <= Paso_l1;
                    end if;

                when Paso_l2 =>
                    l2 <= '1';
                    if contador >= 20 then
                        l2 <= '0';
                        tiempo_acceso <= tiempo_acceso + 10;
                        estado_siguiente <= Inicial;
                        if tiempo_acceso >= 30 then
                            ALARMA <= '1';
                        else
                            ALARMA <= '0';
                        end if;
                    else
                        estado_siguiente <= Paso_l2;
                    end if;

                when others =>
                    estado_siguiente <= Inicial;
            end case;
        end if;
    end process;

end Behavioral;
