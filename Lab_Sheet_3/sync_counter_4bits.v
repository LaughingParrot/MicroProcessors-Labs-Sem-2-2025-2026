`include "jk_ff.v"
module sync_counter_4bits(clk,rst,q);
	input clk,rst;
	output [3:0] q;
	wire [3:0] conn;
	assign conn[0]=1'b1;
	assign conn[1]=q[0];
	assign conn[2]=q[0]&q[1];
	assign conn[3]=q[0]&q[1]&q[2];
	jk_sync_ff jf1(clk,rst,conn[0],conn[0],q[0]);
	jk_sync_ff jf2(clk,rst,conn[1],conn[1],q[1]);
	jk_sync_ff jf3(clk,rst,conn[2],conn[2],q[2]);
	jk_sync_ff jf4(clk,rst,conn[3],conn[3],q[3]);
endmodule