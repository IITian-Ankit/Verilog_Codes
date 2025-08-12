//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/08/2025 07:42:59 PM
// Design Name: 
// Module Name: decoder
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


module decoder(A,E,Y0,Y1,Y2,Y3);

input [1:0]A;
input E;
output Y1,Y2,Y3,Y0;

assign Y0 = (E) & (~(A[0])) & (~(A[1]));
assign Y1 = (E) & (A[0]) & (~(A[1]));
assign Y2 = (E) & (A[1]) & (~(A[0]));
assign Y3 = (E) & (A[1]) & (A[0]);

endmodule
