//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/10/2025 09:16:38 PM
// Design Name: 
// Module Name: seq_ckts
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


module seq_ckts(A,B,C,clk,rst,Z);
    
    input A,B,C,clk,rst;
    output wire Z;
    
    //Assigning outputs of the flipflops
    reg Reg_1;
    reg Reg_2;
    //Assigning combn logic for the circuit
    wire Reg_1_comb;
    assign Reg_1_comb = (C) & (A |B) ; // output of the first combinational logic
    wire Reg_2_comb;
    assign Reg_2_comb = ~Reg_1; // input of the second ff
      //Assigning outputs of the flipflops
    reg Reg_1;
    reg Reg_2;
    always @(posedge clk) begin
     if(rst == 1'b1) begin
        Reg_1 <= 1'b0;
        Reg_2 <= 1'b0;
        end
     else begin
        Reg_1 <= Reg_1_comb;
        Reg_2 <= Reg_2_comb;
       end
     end
     assign Z = ~Reg_2;
endmodule
