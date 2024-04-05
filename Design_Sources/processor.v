/**
 * READ THIS DESCRIPTION!
 *
 * This is your processor module that will contain the bulk of your code submission. You are to implement
 * a 5-stage pipelined processor in this module, accounting for hazards and implementing bypasses as
 * necessary.
 *
 * Ultimately, your processor will be tested by a master skeleton, so the
 * testbench can see which controls signal you active when. Therefore, there needs to be a way to
 * "inject" imem, dmem, and regfile interfaces from some external controller module. The skeleton
 * file, Wrapper.v, acts as a small wrapper around your processor for this purpose. Refer to Wrapper.v
 * for more details.
 *
 * As a result, this module will NOT contain the RegFile nor the memory modules. Study the inputs 
 * very carefully - the RegFile-related I/Os are merely signals to be sent to the RegFile instantiated
 * in your Wrapper module. This is the same for your memory elements. 
 *
 *
 */
module processor(
    // Control signals
    clock,                          // I: The master clock
    reset,                          // I: A reset signal

    // Imem
    address_imem,                   // O: The address of the data to get from imem
    q_imem,                         // I: The data from imem

    // Dmem
    address_dmem,                   // O: The address of the data to get or put from/to dmem
    data,                           // O: The data to write to dmem
    wren,                           // O: Write enable for dmem
    q_dmem,                         // I: The data from dmem

    // Regfile
    ctrl_writeEnable,               // O: Write enable for RegFile
    ctrl_writeReg,                  // O: Register to write to in RegFile
    ctrl_readRegA,                  // O: Register to read from port A of RegFile
    ctrl_readRegB,                  // O: Register to read from port B of RegFile
    data_writeReg,                  // O: Data to write to for RegFile
    data_readRegA,                  // I: Data from port A of RegFile
    data_readRegB                   // I: Data from port B of RegFile
	 
	);

	// Control signals
	input clock, reset;
	
	// Imem
    output [31:0] address_imem;
	input [31:0] q_imem;

	// Dmem
	output [31:0] address_dmem, data;
	output wren;
	input [31:0] q_dmem;

	// Regfile
	output ctrl_writeEnable;
	output [4:0] ctrl_writeReg, ctrl_readRegA, ctrl_readRegB;
	output [31:0] data_writeReg;
	input [31:0] data_readRegA, data_readRegB;

	/* YOUR CODE STARTS HERE */

    wire not_clk;
    assign not_clk = ~clock;

    wire [4:0] rstatus;
    assign rstatus = 5'b11110;


    /* Programme Counter */
    wire [31:0] pc_out, pc_in, pc_add_1;
    wire pc_write_en, pc_clr;
	reg_32 programme_counter(pc_out, pc_in, not_clk, pc_write_en, pc_clr);

    // assign pc_write_en = 1'b1; //true when not stalling for multdiv // Todo: change this
    assign pc_clr = reset;

    assign address_imem = pc_out;
    pc_plus_1 pc_adder(pc_add_1, pc_out);

    /* 
     * End Programme Counter
     * Todo: add control for pc_in
     * check if pc uses not clock
     * check conditions for pc_write_en
     * check conditions for pc_clr
     */
     
    /* F/D Latch */
    wire [31:0] fd_pc_out, fd_pc_in;
    wire fd_pc_write_en, fd_pc_clr;

    reg_32 fd_latch_pc(fd_pc_out, fd_pc_in, not_clk, fd_pc_write_en, fd_pc_clr);
    assign fd_pc_in = pc_add_1;

    // Instruction Decoder FD
    wire [4:0] opcode_fd, rd_fd, rs_fd, rt_fd, shamt_fd, aluOp_fd;
    wire [1:0] zeroes_fd;
    wire [16:0] immed_fd;
    wire [26:0] target_fd;
    wire [21:0] zeroes_jii_fd;

    wire [31:0] fd_insn_out, fd_insn_in;
    wire fd_insn_clr, fd_insn_write_en;

    reg_32 fd_latch_insn(fd_insn_out, fd_insn_in, not_clk, fd_insn_write_en, fd_insn_clr);
    // assign fd_insn_in = q_imem;

    assign fd_insn_clr = reset;
    assign fd_pc_clr = reset;
    //Todo: change this according to multdiv
    // assign fd_insn_write_en = 1'b1;
    // assign fd_pc_write_en = 1'b1;

    insn_decoder decoder_fd(opcode_fd, rd_fd, rs_fd, rt_fd, shamt_fd, aluOp_fd, zeroes_fd, immed_fd, target_fd, zeroes_jii_fd, fd_insn_out);

    // RegFile
    wire read_from_rd_ops; // sw, bne, blt, jr
    wire read_from_rstat_ops; // bex
    wire [4:0] regB_check_rstat;

    assign read_from_rd_ops = ((opcode_fd == 5'b00111) | (opcode_fd == 5'b00010) | (opcode_fd == 5'b00110) | (opcode_fd == 5'b00100));
    assign read_from_rstat_ops = (opcode_fd == 5'b10110);
 
    assign ctrl_readRegA = rs_fd;

    assign regB_check_rstat = read_from_rstat_ops ? rstatus : rt_fd;
    assign ctrl_readRegB = read_from_rd_ops ? rd_fd : regB_check_rstat;

    /* 
     * End F/D Latch
     * Todo: check if decoder uses fd_insn_out
     * check fd_insn clock, write_en, clr
     * check fd_pc clock, write_en, clr
     * check if decoder should be built in or separate
     */

    /* D/X Latch */
    wire [31:0] dx_pc_out, dx_pc_in, dx_A_out, dx_A_in, dx_B_out, dx_B_in, dx_insn_out, dx_insn_in;
    wire dx_pc_write_en, dx_pc_clr, dx_A_write_en, dx_A_clr, dx_B_write_en, dx_B_clr, dx_insn_write_en, dx_insn_clr;

    assign dx_pc_clr = reset;
    assign dx_A_clr = reset;
    assign dx_B_clr = reset;
    assign dx_insn_clr = reset;

    //Todo: change according to multdiv
    // assign dx_pc_write_en = 1'b1;
    // assign dx_A_write_en = 1'b1;
    // assign dx_B_write_en = 1'b1;
    // assign dx_insn_write_en = 1'b1;

    reg_32 dx_latch_pc(dx_pc_out, dx_pc_in, not_clk, dx_pc_write_en, dx_pc_clr);
    assign dx_pc_in = fd_pc_out;

    reg_32 dx_latch_operandA(dx_A_out, dx_A_in, not_clk, dx_A_write_en, dx_A_clr);
    assign dx_A_in = data_readRegA;

    reg_32 dx_latch_operandB(dx_B_out, dx_B_in, not_clk, dx_B_write_en, dx_B_clr);
    assign dx_B_in = data_readRegB;

    reg_32 dx_latch_insn(dx_insn_out, dx_insn_in, not_clk, dx_insn_write_en, dx_insn_clr);
    // assign dx_insn_in = fd_insn_out;

    // Instruction Decoder DX
    wire [4:0] opcode_dx, rd_dx, rs_dx, rt_dx, shamt_dx, aluOp_dx;
    wire [1:0] zeroes_dx;
    wire [16:0] immed_dx;
    wire [26:0] target_dx;
    wire [21:0] zeroes_jii_dx;

    insn_decoder decoder_dx(opcode_dx, rd_dx, rs_dx, rt_dx, shamt_dx, aluOp_dx, zeroes_dx, immed_dx, target_dx, zeroes_jii_dx, dx_insn_out);

    /* Execute Stage */
    // ALU
    wire [31:0] sign_extd_immed_dx, aluOperandB, aluOperandB_check_branch, aluOperandA_preBypass, aluOperandA;
    wire [4:0] aluOp_adjusted, aluOp_check_add, add_aluOp, sub_aluOp;
    wire is_addi, is_branch, is_bne, is_blt, is_mem_op, use_add_op;

    assign add_aluOp = 5'b00000;
    assign sub_aluOp = 5'b00001;

    assign sign_extd_immed_dx = {{15{immed_dx[16]}}, immed_dx};

    assign is_mem_op = ((opcode_dx == 5'b00111) | (opcode_dx == 5'b01000));

    assign is_addi = (opcode_dx == 5'b00101);

    assign use_add_op = ((is_addi) | (is_mem_op));

    assign is_bne = (opcode_dx == 5'b00010);
    assign is_blt = (opcode_dx == 5'b00110);
    assign is_branch = (is_bne | is_blt);

    assign aluOp_check_add = use_add_op ? add_aluOp : aluOp_dx;
    assign aluOp_adjusted = is_branch ? sub_aluOp : aluOp_check_add;

    assign aluOperandA_preBypass = is_branch ? dx_B_out : dx_A_out;
    assign aluOperandB_check_branch = is_branch ? dx_A_out : dx_B_out;
    // assign aluOperandB_preBypass = use_add_op ? sign_extd_immed_dx : aluOperandB_check_branch;
    // Moved to bypass

    wire [31:0] alu_result;
    wire alu_isNotEq, alu_isLessThan, alu_ovf;
    // alu arithmetic_alu(aluOperandA, aluOperandB, aluOp_adjusted, shamt_dx, alu_result, alu_isNotEq, alu_isLessThan, alu_ovf);
    // Line moved to Bypass

    // Multdiv
    wire multdiv_ovf, is_mult, is_div, is_multdiv, ctrl_DIV, ctrl_MULT, multdiv_clk, multdiv_ready;
    wire [31:0] multdiv_res;

    wire mult_pulse_en, div_pulse_en;
    assign mult_pulse_en = 1'b1;
    assign div_pulse_en = 1'b1;  
    assign multdiv_clk = ~clock;  // variables above might need change
    
    assign is_mult = (({opcode_dx, aluOp_dx} == 10'b0000000110));
    assign is_div = (({opcode_dx, aluOp_dx} == 10'b0000000111));
    assign is_multdiv = ((is_mult) | (is_div));

    multdiv_pulse mult_pulse(ctrl_MULT, (is_mult & (~multdiv_ready)), multdiv_clk, mult_pulse_en, reset);
    multdiv_pulse div_pulse(ctrl_DIV, (is_div & (~multdiv_ready)), multdiv_clk, div_pulse_en, reset);

    // multdiv_pulse div_pulse(ctrl_DIV, (is_div), multdiv_clk, div_pulse_en, reset);


    // multdiv multdiv_unit(aluOperandA, aluOperandB, ctrl_MULT, ctrl_DIV, multdiv_clk, multdiv_res, multdiv_ovf, multdiv_ready);
    // Line moved to Bypass

    // // multdiv stalling
    // wire check_stalling_multdiv;
    // assign check_stalling_multdiv = ~((is_multdiv) & (~multdiv_ready));//stall: if is multdiv and results not ready, write_enable = 0

    // assign pc_write_en = check_stalling_multdiv;   // 1 is not stalling
    // assign fd_insn_write_en = check_stalling_multdiv;
    // assign fd_pc_write_en = check_stalling_multdiv;
    // assign dx_pc_write_en = check_stalling_multdiv;
    // assign dx_A_write_en = check_stalling_multdiv;
    // assign dx_B_write_en = check_stalling_multdiv;
    // assign dx_insn_write_en = check_stalling_multdiv;
    // stalling moved to bypass 


    // Check Exception
    wire add_ovf, addi_ovf, sub_ovf, mult_ovf, div_ovf, exception_raised;
    wire [31:0] exception_code, exp_check_add, exp_check_addi, exp_check_sub, exp_check_mult;
    
    assign add_ovf = (({opcode_dx, aluOp_dx} == 10'b0000000000) & alu_ovf);
    assign addi_ovf = ((opcode_dx == 5'b00101) & alu_ovf);
    assign sub_ovf = (({opcode_dx, aluOp_dx} == 10'b0000000001) & alu_ovf);
    assign mult_ovf = (is_mult & multdiv_ovf & multdiv_ready); // added in multdiv
    assign div_ovf = (is_div & multdiv_ovf & multdiv_ready); // added in multdiv

    assign exception_raised = (add_ovf | addi_ovf | sub_ovf | mult_ovf | div_ovf);

    assign exp_check_add = add_ovf ? 32'b1 : 32'b0;
    assign exp_check_addi = addi_ovf ? 32'b10 : exp_check_add;
    assign exp_check_sub = sub_ovf ? 32'b11 : exp_check_addi;
    assign exp_check_mult = mult_ovf ? 32'b100 : exp_check_sub;
    assign exception_code = div_ovf ? 32'b101 : exp_check_mult;

    wire [31:0] exception_insn_modified;
    assign exception_insn_modified = {5'b0, rstatus, 22'b0}; // set rd to rstatus

    // PC ALU
    wire [31:0] pc_alu_out;
    wire pc_alu_isNotEq, pc_alu_isLessThan, pc_alu_ovf;
    alu pc_alu (dx_pc_out, sign_extd_immed_dx, add_aluOp, 5'b0, pc_alu_out, pc_alu_isNotEq, pc_alu_isLessThan, pc_alu_ovf);

    // Branch Control
    wire take_branch_bne, take_branch_blt, take_branch, is_j, is_jal_dx, is_jr, bex_branch, rstatus_not_zero, use_target_for_pc;
    wire [31:0] pc_destination, extd_target_dx, pc_rd_value, pc_check_rd, pc_check_branch;
    
    assign take_branch_bne = (is_bne & alu_isNotEq);
    assign take_branch_blt = (is_blt & alu_isLessThan);
    assign take_branch = (take_branch_blt | take_branch_bne);

    assign is_j = (opcode_dx == 5'b00001);
    assign is_jal_dx = (opcode_dx == 5'b00011);
    // assign rstatus_not_zero = (|dx_B_out); // move to bypass
    assign bex_branch = ((opcode_dx == 5'b10110) & rstatus_not_zero);
    assign use_target_for_pc = ((is_j) | (is_jal_dx) | (bex_branch));

    assign is_jr = (opcode_dx == 5'b00100);

    // assign pc_rd_value = dx_B_out; // move to bypass
    assign extd_target_dx = {5'b00000, target_dx};
    
    assign pc_check_rd = is_jr ? pc_rd_value : pc_add_1;
    assign pc_check_branch = take_branch ? pc_alu_out : pc_check_rd;
    assign pc_destination = use_target_for_pc ? extd_target_dx : pc_check_branch;
    
    assign pc_in = pc_destination;

    // Flushing if PC != PC + 1
    wire pc_not_plus_1;
    assign pc_not_plus_1 = ((use_target_for_pc) | (is_jr) | (take_branch));

    assign fd_insn_in = pc_not_plus_1 ? 32'b0 : q_imem;
    // assign dx_insn_in = pc_not_plus_1 ? 32'b0 : fd_insn_out;
    // moved to bypass

    // return signals to X/M latch
    wire [31:0] send_to_xm_res, send_xm_check_exp, send_to_xm_insn, send_to_xm_check_multdiv;

    assign send_to_xm_check_multdiv = is_multdiv ? multdiv_res : alu_result;     // new added for multdiv

    assign send_xm_check_exp = exception_raised ? exception_code : send_to_xm_check_multdiv;
    assign send_to_xm_res = is_jal_dx ? dx_pc_out : send_xm_check_exp;

    assign send_to_xm_insn = exception_raised ? exception_insn_modified : dx_insn_out;

    /*
     * End D/X Latch
     * Check latch register enable, clocks, clear
     * Remember to connect output later
     * Implement the multiplier
     */
    
    /* X/M Latch */
    wire [31:0] xm_res_in, xm_res_out, xm_data_in, xm_data_out, xm_insn_in, xm_insn_out;
    wire xm_res_write_en, xm_res_clr, xm_data_write_en, xm_data_clr, xm_insn_write_en, xm_insn_clr;

    assign xm_res_clr = reset;
    assign xm_data_clr = reset;
    assign xm_insn_clr = reset;

    // // Todo: Change according to multdiv | new change: moved to bypassing
    // assign xm_res_write_en = 1'b1;
    // assign xm_data_write_en = 1'b1;
    // assign xm_insn_write_en = 1'b1;

    reg_32 xm_latch_alu_res(xm_res_out, xm_res_in, not_clk, xm_res_write_en, xm_res_clr);
    assign xm_res_in = send_to_xm_res;

    reg_32 xm_latch_data(xm_data_out, xm_data_in, not_clk, xm_data_write_en, xm_data_clr);
    // assign xm_data_in = dx_B_out; // move to bypass

    reg_32 xm_latch_insn(xm_insn_out, xm_insn_in, not_clk, xm_insn_write_en, xm_insn_clr);
    assign xm_insn_in = send_to_xm_insn;

    // Instruction Decoder XM
    wire [4:0] opcode_xm, rd_xm, rs_xm, rt_xm, shamt_xm, aluOp_xm;
    wire [1:0] zeroes_xm;
    wire [16:0] immed_xm;
    wire [26:0] target_xm;
    wire [21:0] zeroes_jii_xm;

    insn_decoder decoder_xm(opcode_xm, rd_xm, rs_xm, rt_xm, shamt_xm, aluOp_xm, zeroes_xm, immed_xm, target_xm, zeroes_jii_xm, xm_insn_out);

    /* Memory Stage */
    wire is_sw;
    assign is_sw = (opcode_xm == 5'b00111);

    assign address_dmem = xm_res_out;

    // This line is moved to the WM bypass
    // assign data = xm_data_out; // data to write to ram (word to be stored)
    assign wren = is_sw; // ram wren (when storing)

    /*
     * End X/M Latch
     * Check latch write enable, clock, clear
     */

    /* M/W Latch */
    wire [31:0] mw_res_out, mw_res_in, mw_data_out, mw_data_in, mw_insn_out, mw_insn_in;
    wire mw_res_write_en, mw_res_clr, mw_data_write_en, mw_data_clr, mw_insn_write_en, mw_insn_clr;

    // Moved to bypass
    // assign mw_res_write_en = 1'b1;
    // assign mw_data_write_en = 1'b1;
    // assign mw_insn_write_en = 1'b1;

    assign mw_res_clr = reset;
    assign mw_data_clr = reset;
    assign mw_insn_clr = reset;

    reg_32 mw_latch_res(mw_res_out, mw_res_in, not_clk, mw_res_write_en, mw_res_clr);
    assign mw_res_in = xm_res_out;

    reg_32 mw_latch_data(mw_data_out, mw_data_in, not_clk, mw_data_write_en, mw_data_clr);
    assign mw_data_in = q_dmem;

    reg_32 mw_latch_insn(mw_insn_out, mw_insn_in, not_clk, mw_insn_write_en, mw_insn_clr);
    assign mw_insn_in = xm_insn_out;

    // Instruction Decoder MW
    wire [4:0] opcode_mw, rd_mw, rs_mw, rt_mw, shamt_mw, aluOp_mw;
    wire [1:0] zeroes_mw;
    wire [16:0] immed_mw;
    wire [26:0] target_mw;
    wire [21:0] zeroes_jii_mw;

    insn_decoder decoder_mw(opcode_mw, rd_mw, rs_mw, rt_mw, shamt_mw, aluOp_mw, zeroes_mw, immed_mw, target_mw, zeroes_jii_mw, mw_insn_out);
    
    wire is_lw, is_setx, is_jal_mw;
    assign is_lw = (opcode_mw == 5'b01000);
    assign is_setx = (opcode_mw == 5'b10101);
    assign is_jal_mw = (opcode_mw == 5'b00011);

    wire writeReg_ops; // aluOPs, addi, lw, jal, setx
    assign writeReg_ops = ((opcode_mw == 5'b00000) | (opcode_mw == 5'b00101) | (is_lw) | (is_jal_mw) | (is_setx)); 

    wire [4:0] write_which_reg_check_jal;

    assign write_which_reg_check_jal = is_jal_mw ? 5'b11111 : rd_mw;
    assign ctrl_writeReg = is_setx ? 5'b11110 : write_which_reg_check_jal;
    
    wire [31:0] data_writeReg_check_lw, extd_target_mw, data_writeReg_check_all;
    assign extd_target_mw = {5'b00000, target_mw};
    assign data_writeReg_check_lw = is_lw ? mw_data_out : mw_res_out;
    assign data_writeReg_check_all = is_setx ? extd_target_mw : data_writeReg_check_lw;

    assign data_writeReg = data_writeReg_check_all;
    assign ctrl_writeEnable = writeReg_ops;

    /*
     * End M/W Latch
     * Check latch write enable, clock, clear
     */

    /* WM Bypass
     * If load a word to reg A, then want to store word from reg A,
     * can use WM bypass.
     */

    wire lw_then_sw;
    assign lw_then_sw = ((is_lw) & (is_sw) & ((rd_xm) == (rd_mw))); // is_lw for mw, is_sw for xm
    assign data = lw_then_sw ? data_writeReg_check_all : xm_data_out;

    /* MX Bypass Input A */
    wire is_aluOps_xm, is_jal_xm, is_setx_xm, is_lw_xm;
    assign is_aluOps_xm = (((opcode_xm == 5'b00000) | (opcode_xm == 5'b00101)));
    assign is_jal_xm = (opcode_xm == 5'b00011);
    assign is_setx_xm = (opcode_xm == 5'b10101);
    // assign is_lw_xm = (opcode_xm == 5'b01000);
    
    wire second_readInputA_rs, second_readInputA_rd;
    assign second_readInputA_rs = ((opcode_dx == 5'b00000) | (opcode_dx == 5'b00111) | (opcode_dx == 5'b01000)) | ((opcode_dx == 5'b00101)); // alu Ops, sw, lw
    assign second_readInputA_rd = ((opcode_dx == 5'b00010) | (opcode_dx == 5'b00110)); // bne, blt

    wire use_bypass_for_aluA_mx;
    assign use_bypass_for_aluA_mx = ((is_aluOps_xm) & (second_readInputA_rs) & (rs_dx != 5'b0) & (rd_xm != 5'b0) & (rd_xm == rs_dx)) 
        | ((is_jal_xm) & (second_readInputA_rs) & (rs_dx == 5'b11111)) 
        | ((is_setx_xm) & (second_readInputA_rs) & (rs_dx == 5'b11110))

        | ((is_aluOps_xm) & (second_readInputA_rd) & (rd_dx != 5'b0) & (rd_xm != 5'b0) & (rd_xm == rd_dx))
        | ((is_jal_xm) & (second_readInputA_rd) & (rd_dx == 5'b11111))
        | ((is_setx_xm) & (second_readInputA_rd) & (rd_dx == 5'b11110));

    /* WX Bypass Input A */
    wire is_aluOps_mw, is_setx_mw, is_lw_mw;
    assign is_aluOps_mw = (((opcode_mw == 5'b00000) | (opcode_mw == 5'b00101)));
    assign is_setx_mw = (opcode_mw == 5'b10101);
    assign is_lw_mw = (opcode_mw == 5'b01000);

    wire use_bypass_for_aluA_wx;
    assign use_bypass_for_aluA_wx = ((is_aluOps_mw) & (second_readInputA_rs) & (rs_dx != 5'b0) & (rd_mw != 5'b0) & (rs_dx == rd_mw))
        | ((is_jal_mw) & (second_readInputA_rs) & (rs_dx == 5'b11111))
        | ((is_setx_mw) & (second_readInputA_rs) & (rs_dx == 5'b11110))
        | ((is_lw_mw) & (second_readInputA_rs) & (rs_dx != 5'b0) & (rd_mw != 5'b0) & (rs_dx == rd_mw))

        | ((is_aluOps_mw) & (second_readInputA_rd) & (rd_dx != 5'b0) & (rd_mw != 5'b0) & (rd_dx == rd_mw))
        | ((is_jal_mw) & (second_readInputA_rd) & (rd_dx == 5'b11111))
        | ((is_setx_mw) & (second_readInputA_rd) & (rd_dx == 5'b11110))
        | ((is_lw_mw) & (second_readInputA_rs) & (rd_dx != 5'b0) & (rd_mw != 5'b0) & (rd_dx == rd_mw));

    /* MX Bypass Input B */
    wire second_readInputB_rt, second_readInputB_rs, second_readInputB_rd, second_readInputB_rstat;
    assign second_readInputB_rt = ({opcode_dx, aluOp_dx} == 10'b0) | ({opcode_dx, aluOp_dx} == 10'b1) | ({opcode_dx, aluOp_dx} == 10'b10) | ({opcode_dx, aluOp_dx} == 10'b11) | ({opcode_dx, aluOp_dx} == 10'b110) | ({opcode_dx, aluOp_dx} == 10'b111);
    // rt: add, sub, and, or, mul, div

    assign second_readInputB_rs = ((opcode_dx == 5'b00010) | (opcode_dx == 5'b00110)); // rs: bne, blt
    assign second_readInputB_rd = ((opcode_dx == 5'b100) | (opcode_dx == 5'b111)); // rd: jr, sw
    assign second_readInputB_rstat = (opcode_dx == 5'b10110); // rstat: bex

    wire use_bypass_for_aluB_mx;
    assign use_bypass_for_aluB_mx =
          ((is_aluOps_xm) & (second_readInputB_rt) & (rt_dx != 5'b0) & (rd_xm != 5'b0) & (rd_xm == rt_dx))
        | ((is_jal_xm) & (second_readInputB_rt) & (rt_dx == 5'b11111))
        | ((is_setx_xm) & (second_readInputB_rt) & (rt_dx == 5'b11110))

        | ((is_aluOps_xm) & (second_readInputB_rs) & (rs_dx != 5'b0) & (rd_xm != 5'b0) & (rd_xm == rs_dx)) 
        | ((is_jal_xm) & (second_readInputB_rs) & (rs_dx == 5'b11111)) 
        | ((is_setx_xm) & (second_readInputB_rs) & (rs_dx == 5'b11110)) 

        | ((is_aluOps_xm) & (second_readInputB_rd) & (rd_dx != 5'b0) & (rd_xm != 5'b0) & (rd_xm == rd_dx)) 
        | ((is_jal_xm) & (second_readInputB_rd) & (rd_dx == 5'b11111))
        | ((is_setx_xm) & (second_readInputB_rd) & (rd_dx == 5'b11110))
        
        | ((is_aluOps_xm) & (second_readInputB_rstat) & (rd_xm == 5'b11110)) 
        | ((is_setx_xm) & (second_readInputB_rstat));

    // Might want to try for WX Bypass B to not include sw bypass to

    /* WX Bypass Input B */
    wire use_bypass_for_aluB_wx;
    assign use_bypass_for_aluB_wx = 
          ((is_aluOps_mw) & (second_readInputB_rt) & (rt_dx != 5'b0) & (rd_xm != 5'b0) & (rd_mw == rt_dx))
        | ((is_jal_mw) & (second_readInputB_rt) & (rt_dx == 5'b11111))
        | ((is_setx_mw) & (second_readInputB_rt) & (rt_dx == 5'b11110))
        | ((is_lw_mw) & (second_readInputB_rt) & (rt_dx != 5'b0) & (rd_mw != 5'b0) & (rt_dx == rd_mw))

        | ((is_aluOps_mw) & (second_readInputB_rs) & (rs_dx != 5'b0) & (rd_xm != 5'b0) & (rd_mw == rs_dx))
        | ((is_jal_mw) & (second_readInputB_rs) & (rs_dx == 5'b11111))
        | ((is_setx_mw) & (second_readInputB_rs) & (rs_dx == 5'b11110))
        | ((is_lw_mw) & (second_readInputB_rs) & (rs_dx != 5'b0) & (rd_mw != 5'b0) & (rs_dx == rd_mw))

        | ((is_aluOps_mw) & (second_readInputB_rd) & (rd_dx != 5'b0) & (rd_xm != 5'b0) & (rd_mw == rd_dx))
        | ((is_jal_mw) & (second_readInputB_rd) & (rd_dx == 5'b11111))
        | ((is_setx_mw) & (second_readInputB_rd) & (rd_dx == 5'b11110))
        | ((is_lw_mw) & (second_readInputB_rd) & (rd_dx != 5'b0) & (rd_mw != 5'b0) & (rd_dx == rd_mw))
        
        | ((is_aluOps_mw) & (second_readInputB_rstat) & (rd_mw == 5'b11110))
        | ((is_setx_mw) & (second_readInputB_rstat))
        | ((is_lw_mw) & (second_readInputB_rstat) & (rd_mw == 5'b11110));

    /* Getting Data MX Bypass */
    wire [31:0] bypass_input_mx, extd_target_xm;
    assign extd_target_xm = {5'b00000, target_xm};
    assign bypass_input_mx = is_setx_xm ? extd_target_xm : xm_res_out;
    
    /* Getting Data WX Bypass */
    wire [31:0] bypass_input_wx;
    assign bypass_input_wx = data_writeReg_check_all;

    /* Set Muxes for Bypass A */
    wire [31:0] aluOperandA_check_wx;
    assign aluOperandA_check_wx = use_bypass_for_aluA_wx ? bypass_input_wx : aluOperandA_preBypass;
    assign aluOperandA = use_bypass_for_aluA_mx ? bypass_input_mx : aluOperandA_check_wx;

    /* Set Muxes for Bypass B */
    wire [31:0] aluOperandB_check_wx, aluOperandB_check_mx, dx_B_out_bypass;
    assign aluOperandB_check_wx = use_bypass_for_aluB_wx ? bypass_input_wx : aluOperandB_check_branch;
    assign aluOperandB_check_mx = use_bypass_for_aluB_mx ? bypass_input_mx : aluOperandB_check_wx;
    assign aluOperandB = use_add_op ? sign_extd_immed_dx : aluOperandB_check_mx;

    assign dx_B_out_bypass = aluOperandB_check_mx;

    assign rstatus_not_zero = (|dx_B_out_bypass);
    assign pc_rd_value = dx_B_out_bypass;
    assign xm_data_in = dx_B_out_bypass;


    alu arithmetic_alu(aluOperandA, aluOperandB, aluOp_adjusted, shamt_dx, alu_result, alu_isNotEq, alu_isLessThan, alu_ovf);

    multdiv multdiv_unit(aluOperandA, aluOperandB, (ctrl_MULT | reset), (ctrl_DIV | reset), multdiv_clk, multdiv_res, multdiv_ovf, multdiv_ready);

    /* Stalling */
    // multdiv stalling
    wire check_stalling_multdiv;
    assign check_stalling_multdiv = ~((is_multdiv) & (~multdiv_ready));//stall: if is multdiv and results not ready, write_enable = 0

    wire is_read_rs_op_fd, is_read_rt_op_fd, is_read_rd_op_fd, is_read_rstat_op_fd;

    assign is_read_rs_op_fd = // rs:  alu Ops, addi, sw, lw, bne, blt
    ((opcode_fd == 5'b0) | (opcode_fd == 5'b101) | (opcode_fd == 5'b111) | (opcode_fd == 5'b1000) | (opcode_fd == 5'b10) | (opcode_fd == 5'b110));

    assign is_read_rd_op_fd = // rd: bne, blt, jr
    ((opcode_fd == 5'b10) | (opcode_fd == 5'b110) | (opcode_fd == 5'b100));

    assign is_read_rt_op_fd =     // rt: add, sub, and, or, mul, div
    ({opcode_fd, aluOp_fd} == 10'b0) | ({opcode_fd, aluOp_fd} == 10'b1) | ({opcode_fd, aluOp_fd} == 10'b10) | ({opcode_fd, aluOp_fd} == 10'b11) | ({opcode_fd, aluOp_fd} == 10'b110) | ({opcode_fd, aluOp_fd} == 10'b111);

    assign is_read_rstat_op_fd = (opcode_fd == 5'b10110);

    wire check_stalling_lw;
    assign check_stalling_lw = ~((opcode_dx == 5'b01000) & (rd_dx != 5'b0) 
    & (((is_read_rs_op_fd) & (rs_fd != 5'b0) & (rs_fd == rd_dx))
    |  ((is_read_rd_op_fd) & (rd_fd != 5'b0) & (rd_fd == rd_dx))
    |  ((is_read_rt_op_fd) & (rt_fd != 5'b0) & (rt_fd == rd_dx))
    |  ((is_read_rstat_op_fd) & (rd_dx == 5'b11110))));
    // If this is 0, it stalls

    assign pc_write_en = check_stalling_multdiv & check_stalling_lw;   // 1 is not stalling
    assign fd_insn_write_en = check_stalling_multdiv & check_stalling_lw;
    assign fd_pc_write_en = check_stalling_multdiv & check_stalling_lw;
    assign dx_pc_write_en = check_stalling_multdiv;
    assign dx_A_write_en = check_stalling_multdiv;
    assign dx_B_write_en = check_stalling_multdiv;
    assign dx_insn_write_en = check_stalling_multdiv;

    assign xm_res_write_en = check_stalling_multdiv;
    assign xm_data_write_en = check_stalling_multdiv;
    assign xm_insn_write_en = check_stalling_multdiv;

    assign mw_res_write_en = check_stalling_multdiv;
    assign mw_data_write_en = check_stalling_multdiv;
    assign mw_insn_write_en = check_stalling_multdiv;

    // Flushing for lw data hazard
    assign dx_insn_in = ((pc_not_plus_1) | (~(check_stalling_lw))) ? 32'b0 : fd_insn_out;

	/* END CODE */

endmodule