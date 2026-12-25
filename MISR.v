`timescale 1ns / 1ps

module MISR(
    input clk,rst,
    input [3:0] sum,
    input lfsr_a_done,
    output reg [3:0] signature,
    output reg misr_done_q
    );
    
    reg [3:0] q;
    reg [3:0] counter_m;
    
    assign misr_done_d = lfsr_a_done ? 1'b1:1'b0;
    always @(posedge clk or negedge rst)begin
        if(!rst) misr_done_q <= 0;
        else misr_done_q <= misr_done_d;
            
    end
    
    always @(posedge clk or negedge rst)begin
        if(!rst)begin
            q <= 4'b0000;
        end
        else begin
            q[0] <= q[3] ^ sum[0];
            q[1] <= q[0] ^ sum[1];
            q[2] <= q[1] ^ sum[2];
            q[3] <= q[2] ^ sum[3] ^ q[3];
            counter_m <= counter_m + 1;
            if(misr_done_q)begin
                signature <= q;
                q<=4'b0000;
                counter_m <= 5'b0000;
            end
        end
    end
    
    
    
endmodule
