`timescale 1s/1s
`include "d_ff.v"

module testbench_dff;
	reg clock, d, clearb;
	wire q_sync, q_async;
	
	dff_sync_clear ds(d,clearb,clock,q_sync);
	dff_async_clear da(d,clearb,clock,q_async);
	
	initial
	begin
		$dumpfile("testbench_dff.vcd");
		$dumpvars;
	end
	
	always @(posedge clock)
		#1 $display($time," D:%b Clk:%b Rst:%b ==> Q_Sync:%b Q_Async:%b",d,clock,clearb,q_sync,q_async);
		
	initial
	begin
		forever
		begin
			clock=0;
			#5 clock=1;
			#5 clock=0;
		end
	end
	
	initial
	begin
		d=0; clearb=1;
		#4 d=1; clearb=0;
		#50 d=1; clearb=1;
		#20 d=0; clearb =0;
		$finish;
	end
	
endmodule
		