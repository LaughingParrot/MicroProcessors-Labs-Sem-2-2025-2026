`include "full_add_subs.v"
module testbench_full_add_subs;
	reg [3:0] a,b; reg In, S;
	wire [3:0] X; wire Out;
	full_add_subs_df fg(S,a,b,In,X,Out);
	initial
	begin
		$dumpfile("testbench_full_adder.vcd");
		$dumpvars;
	end
	
	initial
	begin
		$monitor($time," S=%b, A=%b, B=%b, In=%b ===>DF: X=%b, Out=%b",S,a,b,In,X,Out);
		#2 a=4'b0000; b=4'b0000; In=0; S=0;
		#2 a=4'b0000; b=4'b0000; In=1; S=0;
		#2 a=4'b0101; b=4'b1010; In=0; S=0;
		#2 a=4'b0101; b=4'b1010; In=1; S=0;
		#2 a=4'b1111; b=4'b1111; In=0; S=0;
		#2 a=4'b1111; b=4'b1111; In=1; S=0;
		#2 a=4'b0000; b=4'b0000; In=0; S=1;
		#2 a=4'b0000; b=4'b0000; In=1; S=1;
		#2 a=4'b0101; b=4'b1010; In=0; S=1;
		#2 a=4'b0101; b=4'b1010; In=1; S=1;
		#2 a=4'b1111; b=4'b1111; In=0; S=1;
		#2 a=4'b1111; b=4'b1111; In=1; S=1;
		#2 $finish;
	end
endmodule
		
	