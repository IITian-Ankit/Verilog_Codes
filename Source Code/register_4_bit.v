`include "D_ff.v"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/27/2025 12:00:54 PM
// Design Name: 
// Module Name: register_4_bit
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


module register_4_bit(rst,clk,D,Q);
input rst, clk;
input [3:0] D;
output [3:0] Q;

D_flip_flop ff1(
        .rst(rst),
        .clk(clk),
        .D(D[0]),
        .Q(Q[0])
        );
D_flip_flop ff2(
        .rst(rst),
        .clk(clk),
        .D(D[1]),
        .Q(Q[1])
        );
D_flip_flop ff3(
        .rst(rst),
        .clk(clk),
        .D(D[2]),
        .Q(Q[2])
        );
D_flip_flop ff4(
        .rst(rst),
        .clk(clk),
        .D(D[3]),
        .Q(Q[3])
        );
endmodule
