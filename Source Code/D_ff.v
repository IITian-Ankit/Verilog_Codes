//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/10/2025 12:31:01 PM
// Design Name: 
// Module Name: D_flip_flop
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


module D_flip_flop(rst,clk,D,Q);
input rst,clk,D;
output reg Q; //In sequential we use reg, coz it changes its value on every trigger
/* we dont assign directly the output over here, we use procedural blocks, it is of two types
1. Initial begin (we can use this block but we use it mostly in test benches)
2. always block (mostly used in design, sometimes in testbenches)
*/
//always @(positive edge or negative edge)

  always @(posedge clk)begin
  if(rst == 1'b1) begin
      Q <= 1'b0;
    end
  else begin
    Q <= D;
    end
  end
endmodule