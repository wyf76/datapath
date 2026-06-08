`timescale 1ns / 1ps



module dataMem(
    input clock,
    input read,
    input write,
    input addv,
    input [31:0] address,// 32-bit address
    input [31:0] data_in, // Data to write
    input [31:0] addv_base_a, // base address of vector a, from xrs
    input [31:0] addv_base_b, // base address of vector b, from xrt
    input [31:0] addv_count,  // n-1, from xrd
    output reg [31:0] data_out // Data read from memory
);

    // 65536 locations, each 32 bits
    reg [31:0] memory [65535:0];

    // used to make ADDV only run once
    reg addv_prev;



    integer i;
    initial begin
        for (i = 0; i < 65536; i = i + 1)
            memory[i] = 0; //initialize all memory to 0

        addv_prev = 1'b0;

        // ADDV test data
        // array a = [-9, -12, 6, 11, 0, -10, 4]
        memory[2]  = -9;
        memory[3]  = -12;
        memory[4]  = 6;
        memory[5]  = 11;
        memory[6]  = 0;
        memory[7]  = -10;
        memory[8]  = 4;

        // array b = [-2, 7, -9, 16, -32, -10, 0]
        memory[12] = -2;
        memory[13] = 7;
        memory[14] = -9;
        memory[15] = 16;
        memory[16] = -32;
        memory[17] = -10;
        memory[18] = 0;
    end


    // Synchronous Read/Write

    always @(posedge clock) begin
        addv_prev <= addv;

        if (addv && !addv_prev) begin
            // ADDV extra credit:
            // M[xrs+i] = M[xrs+i] + M[xrt+i]
            // for i = 0 ... n-1
            for (i = 0; i <= addv_count[15:0]; i = i + 1) begin
                memory[(addv_base_a + i) & 16'hffff] <=
                    memory[(addv_base_a + i) & 16'hffff] +
                    memory[(addv_base_b + i) & 16'hffff];
            end
        end else begin
            if (write)
                memory[address[15:0]] <= data_in; // Use lower 16 bits of address

            if (read)
                data_out <= memory[address[15:0]];
        end
    end

endmodule
