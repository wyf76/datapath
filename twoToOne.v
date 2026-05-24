

module twoToOne(A, negA, sel, out);
    input [31:0] A, negA;
    input sel;

    
    output [31:0] out;

    wire notS;

    not (notS, sel);

    genvar i;
// Generate the output based on the selection
    generate
        for (i = 0; i < 32; i = i + 1) begin
            wire w1, w2;

            and (w1, A[i], notS);
            and (w2, negA[i], sel);
            or  (out[i], w1, w2);
        end
    endgenerate

endmodule