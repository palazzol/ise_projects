`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    00:59:57 08/29/2021 
// Design Name: 
// Module Name:    SR 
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
(* KEEP_HIERARCHY = "TRUE" *)
module SR(
    input S,
    input R,
    output Q,
    output not_Q
    );

NOR2 U1(.A(R), .B(not_Q), .Y(Q));
NOR2 U2(.A(S), .B(Q), .Y(not_Q));

endmodule
