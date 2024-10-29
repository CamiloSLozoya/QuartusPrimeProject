module Lab_1_adder_FPGA (
	input wire [3:0] A,
	input wire [3:0] B,
	output wire [4:0] S,
	output wire [7:0] SevenSeg,
	output wire [7:0] SevenSeg2,
	output wire Sign);
	
	assign S = A+B;
	assign SevenSeg = ((A + B)%10 == 4'd0) ? 8'hc0:
				((A + B)%10 == 4'd1) ? 8'hf9:
				((A + B)%10 == 4'd2) ? 8'ha4:
				((A + B)%10 == 4'd3) ? 8'hb0:
				((A + B)%10 == 4'd4) ? 8'h99:
				((A + B)%10 == 4'd5) ? 8'h92:
				((A + B)%10 == 4'd6) ? 8'h82:
				((A + B)%10 == 4'd7) ? 8'hf8:
				((A + B)%10 == 4'd8) ? 8'h80:
				((A + B)%10 == 4'd9) ? 8'h90: 8'h00;
				
	assign SevenSeg2 = ((A + B)/10 == 4'd0) ? 8'hc0:
				((A + B)/10 == 4'd1) ? 8'hf9:
				((A + B)/10 == 4'd2) ? 8'ha4:
				((A + B)/10 == 4'd3) ? 8'hb0:
				((A + B)/10 == 4'd4) ? 8'h99:
				((A + B)/10 == 4'd5) ? 8'h92:
				((A + B)/10 == 4'd6) ? 8'h82:
				((A + B)/10 == 4'd7) ? 8'hf8:
				((A + B)/10 == 4'd8) ? 8'h80:
				((A + B)/10 == 4'd9) ? 8'h90: 8'h00;
	assign Sign = S[4];

	
	
endmodule 
	