onerror {quit -f}
vlib work
vlog -work work CajaFuerte.vo
vlog -work work CajaFuerte.vt
vsim -novopt -c -t 1ps -L cycloneiv_ver -L altera_ver -L altera_mf_ver -L 220model_ver -L sgate work.CajaFuerte_vlg_vec_tst
vcd file -direction CajaFuerte.msim.vcd
vcd add -internal CajaFuerte_vlg_vec_tst/*
vcd add -internal CajaFuerte_vlg_vec_tst/i1/*
add wave /*
run -all
