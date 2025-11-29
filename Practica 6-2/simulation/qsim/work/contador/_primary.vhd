library verilog;
use verilog.vl_types.all;
entity contador is
    port(
        CLK             : in     vl_logic;
        Reset           : in     vl_logic;
        Permiso         : in     vl_logic;
        asc_desc        : in     vl_logic;
        Carga           : in     vl_logic;
        Valor_precarga  : in     vl_logic_vector(5 downto 0);
        Q               : out    vl_logic_vector(5 downto 0)
    );
end contador;
