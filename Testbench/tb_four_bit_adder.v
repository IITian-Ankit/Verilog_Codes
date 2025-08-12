//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/11/2025 10:10:16 PM
// Design Name: 
// Module Name: tb_four_bit_adder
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


module tb_four_bit_adder();
   reg [3:0] A,B;
   reg Cin;
   wire [3:0] S;
   wire Cout;
   
   four_bit_adder dut(
            .A(A),
            .B(B),
            .Cin(Cin),
            .Cout(Cout),
            .S(S)
      );
      
    initial begin
        A = 4'b0000;
        B = 4'b0000;
        Cin = 1'b1;
        end
        always #10 A = A + 1'b1;
        always #20 B = B + 1'b1;
        initial #100 $finish;
endmodule
