`timescale 1ns / 1ps

module BIST_controller(
    input clk,rst,
    output reg fault
    );
    
    wire [3:0] qa,qb,sum,signature;
    wire cout,misr_done,lfsr_a_done,lfsr_b_done;
    
    parameter golden_signature = 4'b0110;
    
    
    
    Adder4 B0(qa,qb,1'b0,cout,sum);//cin as 1'b0
    LFSR_a B1(clk,rst,qa,lfsr_a_done);
    LFSR_b B2(clk,rst,qb,lfsr_b_done);
    MISR B3(clk,rst,sum,lfsr_a_done,signature,misr_done);
    
    always @(*)begin
        if(misr_done)begin
            if(golden_signature == signature) fault <= 0;
            else fault <= 1;
        end
    end
    
endmodule
