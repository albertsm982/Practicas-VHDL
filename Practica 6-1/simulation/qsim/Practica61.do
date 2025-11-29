onerror {quit -f}
vlib work
vlog -work work Practica61.vo
vlog -work work Practica61.vt
vsim -novopt -c -t 1ps -L cycloneiv_ver -L altera_ver -L altera_mf_ver -L 220model_ver -L sgate work.contador1_vlg_vec_tst
vcd file -direction Practica61.msim.vcd
vcd add -internal contador1_vlg_vec_tst/*
vcd add -internal contador1_vlg_vec_tst/i1/*
add wave /*
run -all
