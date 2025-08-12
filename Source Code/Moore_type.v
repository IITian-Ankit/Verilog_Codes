//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/28/2025 03:11:55 PM
// Design Name: 
// Module Name: Moore_type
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
/*It is for a three bit up counter.
We are designing a Moore type FSM for this.*/

module Moore_type #(
   parameter WIDTH = 3  //can be changed
)(
   input clk,rst,
   output reg [WIDTH-1:0] count
);
   reg [WIDTH-1:0] current_state, next_state; //To pre define the states between current one and next one

// For the memory so our FSM remembers the upcoming and current state for the transition
always @(posedge clk or posedge rst) begin
 if(rst) begin
   current_state <= {WIDTH{1'b0}}; //If the rst is 1'b1 then the current state will reset its value to 0
   end
  else begin
    current_state <= next_state; // If rst is 1'b0 then the current state will undergo a transition to next state in the FSM 
    end
end 

//The condition required for the current state to undergo a transition 
always @(*) begin //we use always block because next state will change everytime the current state changes so using assign may have some flaws
    if(current_state == {WIDTH{1'b1}})
        next_state = {WIDTH{1'b0}};
    else 
        next_state = current_state + 1'b1;
end
//Assigning the output
always @(*) begin
  count = current_state; //as the count has to change every time xurrent_state changes we use thw always block
end  
endmodule
