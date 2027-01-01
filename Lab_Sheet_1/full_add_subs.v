`include "full_adder.v"
module full_add_subs_df(S,a,b,I,X,O);
	input S,I; input [3:0] a,b;
	output [3:0] X; output O;
	wire [3:0] bmod;
	wire cin_eff, cout_raw;
	
	assign cin_eff=I^S;
	
	assign bmod=(S==0)?b:~b;
	
	full_adder_4bits_df fa(a,bmod,cin_eff,X,cout_raw);
	assign O=cout_raw^S;
endmodule