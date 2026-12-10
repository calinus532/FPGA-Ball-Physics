`timescale 1ns / 1ps

module tb_top_module ();
	
	logic clk=0, arst=1;
	logic HSYNC, VSYNC;
	logic [11:0] outColor;
	
	FPGA_Ball_Physics top_inst(
	    .clk(clk),
	    .arst(arst),
		.HSYNC(HSYNC),
		.VSYNC(VSYNC),
		.outColor(outColor)
	);
	
	always #5 clk=~clk;
		
	initial begin						
		#20 arst=0;
		#33600000 $finish;
	end
	
endmodule