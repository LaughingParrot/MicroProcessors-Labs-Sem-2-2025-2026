`include "full_adder.v"
module testbench_full_adder;
	reg [3:0] a,b; reg Cin;
	wire [3:0] S_gate, S_df; wire Cout_gate, Cout_df;
	full_adder_4bits_gate fg(a,b,Cin,S_gate,Cout_gate);
	full_adder_4bits_df fd(a,b,Cin,S_df,Cout_df);
	initial
	begin
		$dumpfile("testbench_full_adder.vcd");
		$dumpvars;
	end
	
	initial
	begin
		$monitor($time," A=%b, B=%b, Cin=%b ===> Gate: S=%b, Cout=%b | DF: S=%b, Cout=%b",a,b,Cin,S_gate,Cout_gate,S_df,Cout_df);
		#2 a=4'b0000; b=4'b0000; Cin=0;
		#2 a=4'b0000; b=4'b0000; Cin=1;
		#2 a=4'b0101; b=4'b1010; Cin=0;
		#2 a=4'b0101; b=4'b1010; Cin=1;
		#2 a=4'b1111; b=4'b1111; Cin=0;
		#2 a=4'b1111; b=4'b1111; Cin=1;
		#2 $finish;
	end
endmodule
		
	