module insn_decoder(opcode, rd, rs, rt, shamt, aluOp, zeroes, immed, target, zeroes_jii, insn);
    output [4:0] opcode, rd, rs, rt, shamt, aluOp;
    output [1:0] zeroes;
    output [16:0] immed;
    output [26:0] target;
    output [21:0] zeroes_jii;
    input [31:0] insn;

    assign opcode = insn[31:27];
    assign rd = insn[26:22];
    assign rs = insn[21:17];
    assign rt = insn[16:12];
    assign shamt = insn[11:7];
    assign aluOp = insn[6:2];
    assign zeroes = insn[1:0];

    assign immed = insn[16:0];
    assign target = insn[26:0];

    assign zeroes_jii = insn[21:0];

endmodule