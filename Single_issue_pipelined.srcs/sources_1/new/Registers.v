`timescale 1ns / 1ps

module Registers(clk,rst,read_reg1,read_reg2,write_reg,write_data,read_data1,read_data2,RegWrite);
input [4:0] read_reg1,read_reg2,write_reg;
input [31:0] write_data;
input clk,rst,RegWrite;
output [31:0] read_data1,read_data2;
reg [31:0] regi [0:31];
integer i;

assign read_data1 = (read_reg1 == 5'b00000) ? 32'd0 : regi[read_reg1];
assign read_data2 = (read_reg2 == 5'b00000) ? 32'd0 : regi[read_reg2];

always@(posedge clk,negedge rst)begin
if(!rst)begin
for(i=0;i<32;i=i+1) regi[i]<= 32'd0;
end

else if(RegWrite && (write_reg != 5'b00000)) regi[write_reg] <= write_data;
end
endmodule

