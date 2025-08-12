//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/12/2025 09:07:39 PM
// Design Name: 
// Module Name: tb_mealy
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


module tb_mealy();
//Declaring numnber of bits of the counter
parameter width = 3;

reg clk =0,enable,rst;
wire [width-1:0]out;

Mealy_type #(.WIDTH(width)) dut(
        .clk(clk),
        .rst(rst),
        .enable(enable),
        .out(out)
        );
always begin
  clk = ~clk;
  #5;
end
initial begin
 rst =1;
 enable=0;
 #12;
 rst =0;
 #10;
 enable=1;
 #50;
 $finish;
end
endmodule
