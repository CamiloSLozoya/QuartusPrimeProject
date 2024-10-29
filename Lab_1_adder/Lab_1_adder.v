module Lab_1_adder (
	input wire [3:0] A,
	input wire [3:0] B,
	output wire [3:0] S,
	output wire [7:0] SevenSeg,
	output wire [3:0] overflow);
	
	assign S = A+B;
	assign SevenSeg = (S == 4'b0000) ? 8'b11000000:
				(S == 4'b0001) ? 8'b11111001:
				(S == 4'b0010) ? 8'b10100100:
				(S == 4'b0011) ? 8'b10110000:
				(S == 4'b0100) ? 8'b10011001:
				(S == 4'b0101) ? 8'b10010010:
				(S == 4'b0110) ? 8'b10000010:
				(S == 4'b0111) ? 8'b11111000:
				(S == 4'b1000) ? 8'b00000000:
				(S == 4'b1001) ? 8'b01111000: 
				(S == 4'b1010) ? 8'b00000010:
				(S == 4'b1011) ? 8'b00010010:
				(S == 4'b1100) ? 8'b00011001:
				(S == 4'b1101) ? 8'b00110000:
				(S == 4'b1110) ? 8'b00100100:
				(S == 4'b1111) ? 8'b01111001:8'hFF;
assign overflow = (~A[3] & ~B[3] & S[3]) | (A[3] & B[3] & ~S[3])? 4'h0:
4'hf;
	
	
endmodule 