library verilog;
use verilog.vl_types.all;
entity semaforo_vlg_check_tst is
    port(
        sem_veh         : in     vl_logic_vector(0 to 2);
        sampler_rx      : in     vl_logic
    );
end semaforo_vlg_check_tst;
