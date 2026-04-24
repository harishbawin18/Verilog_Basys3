`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.01.2026 09:02:03
// Design Name: 
// Module Name: grey_tb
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


 module grey_tb;
    reg [3:0] b;
    wire [3:0]g;
    
  bin_g dut (
        .b(b),
        .g(g));
   initial begin
    assign b=4'b0001;#10;
     assign b=4'b1001;#10; 
     assign b=4'b0101;#10;  
     assign b=4'b1101;#10;
   $finish;
   end  
endmodule
