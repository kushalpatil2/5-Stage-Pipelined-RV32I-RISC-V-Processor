`timescale 1ns / 1ps

module IF_ID_reg(clk,rst,stall,flush,instruction_F,instruction_D,pc_F,pc_D,pcPlus4_F,pcPlus4_D);

input clk,rst,stall,flush;
input [31:0] instruction_F,pc_F,pcPlus4_F;
output reg [31:0] instruction_D,pc_D,pcPlus4_D;

always@(posedge clk,negedge rst)begin

if(!rst || flush)begin
instruction_D <= 32'b000000000000_00000_000_00000_0010011;//NOP condition
pc_D <= 32'd0;
pcPlus4_D <= 32'd0;
end

else if(!stall) begin
instruction_D <= instruction_F;
pc_D <= pc_F;
pcPlus4_D <= pcPlus4_F;
end
end

endmodule

