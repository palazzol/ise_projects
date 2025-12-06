`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    08:26:30 08/27/2020 
// Design Name: 
// Module Name:    D_flip_flop 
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
module D_flip_flop(
    input CLK,
	 input ENABLE,
	 input D,
    output Q
    );

reg q_internal;

always @(posedge CLK)
	if (ENABLE)
		q_internal <= D;

assign Q = q_internal;

endmodule
