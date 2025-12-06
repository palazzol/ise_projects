`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:06:11 08/31/2020 
// Design Name: 
// Module Name:    SR_flip_flop 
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
module SR_flip_flop(
    input CLK,
	 input ENABLE,
	 input S,
	 input R,
    output Q
    );

reg q_internal;

always @(posedge CLK)
if (ENABLE)
	begin
	if ((S == 1) || (R == 1))
		begin
		if ((S == 1) && (R == 0))
			q_internal <= 1;
		if ((S == 0) && (R == 1))
			q_internal <= 0;
		if ((S == 1) && (R == 1))
			q_internal <= 1'bX;
		end
	end

assign Q = q_internal;

endmodule

