`include "full_adder.v";
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/11/2025 09:39:48 PM
// Design Name: 
// Module Name: four_bit_adder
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


module four_bit_adder(A,B,Cin,S,Cout);

   input [3:0] A,B;
   input Cin;
   output [3:0] S;
   output Cout;
   wire [2:0] C;
   full_adder full_add1(
           .A(A[0]),
           .B(B[0]),
           .Cin(Cin),
           .S(S[0]),
           .Cout(C[0])
       );
   full_adder full_add2(
           .A(A[1]),
           .B(B[1]),
           .Cin(C[0]),
           .S(S[1]),
           .Cout(C[1])
       );
   full_adder full_add3(
           .A(A[2]),
           .B(B[2]),
           .Cin(C[1]),
           .S(S[2]),
           .Cout(C[2])
       );
   full_adder full_add4(
           .A(A[3]),
           .B(B[3]),
           .Cin(C[2]),
           .S(S[3]),
           .Cout(Cout)
       );
   
endmodule
