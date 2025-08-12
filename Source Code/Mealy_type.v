module Mealy_type #(
     parameter WIDTH =3
     )
     (clk,rst,enable,out);
input clk,rst,enable;
output reg [WIDTH-1:0] out;
reg [WIDTH-1:0] state,next_state;
always @(posedge clk or posedge rst)begin
 if(rst)
    state<=0;
 else
   state <= next_state;
end
always @(*)begin
   next_state = state;
   if(enable)
    next_state = state +1'b1;
end

always @(*) begin
if (enable)
 out = state+1'b1;
else 
  out = state;
end
endmodule