module bitwise_or_32(A, B, A_or_B);
    input [31:0] A, B;
    output [31:0] A_or_B;

    or AB0(A_or_B[0], A[0], B[0]);
    or AB1(A_or_B[1], A[1], B[1]);
    or AB2(A_or_B[2], A[2], B[2]);
    or AB3(A_or_B[3], A[3], B[3]);
    or AB4(A_or_B[4], A[4], B[4]);
    or AB5(A_or_B[5], A[5], B[5]);
    or AB6(A_or_B[6], A[6], B[6]);
    or AB7(A_or_B[7], A[7], B[7]);
    or AB8(A_or_B[8], A[8], B[8]);
    or AB9(A_or_B[9], A[9], B[9]);
    or AB10(A_or_B[10], A[10], B[10]);
    or AB11(A_or_B[11], A[11], B[11]);
    or AB12(A_or_B[12], A[12], B[12]);
    or AB13(A_or_B[13], A[13], B[13]);
    or AB14(A_or_B[14], A[14], B[14]);
    or AB15(A_or_B[15], A[15], B[15]);
    or AB16(A_or_B[16], A[16], B[16]);
    or AB17(A_or_B[17], A[17], B[17]);
    or AB18(A_or_B[18], A[18], B[18]);
    or AB19(A_or_B[19], A[19], B[19]);
    or AB20(A_or_B[20], A[20], B[20]);
    or AB21(A_or_B[21], A[21], B[21]);
    or AB22(A_or_B[22], A[22], B[22]);
    or AB23(A_or_B[23], A[23], B[23]);
    or AB24(A_or_B[24], A[24], B[24]);
    or AB25(A_or_B[25], A[25], B[25]);
    or AB26(A_or_B[26], A[26], B[26]);
    or AB27(A_or_B[27], A[27], B[27]);
    or AB28(A_or_B[28], A[28], B[28]);
    or AB29(A_or_B[29], A[29], B[29]);
    or AB30(A_or_B[30], A[30], B[30]);
    or AB31(A_or_B[31], A[31], B[31]);

endmodule