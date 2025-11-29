library verilog;
use verilog.vl_types.all;
entity CajaFuerte_vlg_sample_tst is
    port(
        CLK             : in     vl_logic;
        Reset           : in     vl_logic;
        sampler_tx      : out    vl_logic
    );
end CajaFuerte_vlg_sample_tst;
