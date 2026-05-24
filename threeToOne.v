
module threeToOne(B, zero, negB, sel, out);
    input [31:0] B, negB;
    input zero;
    input [1:0] sel;
    output [31:0] out;

    wire nsel0, nsel1;

    not (nsel0, sel[0]);
    not (nsel1, sel[1]);

    genvar i;
// Generate the output based on the selection
    generate
        for (i = 0; i < 32; i = i + 1) begin
            wire w1, w2, w3;

            and (w1, B[i], nsel1, nsel0);
            and (w2, zero, nsel1, sel[0]);
            and (w3, negB[i], sel[1], nsel0);

            or (out[i], w1, w2, w3);
        end
    endgenerate

endmodule