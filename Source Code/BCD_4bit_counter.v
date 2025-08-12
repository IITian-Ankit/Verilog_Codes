//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/18/2025 12:20:01 PM
// Design Name: 
// Module Name: BCD_4bit_counter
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


module BCD_4bit_counter(R,D,E,LDN,rst,clk,UP_DNN,Q,C);
input [3:0] R,D;
input rst,clk,LDN,E,UP_DNN;
output wire[3:0] Q;
output wire[3:0] C;
wire rst_up   = (Q == 4'b1001);   // 10 is invalid in BCD when counting up
wire rst_down = (Q == 4'b0000);   // 15 is invalid in BCD when counting down

wire RST = (UP_DNN & rst_up) | ((~UP_DNN) & rst_down);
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