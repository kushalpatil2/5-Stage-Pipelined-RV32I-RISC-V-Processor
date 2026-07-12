`timescale 1ns / 1ps

module MUX(a,b,s,out);
input [31:0] a,b;
input s;
output [31:0] out;

assign out = s ? b : a;

endmodule

