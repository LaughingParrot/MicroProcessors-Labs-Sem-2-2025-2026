`timescale 1s/1s
`include "bcd_gray.v"
module testbench_bcd_gray;
	reg [3:0] bcd;
	wire [3:0] gray_gate,gray_df;
	bcd_gray_gate bg1(bcd,gray_gate);
	bcd_gray_df bg2(bcd,gray_df);
	initial
	begin
		$dumpfile("testbench_bcd_gray.vcd");
		$dumpvars;
	end
	
	initial
	begin
		$monitor($time," BCD: %b Gray_gate: %b, Gray_df: %b",bcd,gray_gate, gray_df);
		#0 bcd=4'd0;
		#2 bcd=4'd1;
		#2 bcd=4'd2;
		#2 bcd=4'd3;
		#2 bcd=4'd4;
		#2 bcd=4'd5;
		#2 bcd=4'd6;
		#2 bcd=4'd7;
		#2 bcd=4'd8;
		#2 bcd=4'd9;
		#4 $finish;
	end
endmodule
		