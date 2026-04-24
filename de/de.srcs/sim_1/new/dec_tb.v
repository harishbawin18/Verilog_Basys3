`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.01.2026 22:41:28
// Design Name: 
// Module Name: dec_tb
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


module dec_tb;
 reg [2:0]d;
 wire [7:0]y;
 deco dut(
 .d(d),
 .y(y));
 initial begin
 d=3'b000;#10;
 d=3'b001;#10;
 d=3'b010;#10;
 d=3'b011;#10;
 d=3'b100;#10;
 d=3'b101;#10;
 d=3'b110;#10;
 d=3'b111;#10;
 $finish;
 end
endmodule
