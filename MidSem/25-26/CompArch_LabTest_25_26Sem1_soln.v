module GHR(
	output wire [2:0] G,
	input wire in_bit,
	input wire clk,
	input wire reset,
	input wire update_en
);
	reg [2:0] val;
	
	always @(posedge clk) begin
		if (reset == 1'b1) begin
			val = 3'b000;
		end else if (update_en == 1'b1) begin
			val = val << 1;
			val[0] = in_bit;
		end
	end
	
	assign G = val;
endmodule

module PHT(
	output wire [1:0] counter_val,
	input wire [2:0] G,
	input wire clk,
	input wire reset,
	input wire update_en,
	input wire in_bit
);
	reg [1:0] mem [0:7];
	
	integer i;
	always @(posedge clk) begin
		if (reset == 1'b1) begin
			for (i = 0; i < 8; i = i + 1) begin
				mem[i] = 2'b10;
			end
		end else if (update_en == 1'b1) begin
			if (in_bit == 1'b1) begin
				if (mem[G] == 2'b11) begin
					mem[G] <= 2'b11;
				end else begin
					mem[G] <= mem[G] + 1;
				end
			end else begin
				if (mem[G] == 2'b00) begin
					mem[G] <= 2'b00;
				end else begin
					mem[G] <= mem[G] - 1;
				end
			end
		end
	end
	
	
	assign counter_val = mem[G];
endmodule

module branch_predictor(
	output wire [2:0] GHR_out,
	output wire [1:0] PHT_cnt,
	input wire clk,
	input wire in_bit,
	input wire reset_GHR,
	input wire reset_PHT,
	input wire update_GHR,
	input wire update_PHT
);
	GHR ghr(GHR_out, in_bit, clk, reset_GHR, update_GHR);
	PHT pht(PHT_cnt, ghr.val, clk, reset_PHT, update_PHT, in_bit);
endmodule;

module tb_branch_predictor();
	reg clk, in_bit, reset_GHR, reset_PHT, update_GHR, update_PHT;
	wire [1:0] PHT_cnt;
	wire [2:0] GHR_out;
	
	wire [0:27] trace;
	assign trace = 28'b1101_0011_1001_0111_0100_1110_0101;
	
	branch_predictor dut(GHR_out, PHT_cnt, clk, in_bit, reset_GHR, reset_PHT, update_GHR, update_PHT);
	
	always begin
		#5 clk = ~clk;
	end
	
	reg [2:0] GHR_prev;
	reg [1:0] PHT_prev;
	reg prediction;
	
	integer i;
	integer total;
	integer correct;
	initial begin
		#0 clk = 1'b1; reset_GHR = 1'b1; reset_PHT = 1'b1; update_GHR = 1'b0; update_PHT = 1'b0;
		#12 reset_GHR = 1'b0; reset_PHT = 1'b0;
		$display("Cycle GHR PHT_cnt PHT_upd Pred Actual Statistics");
		
		for (i = 0; i < 28; i = i + 1) begin
			@(negedge clk);
			#1
			GHR_prev = GHR_out;
			PHT_prev = PHT_cnt;
			prediction = (PHT_prev == 2'b10) | (PHT_prev == 2'b11);
			in_bit = trace[i]; update_GHR = 1'b1; update_PHT = 1'b1;
			@(posedge clk) #2 $display("%d %b %b %b %b %b %d", i, GHR_prev, PHT_prev, PHT_cnt, prediction, in_bit, i);
			update_GHR = 1'b0; update_PHT = 1'b0;
		end
		
		#10 $finish;
	end
endmodule

