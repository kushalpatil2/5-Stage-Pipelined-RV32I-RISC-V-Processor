`timescale 1ns / 1ps

module MEM_WB_reg(clk,rst,RegWrite_M,MemToReg_M,read_data_M,alu_result_M,pcPlus4_M,write_reg_M,
                  RegWrite_W,MemToReg_W,read_data_W,alu_result_W,pcPlus4_W,write_reg_W);
                  
input clk,rst,RegWrite_M;
input [31:0] read_data_M,alu_result_M,pcPlus4_M;
input [4:0] write_reg_M;
input [1:0] MemToReg_M;
output reg RegWrite_W;
output reg [31:0] read_data_W,alu_result_W,pcPlus4_W;
output reg [4:0] write_reg_W;
output reg [1:0] MemToReg_W;

always@(posedge clk,negedge rst)begin

if(!rst) {RegWrite_W,MemToReg_W,read_data_W,alu_result_W,pcPlus4_W,write_reg_W} <= 104'd0;

else begin

RegWrite_W <= RegWrite_M;
MemToReg_W <= MemToReg_M;
read_data_W <= read_data_M;
alu_result_W <= alu_result_M;
pcPlus4_W <= pcPlus4_M;
write_reg_W <= write_reg_M;

end

end

endmodule
