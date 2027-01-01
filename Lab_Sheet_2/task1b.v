`include "decoder.v"
module full_adder_8bits_dec(a,b,Cin,S,Cout);
	input [7:0] a, b; input Cin;
	output [7:0] S; output Cout;
	wire [7:0] conn;
	full_adder_dec_df d1(a[0],b[0],Cin,S[0],conn[0]);
	full_adder_dec_df d2(a[1],b[1],conn[0],S[1],conn[1]);
	full_adder_dec_df d3(a[2],b[2],conn[1],S[2],conn[2]);
	full_adder_dec_df d4(a[3],b[3],conn[2],S[3],conn[3]);
	full_adder_dec_df d5(a[4],b[4],conn[3],S[4],conn[4]);
	full_adder_dec_df d6(a[5],b[5],conn[4],S[5],conn[5]);
	full_adder_dec_df d7(a[6],b[6],conn[5],S[6],conn[6]);
	full_adder_dec_df d8(a[7],b[7],conn[6],S[7],Cout);
endmodule

module full_adder_32bits_dec(a,b,Cin,S,Cout);
	input [31:0] a, b; input Cin;
	output [31:0] S; output Cout;
	wire [2:0] conn;
	full_adder_8bits_dec f1(a[7:0],b[7:0],Cin,S[7:0],conn[0]);
	full_adder_8bits_dec f2(a[15:8],b[15:8],conn[0],S[15:8],conn[1]);
	full_adder_8bits_dec f3(a[23:16],b[23:16],conn[1],S[23:16],conn[2]);
	full_adder_8bits_dec f4(a[31:24],b[31:24],conn[2],S[31:24],Cout);
endmodule
	
	