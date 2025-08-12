//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/10/2025 08:52:43 PM
// Design Name: 
// Module Name: count_tb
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


module count_tb();

  reg clk =0, rst;
  wire [3:0] out;
  
  up_count_4bit dut(
            .clk(clk),
            .rst(rst),
            .out(out) 
      );
      
  always begin
     clk = ~clk;
     #50;
  end
  
  initial begin
     rst = 1'b1;
     #100;
     rst = 1'b0;
     #700;
     $finish;
    end
    endmodule
