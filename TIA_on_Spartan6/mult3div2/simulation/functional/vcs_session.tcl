gui_open_window Wave
gui_sg_create mult3div2_group
gui_list_add_group -id Wave.1 {mult3div2_group}
gui_sg_addsignal -group mult3div2_group {mult3div2_tb.test_phase}
gui_set_radix -radix {ascii} -signals {mult3div2_tb.test_phase}
gui_sg_addsignal -group mult3div2_group {{Input_clocks}} -divider
gui_sg_addsignal -group mult3div2_group {mult3div2_tb.CLK_IN1}
gui_sg_addsignal -group mult3div2_group {{Output_clocks}} -divider
gui_sg_addsignal -group mult3div2_group {mult3div2_tb.dut.clk}
gui_list_expand -id Wave.1 mult3div2_tb.dut.clk
gui_sg_addsignal -group mult3div2_group {{Status_control}} -divider
gui_sg_addsignal -group mult3div2_group {mult3div2_tb.RESET}
gui_sg_addsignal -group mult3div2_group {mult3div2_tb.LOCKED}
gui_sg_addsignal -group mult3div2_group {{Counters}} -divider
gui_sg_addsignal -group mult3div2_group {mult3div2_tb.COUNT}
gui_sg_addsignal -group mult3div2_group {mult3div2_tb.dut.counter}
gui_list_expand -id Wave.1 mult3div2_tb.dut.counter
gui_zoom -window Wave.1 -full
