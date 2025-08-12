`include "sync_count_module.v"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/12/2025 11:47:00 PM
// Design Name: 
// Module Name: genric_3bit_synch_count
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


module genric_4bit_synch_count(E,LDN,rst,RST,clk,UP_DNN,R,D,Q,C);
input [3:0] R,D;
input E,LDN,UP_DNN,rst,clk,RST;
output wire [3:0] Q;
output wire [3:0] C;
sync_count_module sync_1(
            .R(R[0]),
            .D(D[0]),
            .AND_IP(E),
            .LDN(LDN),
            .rst(rst),
            .RST(RST),
            .clk(clk),
            .UP_DNN(UP_DNN),
            .Q(Q[0]),
            .C(C[0])
           );
sync_count_module sync_2(
            .R(R[1]),
            .D(D[1]),
            .AND_IP(C[0]),
            .LDN(LDN),
            .rst(rst),
            .RST(RST),
            .clk(clk),
            .UP_DNN(UP_DNN),
            .Q(Q[1]),
            .C(C[1])
           );
sync_count_module sync_3(
            .R(R[2]),
            .D(D[2]),
            .AND_IP(C[1]),
            .LDN(LDN),
            .rst(rst),
            .RST(RST),
            .clk(clk),
            .UP_DNN(UP_DNN),
            .Q(Q[2]),
            .C(C[2])
           ); 
sync_count_module sync_4(
            .R(R[3]),
            .D(D[3]),
            .AND_IP(C[2]),
            .LDN(LDN),
            .rst(rst),
            .RST(RST),
            .clk(clk),
            .UP_DNN(UP_DNN),
            .Q(Q[3]),
            .C(C[3])
           );          
endmodule
