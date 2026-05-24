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
    reset = 1;
    #20;
    reset = 0;

    #120;
    $display("DEBUG:");
    $display("pc_out      = %0d", uut.pc_out);
    $display("instr_if    = %b", uut.instr_if);
    $display("id_instr    = %b", uut.id_instr);
    $display("addv        = %b", uut.addv);
    $display("ex_is_addv  = %b", uut.ex_is_addv);
    $display("mem_is_addv = %b", uut.mem_is_addv);
    $display("mem_rsdata  = %0d", uut.mem_rsdata);
    $display("mem_rtdata  = %0d", uut.mem_rtdata);
    $display("mem_rddata  = %0d", uut.mem_rddata);

    $display("ADDV result:");
    $display("mem[2] = %0d", $signed(uut.d_mem.memory[2]));
    $display("mem[3] = %0d", $signed(uut.d_mem.memory[3]));
    $display("mem[4] = %0d", $signed(uut.d_mem.memory[4]));
    $display("mem[5] = %0d", $signed(uut.d_mem.memory[5]));
    $display("mem[6] = %0d", $signed(uut.d_mem.memory[6]));
    $display("mem[7] = %0d", $signed(uut.d_mem.memory[7]));
    $display("mem[8] = %0d", $signed(uut.d_mem.memory[8]));
    
    $display("Forwarding result:");
    $display("x1 = %0d", uut.rf.registers[1]);
    $display("x2 = %0d", uut.rf.registers[2]);
    $display("x3 = %0d", uut.rf.registers[3]);
    $display("forwardA = %b", uut.forwardA);
    $display("forwardB = %b", uut.forwardB);

    $finish;
end
endmodule
