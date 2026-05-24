`timescale 1ns / 1ps


module datapath(
    input wire clock,
    input wire reset
);

    // IF Stage Signals
    wire [31:0] pc_in, pc_out, instr_if, pc_plus_1;
    reg  [31:0] if_pc_for_instr;
    
    //ID Stage Signals
    wire [31:0] id_pc1, id_instr;
    wire [31:0] rs_data, rt_data, rd_data, sign_ext_out;
    wire [21:0] imm_to_extend;
    wire [3:0]  aluop;
    wire        regwrt, memtoreg, pctoreg, br_neg, br_zero, jumpmem, memread, memwrt, alusrc, addv;
    
    //EX Stage Signals 
    wire [31:0] ex_rsdata, ex_rtdata, ex_rddata, ex_signext, ex_pc, alu_b_in, alu_result;
    wire [31:0] fwd_a_data, fwd_b_data;
    wire [1:0]  forwardA, forwardB;
    wire [5:0]  ex_rd, ex_rsaddr, ex_rtaddr;
    wire [3:0]  ex_aluop;
    wire        ex_regwrt, ex_memread, ex_memwrite, ex_memtoreg, ex_pctoreg, ex_alusrc, ex_br_neg, ex_br_zero, ex_jumpmem, ex_is_addv;
    wire        alu_n, alu_z;

    //MEM Stage Signals
    wire [31:0] mem_aluout, mem_rsdata, mem_rtdata, mem_rddata, mem_signext, mem_pc, mem_data_out, mem_address;
    wire [5:0]  mem_rd;
    wire        mem_n, mem_z, mem_regwrt, mem_memread, mem_memwrite, mem_memtoreg, mem_pctoreg, mem_br_neg, mem_br_zero, mem_jumpmem, mem_is_addv;

    // WB Stage Signals
    wire [31:0] wb_aluout, wb_rsdata, wb_memdata, wb_signext, wb_pc, final_write_data, wb_normal_write_data, wb_addv_data, wb_svpc_data;
    wire [5:0]  wb_rd;
    wire        wb_regwrt, wb_memtoreg, wb_pctoreg, wb_n, wb_z, wb_br_neg, wb_br_zero, wb_jumpmem, wb_is_addv;
    reg         flag_n, flag_z;
    wire        flag_write;

    // IF STAGE
    // PC Mux: Select next PC (PC+1 vs Branch vs JumpMem)
    wire branch_taken = (flag_z & wb_br_zero) | (flag_n & wb_br_neg);
    wire [1:0] pc_sel = {wb_jumpmem, branch_taken};
    
    mux pc_mux(
        .A(pc_plus_1),      // 00: Normal
        .B(wb_aluout),     // 01: Branch
        .C(wb_memdata),    // 10: Jump Memory (JM)
        .D(32'b0),          // 11: Unused
        .sel(pc_sel),
        .out(pc_in)
    ); //this mux selects the next PC value based on whether we are taking a branch or jump

    programCounter program_counter(
        .clock(clock),
        .reset(reset),
        .next_pc(pc_in),
        .pc(pc_out)
    );

    insMem instruction_mem(
        .clock(clock),
        .address(pc_out),
        .instruction(instr_if)
    );
    assign pc_plus_1 = pc_out + 32'd1;

    always @(posedge clock or posedge reset) begin
        if (reset) begin
            if_pc_for_instr <= 32'b0;
        end else begin
            if_pc_for_instr <= pc_out;
        end
    end

    IF_ID ifid_buf(
        .clock(clock), .reset(reset),
        .IF_PC1(if_pc_for_instr), .IF_Instruction(instr_if),
        .ID_PC1(id_pc1), .ID_Instruction(id_instr)
    );

    //ID STAGE
    control ctrl(
        .opcode(id_instr[31:28]), .clk(clock),
        .regwrt(regwrt), .memtoreg(memtoreg), .pctoreg(pctoreg), 
        .branch_neg(br_neg), .branch_zero(br_zero),
        .jumpmem(jumpmem), .memread(memread), .memwrt(memwrt), .alusrc(alusrc),
        .addv(addv),
        .aluop(aluop)
    );

    register rf(
        .clock(clock), .RegWrite(wb_regwrt),
        .rs(id_instr[21:16]), .rt(id_instr[15:10]), .rd(wb_rd), .addv_rd(id_instr[27:22]),
        .data_in(final_write_data), .rsout(rs_data), .rtout(rt_data), .rdout(rd_data)
    );

    assign imm_to_extend = (id_instr[31:28] == 4'b1111) ? id_instr[21:0] : {{6{id_instr[15]}}, id_instr[15:0]};
    sign_extender se(.in(imm_to_extend), .out(sign_ext_out));

    ID_EX idex_buf(
        .clock(clock), .reset(reset),
        .ID_RSData(rs_data), .ID_RTData(rt_data), .ID_SignExtend(sign_ext_out), .ID_PC(id_pc1), .ID_RDData(rd_data),
        .ID_RD(id_instr[27:22]), .ID_RSAddr(id_instr[21:16]), .ID_RTAddr(id_instr[15:10]),
        .ID_ALUOp(aluop), .ID_RegWrite(regwrt), .ID_MemRead(memread), .ID_MemWrite(memwrt),
        .ID_MemToReg(memtoreg), .ID_PCToReg(pctoreg), .ID_ALUSrc(alusrc), .ID_BranchNeg(br_neg), .ID_BranchZero(br_zero), .ID_JumpMem(jumpmem),
        .ID_is_addv(addv),
        .EX_RSData(ex_rsdata), .EX_RTData(ex_rtdata), .EX_SignExtend(ex_signext), .EX_PC(ex_pc), .EX_RDData(ex_rddata),
        .EX_RD(ex_rd), .EX_RSAddr(ex_rsaddr), .EX_RTAddr(ex_rtaddr),
        .EX_ALUOp(ex_aluop), .EX_RegWrite(ex_regwrt), .EX_MemRead(ex_memread), .EX_MemWrite(ex_memwrite),
        .EX_MemToReg(ex_memtoreg), .EX_PCToReg(ex_pctoreg), .EX_ALUSrc(ex_alusrc), .EX_BranchNeg(ex_br_neg), .EX_BranchZero(ex_br_zero), .EX_JumpMem(ex_jumpmem),
        .EX_is_addv(ex_is_addv)
    );

    // EX STAGE
    // Forwarding Unit
    // 00 means use normal ID/EX data
    // 10 means forward from EX/MEM
    // 01 means forward from MEM/WB
    assign forwardA =
        (mem_regwrt && ~mem_memtoreg && (mem_rd != 6'd0) && (mem_rd == ex_rsaddr)) ? 2'b10 :
        (wb_regwrt  && (wb_rd  != 6'd0) && (wb_rd  == ex_rsaddr)) ? 2'b01 :
        2'b00;

    assign forwardB =
        (mem_regwrt && ~mem_memtoreg && (mem_rd != 6'd0) && (mem_rd == ex_rtaddr)) ? 2'b10 :
        (wb_regwrt  && (wb_rd  != 6'd0) && (wb_rd  == ex_rtaddr)) ? 2'b01 :
        2'b00;

    assign fwd_a_data =
        (forwardA == 2'b10) ? mem_aluout :
        (forwardA == 2'b01) ? final_write_data :
        ex_rsdata;

    assign fwd_b_data =
        (forwardB == 2'b10) ? mem_aluout :
        (forwardB == 2'b01) ? final_write_data :
        ex_rtdata;

    // ALU Src B Mux: Select between RT data and Immediate
    mux alu_b_mux(
        .A(fwd_b_data),      // 00: RT Data
        .B(ex_signext),     // 01: Immediate
        .C(32'b0), .D(32'b0),
        .sel({1'b0, ex_alusrc}),
        .out(alu_b_in)
    );

    ALU main_alu(
        .A(fwd_a_data), .B(alu_b_in), 
        .add(ex_aluop == 4'b0100), .neg(ex_aluop == 4'b0110), .sub(ex_aluop == 4'b0111),
        .out(alu_result), .Z(alu_z), .N(alu_n)
    );

    EX_MEM exmem_buf(
        .clock(clock), .reset(reset),
        .EX_ALUOut(alu_result), .EX_RSData(fwd_a_data), .EX_RTData(fwd_b_data), .EX_SignExtend(ex_signext), .EX_PC(ex_pc), .EX_RDData(ex_rddata),
        .EX_RD(ex_rd),
        .EX_N(alu_n), .EX_Z(alu_z),
        .EX_MemRead(ex_memread), .EX_MemWrite(ex_memwrite), .EX_RegWrite(ex_regwrt),
        .EX_MemToReg(ex_memtoreg), .EX_PCToReg(ex_pctoreg), .EX_BranchNeg(ex_br_neg), .EX_BranchZero(ex_br_zero), .EX_JumpMem(ex_jumpmem),
        .EX_is_addv(ex_is_addv),
        .MEM_ALUOut(mem_aluout), .MEM_RSData(mem_rsdata), .MEM_RTData(mem_rtdata), .MEM_SignExtend(mem_signext), .MEM_PC(mem_pc), .MEM_RDData(mem_rddata), .MEM_RD(mem_rd),
        .MEM_N(mem_n), .MEM_Z(mem_z), .MEM_MemRead(mem_memread), .MEM_MemWrite(mem_memwrite), .MEM_RegWrite(mem_regwrt),
        .MEM_MemToReg(mem_memtoreg), .MEM_PCToReg(mem_pctoreg), .MEM_BranchNeg(mem_br_neg), .MEM_BranchZero(mem_br_zero), .MEM_JumpMem(mem_jumpmem),
        .MEM_is_addv(mem_is_addv)
    );

    //MEM STAGE
    assign mem_address = mem_is_addv ? mem_rtdata :
                         (mem_memread || mem_memwrite) ? mem_rsdata :
                         mem_aluout;

    dataMem d_mem(
        .clock(clock),
        .read(mem_memread),
        .write(mem_memwrite),
        .addv(mem_is_addv),
        .address(mem_address),
        .data_in(mem_rtdata),
        .addv_base_a(mem_rsdata),
        .addv_base_b(mem_rtdata),
        .addv_count(mem_rddata),
        .data_out(mem_data_out)
    );

    MEM_WB memwb_buf(
        .clock(clock), .reset(reset),
        .MEM_ALUOut(mem_aluout), .MEM_RSData(mem_rsdata), .MEM_MemData(mem_data_out), .MEM_SignExtend(mem_signext), .MEM_PC(mem_pc), .MEM_RD(mem_rd),
        .MEM_N(mem_n), .MEM_Z(mem_z), .MEM_BranchNeg(mem_br_neg), .MEM_BranchZero(mem_br_zero), .MEM_JumpMem(mem_jumpmem),
        .MEM_RegWrite(mem_regwrt), .MEM_MemToReg(mem_memtoreg), .MEM_PCToReg(mem_pctoreg), .MEM_is_addv(mem_is_addv),
        .WB_ALUOut(wb_aluout), .WB_RSData(wb_rsdata), .WB_MemData(wb_memdata), .WB_SignExtend(wb_signext), .WB_PC(wb_pc), .WB_RD(wb_rd),
        .WB_N(wb_n), .WB_Z(wb_z), .WB_BranchNeg(wb_br_neg), .WB_BranchZero(wb_br_zero), .WB_JumpMem(wb_jumpmem),
        .WB_RegWrite(wb_regwrt), .WB_MemToReg(wb_memtoreg), .WB_PCToReg(wb_pctoreg), .WB_is_addv(wb_is_addv)
    );

    // WB 
    // Write Back Mux
    assign wb_addv_data = 32'b0;
    assign wb_svpc_data = wb_pc + wb_signext;
    assign final_write_data = wb_normal_write_data;

    mux wb_mux(
        .A(wb_aluout),      // 00: ALU result
        .B(wb_memdata),     // 01: Memory data (LD)
        .C(wb_svpc_data),   // 10: PC value (SVPC)
        .D(32'b0),          // 11: Unused
        .sel({wb_pctoreg, wb_memtoreg}),
        .out(wb_normal_write_data)
    );

    assign flag_write = wb_regwrt & ~wb_memtoreg & ~wb_pctoreg & ~wb_is_addv;

    always @(posedge clock or posedge reset) begin
        if (reset) begin
            flag_n <= 1'b0;
            flag_z <= 1'b0;
        end else if (flag_write) begin
            flag_n <= wb_n;
            flag_z <= wb_z;
        end
    end

endmodule