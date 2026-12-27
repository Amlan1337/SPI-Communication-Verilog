transcript on
if {[file exists gate_work]} {
	vdel -lib gate_work -all
}
vlib gate_work
vmap work gate_work

vlog -vlog01compat -work work +incdir+. {t2a_spi.vo}

vlog -vlog01compat -work work +incdir+/home/amlan/eYRC_26-27_Logic-Quest/Task_2/t2a_spi/.test {/home/amlan/eYRC_26-27_Logic-Quest/Task_2/t2a_spi/.test/tb.v}

vsim -t 1ps -L altera_ver -L cycloneive_ver -L gate_work -L work -voptargs="+acc"  tb

add wave *
view structure
view signals
run 12 us
