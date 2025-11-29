library verilog;
use verilog.vl_types.all;
entity DIP is
    port(
        DIPs            : in     vl_logic_vector(3 downto 0);
        Signal_DIPs     : out    vl_logic_vector(3 downto 0)
    );
end DIP;
