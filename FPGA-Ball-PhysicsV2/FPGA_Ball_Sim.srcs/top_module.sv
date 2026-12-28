`timescale 1ns / 1ps
import BCD::*;
module top_module(
        input logic clk,
        input logic arst,
        input logic arstSC,
        input logic arstSIM,
        output logic HSYNC,
        output logic VSYNC,
        output logic [2:0][3:0] RGB
    );

    parameter MAX_BALLS = 10'd9;
    logic [9:0] BALL_NUM;
    assign BALL_NUM = 10'd9;

    logic [2:0][3:0] pixelX, pixelY;
    logic pixelTick;
    logic VIDEOON;
    
    logic ena;
    vga_controller vga_isnt(
        .clk(clk),
        .arst(arst),
        .arstSC(arstSC),
        .X(pixelX),
        .Y(pixelY),
        .pixelTick(pixelTick),
        .VIDEOON(VIDEOON),
        .HSYNC(HSYNC),
        .VSYNC(VSYNC),
        .finish(ena)
    );

    logic [MAX_BALLS-1:0][5:0][3:0] X, Y;
    logic [MAX_BALLS-1:0][5:0][3:0] VX, VY;
    logic [5:0][3:0] nx, ny;
    logic [5:0][3:0] nvx, nvy;
    logic [MAX_BALLS-1:0][5:0][3:0] NX, NY;
    logic [MAX_BALLS-1:0][5:0][3:0] NVX, NVY;
    parameter R = 12'h050;
    logic [MAX_BALLS-1:0][2:0][3:0] ballRGB;
    assign ballRGB[0] = 12'hCF0;
    assign ballRGB[1] = 12'hF19;
    assign ballRGB[2] = 12'hF72;
    assign ballRGB[3] = 12'hA0F;
    assign ballRGB[4] = 12'h0EF;
    assign ballRGB[5] = 12'hFF0;
    assign ballRGB[6] = 12'h47E;
    assign ballRGB[7] = 12'hF26;
    assign ballRGB[8] = 12'h0CB;
    ball_renderer #(
        .MAX_BALLS(MAX_BALLS)
    ) rend_inst   
    (
        .clk(pixelTick),
        .arst(arst),
        .arstSC(arstSC),
        .BALL_NUM(BALL_NUM),
        .X(X),
        .Y(Y),
        .R(R),
        .pixelX(pixelX),
        .pixelY(pixelY),
        .IRGB(ballRGB),
        .ORGB(RGB)
    );
    
    logic [9:0] idx;
    logic isBall;
    logic isProcessed;

    ball_obj ball_inst (
        .clk(clk),
        .arst(arst),
        .arstSIM(arstSIM),
        .ena(isBall),
        .IX(X[idx]),
        .IY(Y[idx]),
        .IVX(VX[idx]),
        .IVY(VY[idx]),
        .OX(nx),
        .OY(ny),
        .OVX(nvx),
        .OVY(nvy),
        .R(R),
        .done(isProcessed)
    );

    logic ARST;
    assign ARST = arst | arstSIM;
    logic [11:0][3:0] x, y, vx, vy;
    always @(posedge pixelTick or posedge ARST) begin
        if(ARST) begin
            for(logic [9:0] i = 0; i < MAX_BALLS; i++) begin
                x = mul6(24'h053333, {8'h0, (i+1)&4'hF, 12'h0});
                y = mul6(24'h040000, {8'h0, (i+1)&4'hF, 12'h0});
                X[i] = x[8:3];
                Y[i] = y[8:3];
                vx = mul6(24'h001500, {8'h0, (i+1)&4'hF, 12'h0});
                vy = mul6(24'h001000, {8'h0, (i+1)&4'hF, 12'h0});
                VX[i] = vx[8:3];
                VY[i] = vy[8:3];
            end
        end
        else if(ena) begin
            for(logic [9:0] i = 0; i < MAX_BALLS; i++) begin
                X[i] = NX[i];
                Y[i] = NY[i];
                VX[i] = NVX[i];
                VY[i] = NVY[i];
            end
        end
    end

    always @(posedge pixelTick or posedge ARST) begin
        if(ARST) begin idx = 0; isBall = 1; end
        else begin
            if(idx == BALL_NUM) begin
                isBall = 0;
                if(ena) begin 
                    idx = 0; 
                    isBall = 1;
                end
            end
            else if(isProcessed) begin
                NX[idx] = nx;
                NY[idx] = ny;
                NVX[idx] = nvx;
                NVY[idx] = nvy;
                idx = idx + 1;
            end
        end
    end

endmodule