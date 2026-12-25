`timescale 1ns / 1ps

module LFSR_b(
    input clk,rst,
    output reg [3:0]qb,
    output reg lfsr_b_done
    );
    
    reg [4:0] counter_l;
    always @(posedge clk or negedge rst)begin
        if(!rst)begin
            qb <= 4'b1000;
            counter_l <= 4'b0000;
        end
        else begin
            qb[0] <= qb[1];
            qb[1] <= qb[2];
            qb[2] <= qb[3];
            qb[3] <= qb[0] ^ qb[1];
            counter_l <= counter_l + 1'b1;
            if(counter_l == 5'b10000)begin
                qb <=4'b1000;
                counter_l <= 5'b00000;
                lfsr_b_done <= 1;
            end
        end        
    end
    
endmodule