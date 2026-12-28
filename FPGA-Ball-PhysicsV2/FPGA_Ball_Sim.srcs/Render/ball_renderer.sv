`timescale 1ns / 1ps
module ball_renderer #(
    parameter MAX_BALLS
    )
    (
        input logic clk,
        input logic arst,
        input logic arstSC,
        input logic [9:0] BALL_NUM,
        input logic [MAX_BALLS-1:0][5:0][3:0] X,
        input logic [MAX_BALLS-1:0][5:0][3:0] Y,
        input logic [2:0][3:0] R,
        input logic [2:0][3:0] pixelX,
        input logic [2:0][3:0] pixelY,
        input logic [MAX_BALLS-1:0][2:0][3:0] IRGB,
        output logic [2:0][3:0] ORGB
    );

    logic [3:0][3:0] DX;
    logic [3:0][3:0] DY;
    logic [5:0][3:0] SQR_X;
    logic [5:0][3:0] SQR_Y;
    logic [5:0][3:0] SQR_R;
    logic ARST;
    assign ARST = arst | arstSC;
    always @(posedge clk or posedge ARST) begin
        if(ARST) begin 
            ORGB = 0;
            DX = 0;
            DY = 0;
            SQR_X = 0;
            SQR_Y = 0;
            SQR_R = 0;
        end
        else begin
            ORGB = 0;
            for(logic [9:0] i = 0; i < MAX_BALLS; i++) begin
                DX = sub3(pixelX, round3(X[i]));
                DY = sub3(pixelY, round3(Y[i]));

                SQR_X = mul3(DX, DX);
                SQR_Y = mul3(DY, DY);
                SQR_R = mul3(R, R);

                if(add6(SQR_X,SQR_Y) <= SQR_R) ORGB = IRGB[i];
            end
        end
    end

endmodule