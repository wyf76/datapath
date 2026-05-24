
module ALU(A, B, add, neg, sub, out, Z, N);
    input [31:0] A, B;
    input add, neg, sub;
    output [31:0] out;
    output Z, N;

    wire [31:0] negB, negA;


    wire [31:0]wb, wa;
    
    negate makeBneg(B,negB);
    negate makeAneg(A,negA);
 
    //for B input :B 0 -B
    wire zeroB;
    wire [1:0] selB;

    and(zeroB,add,neg);

    assign selB[1] = sub;
    assign selB[0] = zeroB;


    threeToOne alu3to1(
        .B(B),
        .zero(1'b0),
        .negB(negB),
        .sel(selB),
        .out(wb)
    );

    wire selA,notSub;
    not(notSub,sub);
    and(selA,neg,notSub);

    //for A input : A -A
    twoToOne alu2to1(
        .A(A),
        .negA(negA),
        .sel(selA),
        .out(wa)
    );
    
    wire cout;
    fullAdder  aluAdder(
        .A(wa),
        .B(wb),
        .cin(1'b0),
        .sum(out),
        .cout(cout)


    );

assign N = out[31];
assign Z = (out == 32'b0);



endmodule

