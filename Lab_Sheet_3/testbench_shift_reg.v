`include "shift_reg.v"
module testbench_shift_reg;
	parameter n=4;
	reg EN, in, CLK;
	wire [n-1:0] Q;
	shift_reg sr1(EN,in,CLK,Q);
	
	initial
	begin
		CLK=0;
		$monitor($time," CLK=%b EN=%b in=%b Q=%b\n",CLK,EN,in,Q);
	end
	
	always
		#2 CLK=~CLK;
	
	initial
	begin
		in=0; EN=0;
		#4 in=1;EN=1;
		#4 in=1;EN=0;
		#4 in=0;EN=1;
		#5 $finish;
	end
endmodule