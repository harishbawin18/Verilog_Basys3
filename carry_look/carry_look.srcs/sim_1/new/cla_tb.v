`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.01.2026 22:20:32
// Design Name: 
// Module Name: cla_tb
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


module cla_tb;
   reg  [3:0] A;
   reg  [3:0] B;
   reg   Cin;
   wire [3:0] Sum;
   wire       Cout;

   carry_look DUT(
       .A(A),
       .B(B),
       .Cin(Cin),
       .Sum(Sum),
       .Cout(Cout)
   );

   initial begin
       
       A = 4'b0001; B = 4'b0001; Cin = 1; #10;  
       A = 4'b0000; B = 4'b1111; Cin = 0; #10;  
       $finish;
   end
    
endmodule
