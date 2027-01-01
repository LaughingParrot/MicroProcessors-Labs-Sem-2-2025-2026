module GHR(clk,update_en,reset,in_bit,q);
	input clk, update_en, reset, in_bit;
	output reg [2:0] q;
	always @(posedge clk)
	begin
		if(reset) q<=3'b000;
		else if(update_en)
			q<={q[1:0],in_bit};
	end
endmodule

module PHT(clk,update_en,reset,G,in_bit,P);
	input clk, update_en,reset,in_bit;
	input [2:0] G;
	output reg [1:0] P;
	reg [1:0] mem [0:7];
	integer i;
	always @(posedge clk)
	begin
		if(reset)
		begin
			for(i=0;i<8;i=i+1)
			begin
				mem[i]<=2'b10;
			end
		end
		else
		begin
			if(update_en)
				if(in_bit&&mem[G]<2'b11) mem[G]<=mem[G]+2'b01;
				else if(!in_bit&&mem[G]>2'b00) mem[G]<=mem[G]-2'b01;
		end
	end
	always @(*)
		P=mem[G];
endmodule

module branch_predictor(clk,update_en,reset,in_bit,P);
	input clk, update_en, reset, in_bit;
	output [1:0] P;
	wire [2:0] g;
	GHR g1(clk,update_en,reset,in_bit,g);
	PHT p1(clk,update_en,reset,g,in_bit,P);
endmodule

module tb_branch_predictor;
	reg clk, update_en, reset, in_bit;
	wire [1:0] P;
	reg Pred; reg [1:0] PHT_cnt, PHT_upd; reg[2:0] prev_g;
	branch_predictor br1(clk,update_en,reset,in_bit,P);
	reg [0:27] simulate=28'b1101_0011_1001_0111_0100_1110_0101;
	integer i, total, correct;
	initial
	begin
		clk=0;
		forever #1 clk=~clk;
	end
	
	initial
	begin
		total=1'b0;
		correct=1'b0;
		update_en=1'b1;
		reset=1'b1;
		#2 reset=1'b0;
	end
	
	initial
	begin
		$display("Cycle\tGHR\tPHT_cnt\tPHT_upd\tPred\tActual\tStatistics");
		#2 #0.1 for(i=0;i<28;i=i+1)
		begin
			PHT_cnt=P; update_en=1;
			Pred=P[1];
			prev_g=br1.g;
			in_bit=simulate[i];
			#2 PHT_upd=br1.p1.mem[prev_g]; update_en=0;
			total=total+1;
			if(Pred==simulate[i]) correct=correct+1;
			$display("%0d\t%b\t%b\t%b\t%b\t%b\ttotal=%0d,correct=%0d",
						i,prev_g,PHT_cnt,PHT_upd,Pred,simulate[i],total,correct);
		end
		$finish;
	end
endmodule

	