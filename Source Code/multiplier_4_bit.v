`include "four_bit_adder.v"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/11/2025 11:17:57 PM
// Design Name: 
// Module Name: multiplier_4_bit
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


module multiplier_4_bit(A,B,P);
    input [3:0] A,B;
    output [7:0] P;
    wire [3:0] s1,s2,s3; //For the sum that will come out of three four bit adders
    wire [3:0] p0,p1,p2,p3; //For the and gates 
    wire c1,c2,c3; //Carry out of all the 4-bit adders
    assign p0 = {(A[3]&B[0]), (A[2]&B[0]), (A[1]&B[0]), (A[0]&B[0])};
    assign p1 = {(A[3]&B[1]), (A[2]&B[1]), (A[1]&B[1]), (A[0]&B[1])};
    assign p2 = {(A[3]&B[2]), (A[2]&B[2]), (A[1]&B[2]), (A[0]&B[2])};
    assign p3 = {(A[3]&B[3]), (A[2]&B[3]), (A[1]&B[3]), (A[0]&B[3])};
    
    wire [3:0] add_1;
    assign add_1 = {1'b0, p0[0], p0[1], p0[2]};
    
    
    four_bit_adder four_bit_1(
                   .A(add_1),
                   .B(p1),
                   .Cin(1'b0),
                   .S(s1),
                   .Cout(c1)
    );
    
    wire [3:0] add_2 = {c1, s1[3], s1[2], s1[1]}; //will go as an input to second four bit adder
    four_bit_adder four_bit_2(
                   .A(add_2),
                   .B(p2),
                   .Cin(1'b0),
                   .S(s2),
                   .Cout(c2)
    );
    wire [3:0] add_3 = {c2, s2[3], s2[2], s2[1]};
    four_bit_adder four_bit_3(
                   .A(add_3),
                   .B(p3),
                   .Cin(1'b0),
                   .S(s3),
                   .Cout(c3)
    );
    assign P[0] = p0[3];
    assign P[1] = s1[0];
    assign P[2] = s2[0];
    assign P[3] = s3[0];
    assign P[4] = s3[1];
    assign P[5] = s3[2];
    assign P[6] = s3[3];
    assign P[7] = c3;
endmodule
