library verilog;
use verilog.vl_types.all;
entity LED_vlg_sample_tst is
    port(
        CLK             : in     vl_logic;
        DIPs            : in     vl_logic_vector(3 downto 0);
        Potencia        : in     vl_logic_vector(1 downto 0);
        Tiempo          : in     vl_logic_vector(3 downto 0);
        Zona            : in     vl_logic_vector(1 downto 0);
        sampler_tx      : out    vl_logic
    );
end LED_vlg_sample_tst;
