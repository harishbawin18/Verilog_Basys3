`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.01.2026 19:53:47
// Design Name: 
// Module Name: tbh_fa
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


module tbh_fa;
    reg a,b,cin;
    wire s,c;
    fullad a1(
    .a(a),
    .b(b),
    .cin(cin),
    .s(s),
    .c(c));
    initial begin 
       a=1;b=0;cin=0;#10;
       a=1;b=1;cin=0;#10;
       a=1;b=1;cin=1;#10;
       a=1;b=0;cin=1;#10;
       $finish;
    end    
endmodule
