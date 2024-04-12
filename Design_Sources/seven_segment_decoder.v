module seven_segment_decoder(pinout_A_to_G, num);
    input [3:0] num;
    output [6:0] pinout_A_to_G;
    
    wire A, B, C, D;
    assign A = num[3];
    assign B = num[2];
    assign C = num[1];
    assign D = num[0];


    // seg A
    assign pinout_A_to_G[0] = (A | C | (B & D) | ((~B) & (~D)));

    // seg B
    assign pinout_A_to_G[1] = (A | (~B) | (C & D) | ((~C) & (~D)));

    // seg C
    assign pinout_A_to_G[2] = (A | B | (~C) | D);

    // seg D
    assign pinout_A_to_G[3] = (A | (C & (~D)) | ((~B) & C) | ((~B) & (~C) & (~D)) | (B & (~C) & D));

    // seg E
    assign pinout_A_to_G[4] = ((~D) & ((~B) | C));

    //seg F
    assign pinout_A_to_G[5] = (A | (B & (~D)) | (B & (~C)) | ((~C) & (~D)));

    // seg G
    assign pinout_A_to_G[6] = (A | (C & (~D)) | ((~B) & C) | (B & (~C))); 

endmodule