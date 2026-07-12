`timescale 1ns / 1ps

module ALU(I1,I2,alu_ctr,alu_result,N_flag,C_flag,Z_flag,V_flag);
input [31:0] I1,I2;
input [3:0] alu_ctr;
output reg [31:0] alu_result;
output reg N_flag,C_flag,Z_flag,V_flag;

always@(*)begin

N_flag=0;C_flag=0;Z_flag=0;V_flag=0;

case(alu_ctr)

4'b0000: {C_flag,alu_result} = I1 + I2;//ADD
4'b0001: alu_result = I1 << I2;//SLL
4'b0010: alu_result = ((I1 < I2) ? 1 : 0);//SLT
4'b1101: alu_result = I1 >>> I2;//SRA
4'b0100: alu_result = I1 ^ I2;//XOR
4'b0101: alu_result = I1 >> I2;//SRL
4'b0110: alu_result = I1 | I2;//OR
4'b0111: alu_result = I1 & I2;//AND
4'b1000: {C_flag,alu_result} = I1 - I2;//SUB
4'b1010: alu_result = ~(I1 & I2);//NAND
4'b1011: alu_result = ((I1 >= I2) ? 1 : 0);//SGE
4'b0011: alu_result = ~(I1 | I2);//NOR
default: alu_result = 0;

endcase

N_flag = alu_result[31];
Z_flag = (alu_result == 32'd0);
V_flag = (I1[31] == I2[31] && alu_result[31] != I1[31]);

end

endmodule
