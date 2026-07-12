`timescale 1ns / 1ps

module ID_EX_reg(clk,rst,flush,RegWrite_D,MemWrite_D,Branch_D,MemToReg_D,MemRead_D,ALUSrc_D,Jalr_D,Jump_D,pc_D,pcPlus4_D,Imm_D,read_data1_D,read_data2_D,write_reg_D,alu_ctr_D,instruction_D,Rs1_D,Rs2_D,
                 RegWrite_E,MemWrite_E,Branch_E,MemToReg_E,MemRead_E,ALUSrc_E,Jalr_E,Jump_E,pc_E,pcPlus4_E,Imm_E,read_data1_E,read_data2_E,write_reg_E,alu_ctr_E,instruction_E,Rs1_E,Rs2_E);
                 
input clk,rst,flush,RegWrite_D,MemWrite_D,Branch_D,MemRead_D,ALUSrc_D,Jump_D,Jalr_D;
input [31:0] pc_D,pcPlus4_D,Imm_D,read_data1_D,read_data2_D;
input [4:0] write_reg_D,Rs1_D,Rs2_D;
input [3:0] alu_ctr_D;
input [2:0] instruction_D;
input [1:0] MemToReg_D;
output reg RegWrite_E,MemWrite_E,Branch_E,MemRead_E,ALUSrc_E,Jump_E,Jalr_E;
output reg [31:0] pc_E,pcPlus4_E,Imm_E,read_data1_E,read_data2_E;
output reg [4:0] write_reg_E,Rs1_E,Rs2_E;
output reg [3:0] alu_ctr_E;
output reg [2:0] instruction_E;
output reg [1:0] MemToReg_E;

always@(posedge clk,negedge rst)begin

if(!rst || flush)begin
{RegWrite_E,MemWrite_E,Branch_E,MemToReg_E,MemRead_E,ALUSrc_E,Jalr_E,Jump_E,pc_E,pcPlus4_E,Imm_E,read_data1_E,read_data2_E,alu_ctr_E,write_reg_E,instruction_E,Rs1_E,Rs2_E} <= 191'd0;
end

else begin

RegWrite_E <= RegWrite_D;
MemWrite_E <= MemWrite_D;
Branch_E <= Branch_D;
MemToReg_E <= MemToReg_D;
MemRead_E <= MemRead_D;
ALUSrc_E <= ALUSrc_D;
Jalr_E <= Jalr_D;
Jump_E <= Jump_D;
pc_E <= pc_D;
pcPlus4_E <= pcPlus4_D;
Imm_E <= Imm_D;
read_data1_E <= read_data1_D;
read_data2_E <= read_data2_D;
alu_ctr_E <= alu_ctr_D;
write_reg_E <= write_reg_D;
instruction_E <= instruction_D;
Rs1_E <= Rs1_D;
Rs2_E <= Rs2_D;

end

end

endmodule