library verilog;
use verilog.vl_types.all;
entity LED is
    port(
        CLK             : in     vl_logic;
        DIPs            : in     vl_logic_vector(3 downto 0);
        Potencia        : in     vl_logic_vector(1 downto 0);
        Tiempo          : in     vl_logic_vector(3 downto 0);
        Tiempo_Out      : out    vl_logic_vector(3 downto 0);
        Zona            : in     vl_logic_vector(1 downto 0);
        LED             : out    vl_logic_vector(7 downto 0)
    );
end LED;
