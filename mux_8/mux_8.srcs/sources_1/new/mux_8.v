`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.01.2026 20:46:54
// Design Name: 
// Module Name: mux_8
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


module mux_8(
      input [7:0]d,
      input [2:0]sel,
      output reg y
    );
    always@(*)begin
      case(sel)
        3'b000 : y =d[0];
        3'b001 : y =d[1];
        3'b010 : y =d[2];
        3'b011 : y =d[3];
        3'b100 : y =d[4];
        3'b101 : y =d[5];
        3'b110 : y =d[6];
        3'b111 : y =d[7];
        default : y= 1'b0;
      endcase
    end
endmodule
