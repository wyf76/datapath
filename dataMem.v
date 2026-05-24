`timescale 1ns / 1ps



module dataMem(
    input clock,
    input read,
    input write,
    input [31:0] address,// 32-bit address
    input [31:0] data_in, // Data to write
    output reg [31:0] data_out // Data read from memory
);

    // 65536 locations, each 32 bits
    reg [31:0] memory [65535:0];



    integer i;
    initial begin
        for (i = 0; i < 65536; i = i + 1)
            memory[i] = 0; //initialize all memory to 0
    end


    // Synchronous Read/Write

    always @(posedge clock) begin
        
        if (write)
            memory[address[15:0]] <= data_in; // Use lower 16 bits of address

        if (read)
            data_out <= memory[address[15:0]];
    end

endmodule