`timescale 1ns / 1ps

module Adder4_tb();

    reg [3:0] a,b;
    reg cin;
    wire [3:0]sum;
    wire cout;
    
    Adder4 DUT(a,b,cin,cout,sum);
    
    initial begin
        a= 2;b=5;cin=0;
        #5 a=5;b=10;
        #5 a=1;b=2;
        #5 $finish;
    end


endmodule
