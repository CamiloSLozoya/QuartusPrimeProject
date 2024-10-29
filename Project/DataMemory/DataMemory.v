module DataMemory (
clk,
reset,
WriteEnable,
WordEnable,
address,
DataIn,
DataOut
);

parameter WordSize = 32;
parameter MemSize = 65536;
parameter MemBitAddress = 16;
parameter ByteSize = 8;
parameter WordByteRel =4; //=InstSize/ByteSize
parameter zero_b=8'b0;
parameter zero_w=32'b0;

input wire clk;
input wire reset;
input wire WriteEnable; // 0 for normal work, 1 for load instruction
input wire WordEnable;
input wire [MemBitAddress-1:0]address;
input wire [WordSize-1:0] DataIn;
output reg [WordSize-1:0] DataOut;

reg [ByteSize-1:0] Word [WordByteRel-1:0];
reg [MemBitAddress-1:0] ResetPointer;
reg [ByteSize-1:0] DataMem [MemSize-1:0];


always @(posedge clk) begin
	if(reset) begin
	//Store Byte 
		if (WriteEnable && !WordEnable) begin 
			DataMem[address]<=DataIn[7:0];
			DataOut<=zero_w;
		end
	//Store Word 
		else if (WriteEnable && WordEnable) begin 
			DataMem[address]<=DataIn[7:0];
			DataMem[address+1]<=DataIn[15:8];
			DataMem[address+2]<=DataIn[23:16];
			DataMem[address+3]<=DataIn[31:24];
			DataOut<=zero_w;
		end
	//Load Byte
		else if (!WriteEnable && !WordEnable) begin
			DataOut[7:0]<=DataMem[address];
		end
	//Load Word
		else if (!WriteEnable && WordEnable) begin
			DataOut[7:0]<=DataMem[address];
			DataOut[15:8]<=DataMem[address+1];
			DataOut[23:16]<=DataMem[address+2];
			DataOut[31:24]<=DataMem[address+3];
		end
	//Error case
		else begin
			DataOut<=zero_w;
		end
		ResetPointer<=16'b0;
	end
	//reset
	else begin
		DataMem[ResetPointer]<=zero_b;
		ResetPointer=ResetPointer+1;
	end
end
endmodule 