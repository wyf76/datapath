
module oneBitAdder(A, B, cin, cout, out);
    input A, B, cin; // A and B are the bits to be added, cin is the carry-in
    output cout, out;

    wire w1,w2,w3;

    xor(w1,A,B);
    and(w2,w1,cin);
    and(w3,A,B);

    xor(out,w1,cin);
    or(cout,w2,w3);      

endmodule