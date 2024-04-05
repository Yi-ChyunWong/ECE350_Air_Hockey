module cla_block(A, B, c0, s, c8, P, G, ovf);
    input [7:0] A, B;
    input c0;
    output [7:0] s;
    output c8, P, G, ovf;

    wire p0, g0, xp0, c1_a1, c1, 
    p1, g1, xp1, c2_a1, c2_a2, c2, 
    p2, g2, xp2, c3_a1, c3_a2, c3_a3, c3,
    p3, g3, xp3, c4_a1, c4_a2, c4_a3, c4_a4, c4,
    p4, g4, xp4, c5_a1, c5_a2, c5_a3, c5_a4, c5_a5, c5,
    p5, g5, xp5, c6_a1, c6_a2, c6_a3, c6_a4, c6_a5, c6_a6, c6,
    p6, g6, xp6, c7_a1, c7_a2, c7_a3, c7_a4, c7_a5, c7_a6, c7_a7, c7,
    p7, g7, xp7, c8_a1, c8_a2, c8_a3, c8_a4, c8_a5, c8_a6, c8_a7, c8_a8;

    // Cell 0
    or p0_or(p0, A[0], B[0]);
    and g0_and(g0, A[0], B[0]);
    xor xp0_xor(xp0, A[0], B[0]);

    and c1_and1(c1_a1, c0, p0);
    or c1_or(c1, g0, c1_a1);
    xor s0_xor(s[0], c0, xp0);

    // Cell 1
    or p1_or(p1, A[1], B[1]);
    and g1_and(g1, A[1], B[1]);
    xor xp1_xor(xp1, A[1], B[1]);

    and c2_and1(c2_a1, c0, p0, p1);
    and c2_and2(c2_a2, g0, p1);
    or c2_or(c2, g1, c2_a1, c2_a2);
    xor s1_xor(s[1], c1, xp1);

    // Cell 2
    or p2_or(p2, A[2], B[2]);
    and g2_and(g2, A[2], B[2]);
    xor xp2_xor(xp2, A[2], B[2]);

    and c3_and1(c3_a1, c0, p0, p1, p2);
    and c3_and2(c3_a2, g0, p1, p2);
    and c3_and3(c3_a3, g1, p2);
    or c3_or(c3, g2, c3_a1, c3_a2, c3_a3);
    xor s2_xor(s[2], c2, xp2);

    // Cell 3
    or p3_or(p3, A[3], B[3]);
    and g3_and(g3, A[3], B[3]);
    xor xp3_xor(xp3, A[3], B[3]);

    and c4_and1(c4_a1, c0, p0, p1, p2, p3);
    and c4_and2(c4_a2, g0, p1, p2, p3);
    and c4_and3(c4_a3, g1, p2, p3);
    and c4_and4(c4_a4, g2, p3);
    or c4_or(c4, g3, c4_a1, c4_a2, c4_a3, c4_a4);
    xor s3_xor(s[3], c3, xp3);

    // Cell 4
    or p4_or(p4, A[4], B[4]);
    and g4_and(g4, A[4], B[4]);
    xor xp4_xor(xp4, A[4], B[4]);

    and c5_and1(c5_a1, c0, p0, p1, p2, p3, p4);
    and c5_and2(c5_a2, g0, p1, p2, p3, p4);
    and c5_and3(c5_a3, g1, p2, p3, p4);
    and c5_and4(c5_a4, g2, p3, p4);
    and c5_and5(c5_a5, g3, p4);
    or c5_or(c5, g4, c5_a1, c5_a2, c5_a3, c5_a4, c5_a5);
    xor s4_xor(s[4], c4, xp4);

    // Cell 5
    or p5_or(p5, A[5], B[5]);
    and g5_and(g5, A[5], B[5]);
    xor xp5_xor(xp5, A[5], B[5]);

    and c6_and1(c6_a1, c0, p0, p1, p2, p3, p4, p5);
    and c6_and2(c6_a2, g0, p1, p2, p3, p4, p5);
    and c6_and3(c6_a3, g1, p2, p3, p4, p5);
    and c6_and4(c6_a4, g2, p3, p4, p5);
    and c6_and5(c6_a5, g3, p4, p5);
    and c6_and6(c6_a6, g4, p5);
    or c6_or(c6, g5, c6_a1, c6_a2, c6_a3, c6_a4, c6_a5, c6_a6);
    xor s5_xor(s[5], c5, xp5);

    // Cell 6
    or p6_or(p6, A[6], B[6]);
    and g6_and(g6, A[6], B[6]);
    xor xp6_xor(xp6, A[6], B[6]);

    and c7_and1(c7_a1, c0, p0, p1, p2, p3, p4, p5, p6);
    and c7_and2(c7_a2, g0, p1, p2, p3, p4, p5, p6);
    and c7_and3(c7_a3, g1, p2, p3, p4, p5, p6);
    and c7_and4(c7_a4, g2, p3, p4, p5, p6);
    and c7_and5(c7_a5, g3, p4, p5, p6);
    and c7_and6(c7_a6, g4, p5, p6);
    and c7_and7(c7_a7, g5, p6);
    or c7_or(c7, g6, c7_a1, c7_a2, c7_a3, c7_a4, c7_a5, c7_a6, c7_a7);
    xor s6_xor(s[6], c6, xp6);

    // Cell 7
    or p7_or(p7, A[7], B[7]);
    and g7_and(g7, A[7], B[7]);
    xor xp7_xor(xp7, A[7], B[7]);

    and c8_and1(c8_a1, c0, p0, p1, p2, p3, p4, p5, p6, p7);
    and c8_and2(c8_a2, g0, p1, p2, p3, p4, p5, p6, p7);
    and c8_and3(c8_a3, g1, p2, p3, p4, p5, p6, p7);
    and c8_and4(c8_a4, g2, p3, p4, p5, p6, p7);
    and c8_and5(c8_a5, g3, p4, p5, p6, p7);
    and c8_and6(c8_a6, g4, p5, p6, p7);
    and c8_and7(c8_a7, g5, p6, p7);
    and c8_and8(c8_a8, g6, p7);
    or c8_or(c8, g7, c8_a1, c8_a2, c8_a3, c8_a4, c8_a5, c8_a6, c8_a7, c8_a8);
    xor s7_xor(s[7], c7, xp7);

    and P_and(P, p0, p1, p2, p3, p4, p5, p6, p7);
    or G_or(G, g7, c8_a2, c8_a3, c8_a4, c8_a5, c8_a6, c8_a7, c8_a8);

    xor ovf_xor(ovf, c8, c7);

endmodule