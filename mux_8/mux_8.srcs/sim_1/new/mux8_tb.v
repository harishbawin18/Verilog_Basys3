`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.01.2026 20:54:20
// Design Name: 
// Module Name: mux8_tb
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


module mux8_tb;
 reg [7:0]d;
 reg [2:0]sel;
 wire y;
 mux_8 m1(
  .d(d),
  .sel(sel),
  .y(y));
  initial begin
   d=8'b10011001;
   
   sel=3'b000;#10;
   sel=3'b001;#10;
   sel=3'b010;#10;
   sel=3'b011;#10;
   sel=3'b100;#10;
   sel=3'b101;#10;
   sel=3'b111;#10;
  $finish;
   end
  
endmodule
