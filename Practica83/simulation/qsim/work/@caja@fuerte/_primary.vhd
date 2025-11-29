library verilog;
use verilog.vl_types.all;
entity CajaFuerte is
    port(
        CLK             : in     vl_logic;
        Reset           : in     vl_logic;
        Alarma          : out    vl_logic;
        Motor_puerta    : out    vl_logic;
        l0              : out    vl_logic;
        l1              : out    vl_logic;
        l2              : out    vl_logic
    );
end CajaFuerte;
