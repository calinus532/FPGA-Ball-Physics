`timescale 1ns / 1ps
module tb_top(

    );

    logic clk, arst;

    top_module inst(.clk(clk), .arst(arst));

    always begin
        #5 clk = ~clk;
    end

    initial begin
        #0 clk = 0;
        #0 arst = 1;
        #5 arst = 0;
        #500000000 $finish;
    end
    
endmodule
