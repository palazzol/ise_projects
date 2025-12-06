`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    20:27:30 08/29/2020 
// Design Name: 
// Module Name:    hpoly 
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
module hpoly(
		input CLK,
		input H02_pre,
		output [5:0] HSTATE,
		output SHB,
		output SHS,
		output RHS,
		output RCB,
		output RHB,
		output LRHB,
		output CNT,
		output LAST
    );

reg [5:0] hstate = 6'b000000;

always @(posedge CLK)
begin
if (H02_pre == 1)
	begin
		case (hstate)
			6'b111111: // error
				hstate <= 6'b000000;
			6'b010100: // end
				hstate <= 6'b000000;
		default
			hstate <= { !(hstate[1] ^ hstate[0]), hstate[5:1] };
		endcase
	end
end

assign HSTATE = hstate;
assign SHB  = (hstate == 6'b000000);
assign SHS  = (hstate == 6'b111100);
assign RHS  = (hstate == 6'b110111);
assign RCB  = (hstate == 6'b001111);
assign RHB  = (hstate == 6'b011100);
assign LRHB = (hstate == 6'b010111);
assign CNT  = (hstate == 6'b101100);
assign LAST = (hstate == 6'b111111) || (hstate == 6'b010100);  // TBD RSYNC

endmodule
