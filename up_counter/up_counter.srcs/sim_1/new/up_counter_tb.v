`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.02.2026 09:21:21
// Design Name: 
// Module Name: up_counter_tb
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


module up_counter_tb;

reg clk;
reg reset;
wire [3:0] count;

// Instantiate the Up Counter
up_counter uut (
    .clk(clk),
    .reset(reset),
    .count(count)
);

// Clock generation (10 ns period)
always #5 clk = ~clk;

initial begin
    $monitor("%0t\t%b\t%b", $time, reset, count);

    // Initialize
    clk = 0;
    reset = 1;   // Apply reset
    #10;

    reset = 0;   // Release reset

    #100;        // Run for some time

    $finish;
end

endmodule
