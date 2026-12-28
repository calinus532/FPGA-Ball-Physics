`timescale 1ns / 1ps
import BCD::*;
module tb_ball(

    );

    logic clk, arst;
    logic [5:0][3:0] X, Y;
    parameter R = 12'h050;

    ball_obj inst(
        .clk(clk),
        .arst(arst),
        .ena(1),
        .X(X),
        .Y(Y),
        .R(R)
    );;

    always begin
        #5 clk = ~clk;
    end

    initial begin
        #0 clk = 0;
        #0 arst = 1;
        #5 arst = 0;
        #10000000 $finish;
    end
    
endmodule