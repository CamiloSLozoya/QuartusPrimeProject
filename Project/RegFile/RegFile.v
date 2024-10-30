module RegFile (
clk,
reset,
DataEnable,
Rd,
Rs,
Rt,
DataIn, 
BusA,
BusB);

parameter n=32; //Number of bits in a word
parameter registers=32; // number of registers
parameter Reg_Address= 5; //The number of bits to address all registers 
parameter zero=32'b0;

input wire clk;
input wire reset; // Inverted logic
input wire DataEnable;
input wire [Reg_Address-1:0] Rd;
input wire [Reg_Address-1:0] Rs;
input wire [Reg_Address-1:0] Rt;
input wire [n-1:0] DataIn;
output reg [n-1:0] BusA;
output reg [n-1:0] BusB;

reg [n-1:0] RegFile [registers-1:0];
reg [Reg_Address-1:0] ResetPointer;


always @(posedge clk) begin 
	if (reset) begin 
		if (DataEnable && Rd!=0) begin 
			RegFile[Rd]<=DataIn;
			BusA<=RegFile[Rs];
			BusB<=RegFile[Rt];
		end
		else begin
			BusA<=RegFile[Rs];
			BusB<=RegFile[Rt];
		end
		ResetPointer<=0;
	end
	
	else begin
		RegFile[ResetPointer]<=zero;
		ResetPointer<=ResetPointer+1;
	end
end

endmodule
