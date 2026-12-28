`timescale 1ns / 1ps
import BCD::*;
module tb_bounds(

    );

    logic clk, arst;
    logic [5:0][3:0] IX, IY, IVX, IVY;
    logic [5:0][3:0] OX, OY, OVX, OVY;
    logic [2:0][3:0] R;

    bounds inst(
        .clk(clk),
        .arst(arst),
        .IX(IX),
        .IY(IY),
        .IVX(IVX),
        .IVY(IVY),
        .R(R),
        .OX(OX),
        .OY(OY),
        .OVX(OVX),
        .OVY(OVY)
        );

    always begin
        #5 clk = ~clk;
    end

    always begin
        #10 if(IVX[5]==0) IX = add6(IX,{4'h0, IVX[4:0]});
           else IX = sub6(IX,{4'h0, IVX[4:0]});
    end

    always begin
        #10 if(IVY[5]==0) IY = sub6(IY,{4'h0, IVY[4:0]});
           else IY = add6(IY,{4'h0, IVY[4:0]});
    end

    always begin
        #5 IVX = OVX;
    end

    always begin
        #5 IVY = OVY;
    end

    initial begin
        #0 clk = 0;
        #0 arst = 1;
        #0 IX = 24'h320000;
        #0 IY = 24'h240000;
        #0 IVX = 24'hF05000;
        #0 IVY = 24'h002000;
        #0 OX = IX;
        #0 OY = IY;
        #0 OVX = IVX;
        #0 OVY = IVY;
        #0 R = 12'h050;
        #20 arst = 0;
        #16800000 $finish;
    end
    
endmodule