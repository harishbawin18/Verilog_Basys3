`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 31.03.2026 10:47:42
// Design Name: 
// Module Name: alu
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




module alu(

    input  [7:0] A,
    input  [7:0] B,
    input  [3:0] opcode,

    output reg [7:0] result,

    output reg carry,
    output reg zero,
    output reg overflow,
    output reg negative
);

// Opcode definitions

localparam ADD      = 4'b0000;
localparam SUB      = 4'b0001;
localparam INC      = 4'b0010;
localparam DEC      = 4'b0011;
localparam MUL      = 4'b0100;
localparam PASS_A   = 4'b0101;

localparam AND_OP   = 4'b0110;
localparam OR_OP    = 4'b0111;
localparam XOR_OP   = 4'b1000;
localparam NOT_OP   = 4'b1001;
localparam NAND_OP  = 4'b1010;
localparam NOR_OP   = 4'b1011;

localparam SHL      = 4'b1100;
localparam SHR      = 4'b1101;

localparam GREATER  = 4'b1110;
localparam EQUAL    = 4'b1111;


// Internal temp register

reg [8:0] temp;


// Main ALU Logic

always @(*) begin

    carry = 0;
    overflow = 0;

    case(opcode)

    // Arithmetic Operations

    ADD: begin
        temp = A + B;
        result = temp[7:0];
        carry = temp[8];

        overflow =
        (A[7] == B[7]) &&
        (result[7] != A[7]);
    end

    SUB: begin
        temp = A - B;
        result = temp[7:0];
        carry = temp[8];

        overflow =
        (A[7] != B[7]) &&
        (result[7] != A[7]);
    end

    INC: begin
        temp = A + 1;
        result = temp[7:0];
        carry = temp[8];
    end

    DEC: begin
        temp = A - 1;
        result = temp[7:0];
        carry = temp[8];
    end

    MUL: begin
        result = A * B;
    end

    PASS_A: begin
        result = A;
    end


    // Logical Operations

    AND_OP:  result = A & B;

    OR_OP:   result = A | B;

    XOR_OP:  result = A ^ B;

    NOT_OP:  result = ~A;

    NAND_OP: result = ~(A & B);

    NOR_OP:  result = ~(A | B);


    // Shift Operations

    SHL: result = A << 1;

    SHR: result = A >> 1;


    // Compare Operations

    GREATER:
        result = (A > B) ? 8'b00000001 : 8'b00000000;

    EQUAL:
        result = (A == B) ? 8'b00000001 : 8'b00000000;


    default:
        result = 8'b00000000;

    endcase


    // Flag Logic

    zero = (result == 8'b00000000);

    negative = result[7];

end

endmodule