`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    03:57:02 08/20/2021 
// Design Name: 
// Module Name:    prom 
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
module prom(
    input [7:0] ADDR,
    output reg [3:0] DATA
    );

always @*
begin
	case(ADDR)
		8'b00001001 : DATA = 4'b1110; // 09 -> e PROM during POJ
		8'b10111010 : DATA = 4'b1110; // ba -> e PROM low
		8'b10111110 : DATA = 4'b0000; // be -> 0 RAM
		8'b11111010 : DATA = 4'b1110; // fa -> e PROM high
		8'b11111110 : DATA = 4'b1011; // fe -> b IO
		default     : DATA = 4'b0010; // 2       OUTSIDE/OTHER
	endcase
end

endmodule
