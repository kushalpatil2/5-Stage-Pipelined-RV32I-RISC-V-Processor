`timescale 1ns / 1ps

module Load_Use_Hazard(MemRead_E,Rd_E,Rs1_D,Rs2_D,stall);

input MemRead_E;
input [4:0] Rd_E,Rs1_D,Rs2_D;
output stall;

assign stall = ((MemRead_E) && (Rd_E != 5'd0) && ((Rd_E == Rs1_D)||(Rd_E == Rs2_D)));

endmodule
