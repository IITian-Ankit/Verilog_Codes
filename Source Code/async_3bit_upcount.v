`include "D_ff.v"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/12/2025 08:26:42 PM
// Design Name: 
// Module Name: async_3bit_upcount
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


module async_3bit_upcount(clk,rst,Q);
input clk,rst;
output [2:0] Q;
wire [2:0] QQ;
D_flip_flop D_ff_1(
                 .rst(rst),
                 .clk(clk),
                 .D(~QQ[0]),
                 .Q(QQ[0])
          );
D_flip_flop D_ff_2(
                 .rst(rst),
                 .clk(~QQ[0]),
                 .D(~QQ[1]),
                 .Q(QQ[1])
          ); 
D_flip_flop D_ff_3(
                 .rst(rst),
                 .clk(~QQ[1]),
                 .D(~QQ[2]),
                 .Q(QQ[2])
          );     

assign Q = QQ;     
endmodule
