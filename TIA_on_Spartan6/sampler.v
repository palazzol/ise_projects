`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    08:26:30 08/27/2020 
// Design Name: 
// Module Name:    sampler
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module clksampler(
    input CLK_IN,	// 100Mhz
	 input SAMPLE,
    output CLK_OUT,	// 7.159 Mhz
	 output OSC_OUT,	// 3.58 Mhz
	 output [15:0] COLOR,	// phase delayed versions of OSC_OUT
	 output [1:0] DEBUG
    );

reg [2:0] sample_buffer = 3'b000;
reg q_internal = 1'b0;
reg [5:0] count;
reg osc_out_internal = 1'b0;
reg clk_out_internal;
reg phase_count;
reg [41:0] delay_line;

always @(posedge CLK_IN)
begin
	sample_buffer <= { SAMPLE, sample_buffer[2:1] };
	
	if (phase_count == 1)
		begin
		phase_count <= 0;
		delay_line <= (delay_line << 1) | osc_out_internal;
		end
	else
		phase_count <= 1;
		
	if (q_internal == 1'b0)
		begin
		if ( sample_buffer == 3'b111 )
			begin
			q_internal <= 1;
			clk_out_internal <= 1;
			if (osc_out_internal)
				osc_out_internal <= 0;
			else
				osc_out_internal <= 1;
			end
		end
	else
		begin
		if ( sample_buffer == 3'b000 )
			begin
			q_internal <= 0;
			clk_out_internal <= 1;
			if (osc_out_internal)
				osc_out_internal <= 0;
			else
				osc_out_internal <= 1;
			end
		end
	if (clk_out_internal)
		count <= count + 1;
	if (count > 5)
		begin
		clk_out_internal <= 0;
		count <= 0;
		end
end

assign CLK_OUT = clk_out_internal;
assign OSC_OUT = osc_out_internal;
assign COLOR[0] = 1'b1;
assign COLOR[1] = osc_out_internal;
assign COLOR[2] = delay_line[2];
assign COLOR[3] = delay_line[5];
assign COLOR[4] = delay_line[8];
assign COLOR[5] = delay_line[11];
assign COLOR[6] = delay_line[14];
assign COLOR[7] = delay_line[17];
assign COLOR[8] = delay_line[20]; // 180
assign COLOR[9] = delay_line[23];
assign COLOR[10] = delay_line[26];
assign COLOR[11] = delay_line[29];
assign COLOR[12] = delay_line[32];
assign COLOR[13] = delay_line[35];
assign COLOR[14] = delay_line[38];
assign COLOR[15] = delay_line[41]; 

//assign DEBUG[0] = osc_out_internal;
//assign DEBUG[1] = delay_line[41];

endmodule
