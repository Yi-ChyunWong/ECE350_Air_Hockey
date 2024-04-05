module shift_left_logical(A, shamt, out);
    input [31:0] A;
    input [4:0] shamt;
    output [31:0] out;

    wire [31:0] B, C, D, E;


    genvar i;
    // s4

    generate
        for (i = 0; i < 16; i = i + 1) begin : gen_s4_zeros_assignment
            assign B[i] = shamt[4] ? 1'b0 : A[i];
        end
    endgenerate

    generate
        for (i = 16; i < 32; i = i + 1) begin : gen_s4_assignment
            assign B[i] = shamt[4] ? A[i - 16] : A[i];
        end
    endgenerate

    // s3

    generate
        for (i = 0; i < 8; i = i + 1) begin : gen_s3_zeros_assignment
            assign C[i] = shamt[3] ? 1'b0 : B[i];
        end
    endgenerate

    generate
        for (i = 8; i < 32; i = i + 1) begin : gen_s3_assignment
            assign C[i] = shamt[3] ? B[i - 8] : B[i];
        end
    endgenerate

    // s2

    generate
        for (i = 0; i < 4; i = i + 1) begin : gen_s2_zeros_assignment
            assign D[i] = shamt[2] ? 1'b0 : C[i];
        end
    endgenerate

    generate
        for (i = 4; i < 32; i = i + 1) begin : gen_s2_assignment
            assign D[i] = shamt[2] ? C[i - 4] : C[i];
        end
    endgenerate

    // s1

    generate
        for (i = 0; i < 2; i = i + 1) begin : gen_s1_zeros_assignment
            assign E[i] = shamt[1] ? 1'b0 : D[i];
        end
    endgenerate

    generate
        for (i = 2; i < 32; i = i + 1) begin : gen_s1_assignment
            assign E[i] = shamt[1] ? D[i - 2] : D[i];
        end
    endgenerate

    // s0

    assign out[0] = shamt[0] ? 1'b0 : E[0];

    generate
        for (i = 1; i < 32; i = i + 1) begin : gen_s0_assignment
            assign out[i] = shamt[0] ? E[i - 1] : E[i];
        end
    endgenerate


endmodule