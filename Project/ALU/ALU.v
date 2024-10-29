module ALU ( A, B, Op, S, Negative, Zero);

parameter n=32; //Parameter of number of bits
parameter p=5; //Number of bits of the opecode of ALU
parameter n_0 = 32'b0;
parameter n_1 = 32'hFFFFFFFF;


input wire [n-1:0] A;
input wire [n-1:0] B;
input wire [p-1:0] Op;
output reg [n-1:0] S;
output reg Negative;
output reg Zero;


always @(*) begin 
	case(Op)
	// Aritmetic operatios 
		4'd0: S= A+B;
		4'd1: S= A-B;
		4'd2: S= A*B;
		4'd3: S= A/B;
		4'd4: S= A%B;
		4'd5: S= (~A)+1;
	// Logical operations
		4'd6: S= A&B;
		4'd7: S= ~(A&B);
		4'd8: S= A|B;
		4'd9: S= ~(A|B);
		4'd10: S= A^B;
		4'd11: S=~(A^B);
	//Shift
		4'd12: S=A<<B;
		4'd13: S= A>>B;
		4'd14: S= (A>>B)|(n_1<<B);
	//Set results
		4'd15: S= (A==B);
		4'd16: S= (A!=B);
		4'd17: S= (A<B);
		4'd18: S= (A<=B);
		4'd19: S= (A>B);
		4'd20: S= (A>=B);
		4'd21: S= n_1;
		default: S=n_0;
	endcase
	Negative = S[n-1];
	Zero = (S==n_0);

end

endmodule