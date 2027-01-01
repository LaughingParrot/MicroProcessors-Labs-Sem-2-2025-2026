`include "full_adder.v"
`include "decoder.v"
module task1;
	reg a,b,c;
	wire S_dec,C_dec, S, C;
	full_adder_1bit_df fa1(a,b,c,S,C);
	full_adder_dec_df fd1(a,b,c,S_dec,C_dec);
	
	initial
	begin
		$dumpfile("task1.vcd");
		$dumpvars;
	end
	
	initial
	begin
		$monitor($time," a=%b, b=%b, c=%b ==> Decorder: S=%b C=%b | Adder: S=%b C=%b",
				a,b,c,S_dec,C_dec,S,C);
		#2 a=1'b0; b=1'b0; c=1'b0;
		#2 a=1'b0; b=1'b0; c=1'b1;
		#2 a=1'b0; b=1'b1; c=1'b0;
		#2 a=1'b0; b=1'b1; c=1'b1;
		#2 a=1'b1; b=1'b0; c=1'b0;
		#2 a=1'b1; b=1'b0; c=1'b1;
		#2 a=1'b1; b=1'b1; c=1'b0;
		#2 a=1'b1; b=1'b1; c=1'b1;
	end
endmodule