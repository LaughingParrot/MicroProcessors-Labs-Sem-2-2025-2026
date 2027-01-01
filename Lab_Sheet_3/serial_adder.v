module shift_reg(EN, rst, in, Qin, CLK, Q);
	parameter n=4;
	input EN, in,rst;
	input [n-1:0] Qin;
	input CLK;
	output reg [n-1:0] Q;
	
	initial
		Q<=Qin;
	always @(posedge CLK or negedge rst)
	begin
		if(!rst) Q<=Qin;
		else
		begin
			if(EN)
				Q={in,Q[n-1:1]};
		end
	end
endmodule

module d_ff(clk,rst,d,q);
	input clk,rst,d;
	output reg q;
	always @(posedge clk or negedge rst)
	begin
		if(!rst) q<=1'b0;
		else q<=d;
	end
endmodule

module full_adder_1bit(a,b,c,S,C);
	input a,b,c;
	output reg S,C;
	always @(*)
	begin
		S=a^b^c;
		C=(a&b)|(b&c)|(a&c);
	end
endmodule

module serial_adder(clk,en,rst,a,b,in,A,B);
	input clk, en, rst, in;
	input [3:0] a,b;
	output [3:0] A,B;
	wire d_clk, S, C, Q;
	assign d_clk=clk&en;
	shift_reg srA(en,rst,S,a,clk,A);
	shift_reg srB(en,rst,in,b,clk,B);
	full_adder_1bit fa1(A[0],B[0],Q,S,C);
	d_ff d1(d_clk,rst,C,Q);
endmodule