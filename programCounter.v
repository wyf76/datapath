`timescale 1ns / 1ps

module programCounter(
    input clock,
    input reset,        // Asynchronous reset signal
    input [31:0] next_pc, //determined by control logic, whether it's PC+4 or branch target
    output reg [31:0] pc
);

    always @(posedge clock or posedge reset) begin
        if (reset) begin
            pc <= 32'd0; 
        end else begin
            pc <= next_pc;
        end
    end

endmodule

