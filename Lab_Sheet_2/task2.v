module cmp_4bits_beh(a,b,agtb,aeqb,altb);
	input [3:0] a,b;
	output reg agtb, aeqb, altb;
	always @(*)
	begin
		agtb=a>b;
		aeqb=a==b;
		altb=a<b;
	end
endmodule

module testbench_cmp;
	reg [3:0] a,b;
	wire agtb, aeqb, altb;
	cmp_4bits_beh c1(a,b,agtb,aeqb,altb);
	initial
	begin
		$dumpfile("task2.vcd");
		$dumpvars;
	end
	
	initial
	begin
		$monitor($time," a=%b, b=%b ==> a>b=%b a==b=%b a<b=%b",a,b,agtb,aeqb,altb);
		#0 a=4'b0000; b=4'b0000;
		#1 a=4'b1000; b=4'b1011;
		#1 a=4'b0010; b=4'b0111;
		#1 a=4'b0101; b=4'b1111;
	end
endmodule