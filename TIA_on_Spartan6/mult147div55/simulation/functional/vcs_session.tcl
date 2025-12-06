gui_open_window Wave
gui_sg_create mult147div55_group
gui_list_add_group -id Wave.1 {mult147div55_group}
gui_sg_addsignal -group mult147div55_group {mult147div55_tb.test_phase}
gui_set_radix -radix {ascii} -signals {mult147div55_tb.test_phase}
gui_sg_addsignal -group mult147div55_group {{Input_clocks}} -divider
gui_sg_addsignal -group mult147div55_group {mult147div55_tb.CLK_IN1}
gui_sg_addsignal -group mult147div55_group {{Output_clocks}} -divider
gui_sg_addsignal -group mult147div55_group {mult147div55_tb.dut.clk}
gui_list_expand -id Wave.1 mult147div55_tb.dut.clk
gui_sg_addsignal -group mult147div55_group {{Status_control}} -divider
gui_sg_addsignal -group mult147div55_group {mult147div55_tb.RESET}
gui_sg_addsignal -group mult147div55_group {mult147div55_tb.LOCKED}
gui_sg_addsignal -group mult147div55_group {{Counters}} -divider
gui_sg_addsignal -group mult147div55_group {mult147div55_tb.COUNT}
gui_sg_addsignal -group mult147div55_group {mult147div55_tb.dut.counter}
gui_list_expand -id Wave.1 mult147div55_tb.dut.counter
gui_zoom -window Wave.1 -full
