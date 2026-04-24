`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.01.2026 08:55:35
// Design Name: 
// Module Name: bin_ex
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


module bin_ex (
    input  [3:0] bcd,
    output reg [3:0] ex3
);

always @(*) begin
    if (bcd <= 4'd9)
        ex3 = bcd + 4'd3;
    else
        ex3 = 4'b0000;   
end

endmodule
