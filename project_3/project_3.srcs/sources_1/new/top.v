`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.04.2026 17:42:03
// Design Name: 
// Module Name: top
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


module top(

 input clk,
 input reset,

 input [3:0] A,
 input [3:0] B,
 input cin,

 output reg [3:0] SUM,
 output reg COUT,
 output reg [7:0] PRODUCT

);


// Input Registers

reg [3:0] A_reg;
reg [3:0] B_reg;
reg cin_reg;


// Internal Wires

wire [3:0] sum_wire;
wire cout_wire;
wire [7:0] product_wire;


// CLA Instance

cla_4bit cla_inst (

 .a(A_reg),
 .b(B_reg),
 .cin(cin_reg),

 .sum(sum_wire),
 .cout(cout_wire)

);


// Booth Multiplier Instance

booth_multiplier_4bit booth_inst (

 .a(A_reg),
 .b(B_reg),

 .product(product_wire)

);


// Register Logic with Reset

always @(posedge clk or posedge reset) begin

 if (reset) begin

     A_reg <= 0;
     B_reg <= 0;
     cin_reg <= 0;

     SUM <= 0;
     COUT <= 0;
     PRODUCT <= 0;

 end

 else begin

     A_reg <= A;
     B_reg <= B;
     cin_reg <= cin;

     SUM <= sum_wire;
     COUT <= cout_wire;
     PRODUCT <= product_wire;

 end

end

endmodule