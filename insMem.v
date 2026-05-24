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

        memory[0] = 32'b0101_000001_000000_000000_0000000101; // INC x1, x0, 5
        memory[1] = 32'b0101_000010_000001_000000_0000000011; // INC x2, x1, 3
        memory[2] = 32'b0100_000011_000010_000001_0000000000; // ADD x3, x2, x1
        memory[3] = 32'b0000_000000_000000_000000_0000000000; // NOP
        memory[4] = 32'b0000_000000_000000_000000_0000000000; // NOP
        memory[5] = 32'b0000_000000_000000_000000_0000000000; // NOP
        memory[6] = 32'b0000_000000_000000_000000_0000000000; // NOP
        memory[7] = {4'b1011, 6'd0, 6'd10, 6'd0, 10'b0};
        memory[12] = {4'b0101, 6'd2, 6'd2, 16'd17};
        memory[13] = {4'b0100, 6'd4, 6'd1, 6'd2, 10'b0};
        memory[14] = {4'b1011, 6'd0, 6'd12, 6'd0, 10'b0};
        memory[19] = {4'b0101, 6'd4, 6'd4, 16'd6};
        memory[20] = {4'b0011, 6'd0, 6'd1, 6'd1, 10'b0};
        memory[21] = {4'b1110, 6'd5, 6'd1, 6'd0, 10'b0};
        memory[22] = {4'b0100, 6'd6, 6'd1, 6'd2, 10'b0};
        memory[26] = {4'b0111, 6'd7, 6'd5, 6'd1, 10'b0};
        memory[30] = {4'b1001, 6'd0, 6'd11, 6'd0, 10'b0};
        memory[35] = {4'b0101, 6'd2, 6'd2, 16'hfff4};
        memory[36] = {4'b0100, 6'd8, 6'd1, 6'd2, 10'b0};
        memory[37] = {4'b1001, 6'd0, 6'd13, 6'd0, 10'b0};
        memory[42] = {4'b0101, 6'd8, 6'd8, 16'd10};
        memory[43] = {4'b0101, 6'd9, 6'd1, 16'hfffb};
        memory[44] = {4'b1000, 6'd0, 6'd1, 6'd0, 10'b0};
        memory[100] = {4'b1000, 6'd0, 6'd1, 6'd0, 10'b0};
    end


    always @(posedge clock) begin
        instruction <= memory[address];
    end

endmodule
