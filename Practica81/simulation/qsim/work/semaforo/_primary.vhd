library verilog;
use verilog.vl_types.all;
entity semaforo is
    port(
        reset           : in     vl_logic;
        clk             : in     vl_logic;
        sem_veh         : out    vl_logic_vector(0 to 2)
    );
end semaforo;
