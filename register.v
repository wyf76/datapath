module register(
    input clock, // Clock signal
    input RegWrite,                
    input [5:0] rd,  // Destination register index             
    input [5:0] rs,  // Source register 1 index           
    input [5:0] rt,   // Source register 2 index           
    input [5:0] addv_rd, // Register number used to read the ADDV length
    input [31:0] data_in,    // Data to write into rd     
    output [31:0] rsout,   // Data read from rs1   
    output [31:0] rtout,     // Data read from rs2  
    output [31:0] rdout      // Data read from rd, used by ADDV count
);

    // 64 registers, each 32 bits wide
    reg [31:0] registers [63:0];

    integer i;
    initial begin
        for (i = 0; i < 64; i = i + 1)
            registers[i] = 32'b0;
            
        registers[10] = 32'd2;   // x10 = base address of array a
        registers[11] = 32'd12;  // x11 = base address of array b
        registers[12] = 32'd6;   // x12 = array size n, ADDV uses xrd = n-1
    end

    always @(posedge clock) begin
        if (RegWrite==1 && rd != 6'd0) begin
            registers[rd] <= data_in;
            $display("time=%0t WRITE x%0d = %0d", $time, rd, $signed(data_in));
        end
    end

    assign rsout = registers[rs]; // Read rs1
    assign rtout = registers[rt]; // Read rs2
    assign rdout = registers[addv_rd]; // Read xrd for ADDV length

endmodule
