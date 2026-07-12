`timescale 1ns / 1ps

module TOP(input clk,
                input rst,
                output [3:0] OUT,
                output [31:0] pc_F,pc_E,next,instruction_F,write_data_W,read_data1_D,read_data1_E,read_data2_D,read_data2_E,read_data2_M,imm_D,imm_E,I,alu_result_E,alu_result_M,alu_result_W,read_data_M,read_data_W,pcPlus4_F,pcPlus4_E,pcPlus4_W,pcPlus4_M,pcTarget_1_E,pcTarget_2_E,instruction_D,pc_D,pcPlus4_D,I1,I2,
                output [4:0] write_reg_E,write_reg_M,write_reg_W,Rs1_E,Rs2_E,
                output [3:0] alu_ctr_D,alu_ctr_E,
                output [2:0] instruction_E,instruction_M,
                output [1:0] ALUOp,MemToReg_D,MemToReg_E,MemToReg_M,MemToReg_W,FA_E,FB_E,
                output Jalr_D,Jalr_E,Jump_D,Jump_E,Branch_D,Branch_E,N_flag,C_flag,Z_flag,V_flag,RegWrite_D,RegWrite_E,RegWrite_M,RegWrite_W,ALUSrc_D,ALUSrc_E,MemWrite_D,MemWrite_E,MemWrite_M,MemRead_D,MemRead_E,MemRead_M,stall,flush,flush_D,flush_E,flush_Ef);

DataPath uut(clk,
            rst,
              OUT,
              pc_F,pc_E,next,instruction_F,write_data_W,read_data1_D,read_data1_E,read_data2_D,read_data2_E,read_data2_M,imm_D,imm_E,I,alu_result_E,alu_result_M,alu_result_W,read_data_M,read_data_W,pcPlus4_F,pcPlus4_E,pcPlus4_W,pcPlus4_M,pcTarget_1_E,pcTarget_2_E,instruction_D,pc_D,pcPlus4_D,I1,I2,
              write_reg_E,write_reg_M,write_reg_W,Rs1_E,Rs2_E,
              alu_ctr_D,alu_ctr_E,
              instruction_E,instruction_M,
              ALUOp,MemToReg_D,MemToReg_E,MemToReg_M,MemToReg_W,FA_E,FB_E,
             Jalr_D,Jalr_E,Jump_D,Jump_E,Branch_D,Branch_E,N_flag,C_flag,Z_flag,V_flag,RegWrite_D,RegWrite_E,RegWrite_M,RegWrite_W,ALUSrc_D,ALUSrc_E,MemWrite_D,MemWrite_E,MemWrite_M,MemRead_D,MemRead_E,MemRead_M,stall,flush,flush_D,flush_E,flush_Ef);
             
endmodule
