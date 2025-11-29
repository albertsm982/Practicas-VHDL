library verilog;
use verilog.vl_types.all;
entity sistema_vlg_sample_tst is
    port(
        A               : in     vl_logic;
        Avance_Retroceso: in     vl_logic;
        Permiso         : in     vl_logic;
        ResetExterno    : in     vl_logic;
        sampler_tx      : out    vl_logic
    );
end sistema_vlg_sample_tst;
