`timescale 1ns / 1ps

module Adder4(
    input [3:0]a,
    input [3:0]b,
    input cin,
    output cout,
    output [3:0] sum    
    );
    
    wire [2:0] carry;


//--------------(aSA0,bSA0,sumSA1)---------------------------------------
    Full_Adder #(1'b1,1'b1,1'b0) A0(a[0],b[0],cin,sum[0],carry[0]);
    Full_Adder #(1'b1,1'b1,1'b0) A1(a[1],b[1],carry[0],sum[1],carry[1]);
    Full_Adder #(1'b1,1'b1,1'b0) A2(a[2],b[2],carry[1],sum[2],carry[2]);
    Full_Adder #(1'b1,1'b1,1'b0) A3(a[3],b[3],carry[2],sum[3],cout);
    
endmodule
