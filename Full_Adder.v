`timescale 1ns / 1ps

module Full_Adder #(parameter f_a = 1'b1,
                    parameter f_ab = 1'b1,
                    parameter f_sum = 1'b0) (
    input a,b,cin,
    output sumf,cout
    );
    
//    f_a = 1'b0 ----> SA0 Fault at a is enabled
//    f_ab = 1'b0 ----> SA0 Fault at ab is enabled
//    f_sum = 1'b1 ----> SA1 Fault at sum is enabled

    wire af,abf;
    wire p,q,ab,sum;

    and f0(af,a,f_a);
    xor f1(p,af,b);
    and f2(ab,af,b);
    and f3(q,cin,p);
    and f4(abf,ab,f_ab);
    xor f5(sum,p,cin);
    or f6(cout,q,abf);
    or f7(sumf,sum,f_sum);
    
    
endmodule
