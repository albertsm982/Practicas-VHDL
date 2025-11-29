library verilog;
use verilog.vl_types.all;
entity CajaFuerte_vlg_check_tst is
    port(
        Alarma          : in     vl_logic;
        l0              : in     vl_logic;
        l1              : in     vl_logic;
        l2              : in     vl_logic;
        Motor_puerta    : in     vl_logic;
        sampler_rx      : in     vl_logic
    );
end CajaFuerte_vlg_check_tst;
