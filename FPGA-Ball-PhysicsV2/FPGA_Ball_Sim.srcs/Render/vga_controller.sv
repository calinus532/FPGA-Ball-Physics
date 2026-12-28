`timescale 1ns / 1ps
module vga_controller(
        input logic clk,
        input logic arst,
        input logic arstSC,
        output logic [2:0][3:0] X,
        output logic [2:0][3:0] Y,
        output logic pixelTick,
        output logic VIDEOON,
        output logic HSYNC,
        output logic VSYNC,
        output logic finish
    );

    logic ARST;
    assign ARST = arst | arstSC;

    parameter HD = 12'h640;
    parameter HF = 12'h016;
    parameter HB = 12'h048;
    parameter HR = 12'h096;
    parameter HMAX = sub3(add3(add3(add3(HD, HF), HB), HR), 1);
    
    parameter VD = 12'h480;
    parameter VF = 12'h010;
    parameter VB = 12'h033;
    parameter VR = 12'h002;
    parameter VMAX = sub3(add3(add3(add3(VD, VF), VB), VR), 1);

    freqDIV freq_inst(
        .clk(clk),
        .arst(ARST),
        .div_clk(pixelTick)
    );

    logic vcnt;
    HCount h_inst(
        .clk(pixelTick),
        .arst(ARST),
        .HMAX(HMAX),
        .H(X),
        .carry(vcnt)
    );

    VCount v_inst(
        .clk(pixelTick),
        .arst(ARST),
        .ena(vcnt),
        .VMAX(VMAX),
        .V(Y)
    );

    always @(posedge clk or posedge ARST) begin
        if(ARST) finish <= 0;
        else begin
            if(X == 12'h799 && Y == 12'h524) finish <= 1;
            else finish <= 0;
        end
    end

    assign HSYNC = (X >= add3(HD, HB)) 
        && (X <= sub3(add3(add3(HD, HB), HR), 1));
    assign VSYNC = (Y >= add3(VD, VB)) 
        && (Y <= sub3(add3(add3(VD, VB), VR), 1));
    assign VIDEOON = (X < HD) && (Y < VD);

endmodule

module freqDIV(
    input logic clk,
    input logic arst,
    output logic div_clk
);

    logic[1:0] cnt;
    always @(posedge clk or posedge arst) begin
        if(arst) begin div_clk <= 0; cnt <= 0; end
        else begin
            cnt <= cnt+1;
            if(cnt[0]) begin
                div_clk <= ~div_clk;
                cnt <= 0;
            end
        end
    end

endmodule

module HCount(
    input logic clk,
    input logic arst,
    input logic [2:0][3:0] HMAX,
    output logic [2:0][3:0] H,
    output logic carry
);

    always @(posedge clk or posedge arst) begin
        if(arst) begin H <= 0; carry = 0; end
        else begin
            H<= add3(H, 1);
            if(H==HMAX) begin
                carry = 1;
                H <= 0;
            end
            else carry = 0;
        end
    end

endmodule

module VCount(
    input logic clk,
    input logic arst,
    input logic ena,
    input logic [2:0][3:0] VMAX,
    output logic [2:0][3:0] V
);

    always @(posedge clk or posedge arst) begin
        if(arst) V <= 0;
        else if(ena) begin
            V <= add3(V, 1);
            if(V==VMAX) V <= 0;
        end
    end

endmodule