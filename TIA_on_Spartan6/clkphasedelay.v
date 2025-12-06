`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    08:26:30 08/27/2020 
// Design Name: 
// Module Name:    clkphasedelay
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
module clkphasedelay(
    input CLK_IN,	   // ~200Mhz
    output CLK_OUT,	// 7.159 Mhz
	 output OSC_OUT,	// 3.58 Mhz
	 output [15:0] COLOR,	// phase delayed versions of OSC_OUT
	 output [1:0] DEBUG
    );

reg osc_out_internal = 1'b0;
reg clk_out_internal;
reg [4:0] divider_count;
reg [13:0] delay_line;

always @(posedge CLK_IN)
begin	
	if ((divider_count & 3) == 3)
		delay_line <= (delay_line << 1) | osc_out_internal;
	
	if (divider_count >= 27)  // This needs to change for other palettes
		begin
		divider_count <= 0;
		clk_out_internal <= 1;
		osc_out_internal <= !osc_out_internal;
		end
	else
		begin
		if (divider_count == 13)
			clk_out_internal <= 0;
		divider_count <= divider_count + 1;
		end
end

assign CLK_OUT = clk_out_internal;
assign OSC_OUT = osc_out_internal;
assign COLOR[0] = 1'b1;
assign COLOR[1] = osc_out_internal;
assign COLOR[2] = delay_line[0];
assign COLOR[3] = delay_line[1];
assign COLOR[4] = delay_line[2];
assign COLOR[5] = delay_line[3];
assign COLOR[6] = delay_line[4];
assign COLOR[7] = delay_line[5];
assign COLOR[8] = delay_line[6]; // 180
assign COLOR[9] = delay_line[7];
assign COLOR[10] = delay_line[8];
assign COLOR[11] = delay_line[9];
assign COLOR[12] = delay_line[10];
assign COLOR[13] = delay_line[11];
assign COLOR[14] = delay_line[12];
assign COLOR[15] = delay_line[13]; 

assign DEBUG[0] = osc_out_internal;
assign DEBUG[1] = delay_line[0];

endmodule
