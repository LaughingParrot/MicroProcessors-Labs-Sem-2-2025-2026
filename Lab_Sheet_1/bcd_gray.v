module bcd_gray_gate(bcd,gray);
	input [3:0] bcd;
	output [3:0] gray;
	buf(gray[3],bcd[3]);
	xor x1(gray[2],bcd[3],bcd[2]);
	xor x2(gray[1],bcd[2],bcd[1]);
	xor x3(gray[0],bcd[1],bcd[0]);
endmodule

module bcd_gray_df(bcd,gray);
	input [3:0] bcd;
	output [3:0] gray;
	assign gray[3]=bcd[3];
	assign gray[2]=bcd[3]^bcd[2];
	assign gray[1]=bcd[2]^bcd[1];
	assign gray[0]=bcd[1]^bcd[0];
endmodule
