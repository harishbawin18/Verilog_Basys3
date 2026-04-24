`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.01.2026 21:43:09
// Design Name: 
// Module Name: dmux_8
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


module demux_8 (
    input        d,
    input  [2:0] sel,
    output reg [7:0] y
);

always @(*) begin
    y = 8'b0000_0000;   // default: all outputs 0
    case (sel)
        3'b000: y[0] = d;
        3'b001: y[1] = d;
        3'b010: y[2] = d;
        3'b011: y[3] = d;
        3'b100: y[4] = d;
        3'b101: y[5] = d;
        3'b110: y[6] = d;
        3'b111: y[7] = d;
        default: y = 8'b0000_0000;
    endcase
end

endmodule
