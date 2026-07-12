`timescale 1ns / 1ps

module DataPath(input clk,
                input rst,
                output [3:0] OUT,
                output [31:0] pc_F,pc_E,next,instruction_F,write_data_W,read_data1_D,read_data1_E,read_data2_D,read_data2_E,read_data2_M,imm_D,imm_E,I,alu_result_E,alu_result_M,alu_result_W,read_data_M,read_data_W,pcPlus4_F,pcPlus4_E,pcPlus4_W,pcPlus4_M,pcTarget_1_E,pcTarget_2_E,instruction_D,pc_D,pcPlus4_D,I1,I2,
                output [4:0] write_reg_E,write_reg_M,write_reg_W,Rs1_E,Rs2_E,
                output [3:0] alu_ctr_D,alu_ctr_E,
                output [2:0] instruction_E,instruction_M,
                output [1:0] ALUOp,MemToReg_D,MemToReg_E,MemToReg_M,MemToReg_W,FA_E,FB_E,
                output Jalr_D,Jalr_E,Jump_D,Jump_E,Branch_D,Branch_E,N_flag,C_flag,Z_flag,V_flag,RegWrite_D,RegWrite_E,RegWrite_M,RegWrite_W,ALUSrc_D,ALUSrc_E,MemWrite_D,MemWrite_E,MemWrite_M,MemRead_D,MemRead_E,MemRead_M,stall,flush,flush_D,flush_E,flush_Ef,flush_M);
reg [1:0] sel_next;

assign pcPlus4_F = pc_F + 32'd4;
assign pcTarget_1_E = pc_E + imm_E;
assign pcTarget_2_E = ((read_data1_E + imm_E)&(~1));

always@(*)begin

if(Jalr_E) sel_next = 2'b10;
else if((Branch_E&Z_flag)|(Jump_E)) sel_next = 2'b01;
else sel_next = 2'b00;

end

MUX_4_1 a0(.a(pcPlus4_F),
      .b(pcTarget_1_E),
      .c(pcTarget_2_E),
      .s(sel_next),
      .out(next));
      
PC b(.clk(clk),
     .rst(rst),
     .next(next),
     .pc(pc_F),
     .stall(stall));
     
Instruction_Mem c(.read_add(pc_F),
                  .rst(rst),
                  .instruction(instruction_F));
                  
IF_ID_reg A(.clk(clk),
            .rst(rst),
            .stall(stall),
            .flush(flush_D),
            .instruction_F(instruction_F),
            .instruction_D(instruction_D),
            .pc_F(pc_F),
            .pc_D(pc_D),
            .pcPlus4_F(pcPlus4_F),
            .pcPlus4_D(pcPlus4_D));
                  
Registers d(.clk(clk),
            .rst(rst),
            .read_reg1(instruction_D[19:15]),
            .read_reg2(instruction_D[24:20]),
            .write_reg(write_reg_W),
            .write_data(write_data_W),
            .read_data1(read_data1_D),
            .read_data2(read_data2_D),
            .RegWrite(RegWrite_W));
            
Immediate e(.instruction(instruction_D),
            .imm(imm_D));
            
Control i(.opcode(instruction_D[6:0]),
          .Jalr(Jalr_D),
          .Jump(Jump_D),
          .Branch(Branch_D),
          .MemRead(MemRead_D),
          .MemToReg(MemToReg_D),
          .ALUOp(ALUOp),
          .MemWrite(MemWrite_D),
          .ALUSrc(ALUSrc_D),
          .RegWrite(RegWrite_D));
          
ALU_Control f(.func({instruction_D[30],instruction_D[14:12]}),
              .ALUOp(ALUOp),
              .alu_ctr(alu_ctr_D));
              
assign flush_E = stall || flush_Ef;
            
ID_EX_reg B(.clk(clk),
            .rst(rst),
            .flush(flush_E),
            .RegWrite_D(RegWrite_D),
            .MemWrite_D(MemWrite_D),
            .Branch_D(Branch_D),
            .MemToReg_D(MemToReg_D),
            .MemRead_D(MemRead_D),
            .ALUSrc_D(ALUSrc_D),
            .Jalr_D(Jalr_D),
            .Jump_D(Jump_D),
            .pc_D(pc_D),
            .pcPlus4_D(pcPlus4_D),
            .Imm_D(imm_D),
            .read_data1_D(read_data1_D),
            .read_data2_D(read_data2_D),
            .alu_ctr_D(alu_ctr_D),
            .write_reg_D(instruction_D[11:7]),
            .instruction_D(instruction_D[14:12]),
            .Rs1_D(instruction_D[19:15]),
            .Rs2_D(instruction_D[24:20]),
            .RegWrite_E(RegWrite_E),
            .MemWrite_E(MemWrite_E),
            .Branch_E(Branch_E),
            .MemToReg_E(MemToReg_E),
            .MemRead_E(MemRead_E),
            .ALUSrc_E(ALUSrc_E),
            .Jalr_E(Jalr_E),
            .Jump_E(Jump_E),
            .pc_E(pc_E),
            .pcPlus4_E(pcPlus4_E),
            .Imm_E(imm_E),
            .read_data1_E(read_data1_E),
            .read_data2_E(read_data2_E),
            .alu_ctr_E(alu_ctr_E),
            .write_reg_E(write_reg_E),
            .instruction_E(instruction_E),
            .Rs1_E(Rs1_E),
            .Rs2_E(Rs2_E));
            
MUX a1(.a(I2),
      .b(imm_E), 
      .s(ALUSrc_E),
      .out(I));
              
ALU g(.I1(I1),
      .I2(I),
      .alu_ctr(alu_ctr_E),
      .alu_result(alu_result_E),
      .N_flag(N_flag),
      .C_flag(C_flag),
      .Z_flag(Z_flag),
      .V_flag(V_flag));
      
assign flush_M = (Branch_E & Z_flag) | Jump_E | Jalr_E;

EX_MEM_reg C(.clk(clk),
             .rst(rst),
             .flush(flush_M),
             .RegWrite_E(RegWrite_E),
             .MemToReg_E(MemToReg_E),
             .MemWrite_E(MemWrite_E),
             .MemRead_E(MemRead_E),
             .alu_result_E(alu_result_E),
             .read_data2_E(I2),
             .write_reg_E(write_reg_E),
             .pcPlus4_E(pcPlus4_E),
             .instruction_E(instruction_E),
             .RegWrite_M(RegWrite_M),
             .MemToReg_M(MemToReg_M),
             .MemWrite_M(MemWrite_M),
             .MemRead_M(MemRead_M),
             .alu_result_M(alu_result_M),
             .read_data2_M(read_data2_M),
             .write_reg_M(write_reg_M),
             .pcPlus4_M(pcPlus4_M),
             .instruction_M(instruction_M));
      
Data_Mem h(.clk(clk),
           .rst(rst),
           .address(alu_result_M),
           .write_data(read_data2_M),
           .read_data(read_data_M),
           .MemWrite(MemWrite_M),
           .MemRead(MemRead_M),
           .instruction(instruction_M));
           
MEM_WB_reg D(.clk(clk),
             .rst(rst),
             .RegWrite_M(RegWrite_M),
             .MemToReg_M(MemToReg_M),
             .read_data_M(read_data_M),
             .alu_result_M(alu_result_M),
             .pcPlus4_M(pcPlus4_M),
             .write_reg_M(write_reg_M),
             .RegWrite_W(RegWrite_W),
             .MemToReg_W(MemToReg_W),
             .read_data_W(read_data_W),
             .alu_result_W(alu_result_W),
             .pcPlus4_W(pcPlus4_W),
             .write_reg_W(write_reg_W));
          
MUX_4_1 a2(.a(alu_result_W),
      .b(read_data_W),
      .c(pcPlus4_W),
      .s(MemToReg_W),
      .out(write_data_W));
      
MUX_4_1 a3(.a(read_data1_E),
      .b(write_data_W),
      .c(alu_result_M),
      .s(FA_E),
      .out(I1));
      
MUX_4_1 a4(.a(read_data2_E),
      .b(write_data_W),
      .c(alu_result_M),
      .s(FB_E),
      .out(I2));
      
Hazard_Unit j(.rst(rst),
              .sel_next(sel_next),
              .Rs1_E(Rs1_E),
              .Rs2_E(Rs2_E),
              .ForwardA_E(FA_E),
              .ForwardB_E(FB_E),
              .RegWrite_M(RegWrite_M),
              .RegWrite_W(RegWrite_W),
              .Rd_M(write_reg_M),
              .Rd_W(write_reg_W),
              .flush_D(flush_D),
              .flush_E(flush_Ef),
              .Branch_E(Branch_E),
              .Jump_E(Jump_E),
              .Jalr_E(Jalr_E),
              .Z_flag(Z_flag));
              
Load_Use_Hazard k(.MemRead_E(MemRead_E),
                  .Rd_E(write_reg_E),
                  .Rs1_D(instruction_D[19:15]),
                  .Rs2_D(instruction_D[24:20]),
                  .stall(stall));
      
assign OUT = write_data_W[3:0];
          
endmodule
