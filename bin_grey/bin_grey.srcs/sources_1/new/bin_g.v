`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.01.2026 08:58:59
// Design Name: 
// Module Name: bin_g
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


module bin_g(
  input [3:0]b,
  output [3:0]g
    );
    assign g[3]=b[3];
    assign g[2] = b[3]^b[2];
    assign g[1] = b[2]^b[1];
    assign g[0] = b[1]^b[0];
endmodule
