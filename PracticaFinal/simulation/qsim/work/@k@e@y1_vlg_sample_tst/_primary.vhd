library verilog;
use verilog.vl_types.all;
entity KEY1_vlg_sample_tst is
    port(
        DIPs            : in     vl_logic_vector(3 downto 0);
        KEY1            : in     vl_logic;
        sampler_tx      : out    vl_logic
    );
end KEY1_vlg_sample_tst;
