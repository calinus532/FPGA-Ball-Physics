module bounds(
        input logic arst,
        input logic [5:0][3:0] IX,
        input logic [5:0][3:0] IY,
        input logic [5:0][3:0] IVX,
        input logic [5:0][3:0] IVY,
        input logic [2:0][3:0] R,
        output logic [5:0][3:0] OX,
        output logic [5:0][3:0] OY,
        output logic [5:0][3:0] OVX,
        output logic [5:0][3:0] OVY
    );

    logic [7:0][3:0] vx, vy;
    parameter BOUNCE = 24'h000950;

    logic [6:0][3:0] leftX;
    logic [6:0][3:0] rightX;
    logic [6:0][3:0] downY;
    logic [6:0][3:0] upY;
    always_comb begin
        if(arst) begin
            OX = IX;
            OY = IY;
            OVX = IVX;
            OVY = IVY;
        end
        else begin
            leftX = s_sub6(IX,{R,12'h000});
            rightX = add6(IX,{R,12'h000});
            downY = add6(IY,{R,12'h000});
            if(rightX > 24'h640000) begin
                OX = sub6(24'h640000, {R,12'h000});
                OVX = {~IVX[5], IVX[4:0]};
            end
            else if(leftX[6] == 4'hF) begin
                OX = add6(24'h000000, {R,12'h000});
                OVX = {~IVX[5], IVX[4:0]};
            end
            else begin
                OX = IX;
                OVX = IVX;
            end
            if(downY > 24'h480000) begin
                OY = sub6(24'h480000, {R,12'h000});
                OVY = {~IVY[5], IVY[4:0]};
            end
            else begin
                OY = IY;
                OVY = IVY;
            end
        end
    end

endmodule