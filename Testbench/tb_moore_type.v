//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/06/2025 01:48:10 AM
// Design Name: 
// Module Name: tb_moore_type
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


module tb_moore_type();
// Declaring the width of the FSM
parameter TB_WIDTH = 3;
//declaring the inputs and outputs
reg clk=0,rst;
wire [TB_WIDTH-1:0] count;

Moore_type #(.WIDTH(TB_WIDTH))dut(
    .clk(clk),
    .rst(rst),
    .count(count)
    );
always begin
  clk = ~clk;
  #50;
end
initial begin
rst = 1'b1;
#50;
rst = 1'b0;
#300;
$finish;
end
endmodule
