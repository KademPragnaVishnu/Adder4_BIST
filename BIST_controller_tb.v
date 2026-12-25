`timescale 1ns / 1ps

module BIST_controller_tb();

    reg clk,rst;
    wire fault;
    
    BIST_controller DUT(clk,rst,fault);
    
    initial clk = 0;
    always #2 clk = ~clk;
    
    initial begin
        rst = 1'b1;
        #5 rst = 1'b0;
        #3 rst = 1'b1;
        #100 $finish;
    end

endmodule
