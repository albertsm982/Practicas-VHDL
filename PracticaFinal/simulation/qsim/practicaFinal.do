onerror {quit -f}
vlib work
vlog -work work practicaFinal.vo
vlog -work work practicaFinal.vt
vsim -novopt -c -t 1ps -L cycloneiv_ver -L altera_ver -L altera_mf_ver -L 220model_ver -L sgate work.LED_vlg_vec_tst
vcd file -direction practicaFinal.msim.vcd
vcd add -internal LED_vlg_vec_tst/*
vcd add -internal LED_vlg_vec_tst/i1/*
add wave /*
run -all
