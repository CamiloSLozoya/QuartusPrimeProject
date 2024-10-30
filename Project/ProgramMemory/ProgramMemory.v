module ProgramMemory (
clk,
reset, // Inverted logic 
mode, // 1 if you are going to write in the memory
JumpEnable, //1 if is a J-type instr or a B-type inst
JumpAddress, // size can chanche because of ISA
InstructionLoad, //full instruction
ProgramSize, //Number of instructions in the program, including NOP inst
InstructionOut
);

parameter InstSize = 32;
parameter MemSize = 65536;// 2^16
parameter MemAddress = 16; //Can change 
parameter ByteSize = 8;

parameter zero_b=8'b0;
parameter zero_hw=16'b0;
parameter zero_w=32'b0;

input wire clk;
input wire reset;
input wire mode; // 0 for normal work, 1 for load instruction
input wire JumpEnable;
input wire [MemAddress-1:0]JumpAddress;
input wire [InstSize-1:0] InstructionLoad;
input wire [MemAddress-1:0] ProgramSize;
output reg [InstSize-1:0] InstructionOut;

reg [ByteSize-1:0] InstMemory [MemSize-1:0];
reg [MemAddress-1:0] MemPointer;
reg [MemAddress-1:0] WriteMemPointer;


always @(posedge clk) begin

	if(reset) begin
	
		if (mode && (WriteMemPointer<=ProgramSize)) begin 
			//Load cycle
			InstMemory[WriteMemPointer]<=InstructionLoad[31:24];		
			InstMemory[WriteMemPointer+1]<=InstructionLoad[23:16];
			InstMemory[WriteMemPointer+2]<=InstructionLoad[15:8];
			InstMemory[WriteMemPointer+3]<=InstructionLoad[7:0];
			WriteMemPointer<=WriteMemPointer+4;
			InstructionOut<=zero_w;
			MemPointer<=zero_hw;
		end
		
		else begin 
			WriteMemPointer<=zero_hw;
			if (JumpEnable) begin
			//Jump Instruction
			InstructionOut[31:24]<=InstMemory[JumpAddress];
			InstructionOut[23:16]<=InstMemory[JumpAddress+1];
			InstructionOut[15:8]<=InstMemory[JumpAddress+2];
			InstructionOut[7:0]<=InstMemory[JumpAddress+3];
			MemPointer<=JumpAddress+4;
			end

			else begin
			//Normal instruction
			InstructionOut[31:24]<=InstMemory[MemPointer];
			InstructionOut[23:16]<=InstMemory[MemPointer+1];
			InstructionOut[15:8]<=InstMemory[MemPointer+2];
			InstructionOut[7:0]<=InstMemory[MemPointer+3];
			MemPointer<=MemPointer+4;
			end
		end
	end
		
	else begin
		//reset
		WriteMemPointer<=zero_hw;
		InstructionOut<=zero_w;
		MemPointer<=zero_hw;
	end

end

endmodule 