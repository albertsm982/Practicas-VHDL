library verilog;
use verilog.vl_types.all;
entity contador_vlg_sample_tst is
    port(
        asc_desc        : in     vl_logic;
        Carga           : in     vl_logic;
        CLK             : in     vl_logic;
        Permiso         : in     vl_logic;
        Reset           : in     vl_logic;
        Valor_precarga  : in     vl_logic_vector(5 downto 0);
        sampler_tx      : out    vl_logic
    );
end contador_vlg_sample_tst;
