`timescale 1ns / 1ps

module TOP_tb;
reg clk;
reg rst;
wire [3:0] OUT;
wire [31:0] pc_F,pc_E,next,instruction_F,write_data_W,read_data1_D,read_data1_E,read_data2_D,read_data2_E,read_data2_M,imm_D,imm_E,I,alu_result_E,alu_result_M,alu_result_W,read_data_M,read_data_W,pcPlus4_F,pcPlus4_E,pcPlus4_W,pcPlus4_M,pcTarget_1_E,pcTarget_2_E,instruction_D,pc_D,pcPlus4_D,I1,I2;
wire [4:0] write_reg_E,write_reg_M,write_reg_W,Rs1_E,Rs2_E;
wire [3:0] alu_ctr_D,alu_ctr_E;
wire [2:0] instruction_E,instruction_M;
wire [1:0] ALUOp,MemToReg_D,MemToReg_E,MemToReg_M,MemToReg_W,FA_E,FB_E;
wire Jalr_D,Jalr_E,Jump_D,Jump_E,Branch_D,Branch_E,N_flag,C_flag,Z_flag,V_flag,RegWrite_D,RegWrite_E,RegWrite_M,RegWrite_W,ALUSrc_D,ALUSrc_E,MemWrite_D,MemWrite_E,MemWrite_M,MemRead_D,MemRead_E,MemRead_M,stall,flush,flush_D,flush_E,flush_Ef;


TOP dut(clk,
            rst,
              OUT,
              pc_F,pc_E,next,instruction_F,write_data_W,read_data1_D,read_data1_E,read_data2_D,read_data2_E,read_data2_M,imm_D,imm_E,I,alu_result_E,alu_result_M,alu_result_W,read_data_M,read_data_W,pcPlus4_F,pcPlus4_E,pcPlus4_W,pcPlus4_M,pcTarget_1_E,pcTarget_2_E,instruction_D,pc_D,pcPlus4_D,I1,I2,
              write_reg_E,write_reg_M,write_reg_W,Rs1_E,Rs2_E,
              alu_ctr_D,alu_ctr_E,
              instruction_E,instruction_M,
              ALUOp,MemToReg_D,MemToReg_E,MemToReg_M,MemToReg_W,FA_E,FB_E,
             Jalr_D,Jalr_E,Jump_D,Jump_E,Branch_D,Branch_E,N_flag,C_flag,Z_flag,V_flag,RegWrite_D,RegWrite_E,RegWrite_M,RegWrite_W,ALUSrc_D,ALUSrc_E,MemWrite_D,MemWrite_E,MemWrite_M,MemRead_D,MemRead_E,MemRead_M,stall,flush,flush_D,flush_E,flush_Ef);
             
initial begin
clk = 1;
forever #5 clk = ~clk;
end

initial begin 
rst = 0;#20
rst = 1;#500
$finish;

end

initial begin
    $monitor(
        "T=%0t I1=%h I2=%h FB_E=%b rst=%b clk=%b stall=%b FA_E=%b FB_E=%b PC_D=%h instr_D=%h ALUSrc_D=%b ALUSrc_E=%b OUT=%h RD1_E=%h RD2_E=%h ALU_E=%h WD_W=%h RW_W=%b",
        $time,
        dut.uut.I1,
        dut.uut.I,
        dut.uut.FB_E,
        rst, clk,
        dut.uut.stall,
        dut.uut.FA_E,
        dut.uut.FB_E,
        dut.uut.pc_D,           // ← Decode PC
        dut.uut.instruction_D,   // ← Decode instruction
        dut.uut.ALUSrc_D,       // ← Decode stage ALUSrc (fresh from control)
        dut.uut.ALUSrc_E,       // ← Execute stage ALUSrc (from pipeline reg)
        OUT,
        dut.uut.read_data1_E,
        dut.uut.read_data2_E,
        dut.uut.alu_result_E,
        dut.uut.write_data_W,
        dut.uut.RegWrite_W
    );
end
endmodule

