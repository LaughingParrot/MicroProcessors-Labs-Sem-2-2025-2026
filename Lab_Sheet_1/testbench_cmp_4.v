`timescale 1s/1s
`include "cmp_4.v"
module testbench_cmp_4;
	reg [3:0] a, b;
	wire Ab_gate, Ab_df, Ab_beh, aB_gate, aB_df, aB_beh, ab_gate, ab_df, ab_beh;
	cmp_4_gate c1(a,b,Ab_gate,aB_gate,ab_gate);
	cmp_4_df c2(a,b,Ab_df,aB_df,ab_df);
	cmp_4_beh c3(a,b,Ab_beh,aB_beh,ab_beh);
	initial
	begin
		$dumpfile("testbench_cmp_4.vcd");
		$dumpvars;
	end
	
	initial
	begin
		$monitor($time," A=%b, B=%b => Gate: Ab=%b, aB=%b, ab=%b | Dataflow: Ab=%b, aB=%b, ab=%b | Behavioral: Ab=%b, aB=%b, ab=%b"
					, a, b, Ab_gate, aB_gate, ab_gate, Ab_df, aB_df, ab_df, Ab_beh, aB_beh, ab_beh);
		#2 a=4'b0000; b=4'b0000;
		#2 a=4'b0101; b=4'b0000;
		#2 a=4'b0101; b=4'b1010;
		#2 a=4'b1111; b=4'b1111;
	end
endmodule