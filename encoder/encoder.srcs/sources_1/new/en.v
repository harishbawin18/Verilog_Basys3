`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.01.2026 22:01:40
// Design Name: 
// Module Name: en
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


module en(
input [7:0]d,
output reg [2:0]y
    );
    always@(*)begin
    case(d)
    8'b0000000 : y = 3'b000;
    8'b0000001 : y = 3'b001;
    8'b0000010 : y = 3'b010;
    8'b0000100 : y = 3'b011;
    8'b0001000 : y = 3'b100;
    8'b0010000 : y = 3'b101;
    8'b0100000 : y = 3'b110;
    8'b1000000 : y = 3'b111;
    default : y= 1'b0;
    endcase;
    end
    
endmodule
