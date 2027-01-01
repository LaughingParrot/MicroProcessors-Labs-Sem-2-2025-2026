module half_adder_gate(a,b,S,C);
	input a, b;
	output S,C;
	xor x1(S,a,b);
	and a1(C,a,b);
endmodule

module half_adder_df(a,b,S,C);
	input a,b;
	output S,C;
	assign S=a^b;
	assign C=a&b;
endmodule

module full_adder_1bit_gate(a,b,Cin,S,Cout);
	input a, b, Cin;
	output S,Cout;
	wire s1,c1,c2;
	half_adder_gate h1(a,b,s1,c1);
	half_adder_gate h2(s1,Cin,S,c2);
	or o1(Cout,c2,c1);
endmodule

module full_adder_1bit_df(a,b,Cin,S,Cout);
	input a, b, Cin;
	output S, Cout;
	assign S=a^b^Cin;
	assign Cout=(a&b)|(Cin&a)|(Cin&b);
endmodule

module full_adder_4bits_gate(a,b,Cin,S,Cout);
	input [3:0] a, b;
	input Cin;
	output [3:0] S;
	output Cout;
	wire C0,C1,C2;
	full_adder_1bit_gate f1(a[0],b[0],Cin,S[0],C0);
	full_adder_1bit_gate f2(a[1],b[1],C0,S[1],C1);
	full_adder_1bit_gate f3(a[2],b[2],C1,S[2],C2);
	full_adder_1bit_gate f4(a[3],b[3],C2,S[3],Cout);
endmodule

module full_adder_4bits_df(a,b,Cin,S,Cout);
	input [3:0] a, b;
	input Cin;
	output [3:0] S;
	output Cout;
	assign {Cout,S}=a+b+Cin;
endmodule