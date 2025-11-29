library verilog;
use verilog.vl_types.all;
entity KEY1 is
    port(
        KEY1            : in     vl_logic;
        DIPs            : in     vl_logic_vector(3 downto 0);
        Zona            : out    vl_logic_vector(1 downto 0)
    );
end KEY1;
