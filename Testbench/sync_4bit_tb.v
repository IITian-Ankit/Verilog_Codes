//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/16/2025 04:08:50 PM
// Design Name: 
// Module Name: sync_4bit_tb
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

module sync_4bit_tb();
reg [3:0] R,D;
reg E,LDN,UP_DNN,clk=0,rst,RST;
wire [3:0] C,Q;

genric_4bit_synch_count dut(
           .R(R),
           .D(D),
           .LDN(LDN),
           .UP_DNN(UP_DNN),
           .E(E),
           .clk(clk),
           .rst(rst),
           .RST(RST),
           .Q(Q),
           .C(C)
           );
     
 always begin
     clk = ~clk;
     #50;
    end
initial begin
rst = 1'b1;
#50;
rst = 1'b0;
RST=1'b1;
D =4'b0000;
LDN = 1'b1;
E = 1'b1;
UP_DNN= 1'b1;
#1600;
 $finish;
end
always @(*) begin
 R = (UP_DNN == 1'b1) ? 4'b0000 : 4'b1111;
end
endmodule