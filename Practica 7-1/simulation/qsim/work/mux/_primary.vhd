library verilog;
use verilog.vl_types.all;
entity mux is
    port(
        en0             : in     vl_logic_vector(3 downto 0);
        en1             : in     vl_logic_vector(3 downto 0);
        Sel             : in     vl_logic;
        Z               : out    vl_logic_vector(3 downto 0)
    );
end mux;
