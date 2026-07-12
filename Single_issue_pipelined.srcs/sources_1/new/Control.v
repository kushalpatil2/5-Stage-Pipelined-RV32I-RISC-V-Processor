`timescale 1ns / 1ps

module Control(opcode,Jalr,Jump,Branch,MemRead,MemToReg,ALUOp,MemWrite,ALUSrc,RegWrite);
input [6:0] opcode;
output reg Jalr,Jump,Branch,MemRead,MemWrite,ALUSrc,RegWrite;
output reg [1:0] MemToReg;
output reg [1:0] ALUOp;

always@(*)begin

case(opcode)

7'b0110011: begin //R-type
            Jalr = 0;
            Jump = 0;
            Branch = 0;
            MemRead = 0;
            MemToReg = 2'b00;
            MemWrite = 0;
            ALUSrc = 0;
            RegWrite = 1;
            ALUOp = 2'b10;
            end
            
7'b0000011: begin //Load type
            Jalr = 0;
            Jump = 0;
            Branch = 0;
            MemRead = 1;
            MemToReg = 2'b01;
            MemWrite = 0;
            ALUSrc = 1;
            RegWrite = 1;
            ALUOp = 2'b00;
            end
            
7'b0010011: begin //I-type
            Jalr = 0;
            Jump = 0;
            Branch = 0;
            MemRead = 0;
            MemToReg = 2'b00;
            MemWrite = 0;
            ALUSrc = 1;
            RegWrite = 1;
            ALUOp = 2'b10;
            end
            
7'b1100111: begin //jalr
            Jalr = 1;
            Jump = 0;
            Branch = 0;
            MemRead = 0;
            MemToReg = 2'b10;
            MemWrite = 0;
            ALUSrc = 1;
            RegWrite = 1;
            ALUOp = 2'b00;
            end
            
7'b0100011: begin //S-type
            Jalr = 0;
            Jump = 0;
            Branch = 0;
            MemRead = 0;
            MemToReg = 2'b00;
            MemWrite = 1;
            ALUSrc = 1;
            RegWrite = 0;
            ALUOp = 2'b00;
            end
            
7'b1100011: begin //B-type
            Jalr = 0;
            Jump = 0;
            Branch = 1;
            MemRead = 0;
            MemToReg = 2'b00;
            MemWrite = 0;
            ALUSrc = 0;
            RegWrite = 0;
            ALUOp = 2'b01;
            end
            
7'b1101111: begin//J-type
            Jalr = 0;
            Jump = 1;
            Branch = 0;
            MemRead = 0;
            MemToReg = 2'b10;
            MemWrite = 0;
            ALUSrc = 1;
            RegWrite = 1;
            ALUOp = 2'b11;
            end
            
default: begin
            Jalr = 0;
            Jump = 0;
            Branch = 0;
            MemRead = 0;
            MemToReg = 2'b00;
            MemWrite = 0;
            ALUSrc = 0;
            RegWrite = 0;
            ALUOp = 2'b11;
            end
endcase

end

endmodule
