module JK_FF(Q_out,CLK,J,K);
	input CLK, J, K;
	output reg Q_out;
	always @(negedge CLK)
	begin
		case({J,K})
			2'b00:Q_out<=Q_out;
			2'b01:Q_out<=1'b0;
			2'b10:Q_out<=1'b1;
			2'b11:Q_out<=~Q_out;
		endcase
	end
endmodule
	
module BCD_Counter(Q,CLK);
	input CLK;
	output [3:0] Q;
	wire Q3not, Q12;
	not n1(Q3not,Q[3]);
	JK_FF jk1(Q[0],CLK,1'b1,1'b1);
	JK_FF jk2(Q[1],Q[0],Q3not,1'b1);
	JK_FF jk3(Q[2],Q[1],1'b1,1'b1);
	and a1(Q12,Q[1],Q[2]);
	JK_FF jk4(Q[3],Q[0],Q12,1'b1);
endmodule

module MEM_16(D_16,A_4);
	input [3:0] A_4;
	output reg [15:0] D_16;
	reg [15:0] mem [15:0];
	initial
	begin
		mem[0]=16'h0001;
		mem[1]=16'h0002;
		mem[2]=16'h0004;
		mem[3]=16'h0008;
		mem[4]=16'h0010;
		mem[5]=16'h0020;
		mem[6]=16'h0000;
		mem[7]=16'h0000;
		mem[8]=16'h0000;
		mem[9]=16'h0000;
		mem[10]=16'h0400;
		mem[11]=16'h0800;
		mem[12]=16'h1000;
		mem[13]=16'h0000;
		mem[14]=16'h0000;
		mem[15]=16'h0000;
	end
	always @(*)
		D_16<=mem[A_4];
endmodule

module mux4to1_gate(out,in,sel);
	input [0:3] in;
	input [0:1] sel;
	output out;
	wire a,b,c,d,n1,n2,a1,a2,a3,a4;
	not n(n1,sel[1]);
	not nn(n2,sel[0]);
	and (a1,in[0],n1,n2);
	and (a2,in[1],n2,sel[1]);
	and (a3,in[2],sel[0],n1);
	and (a4,in[3],sel[0],sel[1]);
	or or1(out,a1,a2,a3,a4);
endmodule

module mux16to1(out,in,sel);
	input [0:15] in;
	input [0:3] sel;
	output out;
	wire [0:3] ma;
	mux4to1_gate mux1(ma[0],in[0:3],sel[2:3]);
	mux4to1_gate mux2(ma[1],in[4:7],sel[2:3]);
	mux4to1_gate mux3(ma[2],in[8:11],sel[2:3]);
	mux4to1_gate mux4(ma[3],in[12:15],sel[2:3]);
	mux4to1_gate mux5(out,ma,sel[0:1]);
endmodule

module intg(out,clk);
	input clk;
	output out;
	wire [3:0] Q; wire [15:0] D_16;
	BCD_Counter b1(Q,clk);
	MEM_16 mem_16(D_16,Q);
	mux16to1 mx16(out,D_16,Q);
endmodule