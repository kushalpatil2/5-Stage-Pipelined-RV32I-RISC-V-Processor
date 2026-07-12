`timescale 1ns / 1ps

module PC(clk,rst,next,pc,stall);

input clk,rst,stall;
input [31:0] next;
output reg [31:0] pc;

always@(posedge clk,negedge rst)begin

if(!rst) pc <= 0;
else if (pc==32'h0000007c) pc <= pc; // halt condition
else if (!stall) pc <= next; 

end

endmodule
