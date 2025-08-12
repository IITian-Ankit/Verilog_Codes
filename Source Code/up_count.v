//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/10/2025 08:36:49 PM
// Design Name: 
// Module Name: up_count_4bit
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


module up_count_4bit(clk,rst,out);
   
   input clk,rst;
   output reg [3:0] out;
   
   always @(posedge clk) begin
    if(rst == 1'b1) begin
      out = 4'b0000;
      end
    else begin
     out  = out + 1'b1;
     end
   end
endmodule
