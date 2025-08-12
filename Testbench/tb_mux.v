//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/07/2025 11:08:22 PM
// Design Name: 
// Module Name: testbench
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


module testbench();

reg S;
reg  A,B;
wire Y;
MUX dut(
     .A(A),
     .B(B),
     .S(S),
     .Y(Y)
    );
    
initial begin
  A=2'b1;
  B=2'b0;
  #100;
  S=1'b0;
  #100;
  S=1'b1;
  #100;
end
endmodule
