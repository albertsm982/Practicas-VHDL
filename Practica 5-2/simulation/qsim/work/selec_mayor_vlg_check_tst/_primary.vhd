library verilog;
use verilog.vl_types.all;
entity selec_mayor_vlg_check_tst is
    port(
        C_mayor         : in     vl_logic;
        Valor_mayor     : in     vl_logic_vector(3 downto 0);
        sampler_rx      : in     vl_logic
    );
end selec_mayor_vlg_check_tst;
