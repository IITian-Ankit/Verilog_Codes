//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/08/2025 08:18:02 PM
// Design Name: 
// Module Name: tb_decoder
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


module tb_decoder();

reg[1:0] A;
reg E;
wire Y0,Y1,Y2,Y3;

decoder dut(
       .A(A),
       .E(E),
       .Y0(Y0),
       .Y1(Y1),
       .Y2(Y2),
       .Y3(Y3)
);

initial begin
A = 2'b00;
E = 1'b0;
#100;
A = 2'b00;
E = 1'b1;
#100;
A = 2'b01;
E = 1'b1;
#100;
A = 2'b10;
E = 1'b1;
#100;
A = 2'b11;
E = 1'b1;
#100;
end
endmodule
