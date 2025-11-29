library verilog;
use verilog.vl_types.all;
entity sistema_vlg_check_tst is
    port(
        Ok_posicion     : in     vl_logic;
        Q               : in     vl_logic_vector(3 downto 0);
        sampler_rx      : in     vl_logic
    );
end sistema_vlg_check_tst;
