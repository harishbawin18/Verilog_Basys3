`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.01.2026 22:07:18
// Design Name: 
// Module Name: tb_en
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


 module tb_en;
reg [7:0]d;
wire [2:0]y;
en dut(
.d(d),
.y(y));
initial begin
d = 8'b0000_0000; #10;
d = 8'b0000_0001; #10;
d = 8'b0000_0010; #10;
d = 8'b0000_0100; #10;
d = 8'b0000_1000; #10;
d = 8'b0001_0000; #10;
d = 8'b0010_0000; #10;
d = 8'b0100_0000; #10;
d = 8'b1000_0000; #10;
d = 8'b0000_1001; #10;

 
$finish ;
end
endmodule
