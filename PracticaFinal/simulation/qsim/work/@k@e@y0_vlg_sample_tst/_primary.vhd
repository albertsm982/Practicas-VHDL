library verilog;
use verilog.vl_types.all;
entity KEY0_vlg_sample_tst is
    port(
        DIPs            : in     vl_logic_vector(3 downto 0);
        KEY0            : in     vl_logic;
        sampler_tx      : out    vl_logic
    );
end KEY0_vlg_sample_tst;
