module cla(A, B, c0, S, c32, P4, G4, ovf);
    input [31:0] A, B;
    input c0;
    output [31:0] S;
    output c32, P4, G4, ovf;

    wire c8x, c16x, c24x, ovf0x, ovf1x, ovf2x;
    wire c8, c16, c24, c32, 
         P0, G0, P1, G1, P2, G2, P3, G3;
    wire c8_a1, c16_a1, c16_a2, c24_a1, c24_a2, c24_a3, c32_a1, c32_a2, c32_a3, c32_a4;

    and c8_and1(c8_a1, c0, P0);
    or c8_or(c8, G0, c8_a1);

    and c16_and1(c16_a1, c0, P0, P1);
    and c16_and2(c16_a2, G0, P1);
    or c16_or(c16, G1, c16_a1, c16_a2);

    and c24_and1(c24_a1, c0, P0, P1, P2);
    and c24_and2(c24_a2, G0, P1, P2);
    and c24_and3(c24_a3, G1, P2);
    or c24_or(c24, G2, c24_a1, c24_a2, c24_a3);

    and c32_and1(c32_a1, c0, P0, P1, P2, P3);
    and c32_and2(c32_a2, G0, P1, P2, P3);
    and c32_and3(c32_a3, G1, P2, P3);
    and c32_and4(c32_a4, G2, P3);
    or c32_or(c32, G3, c32_a1, c32_a2, c32_a3, c32_a4);

    and P4_and(P4, P0, P1, P2, P3);
    or G4_or(G4, G3, c32_a2, c32_a3, c32_a4);

    cla_block cla0(A[7:0], B[7:0], c0, S[7:0], c8x, P0, G0, ovf0x);
    cla_block cla1(A[15:8], B[15:8], c8, S[15:8], c16x, P1, G1, ovf1x);
    cla_block cla2(A[23:16], B[23:16], c16, S[23:16], c24x, P2, G2, ovf2x);
    cla_block cla3(A[31:24], B[31:24], c24, S[31:24], c32, P3, G3, ovf);
    
endmodule