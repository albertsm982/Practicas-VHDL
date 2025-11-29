library verilog;
use verilog.vl_types.all;
entity KEY0 is
    port(
        KEY0            : in     vl_logic;
        DIPs            : in     vl_logic_vector(3 downto 0);
        Potencia        : out    vl_logic_vector(1 downto 0);
        Tiempo          : out    vl_logic_vector(3 downto 0)
    );
end KEY0;
