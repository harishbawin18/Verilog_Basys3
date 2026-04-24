`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.02.2026 09:13:33
// Design Name: 
// Module Name: tb_ff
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


module tb_ff;
    reg j, k;
    reg clk;
    reg reset;
    wire q, qbar;

    jk_flipflop uut (
        .j(j),
        .k(k),
        .clk(clk),
        .reset(reset),
        .q(q),
        .qbar(qbar)
    );

    
    always #5 clk = ~clk;

    initial begin
        clk   = 0;
        reset = 1;
        j = 0; 
        k = 0;
       
        #10 reset = 0;

        #10 j = 0; k = 0;

        #10 j = 0; k = 1;

        #10 j = 1; k = 0;

        #10 j = 1; k = 1;

        #10 j = 1; k = 1;

        #10 j = 0; k = 0;

        #20 $finish;
    end

   

endmodule

