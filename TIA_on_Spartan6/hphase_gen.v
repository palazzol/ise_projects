`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:45:05 08/27/2020 
// Design Name: 
// Module Name:    hphase_gen 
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
module hphase_gen(
    input CLK,
    input OSC,
    output H01,
    output H02,
	 output H01_pre,
	 output H02_pre
    );

reg [1:0] q_internal;

always @(posedge CLK)
begin
if (OSC == 0)
	begin
	q_internal[1] <= q_internal[0];
	q_internal[0] <= !q_internal[1];
	end
end

assign H01 = (q_internal == 2'b11);
assign H02 = (q_internal == 2'b00);
assign H01_pre = (q_internal == 2'b01) & (OSC == 0);
assign H02_pre = (q_internal == 2'b10) & (OSC == 0);

endmodule

