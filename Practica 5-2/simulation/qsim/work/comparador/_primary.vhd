library verilog;
use verilog.vl_types.all;
entity comparador is
    port(
        A0              : in     vl_logic_vector(3 downto 0);
        A1              : in     vl_logic_vector(3 downto 0);
        A2              : in     vl_logic_vector(3 downto 0);
        A3              : in     vl_logic_vector(3 downto 0);
        X               : out    vl_logic
    );
end comparador;
