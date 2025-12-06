`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:53:03 08/28/2021 
// Design Name: 
// Module Name:    clkgen 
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
module clkgen(
    input clk50,
    output clk1,
    output phase1,
    output phase2
    );

reg [4:0] r_reg;
reg [3:0] clk1_track;

always @(posedge clk50)
 
begin
  if (r_reg == 24)
 	   begin
	     r_reg <= 0;
	     clk1_track <= clk1_track + 1;
	   end
 
  else 
      r_reg <= r_reg + 1;
end

assign clk1 = clk1_track[0];
assign phase1 = ((~clk1_track[3]) & (~clk1_track[2]) & clk1_track[1]); // |
                //(clk1_track[3] & (~clk1_track[2]) & clk1_track[1]);
assign phase2 = (~clk1_track[3]) & clk1_track[2] & clk1_track[1]; // |
                //(clk1_track[3] & (~clk1_track[2]) & clk1_track[1]);

endmodule
