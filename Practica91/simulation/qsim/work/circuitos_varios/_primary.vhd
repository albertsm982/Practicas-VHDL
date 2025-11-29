library verilog;
use verilog.vl_types.all;
entity circuitos_varios is
    port(
        QD              : out    vl_logic;
        SER             : in     vl_logic;
        A               : in     vl_logic;
        B               : in     vl_logic;
        LD              : in     vl_logic;
        D               : in     vl_logic;
        C               : in     vl_logic;
        CLRN            : in     vl_logic;
        ST              : in     vl_logic;
        CLK             : in     vl_logic;
        QB              : out    vl_logic;
        QC              : out    vl_logic;
        QA              : out    vl_logic;
        QDN             : out    vl_logic
    );
end circuitos_varios;
