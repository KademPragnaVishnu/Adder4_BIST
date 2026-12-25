`timescale 1ns / 1ps

module LFSR_tb();

    reg clk,rst;
    wire [3:0] q;
    
    LFSR_b DUT(clk,rst,q);
    
    initial clk = 0;
    always #2 clk = ~clk;
    
    initial begin
        rst = 1'b1;
        #5 rst = 1'b0;
        #3 rst = 1'b1;
        #100 $finish;
    end

endmodule
