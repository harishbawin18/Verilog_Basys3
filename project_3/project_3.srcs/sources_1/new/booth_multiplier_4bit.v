`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.04.2026 17:42:03
// Design Name: 
// Module Name: booth_multiplier_4bit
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


// 4-bit Booth Multiplier

module booth_multiplier_4bit (

    input signed [3:0] a,
    input signed [3:0] b,

    output reg signed [7:0] product

);

integer i;

reg signed [7:0] A;
reg signed [3:0] Q;
reg Q_1;

always @(*) begin

    A = 8'd0;
    Q = b;
    Q_1 = 0;

    for (i = 0; i < 4; i = i + 1) begin

        case ({Q[0], Q_1})

            2'b01:
                A = A + (a <<< 4);

            2'b10:
                A = A - (a <<< 4);

        endcase

        {A, Q, Q_1} =
        {A[7], A, Q};

    end

    product = {A};

end

endmodule
