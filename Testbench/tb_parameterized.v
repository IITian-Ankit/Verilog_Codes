//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/11/2025 12:31:33 AM
// Design Name: 
// Module Name: tb_parameterized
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


module tb_parameterized();
   
   reg [31:0] A,B;
   wire [31:0] C;
   //Declaring parameter
     parameterized #(.WIDTH(16)) dut(    //we can directly change the number of bits we want by changing the value in the width(), we dont need to change everytime in the design
                  .A(A),
                  .B(B),
                  .C(C)
           );
     // As we can see I have assigned 32 bits for input and output but I have set width as 8, so it will give me an output in 8 bits regardless of the input bits
     
     initial begin
     A=32'h00000001;
     B=32'h00000002;
     #100;
     end
  
endmodule
