module color_generator (
		input clk,
		input arst,
		input ena,
		output reg [11:0] color
	);

	localparam RED=0, YELLOW=1, GREEN=2, CYAN=3, BLUE=4, MAGENTA=5;
	logic [2:0] state;
		
	always @(posedge clk, posedge arst) begin
		if(arst) begin state<=RED; color<=12'hF00; end
		else if(ena) begin
			case (state)
				RED: 
					if((color[7:4])==4'd15) state<=YELLOW;
					else color[7:4] <= color[7:4]+4'd1;
				YELLOW: 
					if((color[11:8])==4'd0) state<=GREEN;
					else color[11:8] <= color[11:8]-4'd1;
				GREEN: 
					if((color[3:0])==4'd15) state<=CYAN;
					else color[3:0] <= color[3:0]+4'd1;
				CYAN: 
					if((color[7:4])==4'd0) state<=BLUE;
					else color[7:4] <= color[7:4]-4'd1;
				BLUE: 
					if((color[11:8])==4'd15) state<=MAGENTA;
					else color[11:8] <= color[11:8]+4'd1;
				MAGENTA: 
					if((color[3:0])==4'd0) state<=RED;
					else color[3:0] <= color[3:0]-4'd1;
				default: begin
				    state <= RED;
				    color <= 12'hF00;
				end		
			endcase
		end
	end
	
endmodule