`timescale 1ns / 1ps

module Instruction_Mem(read_add,rst,instruction);
input [31:0] read_add;//address of register whoes value we want
input rst;
output reg [31:0] instruction;//value at that address
reg [31:0] inst_mem [0:31];
integer i;

initial begin
    
    //=================================================================
    // Systematic RV32I Pipeline Test - Easy to trace
    //=================================================================
    
    // [0] NOP
    inst_mem[0] = 32'b000000000000_00000_000_00000_0010011; // ADDI x0,x0,0
    
    //--- TEST 1: Simple Register Writes (no hazards) ---
    inst_mem[1] = 32'b000000000001_00000_000_00001_0010011; // ADDI x1,x0,1
    inst_mem[2] = 32'b000000000010_00000_000_00010_0010011; // ADDI x2,x0,2
    inst_mem[3] = 32'b000000000011_00000_000_00011_0010011; // ADDI x3,x0,3
    
    //--- TEST 2: EX-to-EX Forwarding (back-to-back dependency) ---
    inst_mem[4] = 32'b000000001010_00000_000_00100_0010011; // ADDI x4,x0,10
    inst_mem[5] = 32'b0000000_00100_00100_000_00101_0110011; // ADD x5,x4,x4  (x5=20, needs FA_E=10, FB_E=10)
    inst_mem[6] = 32'b0000000_00101_00101_000_00110_0110011; // ADD x6,x5,x5  (x6=40, needs FA_E=10, FB_E=10)
    
    //--- TEST 3: MEM-to-EX Forwarding (1 NOP between) ---
    inst_mem[7] = 32'b000000000101_00000_000_00111_0010011; // ADDI x7,x0,5
    inst_mem[8] = 32'b0000000_00111_00111_000_01000_0110011; // ADD x8,x7,x7   (x8=10, needs FA_E=10, FB_E=10)
    inst_mem[9] = 32'b000000000000_00000_000_00000_0010011; // NOP
    inst_mem[10] = 32'b0000000_01000_01000_000_01001_0110011; // ADD x9,x8,x8  (x9=20, needs FA_E=01, FB_E=01)
    
    //--- TEST 4: Load-Use Hazard (MUST stall) ---
    inst_mem[11] = 32'b000000001111_00000_000_01010_0010011; // ADDI x10,x0,15
    inst_mem[12] = 32'b0000000_01010_00000_010_00000_0100011; // SW x10,0(x0)  (MEM[0]=15)
    inst_mem[13] = 32'b000000000000_00000_010_01011_0000011; // LW x11,0(x0)  (load MEM[0])
    inst_mem[14] = 32'b0000000_01011_01011_000_01100_0110011; // ADD x12,x11,x11 (x12=30, STALL!)
    
    //--- TEST 5: No Load-Use Hazard (NOP between) ---
    inst_mem[15] = 32'b000000000111_00000_000_01101_0010011; // ADDI x13,x0,7
    inst_mem[16] = 32'b0000000_01101_00000_010_00100_0100011; // SW x13,4(x0)  (MEM[4]=7)
    inst_mem[17] = 32'b000000000100_00000_010_01110_0000011; // LW x14,4(x0)
    inst_mem[18] = 32'b000000000000_00000_000_00000_0010011; // NOP
    inst_mem[19] = 32'b0000000_01110_01110_000_01111_0110011; // ADD x15,x14,x14 (x15=14, no stall)
    
    //--- TEST 6: SUB Operation ---
    inst_mem[20] = 32'b000000010100_00000_000_10000_0010011; // ADDI x16,x0,20
    inst_mem[21] = 32'b000000001000_00000_000_10001_0010011; // ADDI x17,x0,8
    inst_mem[22] = 32'b0100000_10001_10000_000_10010_0110011; // SUB x18,x16,x17 (x18=12)
    
    //--- TEST 7: Branch TAKEN (equal values) ---
    inst_mem[23] = 32'b000000001010_00000_000_10011_0010011; // ADDI x19,x0,10
    inst_mem[24] = 32'b000000001010_00000_000_10100_0010011; // ADDI x20,x0,10
    inst_mem[25] = 32'b0000000_10100_10011_000_01000_1100011; // BEQ x19,x20,+8 (TAKE)
    inst_mem[26] = 32'b111111111111_00000_000_10101_0010011; // ADDI x21,x0,-1 (FLUSHED, x21 stays 0)
    inst_mem[27] = 32'b000000011111_00000_000_10110_0010011; // ADDI x22,x0,31 (target)
    
    //--- TEST 8: Branch NOT TAKEN (different values) ---
    inst_mem[28] = 32'b000000000101_00000_000_10111_0010011; // ADDI x23,x0,5
    inst_mem[29] = 32'b000000001111_00000_000_11000_0010011; // ADDI x24,x0,15
    inst_mem[30] = 32'b0000000_11000_10111_000_01000_1100011; // BEQ x23,x24,+8 (NOT taken)
    inst_mem[31] = 32'b000000111111_00000_000_11001_0010011; // ADDI x25,x0,63 (executed)
    
    // Fill rest with NOPs
    for (i = 32; i < 1024; i = i + 1) begin
        inst_mem[i] = 32'b000000000000_00000_000_00000_0010011;
    end
end

always@(*)begin

if(!rst)instruction <= 32'd0;
else instruction <= inst_mem[((read_add>>2)&5'b11111)];

end

endmodule
