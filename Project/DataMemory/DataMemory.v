module DataMemory (
clk,
reset,
funcOperator, // this selects if the function write a word, hw od a byte
address,
DataIn,
DataOut
);
// Memory of 65kB and 16 bits addressable 
parameter WordSize = 32;
parameter MemSize = 65536;
parameter MemBitAddress = 16; 
parameter ByteSize = 8;
parameter zero_b=8'b0;
parameter zero_hw=16'b0;
parameter zero_w=32'b0;

input wire clk;
input wire reset;
input wire [2:0] funcOperator; // Check ISA
input wire [MemBitAddress-1:0]address;
input wire [WordSize-1:0] DataIn;
output reg [WordSize-1:0] DataOut;

reg [MemBitAddress-1:0] ResetPointer;
reg [ByteSize-1:0] DataMem [MemSize-1:0];


always @(posedge clk) begin
	if(reset) begin
	//Store Byte 
		case (funcOperator)
		// Single byte 
			2'b001: begin // lb
			DataOut[7:0]<=DataMem[address];
			end
			2'b010: begin //lhw
			DataOut[15:8]<=DataMem[address];
			DataOut[7:0]<=DataMem[address+1];
			end
			2'b011: begin //lw
			DataOut[31:24]<=DataMem[address];
			DataOut[23:16]<=DataMem[address+1];
			DataOut[15:8]<=DataMem[address+2];
			DataOut[7:0]<=DataMem[address+3];
			end
			2'b101: begin // sb
			DataMem[address]<=DataIn[7:0];
			DataOut<=zero_w;
			end
			2'b110: begin // shw
			DataMem[address]<=DataIn[15:8];
			DataMem[address+1]<=DataIn[7:0];
			DataOut<=zero_w;
			end
			2'b110: begin // sw
			DataMem[address]<=DataIn[31:24];
			DataMem[address+1]<=DataIn[23:16];
			DataMem[address+2]<=DataIn[15:8];
			DataMem[address+3]<=DataIn[7:0];
			DataOut<=zero_w;
			end
			default begin 
			DataOut<=zero_w;
			end
		endcase
		ResetPointer<=zero_hw;
	end

	//reset
	else begin
		DataMem[ResetPointer]<=zero_b;
		ResetPointer=ResetPointer+1;
	end
end
endmodule 