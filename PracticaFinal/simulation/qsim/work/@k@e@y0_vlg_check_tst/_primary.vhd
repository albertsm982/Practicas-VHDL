library verilog;
use verilog.vl_types.all;
entity KEY0_vlg_check_tst is
    port(
        Potencia        : in     vl_logic_vector(1 downto 0);
        Tiempo          : in     vl_logic_vector(3 downto 0);
        sampler_rx      : in     vl_logic
    );
end KEY0_vlg_check_tst;
