module cla_sub(A, B, S, c32, P4, G4, ovf);
    input [31:0] A, B;
    output [31:0] S;
    output c32, P4, G4, ovf;

    wire [31:0] B_n;

    bitwise_not_32 notB(B, B_n);
    cla cla(A, B_n, 1'b1, S, c32, P4, G4, ovf);
endmodule