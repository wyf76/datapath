`timescale 1ns / 1ps

module EX_MEM (
    input  wire        clock,
    input  wire        reset,
    

    input  wire [31:0] EX_ALUOut,      
    input  wire [31:0] EX_RSData,
    input  wire [31:0] EX_RTData,     
    input  wire [31:0] EX_SignExtend,
    input  wire [31:0] EX_PC,
    input  wire [31:0] EX_RDData,
    input  wire [5:0]  EX_RD,         
    input  wire        EX_N,
    input  wire        EX_Z,
    input  wire        EX_MemRead,     
    input  wire        EX_MemWrite,   
    input  wire        EX_RegWrite,    
    input  wire        EX_MemToReg,
    input  wire        EX_PCToReg,
    input  wire        EX_BranchNeg,
    input  wire        EX_BranchZero,
    input  wire        EX_JumpMem,
    input  wire        EX_is_addv,
    

    output reg  [31:0] MEM_ALUOut,
    output reg  [31:0] MEM_RSData,
    output reg  [31:0] MEM_RTData,
    output reg  [31:0] MEM_SignExtend,
    output reg  [31:0] MEM_PC,
    output reg  [31:0] MEM_RDData,
    output reg  [5:0]  MEM_RD,
    output reg         MEM_N,
    output reg         MEM_Z,
    output reg         MEM_MemRead,
    output reg         MEM_MemWrite,
    output reg         MEM_RegWrite,
    output reg         MEM_MemToReg,
    output reg         MEM_PCToReg,
    output reg         MEM_BranchNeg,
    output reg         MEM_BranchZero,
    output reg         MEM_JumpMem,
    output reg         MEM_is_addv
);


    always @(negedge clock) begin
        if (reset) begin
            MEM_ALUOut    <= 32'b0;
            MEM_RSData    <= 32'b0;
            MEM_RTData    <= 32'b0;
            MEM_SignExtend<= 32'b0;
            MEM_PC        <= 32'b0;
            MEM_RDData    <= 32'b0;
            MEM_RD        <= 6'b0;
            MEM_N         <= 1'b0;
            MEM_Z         <= 1'b0;
            MEM_MemRead   <= 1'b0;
            MEM_MemWrite  <= 1'b0;
            MEM_RegWrite  <= 1'b0;
            MEM_MemToReg  <= 1'b0;
            MEM_PCToReg   <= 1'b0;
            MEM_BranchNeg <= 1'b0;
            MEM_BranchZero<= 1'b0;
            MEM_JumpMem   <= 1'b0;
            MEM_is_addv   <= 1'b0;
        end else begin
            MEM_ALUOut    <= EX_ALUOut;
            MEM_RSData    <= EX_RSData;
            MEM_RTData    <= EX_RTData;
            MEM_SignExtend<= EX_SignExtend;
            MEM_PC        <= EX_PC;
            MEM_RDData    <= EX_RDData;
            MEM_RD        <= EX_RD;
            MEM_N         <= EX_N;
            MEM_Z         <= EX_Z;
            MEM_MemRead   <= EX_MemRead;
            MEM_MemWrite  <= EX_MemWrite;
            MEM_RegWrite  <= EX_RegWrite;
            MEM_MemToReg  <= EX_MemToReg;
            MEM_PCToReg   <= EX_PCToReg;
            MEM_BranchNeg <= EX_BranchNeg;
            MEM_BranchZero<= EX_BranchZero;
            MEM_JumpMem   <= EX_JumpMem;
            MEM_is_addv   <= EX_is_addv;
        end
    end

endmodule