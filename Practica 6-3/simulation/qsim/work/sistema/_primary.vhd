library verilog;
use verilog.vl_types.all;
entity sistema is
    port(
        A               : in     vl_logic;
        Permiso         : in     vl_logic;
        Avance_Retroceso: in     vl_logic;
        ResetExterno    : in     vl_logic;
        Ok_posicion     : out    vl_logic;
        Q               : out    vl_logic_vector(3 downto 0)
    );
end sistema;
