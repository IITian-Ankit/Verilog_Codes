//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/11/2025 09:47:53 PM
// Design Name: 
// Module Name: tb_full_adder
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


module tb_full_adder();

 reg A,B,Cin;
 wire S,Cout;
 
 full_adder dut(
         .A(A),
         .B(B),
         .Cin(Cin),
         .S(S),
         .Cout(Cout)
     );
     
  initial begin
    A = 1'b0;
    B = 1'b1;
    Cin = 1'b1;
    #100;
     
    A = 1'b1;
    B = 1'b1;
    Cin = 1'b1;
    #100;
    $finish;
  end
endmodule
