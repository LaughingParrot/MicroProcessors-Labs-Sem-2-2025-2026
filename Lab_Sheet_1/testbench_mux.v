`include "mux_2x1.v"
module testbench;
	reg S, I0, I1;
	wire out_gate, out_df, out_beh;
	mux_2x1_gate mux1(S,I0,I1,out_gate);
	mux_2x1_df mux2(S,I0,I1,out_df);
	mux_2x1_beh mux3(S,I0,I1,out_beh);
	initial
	begin
		$dumpfile("testbench_mux.vcd");
		$dumpvars;
	end
	
	initial
	begin
		$monitor($time," Inputs: S=%b, I0=%b, I1=%b  Ouputs: out_gate=%b, out_df=%b, out_beh=%b",
				S,I0,I1,out_gate,out_df,out_beh);
		#0 S=1'bz; I0=1'bz;I1=1'bz;
		#2 S=1'bx; I0=1'bx; I1=1'bx;
		#2 S=0; I0=1'bx; I1=1'bx;
		#2 S=0; I0=0; I1=0;
		#2 S=0; I0=0; I1=1;
		#2 S=0; I0=1; I1=0;
		#2 S=0; I0=1; I1=1;
		#2 S=1; I0=0; I1=0;
		#2 S=1; I0=0; I1=1;
		#2 S=1; I0=1; I1=0;
		#2 S=1; I0=1; I1=1;
		#10 $finish;
	end
endmodule
