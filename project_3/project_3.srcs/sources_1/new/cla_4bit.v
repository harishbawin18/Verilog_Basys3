`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.04.2026 17:42:03
// Design Name: 
// Module Name: cla_4bit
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




module cla_4bit (
    input [3:0] a,
    input [3:0] b,
    input cin,

    output [3:0] sum,
    output cout
);

wire [3:0] P, G;
wire c1, c2, c3;

// Propagate & Generate
assign P = a ^ b;
assign G = a & b;

// Carry Equations
assign c1 = G[0] | (P[0] & cin);
assign c2 = G[1] | (P[1] & c1);
assign c3 = G[2] | (P[2] & c2);

assign cout = G[3] | (P[3] & c3);

assign sum[0] = P[0] ^ cin;
assign sum[1] = P[1] ^ c1;
assign sum[2] = P[2] ^ c2;
assign sum[3] = P[3] ^ c3;
endmodule
