//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/10/2025 02:21:27 PM
// Design Name: 
// Module Name: D_FF_TB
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


module D_FF_TB();

reg rst, clk, D;
wire Q; // In testbench output will be declared as wire only whether combinational or sequential circuits

  D_flip_flop dut(
          .rst(rst),
          .clk(clk),
          .D(D),
          .Q(Q) 
     );
     
  // We have to generate clock for sequential circuits
  always begin
   clk <= 1'b0;
   #50;
   clk <= 1'b1;
   #50;
  end
  
  initial begin
  rst <= 1'b1;
  #100
  rst<=1'b0;
  #100;
  D<=1'b1;
  #100;
  D<=1'b0;
  #100;
  end
endmodule
