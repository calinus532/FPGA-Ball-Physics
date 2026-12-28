`timescale 1ns / 1ps
module ball_obj(
        input logic clk,
        input logic arst,
        input logic arstSIM,
        input logic ena,
        input logic [5:0][3:0] IX,
        input logic [5:0][3:0] IY,
        input logic [5:0][3:0] IVX,
        input logic [5:0][3:0] IVY,
        output logic [5:0][3:0] OX,
        output logic [5:0][3:0] OY,
        output logic [5:0][3:0] OVX,
        output logic [5:0][3:0] OVY,
        input logic [2:0][3:0] R,
        output logic done
    );

    logic [5:0][3:0] px, py;
    logic [5:0][3:0] pvx, pvy;
    logic [5:0][3:0] bx, by;
    logic [5:0][3:0] bvx, bvy;

    physics phy_inst(
        .arst(arst),
        .IX(IX),
        .IY(IY),
        .IVX(IVX),
        .IVY(IVY),
        .OX(px),
        .OY(py),
        .OVX(pvx),
        .OVY(pvy)
    );

    bounds bounds_inst(
        .arst(arst),
        .IX(px),
        .IY(py),
        .IVX(pvx),
        .IVY(pvy),
        .R(R),
        .OX(bx),
        .OY(by),
        .OVX(bvx),
        .OVY(bvy)
    );

    logic ARST;
    assign ARST = arst | arstSIM;

    always @(posedge clk or posedge ARST) begin
        if(ARST) begin
            OX = IX;
            OY = IY;
            OVX = IVX;
            OVY = IVY;
            done = 0;
        end
        else if(ena) begin
            OX = bx;
            OY = by;
            OVX = bvx;
            OVY = bvy;
            done = 1;
        end
        else done = 0;
    end

endmodule