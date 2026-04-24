`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.04.2026 17:44:39
// Design Name: 
// Module Name: tb_top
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


`timescale 1ns/1ps

module tb_top;

reg clk;

reg [3:0] A;
reg [3:0] B;
reg cin;

wire [3:0] SUM;
wire COUT;
wire [7:0] PRODUCT;


// DUT

top uut (

 .clk(clk),

 .A(A),
 .B(B),
 .cin(cin),

 .SUM(SUM),
 .COUT(COUT),
 .PRODUCT(PRODUCT)

);


// Clock generation

always #5 clk = ~clk;


// Stimulus

initial begin

 clk = 0;

 A = 0;
 B = 0;
 cin = 0;

 #10;

 A = 4'd3;
 B = 4'd5;
 cin = 0;

 #10;

 A = 4'd6;
 B = 4'd3;
 cin = 0;

 #10;

 A = 4'd1;
 B = 4'd1;
 cin = 0;

 #10;

 A = 4'd7;
 B = 4'd2;
 cin = 1;

 #20;

 $stop;

end

endmodule