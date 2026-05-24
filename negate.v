
//Junfan Zhu
//jzhu11@scu.edu
//CSEN122L Lab2
//2026/04/20

module negate(A, out);
    input [31:0] A;
    output [31:0] out;

    wire [31:0] notA;
    wire cout;

    genvar i;
// Generate the bitwise NOT of A
    generate
        for (i = 0; i < 32; i = i + 1) begin
            not (notA[i], A[i]);
        end
    endgenerate

    fullAdder add1(.A(notA), .B(32'h00000001), .cin(1'b0), .sum(out), .cout(cout));

endmodule