`timescale 1ns / 1ps
module physics(
        input logic arst,
        input logic [5:0][3:0] IX,
        input logic [5:0][3:0] IY,
        input logic [5:0][3:0] IVX,
        input logic [5:0][3:0] IVY,
        output logic [5:0][3:0] OX,
        output logic [5:0][3:0] OY,
        output logic [5:0][3:0] OVX,
        output logic [5:0][3:0] OVY
    );

    parameter GRAVITY = 24'h000600;
    parameter DAMPEN = 24'h000999;

    logic [7:0][3:0] vx, vy;
    always_comb begin
        if(arst) begin
            OX = IX;
            OY = IY;
            OVX = IVX;
            OVY = IVY;
        end
        else begin
            vx = mul6({4'h0, IVX[4:0]}, DAMPEN);
            vy = mul6({4'h0, IVY[4:0]}, DAMPEN);
            OVX = {IVX[5], vx[7:3]};
            OVY = {IVY[5], vy[7:3]};
            if(IVY[5]==0) begin
                vy[6:0] = s_sub6(OVY, GRAVITY);
                if(vy[6] == 0) OVY = vy[5:0];
                else OVY = {4'hF, vy[4:0]};
            end
            else begin
                vy[5:0] = add6({4'h0, OVY[4:0]}, GRAVITY);
                OVY = {4'hF, vy[4:0]};
            end;

            if(OVX[5]==0) OX = add6(IX,{4'h0, OVX[4:0]});
            else OX = sub6(IX,{4'h0, OVX[4:0]});
            if(OVY[5]==0) OY = sub6(IY,{4'h0, OVY[4:0]});
            else OY = add6(IY,{4'h0, OVY[4:0]});
        end
    end

endmodule