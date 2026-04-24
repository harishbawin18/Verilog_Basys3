`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.02.2026 09:49:13
// Design Name: 
// Module Name: up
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


module up (
    input clk,          // Clock input
    input reset,        // Active high reset
    output reg [3:0] count  // 4-bit output
);

always @(posedge clk or posedge reset)
begin
    if (reset)
        count <= 4'b0000;   // Reset counter to 0
    else
        count <= count + 1; // Increment by 1 on every clock
end

endmodule