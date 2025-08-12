`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/12/2025 08:55:51 PM
// Design Name: 
// Module Name: async_3bit_upcount_tb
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


module async_3bit_upcount_tb();
reg clk=1'b0, rst;
wire [2:0]Q;
async_3bit_upcount dut(
             .clk(clk),
             .rst(rst),
             .Q(Q)
            );
            
always begin
   clk = ~clk;
   #50;
  end
  initial begin
  rst = 1'b1;
  #100;
  rst = 1'b0;
  #800;
  rst = 1'b1;
  #900;
  $finish;
  end
endmodule
