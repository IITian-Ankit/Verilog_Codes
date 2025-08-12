//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/08/2025 09:02:01 PM
// Design Name: 
// Module Name: tb_encoder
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


module tb_encoder();

reg Y0,Y1,Y2,Y3;
wire A0,A1;

encoder dut(
        .Y0(Y0),
        .Y1(Y1),
        .Y2(Y2),
        .Y3(Y3),
        .A0(A0),
        .A1(A1)
);

initial begin
Y3 = 1'b0;
Y2 = 1'b0;
Y1 = 1'b0;
Y0 = 1'b1;
#100;

Y3 = 1'b0;
Y2 = 1'b0;
Y1 = 1'b1;
Y0 = 1'b0;
#100;

Y3 = 1'b0;
Y2 = 1'b1;
Y1 = 1'b0;
Y0 = 1'b0;
#100;

Y3 = 1'b1;
Y2 = 1'b0;
Y1 = 1'b0;
Y0 = 1'b0;
#100;
end
endmodule
