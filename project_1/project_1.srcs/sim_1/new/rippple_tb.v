`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.01.2026 09:20:54
// Design Name: 
// Module Name: rippple_tb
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


module rippple_tb;
  reg [3:0]a;
  reg [3:0]b;
  reg cin;
  wire [3:0]sum;
  wire cout;
  
 ripple_carry dut(
 .a(a),
 .b(b),
 .cin(cin),
 .sum(sum),
 .cout(cout));
 initial begin 
 
  a=4'b0000;b=4'b1111;cin=0;#10;
  a=4'b0001;b=4'b0001;cin=1;#10;
 $finish;
 
 end
endmodule
