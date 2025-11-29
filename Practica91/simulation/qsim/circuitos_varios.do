onerror {quit -f}
vlib work
vlog -work work circuitos_varios.vo
vlog -work work circuitos_varios.vt
vsim -novopt -c -t 1ps -L cycloneiv_ver -L altera_ver -L altera_mf_ver -L 220model_ver -L sgate work.circuitos_varios_vlg_vec_tst
vcd file -direction circuitos_varios.msim.vcd
vcd add -internal circuitos_varios_vlg_vec_tst/*
vcd add -internal circuitos_varios_vlg_vec_tst/i1/*
add wave /*
run -all
