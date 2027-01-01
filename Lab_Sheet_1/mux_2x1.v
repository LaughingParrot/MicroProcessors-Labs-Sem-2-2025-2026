module mux_2x1_gate(s,i0,i1,q);
	input s,i0,i1;
	output q;
	wire s_bar,out0,out1;
	not n1(s_bar,s);
	and a1(out0,s_bar,i0);
	and a2(out1,s,i1);
	or o1(q,out0,out1);
endmodule

module mux_2x1_df(s,i0,i1,q);
	input s,i0,i1;
	output q;
	assign q=(s==1'b0)?i0:i1;
endmodule

module mux_2x1_beh(s,i0,i1,q);
	input s,i0,i1;
	output reg q;
	always @(s or i0 or i1)
	begin
		if(s==0) q=i0;
		else q=i1;
	end
endmodule