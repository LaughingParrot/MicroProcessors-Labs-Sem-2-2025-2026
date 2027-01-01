module decoder_3x8_gate(D,S);
	input [2:0] S;
	output [7:0] D;
	wire [2:0] Snot;
	not n1[2:0](Snot,S);
	and a1(D[0],Snot[2],Snot[1], Snot[0]);
	and a2(D[1],Snot[2],Snot[1],S[0]);
	and a3(D[2],Snot[2],S[1],Snot[0]);
	and a4(D[3],Snot[2],S[1],S[0]);
	and a5(D[4],S[2],Snot[1],Snot[0]);
	and a6(D[5],S[2],Snot[1],S[0]);
	and a7(D[6],S[2],S[1],Snot[0]);
	and a8(D[7],S[2],S[1],S[0]);
endmodule

module full_adder_dec_df(a,b,Cin,S,C);
	input a,b,Cin;
	output S,C;
	wire [7:0] d;
	wire [2:0] key;
	assign key[2]=a; assign key[1]=b; assign key[0]=Cin;
	decoder_3x8_gate d1(d,key);
	assign S=d[1]|d[2]|d[4]|d[7];
	assign C=d[3]|d[5]|d[6]|d[7];
endmodule