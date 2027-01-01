module shift_reg(EN, in, CLK, Q);
	parameter n=4;
	input EN, in;
	input CLK;
	output reg [n-1:0] Q;
	
	initial
	Q=4'd10;
	always @(posedge CLK)
	begin
		if(EN)
			Q={in,Q[n-1:1]};
	end
endmodule