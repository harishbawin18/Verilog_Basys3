`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.01.2026 09:12:48
// Design Name: 
// Module Name: ex_tb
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


module ex_tb;
reg [3:0] bcd;
wire [3:0] ex3;
ex3 dut(
 .bcd(bcd),
 .ex3(ex3));
 initial begin
 bcd=4'b0000;#10;
 bcd=4'b0100;#10;
 bcd=4'b0001;#10;
 $finish;
 end
endmodule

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



