library verilog;
use verilog.vl_types.all;
entity KEY1_vlg_check_tst is
    port(
        Zona            : in     vl_logic_vector(1 downto 0);
        sampler_rx      : in     vl_logic
    );
end KEY1_vlg_check_tst;
