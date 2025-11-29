library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity Testbench_CajaFuerte is
end Testbench_CajaFuerte;

architecture Behavioral of Testbench_CajaFuerte is
    signal CLK : STD_LOGIC := '0';
    signal Reset : STD_LOGIC := '0';

    signal ALARMA : STD_LOGIC;
    signal Motor_Puerta, l0, l1, l2 : STD_LOGIC;
begin

    process
    begin
        wait for 5 ns;
        CLK <= not CLK;
    end process;

    CajaFuerte_inst : entity work.CajaFuerte
        port map (
            CLK => CLK,
            Reset => Reset,
            ALARMA => ALARMA,
            Motor_Puerta => Motor_Puerta,
            l0 => l0,
            l1 => l1,
            l2 => l2
        );

    stimulus_process : process
    begin
        -- Test Case 1: Reset y esperar
        Reset <= '1';
        wait for 10 ns;
        Reset <= '0';
        wait for 100 ns;

        -- Test Case 2: Pasar por las barreras sin activar la alarma
        wait for 50 ns;
        assert ALARMA = '0' report "Error: La alarma debería estar desactivada" severity error;

        -- Test Case 3: Esperar a que la alarma se active
        wait for 30 ns;
        assert ALARMA = '1' report "Error: La alarma debería estar activada" severity error;

        wait;
    end process;

end Behavioral;
