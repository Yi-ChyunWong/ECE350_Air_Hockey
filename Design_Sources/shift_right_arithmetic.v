module shift_right_arithmetic(A, shamt, out);
    input [31:0] A;
    input [4:0] shamt;
    output [31:0] out;

    wire [31:0] B, C, D, E;
    wire MSB;

    assign MSB = A[31];

    genvar i;

    // s4

    generate
        for (i = 0; i < 16; i = i + 1) begin : gen_s4_assignment
            assign B[i] = shamt[4] ? A[i + 16] : A[i];
        end
    endgenerate

    generate
        for (i = 16; i < 32; i = i + 1) begin : gen_s4_MSB_assignment
            assign B[i] = shamt[4] ? MSB : A[i];
        end
    endgenerate

    // s3

    generate
        for (i = 0; i < 24; i = i + 1) begin : gen_s3_assignment
            assign C[i] = shamt[3] ? B[i + 8] : B[i];
        end
    endgenerate

    generate
        for (i = 24; i < 32; i = i + 1) begin : gen_s3_MSB_assignment
            assign C[i] = shamt[3] ? MSB : B[i];
        end
    endgenerate

    // s2

    generate
        for (i = 0; i < 28; i = i + 1) begin : gen_s2_assignment
            assign D[i] = shamt[2] ? C[i + 4] : C[i];
        end
    endgenerate

    generate
        for (i = 28; i < 32; i = i + 1) begin : gen_s2_MSB_assignment
            assign D[i] = shamt[2] ? MSB : C[i];
        end
    endgenerate

    // s1

    generate
        for (i = 0; i < 30; i = i + 1) begin : gen_s1_assignment
            assign E[i] = shamt[1] ? D[i + 2] : D[i];
        end
    endgenerate

    generate
        for (i = 30; i < 32; i = i + 1) begin : gen_s1_MSB_assignment
            assign E[i] = shamt[1] ? MSB : D[i];
        end
    endgenerate

    // s0

    generate
        for (i = 0; i < 31; i = i + 1) begin : gen_s0_assignment
            assign out[i] = shamt[0] ? E[i + 1] : E[i];
        end
    endgenerate

    assign out[31] = shamt[0] ? MSB : E[31];

endmodule