module dff_sync_clear(d,clearb,clock,q);
	input d,clearb,clock;
	output reg q;
	always @(posedge clock)
	begin
		if(!clearb) q<=1'b0;
		else q<=d;
	end
endmodule

module dff_async_clear(d,clearb,clock,q);
	input d,clearb,clock;
	output reg q;
	always @(posedge clock or negedge clearb)
	begin
		if(!clearb) q<=1'b0;
		else q<=d;
	end
endmodule