`include "sync_counter_4bits.v"
module testbench_sync_counter_4bits;
	reg clk, rst;
	wire [3:0] q;
	initial
	begin
		clk=1'b0;
		rst=1'b1;
		forever #5 $display($time," Clk:%b, Rst:%b, Q:%b",clk,rst,q);
	end
	sync_counter_4bits sc1(clk,rst,q);
	always
		#5 clk=~clk;
	initial
	begin
		#9 rst=1'b0;
		#74 rst=1'b1;
		#100 $finish;
	end
endmodule