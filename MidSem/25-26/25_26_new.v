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
	reg clk,update_en,reset,in_bit;
	wire [1:0] P;
	reg [0:27] simulate;
	reg [2:0] ghr;
	reg [1:0] pht_cnt,pht_upd;
	reg pred;
	integer i,total,correct;
	branch_predictor bp1(clk,update_en,reset,in_bit,P);
	
	initial
	begin
		clk=0;
		forever #1 clk=~clk;
	end
	
	initial
	begin
		reset=1;
		#2 reset=0;
		update_en=1;
		simulate=28'b1101_0011_1001_0111_0100_1110_0101;
		total=0; correct=0;
		$display("Cycle\tGHR\tPHT_cnt\tPHT_upd\tPred\tActual\tStatistics");
		for(i=0;i<28;i=i+1)
		begin
			in_bit=simulate[i];
			ghr=bp1.g;
			pht_cnt=P;
			pred=P[1];
			#1.5
			pht_upd=bp1.p1.mem[ghr];
			if(in_bit==pred) correct=correct+1;
			total=total+1;
			$display("%0d\t%b\t%b\t%b\t%b\t%b\ttotal=%0d,correct=%0d",
						i,ghr,pht_cnt,pht_upd,pred,in_bit,total,correct);
			#0.5;
		end
		$finish;
	end
	
endmodule

	