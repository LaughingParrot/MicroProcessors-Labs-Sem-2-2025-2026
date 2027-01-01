module full_adder_beh(a,b,Cin,S,Cout,V);
	input [3:0] a,b; input Cin;
	output reg [3:0] S; output reg Cout,V;
	reg Cout1;
	always @(*)
	begin
		{Cout1,S[2:0]}=a[2:0]+b[2:0]+Cin;
		{Cout,S[3]}=a[3]+b[3]+Cout1;
		V=Cout^Cout1;
	end
endmodule

module add_sub_beh(M,a,b,X,Out,V);
	input M; input [3:0] a, b;
	output [3:0] X; output Out; output V;
	reg [3:0] beff; reg Ineff;
	full_adder_beh fa_inst(a,beff,Ineff,X,Out,V);
	always @(*)
	begin
		Ineff=M;
		if(M==0)
		begin
			beff=b;
		end
		else
		begin
			beff=~b;
		end
	end
	
endmodule