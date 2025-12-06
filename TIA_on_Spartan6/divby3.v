`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    12:46:24 08/27/2020 
// Design Name: 
// Module Name:    divby3 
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
module divby3(
	 input CLK,
    input OSC,
	 input RESP0_pre,
	 //output reg M1,
	 //output reg Q1,
	 //output reg M2,
	 //output reg Q2,
	 output THETA0
    );
	 
reg M1, Q1, M2, Q2;

always @(posedge CLK)
begin
if (OSC == 0)
	if (RESP0_pre == 1)
		begin
		Q1 <= 1;
		Q2 <= 1;
		end
	else
		begin
		Q1 <= M1;
		Q2 <= M2;
		end
else
	begin
	M1 <= !Q2;
	M2 <= !(!Q1 | Q2);
	end
end

assign THETA0 = !(!M1 | Q2);

endmodule
