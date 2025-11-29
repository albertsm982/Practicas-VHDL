library verilog;
use verilog.vl_types.all;
entity practicaFinal_vlg_sample_tst is
    port(
        CLK             : in     vl_logic;
        DIPs            : in     vl_logic_vector(3 downto 0);
        KEY0            : in     vl_logic;
        KEY1            : in     vl_logic;
        sampler_tx      : out    vl_logic
    );
end practicaFinal_vlg_sample_tst;
