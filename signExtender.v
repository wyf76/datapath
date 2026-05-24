`timescale 1ns / 1ps

module sign_extender(
    input  wire [21:0] in,
    output reg  [31:0] out
);

always @(*) begin
    if (in[21] == 1'b0) begin
        out = {10'b0000000000, in};
    end else begin
        out = {10'b1111111111, in};
    end
end

endmodule