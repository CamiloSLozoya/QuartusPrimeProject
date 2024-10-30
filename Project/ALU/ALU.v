module ALU (A, B, Op, S);

parameter n=32; //Parameter of number of bits
parameter p=5; //Number of bits of the opecode of ALU
parameter n_0 = 32'b0;
parameter n_1 = 32'hFFFFFFFF;


input wire [n-1:0] A;
input wire [n-1:0] B;
input wire [p-1:0] Op;
output reg [n-1:0] S;



always @(*) begin 
	case(Op)
	// Set operatios 
		4'b00001: S= (A==B);
		4'b00011: S= (A!=B);
		4'b00101: S= (A<B);
		4'b00111: S= (A<=B);
		4'b00010: S= (A>B);
		4'b00100: S= (A>=B);
	// Arithmetic operations
		4'b00110: S= (A+B);
		4'b01000: S= (A+B);
		4'b01001: S= (A-B);
		4'b01010: S= (A-B);
		4'b01011: S= (A*B);
		4'b01100: S= (A*B);
		4'b01101: S= (A/B);
		4'b01110: S= (A%B);
	// Bitwise operations
		4'b01111: S= A&B;
		4'b10000: S= A|B;
		4'b10001: S= A^B;
		4'b10010: S= ~(A&B);
		4'b10011: S= ~(A|B);
		4'b10100: S=~(A^B);
		4'b10101: S=~(A);
		4'b10110: S=~(A)+1;
	//Shift operations
		4'b10111: S=A<<B;
		4'b11000: S= A>>B;
		4'b11001: S= (A>>B)|(n_1<<B);
	//Move 
		4'b10110: S= B;
		default: S=n_0;
	endcase

end

endmodule