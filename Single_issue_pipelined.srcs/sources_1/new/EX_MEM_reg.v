`timescale 1ns / 1ps

module EX_MEM_reg(clk,rst,flush,RegWrite_E,MemToReg_E,MemWrite_E,MemRead_E,alu_result_E,read_data2_E,write_reg_E,pcPlus4_E,instruction_E,
                  RegWrite_M,MemToReg_M,MemWrite_M,MemRead_M,alu_result_M,read_data2_M,write_reg_M,pcPlus4_M,instruction_M);

input clk,rst,flush,RegWrite_E,MemWrite_E,MemRead_E;
input [31:0] alu_result_E,read_data2_E,pcPlus4_E;
input [4:0] write_reg_E;
input [2:0] instruction_E;
input [1:0] MemToReg_E;
output reg RegWrite_M,MemWrite_M,MemRead_M;
output reg [31:0] alu_result_M,read_data2_M,pcPlus4_M;
output reg [4:0] write_reg_M;
output reg [2:0] instruction_M;
output reg [1:0] MemToReg_M;

always@(posedge clk,negedge rst)begin

if(!rst) {RegWrite_M,MemToReg_M,MemWrite_M,MemRead_M,alu_result_M,read_data2_M,pcPlus4_M,write_reg_M,instruction_M} <= 109'd0;

else begin

RegWrite_M <= RegWrite_E;
MemToReg_M <= MemToReg_E;
MemWrite_M <= MemWrite_E;
MemRead_M <= MemRead_E;
alu_result_M <= alu_result_E;
read_data2_M <= read_data2_E;
pcPlus4_M <= pcPlus4_E;
write_reg_M <= write_reg_E;
instruction_M <= instruction_E;

end
end


endmodule
