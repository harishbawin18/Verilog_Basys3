`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.02.2026 09:10:51
// Design Name: 
// Module Name: serialin_tb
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


module serialin_tb;

    reg clk;
    reg reset;
    reg serial_in;
    wire serial_out;

    // Instantiate the DUT (Device Under Test)
    ss dut (
        .clk(clk),
        .reset(reset),
        .serial_in(serial_in),
        .serial_out(serial_out)
    );

    // Clock generation (10 ns period)
    always #5 clk = ~clk;

    initial begin
        // Initialize signals
        clk = 0;
        reset = 1;
        serial_in = 0;

        // Apply reset
        #10;
        reset = 0;

        // Apply serial input bits
        #10 serial_in = 1;
        #10 serial_in = 0;
        #10 serial_in = 1;
        #10 serial_in = 1;
        #10 serial_in = 0;

        // Stop simulation
        #50;
        $stop;
    end

    // Monitor values
    initial begin
        $monitor("Time=%0t | serial_in=%b | serial_out=%b",
                  $time, serial_in, serial_out);
    end


endmodule
