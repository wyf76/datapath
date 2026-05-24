`timescale 1ns / 1ps

module sim;
    reg clk;
    reg reset;

    datapath uut(
        .clock(clk),
        .reset(reset)
    );

    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    initial begin
        reset = 1'b1;
        #12;
        reset = 1'b0;

        #800;
        $finish;
    end
endmodule
