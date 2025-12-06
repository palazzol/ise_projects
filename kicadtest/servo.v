`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    11:12:46 08/28/2021 
// Design Name: 
// Module Name:    servo 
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
module servo(
    input clk50,
    output [7:0] debug,
    output [7:0] led,
	 output enablea,
	 output enableb,
	 output enablec
    );

wire phase1, phase2, clk1, Q, not_Q2, CLK6502;

clkgen clkgen(
    .clk50(clk50),
    .clk1(clk1),
    .phase1(phase1),
    .phase2(phase2)
    );

/*
SR SR(
	.S(phase1),
	.R(phase2),
	.Q(Q),
	.not_Q(not_Q2)
	);
*/

divby3test divby3test(
	.OSCINPUT(clk1),
	.CLK6502(CLK6502)
	);
	
assign debug[0] = phase1;
assign debug[1] = phase2;
assign debug[2] = clk1;
assign debug[3] = CLK6502;
assign debug[4] = Q;
assign debug[5] = 0;
assign debug[6] = 0;
assign debug[7] = 0;

assign led[7:0] = 0;

assign enablea = 1;
assign enableb = 1;
assign enablec = 1;


endmodule
