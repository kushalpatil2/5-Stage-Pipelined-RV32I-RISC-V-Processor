`timescale 1ns / 1ps

module ALU_Control(func,ALUOp,alu_ctr);
input [3:0] func;
input [1:0] ALUOp;
output reg [3:0] alu_ctr;

always@(*)begin

case(ALUOp)

2'b00: alu_ctr <= 4'b0000;//for Load/Store we ADD
2'b01: alu_ctr <= 4'b1000;//for Branch we SUB
2'b10: alu_ctr <= func;
default: alu_ctr <= 4'b1111;

endcase

end
endmodule
