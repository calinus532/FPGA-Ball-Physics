module ball_renderer #(parameter maxCount) (
		input  logic [19:0] xc [maxCount-1:0],
	    input  logic [18:0] yc [maxCount-1:0],
	    input  logic [9:0] Bsize,
		input  logic [11:0] prevRGB [maxCount-1:0],
		input  logic [11:0] IRGB [maxCount-1:0],
	
	    input  logic [9:0] pixelX,
	    input  logic [9:0] pixelY,
	
	    output logic [11:0] ORGB [maxCount-1:0]
	);

	logic [19:0] pixelX_scaled;
	logic [19:0] pixelY_scaled;
	
	logic signed [20:0] dx;
	logic signed [20:0] dy;
	
	logic signed [41:0] dx_squared;
	logic signed [41:0] dy_squared;
	
	logic [42:0] distance_squared;
	
	logic [19:0] radius;
	logic [39:0] radius_squared;
	
	logic [20:0] abs_dx;
    logic [20:0] abs_dy;
	
	assign pixelX_scaled = pixelX * 20'd1000;
	assign pixelY_scaled = pixelY * 20'd1000;
	
	assign radius = Bsize * 20'd500;
	assign radius_squared = radius * radius;
	
	always_comb begin

        ORGB = prevRGB;

        dx = '0;
        dy = '0;
        dx_squared = '0;
        dy_squared = '0;
        distance_squared = '0;
        abs_dx = '0;
        abs_dy = '0;

        for (logic [9:0] i = 0; i < maxCount; i = i + 1) begin

            dx = $signed({1'b0, pixelX_scaled})
               - $signed({1'b0, xc[i]});

            dy = $signed({1'b0, pixelY_scaled})
               - $signed({2'b00, yc[i]});
               
            abs_dx = (dx < 0) ? -dx : dx;
            abs_dy = (dy < 0) ? -dy : dy;

            if ((abs_dx <= radius) && (abs_dy <= radius)) begin
                dx_squared = dx * dx;
                dy_squared = dy * dy;
    
                distance_squared =
                    {1'b0, dx_squared} +
                    {1'b0, dy_squared};
    
                if (distance_squared <={3'b000, radius_squared}) begin
                    ORGB[i] = IRGB[i];
                end
            end
        end
    end
	
endmodule