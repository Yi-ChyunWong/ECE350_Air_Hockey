`timescale 1ns / 1ps
module RAM #( parameter DATA_WIDTH = 32, ADDRESS_WIDTH = 12, DEPTH = 20) (
    input wire                     clk,
    input wire                     wEn,
    input wire [ADDRESS_WIDTH-1:0] addr,
    input wire [DATA_WIDTH-1:0]    dataIn,
    output reg [DATA_WIDTH-1:0]    dataOut = 0,
    input wire                     reset,
    
    input wire                     ir_sensor_pulse_p1,
    input wire                     ir_sensor_pulse_p2,
    input wire                     deuce_mode,
    input wire                     special_mode,
    output reg                     deuce_led,
    output reg                     special_mode_led,
    input wire                     start_game_pulse,
    output reg                     game_on_led);
    
    reg[DATA_WIDTH-1:0] MemoryArray[0:DEPTH-1];
    
    integer i;
    initial begin
        for (i = 0; i < DEPTH; i = i + 1) begin
            MemoryArray[i] <= 0;
        end
        // if(MEMFILE > 0) begin
        //     $readmemh(MEMFILE, MemoryArray);
        // end
    end
    

    integer p1_addr = 11;    
    integer p2_addr = 12;
    integer special_gamemode = 5;
    integer deuce_gamemode = 9; 
    integer start_game = 7;   

    always @(posedge clk) begin
        if (reset == 1'b1) begin
            for (i = 0; i < DEPTH; i = i + 1) begin
                MemoryArray[i] <= 0;
            end
        end else if(start_game_pulse == 1'b1) begin
            MemoryArray[start_game] <= 1'b1;
        end
        else if(|{ir_sensor_pulse_p1, ir_sensor_pulse_p2} == 1'b1) begin
            MemoryArray[p1_addr] <= ir_sensor_pulse_p1 ? 1'b1 : MemoryArray[p1_addr];
            MemoryArray[p2_addr] <= ir_sensor_pulse_p2 ? 1'b1 : MemoryArray[p2_addr];
        end
        else if(wEn) begin
            MemoryArray[addr] <= dataIn;
        end else begin
            dataOut <= MemoryArray[addr];
        end

        MemoryArray[deuce_gamemode] <= deuce_mode | special_mode;
        MemoryArray[special_gamemode] <= special_mode;
    end
    
    always begin
        deuce_led <= MemoryArray[deuce_gamemode];
        game_on_led <= MemoryArray[start_game];
        special_mode_led <= MemoryArray[special_gamemode];
    end

    // always begin
    //     ir_p1_status <= MemoryArray[p1_addr];
    // end
endmodule
