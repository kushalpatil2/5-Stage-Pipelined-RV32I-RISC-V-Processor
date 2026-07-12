`timescale 1ns / 1ps

module MUX_4_1(a,b,c,s,out);
input [31:0] a,b,c;
input [1:0] s;
output reg [31:0] out;

always@(*)begin

case(s)

2'b00: out = a;
2'b01: out = b;
2'b10: out = c;
default: out = 32'd0;

endcase

end
endmodule
