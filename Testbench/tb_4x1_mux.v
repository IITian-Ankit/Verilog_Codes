//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/10/2025 10:38:38 PM
// Design Name: 
// Module Name: tb_4x1_mux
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


module tb_4x1_mux();
reg [1:0] A,B,C,D,S;
wire [1:0] Y;

mux_4x1 dut(
       .A(A),
       .B(B),
       .C(C),
       .D(D),
       .S(S),
       .Y(Y)
    );
    
initial begin
A = 2'b11;
B = 2'b00;
C = 2'b10;
D = 2'b01;
S = 2'b00;
#100;

S = 2'b01;
#100;

S = 2'b10;
#100;

S = 2'b11;
#100;
end
endmodule
