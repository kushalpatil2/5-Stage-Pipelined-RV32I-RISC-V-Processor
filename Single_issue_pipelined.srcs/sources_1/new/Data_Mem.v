`timescale 1ns / 1ps

module Data_Mem(clk,rst,address,write_data,read_data,MemWrite,MemRead,instruction);
input clk,rst,MemWrite,MemRead;
input [31:0] address,write_data;
input [2:0] instruction;
output reg [31:0] read_data;
reg [31:0] data_mem [0:31];
integer i;

always@(posedge clk,negedge rst)begin

if(!rst)begin
for(i=0;i<32;i=i+1) begin 

if(i==3) data_mem[i] <= 32'd7;
else data_mem[i] <= 32'd0;

end
end

else if(MemWrite)begin 
case(instruction)

3'b000: data_mem[address][7:0] <= write_data[7:0];                    
3'b001: data_mem[address][15:0] <= write_data[15:0];             
3'b010: data_mem[address] <= write_data; 

endcase
end
end

always@(*)begin

case(instruction)

3'b000: read_data = (MemRead ? {{24{data_mem[address][7]}},data_mem[address][7:0]} : 32'd0);
3'b001: read_data = (MemRead ? {{16{data_mem[address][15]}},data_mem[address][15:0]} : 32'd0);
3'b010: read_data = (MemRead ? data_mem[address] : 32'd0);
3'b100: read_data = (MemRead ? {24'b0, data_mem[address][7:0]} : 32'd0);                        
3'b101: read_data = (MemRead ? {16'b0, data_mem[address][15:0]} : 32'd0);
default: read_data = 32'd0;

endcase
end

endmodule
