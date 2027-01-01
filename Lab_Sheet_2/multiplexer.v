module mux4x1(I,S,Q);
	input [3:0] I;
	input [1:0] S;
	output Q;
	wire [1:0] Snot; wire [3:0] conn;
	not n1[1:0](Snot,S);
	and a1(conn[0],I[0],Snot[1],Snot[0]);
	and a2(conn[1],I[1],Snot[1],S[0]);
	and a3(conn[2],I[2],S[1],Snot[0]);
	and a4(conn[3],I[3],S[1],S[0]);
	
	or o1(Q,conn[0],conn[1],conn[2],conn[3]);
endmodule

module mux16x1(I,S,Q);
	input [15:0] I;
	input [3:0] S;
	output Q;
	wire [3:0] conn;
	mux4x1 m1(I[3:0],S[1:0],conn[0]);
	mux4x1 m2(I[7:4],S[1:0],conn[1]);
	mux4x1 m3(I[11:8],S[1:0],conn[2]);
	mux4x1 m4(I[15:12],S[1:0],conn[3]);
	mux4x1 m5(conn,S[3:2],Q);
endmodule