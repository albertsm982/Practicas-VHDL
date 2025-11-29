library verilog;
use verilog.vl_types.all;
entity LED_vlg_check_tst is
    port(
        LED             : in     vl_logic_vector(7 downto 0);
        Tiempo_Out      : in     vl_logic_vector(3 downto 0);
        sampler_rx      : in     vl_logic
    );
end LED_vlg_check_tst;
