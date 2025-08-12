`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/10/2025 09:33:41 PM
// Design Name: 
// Module Name: tb_seq_ckt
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


module tb_seq_ckt();
 reg A,B,C,clk=1'b0,rst;
 wire Z;
   
   seq_ckts dut(
       .A(A),
       .B(B),
       .C(C),
       .clk(clk),
       .rst(rst),
       .Z(Z)
     );
     
   always begin
    clk = ~clk;
    #50;
    end
     
    initial begin
      rst = 1'b1;
      A = 1'b1;
      B = 1'b0;
      C = 1'b0;
      #100;
      
      rst = 1'b0;
      A = 1'b0;
      B = 1'b1;
      C = 1'b1;
      #300;
      $finish;
    end
endmodule
