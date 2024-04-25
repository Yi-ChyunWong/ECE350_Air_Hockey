`timescale 1ns / 1ps
/**
 * 
 * READ THIS DESCRIPTION:
 *
 * This is the Wrapper module that will serve as the header file combining your processor, 
 * RegFile and Memory elements together.
 *
 * This file will be used to generate the bitstream to upload to the FPGA.
 * We have provided a sibling file, Wrapper_tb.v so that you can test your processor's functionality.
 * 
 * We will be using our own separate Wrapper_tb.v to test your code. You are allowed to make changes to the Wrapper files 
 * for your own individual testing, but we expect your final processor.v and memory modules to work with the 
 * provided Wrapper interface.
 * 
 * Refer to Lab 5 documents for detailed instructions on how to interface 
 * with the memory elements. Each imem and dmem modules will take 12-bit 
 * addresses and will allow for storing of 32-bit values at each address. 
 * Each memory module should receive a single clock. At which edges, is 
 * purely a design choice (and thereby up to you). 
 * 
 * You must change line 36 to add the memory file of the test you created using the assembler
 * For example, you would add sample inside of the quotes on line 38 after assembling sample.s
 *
 **/

module Wrapper (clock, reset, JA, JA_LED, JB, JC, JD);
	/*
	 * JA
	 * 0: P1 Goal; 1: P2 Goal
	 * 5: P1 Timer led; 6: P2 Timer led; 7: Game on LED
	 *
	 */

	/* 
	 * JB 
	 * 0: Deuce; 1: Special; 2: Reset; 3: Start 
	 * 4: P1 power up; 5: P2 power up
	 */

	input clock, reset;

	input [1:0] JA;
	output [2:0] JA_LED;
	input [5:0] JB;
	output [7:0] JC;
	output [4:0] JD;

	
	wire reset_actual;
	assign reset_actual = ~JB[2] | reset;
	
	wire rwe, mwe;
	wire[4:0] rd, rs1, rs2;
	wire[31:0] instAddr, instData, 
		rData, regA, regB,
		memAddr, memDataIn, memDataOut;
		
	// ADD YOUR MEMORY FILE HERE
	localparam INSTR_FILE = "test_special_mode";
	
	// Main Processing Unit
	processor CPU(.clock(clock), .reset(reset_actual), 
								
		// ROM
		.address_imem(instAddr), .q_imem(instData),
									
		// Regfile
		.ctrl_writeEnable(rwe),     .ctrl_writeReg(rd),
		.ctrl_readRegA(rs1),     .ctrl_readRegB(rs2), 
		.data_writeReg(rData), .data_readRegA(regA), .data_readRegB(regB),
									
		// RAM
		.wren(mwe), .address_dmem(memAddr), 
		.data(memDataIn), .q_dmem(memDataOut)); 
	
	// Instruction Memory (ROM)
	ROM #(.MEMFILE({INSTR_FILE, ".mem"}))
	InstMem(.clk(clock), 
		.addr(instAddr[11:0]), 
		.dataOut(instData));
	
	// Register File
	regfile RegisterFile(.clock(clock), 
		.ctrl_writeEnable(rwe), .ctrl_reset(reset_actual), 
		.ctrl_writeReg(rd),
		.ctrl_readRegA(rs1), .ctrl_readRegB(rs2), 
		.data_writeReg(rData), .data_readRegA(regA), .data_readRegB(regB), 
		.JD(JD), .JC(JC));
						
	wire ir_pulse_p1, ir_pulse_p2;
	ir_sensor_pulse ir_pulse_gen_1(ir_pulse_p1, JA[0], clock, 1'b1, reset_actual);
	ir_sensor_pulse ir_pulse_gen_2(ir_pulse_p2, JA[1], clock, 1'b1, reset_actual);


	wire start_game_pulse, p1_special_pulse, p2_special_pulse;
	multdiv_pulse start_game(start_game_pulse, ~JB[3], clock, 1'b1, reset_actual);
	multdiv_pulse p1_special(p1_special_pulse, ~JB[4], clock, 1'b1, reset_actual);
	multdiv_pulse p2_special(p2_special_pulse, ~JB[5], clock, 1'b1, reset_actual);
	
	wire p1_status, p2_status;
	// Processor Memory (RAM)
	RAM ProcMem(.clk(clock), 
		.wEn(mwe), 
		.addr(memAddr[11:0]), 
		.dataIn(memDataIn), 
		.dataOut(memDataOut),
		.reset(reset_actual),
		.ir_sensor_pulse_p1(ir_pulse_p1),
		.ir_sensor_pulse_p2(ir_pulse_p2),
		.deuce_mode(~JB[0]), .special_mode(~JB[1]),
		.p1_special_pulse(p1_special_pulse), 
		.p2_special_pulse(p2_special_pulse),
		.p1_timer_led(JA_LED[0]),
		.p2_timer_led(JA_LED[1]),
		.start_game_pulse(start_game_pulse),
		.game_on_led(JA_LED[2]));
endmodule
