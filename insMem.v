`timescale 1ns / 1ps


module insMem(
    input clock, // Clock signal
    input [31:0] address,         // 32-bit address
    output reg [31:0] instruction // 32-bit instruction output
);

    // 256 instructions, each 32 bits
    reg [31:0] memory [255:0];

    // Initialize instructions
    integer i;
    initial begin
        for (i = 0; i < 256; i = i + 1) begin
            memory[i] = 32'b0000_000000_000000_000000_0000000000; // NOP
        end

        // Pipeline test program with four NOPs after each branch/jump.
        // Labels after NOP insertion:
        // LABEL1 = 12, SKIP1 = 19, LABEL2 = 29, SKIP2 = 36.
        memory[0]  = {4'b1111, 6'd1,  22'd100};                // SVPC x1, 100
        memory[1]  = {4'b1111, 6'd10, 22'd11};                 // SVPC x10, LABEL1
        memory[2]  = {4'b1111, 6'd11, 22'd27};                 // SVPC x11, LABEL2
        memory[3]  = {4'b1111, 6'd12, 22'd16};                 // SVPC x12, SKIP1
        memory[4]  = {4'b1111, 6'd13, 22'd32};                 // SVPC x13, SKIP2

        memory[5]  = {4'b0101, 6'd2,  6'd1,  16'd4};          // INC x2, x1, 4
        memory[6]  = {4'b0110, 6'd3,  6'd1,  6'd0, 10'd0};    // NEG x3, x1
        memory[7]  = {4'b1011, 6'd0,  6'd10, 6'd0, 10'd0};    // BRN x10
        memory[8]  = 32'b0;                                   // NOP
        memory[9]  = 32'b0;                                   // NOP
        memory[10] = 32'b0;                                   // NOP
        memory[11] = 32'b0;                                   // NOP

        memory[12] = {4'b0100, 6'd4,  6'd1,  6'd2, 10'd0};    // LABEL1: ADD x4, x1, x2
        memory[13] = {4'b1011, 6'd0,  6'd12, 6'd0, 10'd0};    // BRN x12
        memory[14] = 32'b0;                                   // NOP
        memory[15] = 32'b0;                                   // NOP
        memory[16] = 32'b0;                                   // NOP
        memory[17] = 32'b0;                                   // NOP
        memory[18] = {4'b0101, 6'd4,  6'd4,  16'd6};          // INC x4, x4, 6

        memory[19] = {4'b0011, 6'd0,  6'd1,  6'd1, 10'd0};    // SKIP1: ST x1, x1
        memory[20] = {4'b1110, 6'd5,  6'd1,  6'd0, 10'd0};    // LD x5, x1
        memory[21] = {4'b0100, 6'd6,  6'd1,  6'd2, 10'd0};    // ADD x6, x1, x2
        memory[22] = {4'b0111, 6'd7,  6'd5,  6'd1, 10'd0};    // SUB x7, x5, x1
        memory[23] = {4'b1001, 6'd0,  6'd11, 6'd0, 10'd0};    // BRZ x11
        memory[24] = 32'b0;                                   // NOP
        memory[25] = 32'b0;                                   // NOP
        memory[26] = 32'b0;                                   // NOP
        memory[27] = 32'b0;                                   // NOP
        memory[28] = {4'b0101, 6'd2,  6'd2,  16'hfff4};       // INC x2, x2, -12

        memory[29] = {4'b0100, 6'd8,  6'd1,  6'd2, 10'd0};    // LABEL2: ADD x8, x1, x2
        memory[30] = {4'b1001, 6'd0,  6'd13, 6'd0, 10'd0};    // BRZ x13
        memory[31] = 32'b0;                                   // NOP
        memory[32] = 32'b0;                                   // NOP
        memory[33] = 32'b0;                                   // NOP
        memory[34] = 32'b0;                                   // NOP
        memory[35] = {4'b0101, 6'd8,  6'd8,  16'd10};         // INC x8, x8, 10

        memory[36] = {4'b0101, 6'd9,  6'd1,  16'hfffb};       // SKIP2: INC x9, x1, -5
        memory[37] = {4'b1000, 6'd0,  6'd1,  6'd0, 10'd0};    // JM x1
        memory[38] = 32'b0;                                   // NOP
        memory[39] = 32'b0;                                   // NOP
        memory[40] = 32'b0;                                   // NOP
        memory[41] = 32'b0;                                   // NOP

        memory[100] = {4'b1000, 6'd0, 6'd1, 6'd0, 10'd0};     // JM x1
    end


    always @(posedge clock) begin
        instruction <= memory[address];
    end

endmodule
