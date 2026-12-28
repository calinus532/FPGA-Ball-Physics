module random_generator (
		input clk,
		output [19:0] out	
	);
	
	logic [19:0] state=20'hABCDE;

    assign out = state;

    always_ff @(posedge clk) begin
        state <= {state[18:0], state[19] ^ state[2]};
    end

	
endmodule