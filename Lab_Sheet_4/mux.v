module mux4to1(out,sel,in1,in2,in3,in4);
	input [3:0] sel; input in1,in2,in3,in4;
	output out;
	assign out=(sel[1]==1'b0)?((sel[0]==1'b0)?in1:in2):((sel[0]==1'b0)?in3:in4);
endmodule

module bit32_4to1mux(out,sel,in1,in2,in3,in4);
	parameter n=32;
	input [n-1:0] in1,in2,in3,in4;
	input sel;
	output [n-1:0] out;
	genvar j;
	generate
	for(j=0;j<n;j=j+1)
	begin: mux_loop
		mux4to1 m1(out[j],sel,in1[j],in2[j],in3[j],in4[j]);
	end
	endgenerate
endmodule

module bit32_or(out,in1,in2);
	parameter n=32;
	input [n-1:0] in1, in2;
	output [n-1:0] out;
	assign out=in1|in2;
endmodule

module bit32_and(out,in1,in2);
	parameter n=32;
	input [n-1:0] in1, in2;
	output [n-1:0] out;
	assign out=in1&in2;
endmodule

module FA_dataflow(Cout,Sum,In1,In2,Cin);
	parameter n=32;
	input [n-1] In1,In2;
	input Cin;
	output [n-1] Sum;
	output Cout;
	assign {Cout,Sum}=In1+In2+Cin;
endmodule

module ALU (a,b,Binvert,Carryin,Operation,Result,CarryOut);
	parameter n=32;
	input [n-1:0] a, b;
	input Binvert, Carryin;
	input [1:0] Operation;
	output reg 