`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 31.03.2026 11:01:23
// Design Name: 
// Module Name: alu_tb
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




module alu_tb;

reg [7:0] A;
reg [7:0] B;
reg [3:0] opcode;

wire [7:0] result;
wire carry;
wire zero;
wire overflow;
wire negative;


// Instantiate ALU

alu uut (

    .A(A),
    .B(B),
    .opcode(opcode),

    .result(result),

    .carry(carry),
    .zero(zero),
    .overflow(overflow),
    .negative(negative)

);


// Test Sequence

initial begin

    // ADD
    A = 8'd10; B = 8'd5; opcode = 4'b0000;
    #10;

    // SUB
    A = 8'd15; B = 8'd4; opcode = 4'b0001;
    #10;

    // INC
    A = 8'd9; opcode = 4'b0010;
    #10;

    // DEC
    A = 8'd9; opcode = 4'b0011;
    #10;

    // MUL
    A = 8'd3; B = 8'd4; opcode = 4'b0100;
    #10;

    // AND
    A = 8'b1100; B = 8'b1010; opcode = 4'b0110;
    #10;

    // OR
    opcode = 4'b0111;
    #10;

    // XOR
    opcode = 4'b1000;
    #10;

    // NOT
    A = 8'b11110000; opcode = 4'b1001;
    #10;

    // SHIFT LEFT
    A = 8'd5; opcode = 4'b1100;
    #10;

    // SHIFT RIGHT
    opcode = 4'b1101;
    #10;

    // GREATER
    A = 8'd8; B = 8'd4; opcode = 4'b1110;
    #10;

    // EQUAL
    A = 8'd6; B = 8'd6; opcode = 4'b1111;
    #10;

    $stop;

end

endmodule