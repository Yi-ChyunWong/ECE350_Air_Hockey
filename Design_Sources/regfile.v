module regfile (
	clock,
	ctrl_writeEnable, ctrl_reset, ctrl_writeReg,
	ctrl_readRegA, ctrl_readRegB, data_writeReg,
	data_readRegA, data_readRegB, LED15, LED14, LED12,
	JD, JC
);

	input clock, ctrl_writeEnable, ctrl_reset;
	input [4:0] ctrl_writeReg, ctrl_readRegA, ctrl_readRegB;
	input [31:0] data_writeReg;

	output [31:0] data_readRegA, data_readRegB;
	output LED15, LED14, LED12;
	
	output [6:0] JD;
	output reg [3:0] JC;

	// add your code here

	// Source register signals
	wire [31:0] rs_A, rs_B;

	// Write register signals
	wire [31:0] rw;

	// Decoder for ReadRegA
	assign rs_A = 1'b1 << ctrl_readRegA;
	
	// Decoder for ReadRegB
	assign rs_B = 1'b1 << ctrl_readRegB;

	// Decoder for WriteReg
	assign rw = ctrl_writeEnable << ctrl_writeReg;
	
	// Register 0
	assign data_readRegA = rs_A[0] ? 32'b0 : 32'bz;
	assign data_readRegB = rs_B[0] ? 32'b0 : 32'bz;
	
    wire [3:0] score_p1, p1_d1, p1_d0;
    reg [3:0] p1_display;

	// Register 1 to 31
	genvar i;
	generate
		for (i = 1; i < 32; i = i + 1) begin : gen_reg_1_to_31
			wire [31:0] Reg_Data;

			reg_32 reg_32_bit(Reg_Data, data_writeReg, clock, rw[i], ctrl_reset);

			assign data_readRegA = rs_A[i] ? Reg_Data : 32'bz;
			assign data_readRegB = rs_B[i] ? Reg_Data : 32'bz;
			
			assign LED15 = (i == 1) ? Reg_Data[1] : 1'bz;
            assign LED14 = (i == 1) ? Reg_Data[0] : 1'bz;
            
            assign score_p1 = (i == 1) ? Reg_Data[3:0] : 4'bz;
            
            assign LED12 = (i == 4) ? Reg_Data[0] : 1'bz;

		end
	endgenerate
	
	integer clock_div_param = 8;
	reg [12:0] counter = 0;
	reg clock_divider;
	always @(posedge clock) begin
	   if(!counter[clock_div_param]) begin
	       counter <= counter + 1;
       end else begin
           counter <= 1;
           clock_divider <= ~clock_divider;
       end
    end
	
	reg seg_disp = 1'b0;
	always @(posedge clock_divider) begin
	   seg_disp <= ~seg_disp;
    end
    
    double_digit_converter ddc(p1_d1, p1_d0, score_p1);
        
    always @(seg_disp) begin
        if (seg_disp == 1'b1) begin
            JC <= 4'b1110;
            p1_display <= p1_d0;
        end else begin
            JC <= 4'b1101;
            p1_display <= p1_d1;
        end
    end  
   	
	seven_segment_decoder ssd(JD, p1_display);
	
	
endmodule
