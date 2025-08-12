//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/18/2025 01:14:38 PM
// Design Name: 
// Module Name: BCD_4bit_count_tb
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


module BCD_4bit_count_tb();
reg [3:0] R,D;
reg clk=0,rst,E,LDN,UP_DNN;
wire [3:0] C,Q;

BCD_4bit_counter dut(
            .R(R),
            .D(D),
            .E(E),
            .LDN(LDN),
            .rst(rst),
            .clk(clk),
            .UP_DNN(UP_DNN),
            .Q(Q),
            .C(C)
          );
always begin
 clk = ~clk;
 #5;
end
initial begin
rst = 1'b1;
#5;
rst = 1'b0;
D =4'b0000;
LDN = 1'b1;
E = 1'b1;
UP_DNN= 1'b1;
#100;
UP_DNN = 1'b0;
#100;
UP_DNN = 1'b1;
#100;
UP_DNN = 1'b0;
#100;
$finish;
end
always @(*) begin
 R = (UP_DNN == 1'b1) ? 4'b0000 : 4'b1001;
end
endmodule
