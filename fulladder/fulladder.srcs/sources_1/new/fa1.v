`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.01.2026 19:34:09
// Design Name: 
// Module Name: fa1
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


module fa1(
    input a,b,cin,
    output s,cout
    );
    wire w1,w2,w3;
    xor(w1,a,b);
    xor(s, w1, cin);
    and(w2,a,b);
    and(w3,w1,cin);
    or(cout , w2,w3);
endmodule
