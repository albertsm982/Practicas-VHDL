onerror {quit -f}
vlib work
vlog -work work multiplexor.vo
vlog -work work multiplexor.vt
vsim -novopt -c -t 1ps -L cycloneiv_ver -L altera_ver -L altera_mf_ver -L 220model_ver -L sgate work.mux_vlg_vec_tst
vcd file -direction multiplexor.msim.vcd
vcd add -internal mux_vlg_vec_tst/*
vcd add -internal mux_vlg_vec_tst/i1/*
add wave /*
run -all
