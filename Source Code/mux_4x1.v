//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/10/2025 10:29:08 PM
// Design Name: 
// Module Name: mux_4x1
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


module mux_4x1(A,B,C,D,S,Y);

 input [1:0] A,B,C,D,S;
 output reg [1:0] Y;
 
 //we will use case statements for declaring this mux
 // for case statements we will us e always block, whenever we use always always block we have to store our output in the form of reg
 // always @(sensitivity, it can be all inputs or the select variable)
 
 always @(A or B or C or D or S ) begin
     // we cannot use case on i/ps as it does not depend on i/ps so we will use case on select line
     case(S)
        2'b00 : begin   //We will write the cases and it it will start with begin and finish with end and the function which we want to implement for that case will be written in the middle
                Y <=A;
                end
        2'b01 : begin
                Y<=B;
                end
        2'b10 : begin
                Y<=C;
                end
        2'b11 : begin
                Y<=D;
                end
        // If there are somecase which are not being used we categorise them under default cases
        default : begin
                  Y<=2'b00;
                  end 
         endcase
  end
endmodule
