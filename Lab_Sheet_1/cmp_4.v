module cmp_4_gate(a,b,Ab,aB,ab);
	input [3:0] a, b;
	output Ab, aB, ab;
	wire [3:0] a_not, b_not, a_b_not, a_not_b, x;
	
	not n1[3:0](a_not,a);
	not n2[3:0](b_not,b);
	and a1[3:0](a_b_not,a,b_not);
	and a2[3:0](a_not_b,a_not,b);
	
	nor no1[3:0](x,a_b_not,a_not_b);
	
	wire [3:1] x_a,x_b;
	and a3(x_a[3],x[3],a_b_not[2]);
	and a4(x_b[3],x[3],a_not_b[2]);

	and a5(x_a[2],x[3],x[2],a_b_not[1]);
	and a6(x_b[2],x[3],x[2],a_not_b[1]);
	
	and a7(x_a[1],x[3],x[2],x[1],a_b_not[0]);
	and a8(x_b[1],x[3],x[2],x[1],a_not_b[0]);
	
	or o1(Ab,a_b_not[3],x_a[3],x_a[2],x_a[1]);
	or o2(aB,a_not_b[3],x_b[3],x_b[2],x_b[1]);
	
	and a9(ab,x[3],x[2],x[1],x[0]);
endmodule
	
module cmp_4_df(a,b,Ab,aB,ab);
	input [3:0] a, b;
	output Ab, aB, ab;
	assign ab=a==b;
	assign Ab=a>b;
	assign aB=a<b;
endmodule

module cmp_4_beh(a,b,Ab,aB,ab);
	input [3:0] a,b;
	output reg Ab,aB,ab;
	always @(*)
	begin
		Ab=(a>b);
		aB=(a<b);
		ab=(a==b);
	end
endmodule