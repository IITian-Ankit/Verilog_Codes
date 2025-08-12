`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/08/2025 08:51:49 PM
// Design Name: 
// Module Name: encoder
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module encoder(Y0,Y1,Y2,Y3,A0,A1);

input Y0,Y1,Y2,Y3;
output A0,A1;

assign A0 = Y2 | Y3;
assign A1 = Y1 | Y3;
endmodule
