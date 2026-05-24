`timescale 1ns / 1ps


module ID_EX (
    input  wire        clock,
    input  wire        reset,
    
    // --- Data Inputs from ID Stage ---
    input  wire [31:0] ID_RSData,      
    input  wire [31:0] ID_RTData,      
    input  wire [31:0] ID_SignExtend,  
    input  wire [31:0] ID_PC,          
    input  wire [31:0] ID_RDData,      
    input  wire [5:0]  ID_RD,          
    input  wire [5:0]  ID_RSAddr,      
    input  wire [5:0]  ID_RTAddr,      
    
    // --- Control Inputs from Control Unit ---
    input  wire [3:0]  ID_ALUOp,      
    input  wire        ID_RegWrite,    
    input  wire        ID_MemRead,     
    input  wire        ID_MemWrite,    
    input  wire        ID_MemToReg,    
    input  wire        ID_PCToReg,     
    input  wire        ID_ALUSrc,
    input  wire        ID_BranchNeg,   
    input  wire        ID_BranchZero,  
    input  wire        ID_JumpMem,
    input  wire        ID_is_addv,  
    
    // --- Outputs to EX Stage ---
    output reg  [31:0] EX_RSData,
    output reg  [31:0] EX_RTData,
    output reg  [31:0] EX_SignExtend,
    output reg  [31:0] EX_PC,
    output reg  [31:0] EX_RDData,
    output reg  [5:0]  EX_RD,
    output reg  [5:0]  EX_RSAddr,
    output reg  [5:0]  EX_RTAddr,
    output reg  [3:0]  EX_ALUOp,
    output reg         EX_RegWrite,
    output reg         EX_MemRead,
    output reg         EX_MemWrite,
    output reg         EX_MemToReg,
    output reg         EX_PCToReg,
    output reg         EX_ALUSrc,
    output reg         EX_BranchNeg,
    output reg         EX_BranchZero,
    output reg         EX_JumpMem,
    output reg         EX_is_addv
);

    always @(negedge clock) begin
        if (reset) begin
            EX_RSData      <= 32'b0;
            EX_RTData      <= 32'b0;
            EX_SignExtend  <= 32'b0;
            EX_PC          <= 32'b0;
            EX_RDData      <= 32'b0;
            EX_RD          <= 6'b0;
            EX_RSAddr      <= 6'b0;
            EX_RTAddr      <= 6'b0;
            EX_ALUOp       <= 4'b0;
            EX_RegWrite    <= 1'b0;
            EX_MemRead     <= 1'b0;
            EX_MemWrite    <= 1'b0;
            EX_MemToReg    <= 1'b0;
            EX_PCToReg     <= 1'b0;
            EX_ALUSrc      <= 1'b0;
            EX_BranchNeg   <= 1'b0;
            EX_BranchZero  <= 1'b0;
            EX_JumpMem     <= 1'b0;
            EX_is_addv     <= 1'b0;
        end else begin
            EX_RSData      <= ID_RSData;
            EX_RTData      <= ID_RTData;
            EX_SignExtend  <= ID_SignExtend;
            EX_PC          <= ID_PC;
            EX_RDData      <= ID_RDData;
            EX_RD          <= ID_RD;
            EX_RSAddr      <= ID_RSAddr;
            EX_RTAddr      <= ID_RTAddr;
            EX_ALUOp       <= ID_ALUOp;
            EX_RegWrite    <= ID_RegWrite;
            EX_MemRead     <= ID_MemRead;
            EX_MemWrite    <= ID_MemWrite;
            EX_MemToReg    <= ID_MemToReg;
            EX_PCToReg     <= ID_PCToReg;
            EX_ALUSrc      <= ID_ALUSrc;
            EX_BranchNeg   <= ID_BranchNeg;
            EX_BranchZero  <= ID_BranchZero;
            EX_JumpMem     <= ID_JumpMem;
            EX_is_addv     <= ID_is_addv;
        end
    end

endmodule