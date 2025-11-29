library verilog;
use verilog.vl_types.all;
entity circuitos_varios is
    port(
        RCON            : out    vl_logic;
        LDN             : in     vl_logic;
        D               : in     vl_logic;
        C               : in     vl_logic;
        B               : in     vl_logic;
        A               : in     vl_logic;
        CLK             : in     vl_logic;
        DNUP            : in     vl_logic;
        GN              : in     vl_logic;
        MXMN            : out    vl_logic;
        QA              : out    vl_logic;
        QB              : out    vl_logic;
        QD              : out    vl_logic;
        QC              : out    vl_logic
    );
end circuitos_varios;
