`timescale 1ns / 1ps

// Company: 
// Engineer: 
// 
// Create Date: 27.02.2026 09:05:29
// Design Name: 
// Module Name: ss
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


module ss(
    input  wire clk,      // Clock
    input  wire reset,    // Active-high synchronous reset
    input  wire serial_in,
    output wire serial_out
);

    reg [3:0] shift_reg;

    always @(posedge clk) begin
        if (reset)
            shift_reg <= 4'b0000;
        else
            shift_reg <= {shift_reg[2:0], serial_in};
    end

    assign serial_out = shift_reg[3];

endmodule
