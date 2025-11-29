library verilog;
use verilog.vl_types.all;
entity selec_mayor is
    port(
        A               : in     vl_logic_vector(3 downto 0);
        B               : in     vl_logic_vector(3 downto 0);
        C               : in     vl_logic_vector(3 downto 0);
        Valor_mayor     : out    vl_logic_vector(3 downto 0);
        C_mayor         : out    vl_logic
    );
end selec_mayor;
