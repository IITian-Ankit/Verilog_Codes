`include "D_ff.v"
`include "MUX.v"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/16/2025 12:23:47 PM
// Design Name: 
// Module Name: sync_count_module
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


module sync_count_module(R,D,AND_IP,LDN,RST,rst,clk,UP_DNN,Q,C);
input  R,D;
input rst,clk,LDN,AND_IP,UP_DNN,RST;
output Q;
output C;

wire xor_1 = (AND_IP) ^ (Q);
wire mux_1_op;
wire mux_2_op;
wire mux_3_op;
MUX mux1(
     .A(D),
     .B(xor_1),
     .S(LDN),
     .Y(mux_1_op)
     );
MUX mux2(
     .A(mux_1_op),
     .B(R),
     .S(RST),
     .Y(mux_2_op)
     );
D_flip_flop D_flip_flop(
                .clk(clk),
                .rst(rst),
                .D(mux_2_op),
                .Q(Q)
          );
MUX mux3(
     .A(~Q),
     .B(Q),
     .S(UP_DNN),
     .Y(mux_3_op)
     ); 

assign C  = (AND_IP) & (mux_3_op);
endmodule