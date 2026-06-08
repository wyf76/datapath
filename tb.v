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
    #10;
    reset = 0;

    #2500;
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

    $display("Demo result:");
    $display("x1 = %0d  expected 100", $signed(uut.rf.registers[1]));
    $display("x2 = %0d  expected 104", $signed(uut.rf.registers[2]));
    $display("x3 = %0d  expected -100", $signed(uut.rf.registers[3]));
    $display("x4 = %0d  expected 210", $signed(uut.rf.registers[4]));
    $display("x5 = %0d  expected 100", $signed(uut.rf.registers[5]));
    $display("x6 = %0d  expected 204", $signed(uut.rf.registers[6]));
    $display("x7 = %0d  expected 0", $signed(uut.rf.registers[7]));
    $display("x8 = %0d  expected 214", $signed(uut.rf.registers[8]));
    $display("x9 = %0d  expected 95", $signed(uut.rf.registers[9]));
    $display("mem[100] = %0d  expected 100", $signed(uut.d_mem.memory[100]));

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
