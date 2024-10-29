module ProgramMemory (
clk,
reset,
mode,
BrenchEnable,
BrenchAddress,
InstructionLoad,
Out
);

parameter InstSize = 32;
parameter MemSize = 65536;
parameter MemBitAddress = 16;
parameter ByteSize = 8;
parameter InstByteRel =4; //=InstSize/ByteSize
parameter zero_b=8'b0;
parameter zero_w=32'b0;

input wire clk;
input wire reset;
input wire mode; // 0 for normal work, 1 for load instruction
input wire BrenchEnable;
input wire [MemBitAddress-1:0]BrenchAddress;
input wire [ByteSize-1:0] InstructionLoad;
output reg [InstSize-1:0] Out;

reg [ByteSize-1:0] InstructionOut [InstByteRel-1:0];

reg [ByteSize-1:0] InstMemory [MemSize-1:0];
reg [MemBitAddress-1:0] MemPointer;
reg [InstByteRel:0] i;
reg [MemBitAddress:0] j;

always @(posedge clk) begin
	if(reset) begin
	//Load cycle
		if (mode) begin 
			InstMemory[MemPointer]<=InstructionLoad;
			MemPointer<=MemPointer+1;
		end
	//Brench cycle
		else if (BrenchEnable) begin
			for (i=0;i<InstByteRel;i=i+1) begin
				InstructionOut[i]<=InstMemory[MemPointer+i];
			end
			MemPointer<=BrenchAddress;
		end
	//Normal work cylce
		else begin
			for (i=0;i<InstByteRel;i=i+1) begin
				InstructionOut[i]<=InstMemory[MemPointer+i];
			end
			MemPointer<=MemPointer+4;
		end
		
	// Pass from 2D array to a string array (Modify if chance parameters)
		Out[7:0]<=InstructionOut[0];
		Out[15:8]<=InstructionOut[1];
		Out[23:16]<=InstructionOut[2];
		Out[31:24]<=InstructionOut[3];

	end
		
	//reset
	else begin
		for (j=0;j<MemSize;j=j+1) begin
			InstMemory[i]<=zero_b;
		end
		MemPointer<=zero_w;
	end

end
endmodule 