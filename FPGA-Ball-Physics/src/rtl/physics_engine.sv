module physics_engine (
		input  logic clk,
        input  logic arst,
        input  logic ena,
		input [9:0] dampen,
		input [9:0] gravity,
		input [19:0] xI,
		input [18:0] yI,
		input signed [14:0] vxI,
		input signed [14:0] vyI,
		output reg signed [20:0] xO,
		output reg signed [19:0] yO,
		output reg signed [14:0] vxO,
		output reg signed [14:0] vyO,
		output reg done
	);
	
	typedef enum logic [2:0] {
        S_IDLE,
        S_MULT_X,
        S_DIV_X,
        S_MULT_Y,
        S_DIV_Y,
        S_POS,
        S_DONE
    } state_t;

    state_t state;

    logic [19:0] x_hold;
    logic [18:0] y_hold;

    logic signed [14:0] vx_hold, vy_hold;

    logic signed [25:0] product;
    logic signed [14:0] vx_scaled, vy_scaled;

	
	always_ff @(posedge clk or posedge arst) begin
        if (arst) begin
            state <= S_IDLE;

            x_hold <= '0;
            y_hold <= '0;
            vx_hold <= '0;
            vy_hold <= '0;

            product <= '0;
            vx_scaled <= '0;
            vy_scaled <= '0;

            xO <= '0;
            yO <= '0;
            vxO <= '0;
            vyO <= '0;
            
            done<=0;
            
        end else if(ena) begin

            case (state)
                S_IDLE: begin
                    x_hold <= xI;
                    y_hold <= yI;
                    vx_hold <= vxI;
                    vy_hold <= vyI;
                    state <= S_MULT_X;
                end

                S_MULT_X: begin
                    product <= $signed({{11{vx_hold[14]}}, vx_hold}) *
                               $signed({16'b0, dampen});
                
                    state <= S_DIV_X;
                end
                
                S_DIV_X: begin
                    vx_scaled <= product / 26'sd1000;
                    state <= S_MULT_Y;
                end
                
                S_MULT_Y: begin
                    product <= $signed({{11{vy_hold[14]}}, vy_hold}) *
                               $signed({16'b0, dampen});
                
                    state <= S_DIV_Y;
                end
                
                S_DIV_Y: begin
                    vy_scaled <= product / 26'sd1000;
                    state <= S_POS;
                end

                S_POS: begin
                    vxO <= vx_scaled;
                    vyO <= $signed({vy_scaled[14], vy_scaled}) + $signed({6'b0, gravity});
                    xO <= $signed({1'b0, x_hold}) + $signed({{6{vx_scaled[14]}}, vx_scaled});
                    yO <=  $signed({1'b0, y_hold}) + $signed({{5{vy_scaled[14]}}, vy_scaled}) + $signed({10'b0, gravity});
                    state<=S_DONE;
                end
                
                S_DONE: done<=1;

                default: begin
                    state <= S_IDLE;
                end
            endcase
        end
    end
	
endmodule