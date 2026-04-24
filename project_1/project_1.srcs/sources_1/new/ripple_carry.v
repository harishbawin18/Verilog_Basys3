`timescale 1ns / 1ps

// Company: 
// Engineer: 
// 
// Create Date: 09.01.2026 08:59:01
// Design Name: 
// Module Name: ripple_carry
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
module full_adder(
     input A,B,Cin,
     output Sum , Cout 
     );
      assign Sum = A^B^Cin;
      assign Cout = (A&B)|(B&Cin)|(Cin&A);
 endmodule

module ripple_carry(
    input  [3:0] a,
    input  [3:0] b,
    input        cin,
    output [3:0] sum,
    output       cout
);
    wire c1, c2, c3;
    full_adder fa0(.A(a[0]), .B(b[0]), .Cin(cin), .Sum(sum[0]), .Cout(c1));
    full_adder fa1(.A(a[1]), .B(b[1]), .Cin(c1), .Sum(sum[1]), .Cout(c2));
    full_adder fa2(.A(a[2]), .B(b[2]), .Cin(c2), .Sum(sum[2]), .Cout(c3));
    full_adder fa3(.A(a[3]), .B(b[3]), .Cin(c3), .Sum(sum[3]), .Cout(cout));
endmodule
