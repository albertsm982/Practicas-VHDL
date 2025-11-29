library verilog;
use verilog.vl_types.all;
entity contador1 is
    port(
        clk             : in     vl_logic;
        Q               : out    vl_logic_vector(5 downto 0)
    );
end contador1;
