`include "mealy.v"
module testbench_mealy;
	reg clk, rst, inp;
	wire outp;
	mealy duty(clk,rst,inp,outp);
	integer i;
	reg [0:15] sequence;
	
	initial
	begin
		$dumpfile("testbench_mealy.vcd");
		$dumpvars;
	end
	
	initial
	begin
		clk=0;
		rst=0;
		rst=1;
		sequence = 16'b0101_0111_0111_0010;
		#5 rst=0;
		for(i=0;i<16;i=i+1)
		begin
			inp=sequence[i];
			#2 clk =1;
			#2 clk =0;
			$display($time," Duty_state:%b Clk:%b, Rst:%b, Inp:%b, Outp:%b",
					duty.state,clk,rst,inp,outp);
		end
		testing;
	end
	
	task testing;
	for(i=0;i<16;i=i+1)
	begin
		inp=$unsigned($random)%2;
		#2 clk=1;
		#2 clk=0;
		$display($time," Duty_state:%b Clk:%b, Rst:%b, Inp:%b, Outp:%b",
				duty.state,clk,rst,inp,outp);
	end
	endtask
endmodule