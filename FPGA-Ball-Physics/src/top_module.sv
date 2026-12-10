module FPGA_Ball_Physics(
		input clk,
		input arst,
		output HSYNC,
		output VSYNC,
		output [11:0] outColor
	);
	
    localparam [9:0] Bsize = 10'd40;
    localparam [9:0] Gravity = 10'd600;
    localparam [9:0] Dampen = 10'd999;
    localparam [9:0] Bounce = 10'd950;

	localparam maxCount = 40;
    localparam [9:0] Bcount = maxCount;
	
	logic update;
	
	logic [19:0] x [maxCount-1:0];
	logic [18:0] y [maxCount-1:0];
	logic [11:0] color [maxCount-1:0];
	
	ball_manager #(.maxCount(maxCount)) manager_inst(
		.clk(clk),
	    .arst(arst),
	    .update(update),
		.Bsize(Bsize),
		.Gravity(Gravity),
		.Dampen(Dampen),
		.Bounce(Bounce),
		.Bcount(Bcount),
		.X(x),
		.Y(y),
		.COLOR(color)
	);
	
	logic [9:0] pixelX;
	logic [9:0] pixelY;
	
	logic VIDEOON;
	
	vga_controller vga_inst(
		.clk(clk),
	    .arst(arst),
		.update(update),
		.HSYNC(HSYNC),
		.VSYNC(VSYNC),
		.VIDEOON(VIDEOON),
		.pixelX(pixelX),
		.pixelY(pixelY)
	);
	
	logic [11:0] outColors [maxCount:0];
	assign outColors[0] = 12'h000;
	
	ball_renderer #(.maxCount(maxCount)) rend_inst (
            .xc(x),
            .yc(y),
            .Bsize(Bsize),
            .prevRGB(outColors[maxCount-1:0]),
            .IRGB(color),
            .pixelX(pixelX),
            .pixelY(pixelY),
            .ORGB(outColors[maxCount:1])
        );
	
	assign outColor = VIDEOON ? outColors[maxCount] : 12'h000;
		
endmodule