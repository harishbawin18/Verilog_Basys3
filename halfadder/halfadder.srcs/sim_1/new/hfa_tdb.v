`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.01.2026 20:28:10
// Design Name: 
// Module Name: hfa_tdb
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


module hfa_tdb;
   reg a,b;
   wire sum,carry;
   
   halfadd dut(
   .a(a),
   .b(b),
   .sum(sum),
   .carry(carry)
   );
   initial begin
   a=0;b=0;#10;
   a=0;b=1;#10;
   a=1;b=0;#10;
   a=1;b=1;#10;
   $finish;
   end
   
endmodule
