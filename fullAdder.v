`timescale 1ns / 1ps



module fullAdder(A, B, cin, sum, cout);
    input [31:0] A, B;   
    input cin;
    output [31:0] sum;   
    output cout;          

    wire [31:0] carry;   

    assign cout = carry[31]; 
    // Generate 32 one-bit adders
    genvar i;
    generate
        for (i = 0; i < 32; i = i + 1) begin : adder_gen
           if (i == 0) begin
                oneBitAdder bit_inst (
                    .A(A[0]), 
                    .B(B[0]), 
                    .cin(cin), 
                    .cout(carry[0]),
                    .out(sum[i]) 
                );
            end else begin
                oneBitAdder bit_inst2 (
                    .A(A[i]), 
                    .B(B[i]), 
                    .cin(carry[i-1]), 
                    .cout(carry[i]), 
                    .out(sum[i])
                );
            end
        end
    endgenerate
endmodule
