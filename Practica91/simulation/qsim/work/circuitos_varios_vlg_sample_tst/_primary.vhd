library verilog;
use verilog.vl_types.all;
entity circuitos_varios_vlg_sample_tst is
    port(
        A               : in     vl_logic;
        B               : in     vl_logic;
        C               : in     vl_logic;
        CLK             : in     vl_logic;
        CLRN            : in     vl_logic;
        D               : in     vl_logic;
        LD              : in     vl_logic;
        SER             : in     vl_logic;
        ST              : in     vl_logic;
        sampler_tx      : out    vl_logic
    );
end circuitos_varios_vlg_sample_tst;
