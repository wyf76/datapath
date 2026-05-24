`timescale 1ns / 1ps

// MEM/WB 

module MEM_WB (
    input  wire        clock,
    input  wire        reset,
    

    input  wire [31:0] MEM_ALUOut,      
    input  wire [31:0] MEM_RSData,
    input  wire [31:0] MEM_MemData,    
    input  wire [31:0] MEM_SignExtend,
    input  wire [31:0] MEM_PC,          
    input  wire [5:0]  MEM_RD,         
    
  
    input  wire        MEM_RegWrite,    
    input  wire        MEM_MemToReg,   
    input  wire        MEM_PCToReg,     
    input  wire        MEM_N,           
    input  wire        MEM_Z,           
    input  wire        MEM_BranchNeg,   
    input  wire        MEM_BranchZero,  
    input  wire        MEM_JumpMem,
    input  wire        MEM_is_addv,          
    

    output reg  [31:0] WB_ALUOut,
    output reg  [31:0] WB_RSData,
    output reg  [31:0] WB_MemData,
    output reg  [31:0] WB_SignExtend,
    output reg  [31:0] WB_PC,
    output reg  [5:0]  WB_RD,
    output reg         WB_RegWrite,
    output reg         WB_MemToReg,
    output reg         WB_PCToReg,
    output reg         WB_N,
    output reg         WB_Z,
    output reg         WB_BranchNeg,
    output reg         WB_BranchZero,
    output reg         WB_JumpMem,
    output reg         WB_is_addv
);

    always @(negedge clock) begin
        if (reset) begin

            WB_ALUOut      <= 32'b0;
            WB_RSData      <= 32'b0;
            WB_MemData     <= 32'b0;
            WB_SignExtend  <= 32'b0;
            WB_PC          <= 32'b0;
            WB_RD          <= 6'b0;
            WB_RegWrite    <= 1'b0;
            WB_MemToReg    <= 1'b0;
            WB_PCToReg     <= 1'b0;
            WB_N           <= 1'b0;
            WB_Z           <= 1'b0;
            WB_BranchNeg   <= 1'b0;
            WB_BranchZero  <= 1'b0;
            WB_JumpMem     <= 1'b0;
            WB_is_addv     <= 1'b0;
        end else begin
            WB_ALUOut      <= MEM_ALUOut;
            WB_RSData      <= MEM_RSData;
            WB_MemData     <= MEM_MemData;
            WB_SignExtend  <= MEM_SignExtend;
            WB_PC          <= MEM_PC;
            WB_RD          <= MEM_RD;
            WB_RegWrite    <= MEM_RegWrite;
            WB_MemToReg    <= MEM_MemToReg;
            WB_PCToReg     <= MEM_PCToReg;
            WB_N           <= MEM_N;
            WB_Z           <= MEM_Z;
            WB_BranchNeg   <= MEM_BranchNeg;
            WB_BranchZero  <= MEM_BranchZero;
            WB_JumpMem     <= MEM_JumpMem;
            WB_is_addv     <= MEM_is_addv;
        end
    end

endmodule
