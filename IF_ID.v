
`timescale 1ns / 1ps
 
module IF_ID (
    input  wire        clock,
    input  wire        reset,
  
    input  wire [31:0] IF_PC1,          // PC + 1 word addressable
    input  wire [31:0] IF_Instruction,  // Fetched instruction



    output reg  [31:0] ID_PC1,
    output reg  [31:0] ID_Instruction
);
 
always @(negedge clock) begin
    if (reset) begin
        ID_PC1         <= 32'b0;
        ID_Instruction <= 32'b0;
    end else begin
        ID_PC1         <= IF_PC1;
        ID_Instruction <= IF_Instruction;
    end
end
 
endmodule
