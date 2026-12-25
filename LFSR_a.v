`timescale 1ns / 1ps

module LFSR_a(
    input clk,rst,
    output reg [3:0]qa,
    output reg lfsr_a_done
    );
    
    reg [4:0] counter_l;
    always @(posedge clk or negedge rst)begin
        if(!rst)begin
            qa <= 4'b1000;
            counter_l <= 4'b0000;
        end
        else begin
            qa[0] <= qa[1];
            qa[1] <= qa[2];
            qa[2] <= qa[3];
            qa[3] <= qa[0] ^ qa[3];
            counter_l <= counter_l + 1'b1;
            if(counter_l == 5'b01110)begin
                qa <= 4'b1000;
                counter_l <= 5'b00000;
                lfsr_a_done <= 1;
            end
        end        
    end
    
endmodule
