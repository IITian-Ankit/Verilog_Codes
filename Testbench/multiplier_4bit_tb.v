//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/12/2025 01:51:56 PM
// Design Name: 
// Module Name: multiplier_4bit_tb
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


module multiplier_4bit_tb();
 reg [3:0] A,B;
 wire[7:0] P;
 
 multiplier_4_bit dut(
              .A(A),
              .B(B),
              .P(P)
       );
       
  initial begin
  A = 4'b0010;
  B = 4'b0100;
  #100;
  A = 4'b0011;
  B = 4'b0010;
  #100;
  $finish;
  end
endmodule
