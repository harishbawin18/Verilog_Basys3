`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.01.2026 21:49:27
// Design Name: 
// Module Name: tb_dm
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


module tb_dm;

    reg        d;
    reg  [2:0] sel;
    wire [7:0] y;

    // Instantiate DUT
    demux_8 dut (
        .d(d),
        .sel(sel),
        .y(y)
    );

    initial begin
        // Apply stimulus
        d = 1'b1;

        sel = 3'b000; #10;
        sel = 3'b001; #10;
        sel = 3'b010; #10;
        sel = 3'b011; #10;
        sel = 3'b100; #10;
        sel = 3'b101; #10;
        sel = 3'b110; #10;
        sel = 3'b111; #10;

        // Change data input
        d = 1'b0; sel = 3'b011; #10;
        d = 1'b1; sel = 3'b101; #10;

        $finish;
    end

endmodule
