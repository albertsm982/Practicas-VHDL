library verilog;
use verilog.vl_types.all;
entity practicaFinal is
    port(
        LED             : out    vl_logic_vector(7 downto 0);
        CLK             : in     vl_logic;
        DIPs            : in     vl_logic_vector(3 downto 0);
        KEY0            : in     vl_logic;
        KEY1            : in     vl_logic;
        Tiempo_Out      : out    vl_logic_vector(3 downto 0)
    );
end practicaFinal;
