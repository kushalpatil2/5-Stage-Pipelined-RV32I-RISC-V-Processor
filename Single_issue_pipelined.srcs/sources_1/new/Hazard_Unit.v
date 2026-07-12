`timescale 1ns / 1ps

module Hazard_Unit(rst,sel_next,Rs1_E,Rs2_E,ForwardA_E,ForwardB_E,RegWrite_M,RegWrite_W,Rd_M,Rd_W,flush_D,flush_E,Branch_E,Jump_E,Jalr_E,Z_flag);

input rst,RegWrite_M,RegWrite_W,Branch_E,Jump_E,Jalr_E,Z_flag;
input [1:0] sel_next;
input [4:0] Rs1_E,Rs2_E,Rd_M,Rd_W;
output [1:0] ForwardA_E,ForwardB_E;
output flush_D,flush_E;

assign ForwardA_E = (rst == 1'b0) ? 2'b00 : 
                    (((RegWrite_M == 1'b1)&(Rd_M != 5'b00000)&(Rd_M == Rs1_E)) ? 2'b10 : 
                    ((RegWrite_W == 1'b1)&(Rd_W != 5'b00000)&(Rd_W == Rs1_E)) ? 2'b01 : 2'b00);
                    
assign ForwardB_E = (rst == 1'b0) ? 2'b00 : 
                    (((RegWrite_M == 1'b1)&(Rd_M != 5'b00000)&(Rd_M == Rs2_E)) ? 2'b10 : 
                    ((RegWrite_W == 1'b1)&(Rd_W != 5'b00000)&(Rd_W == Rs2_E)) ? 2'b01 : 2'b00);

wire branch_taken = (Branch_E & Z_flag) | Jump_E | Jalr_E;

assign flush_D = branch_taken;
assign flush_E = branch_taken;
/*assign flush_D = ((sel_next == 2'b01) || (sel_next == 2'b10));
assign flush_E = ((sel_next == 2'b01) || (sel_next == 2'b10));*/

endmodule
