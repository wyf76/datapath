`timescale 1ns / 1ps


module control(
    input [3:0] opcode,
    input clk,
    output reg regwrt, memtoreg, pctoreg, branch_neg, branch_zero, jumpmem, memread, memwrt, alusrc,
    output reg addv,
    output reg [3:0] aluop
    );


    always @(*) begin
        // Default values for control signals
        regwrt      = 0;
        memtoreg    = 0;
        pctoreg     = 0;
        branch_neg  = 0;
        branch_zero = 0;
        jumpmem     = 0;
        memread     = 0;
        memwrt      = 0;
        alusrc      = 0;
        aluop       = 4'b0000; 
        addv        = 0;

        case(opcode)
            4'b0000: begin 
            end

            4'b1111: begin // SVPC rd, y
                regwrt  = 1;
                pctoreg = 1;   
            end

            4'b1110: begin // LD rd, rs
                regwrt   = 1;
                memread  = 1;
                memtoreg = 1;  
            end

            4'b0011: begin // ST rt, rs
                memwrt   = 1; 
            end

            4'b0100: begin // ADD rd, rs, rt
                regwrt   = 1;
                aluop    = 4'b0100; 
            end

            4'b0101: begin // INC rd, rs, y
                regwrt   = 1;
                alusrc   = 1;        // ALU B input comes from SignExt(y)
                aluop    = 4'b0100; 
            end

            4'b0110: begin // NEG rd, rs
                regwrt   = 1;
                aluop    = 4'b0110; 
            end

            4'b0111: begin // SUB rd, rs, rt
                regwrt   = 1;
                aluop    = 4'b0111; 
            end

            4'b1000: begin // JM rs (Jump memory)
                jumpmem  = 1;  // PC <- M[xrs]
                memread  = 1;
            end

            4'b1001: begin // BRZ rs
                branch_zero = 1; 
            end

            4'b1011: begin // BRN rs
                branch_neg  = 1;  
            end

            4'b0001: begin // ADDV
                // Extra credit instruction 12
                // M[xrs+i] = M[xrs+i] + M[xrt+i], for i = 0 ... xrd
                // This is handled inside data memory hardware.
                addv  = 1;
            end

            default: begin
  
            end
        endcase
    end
endmodule