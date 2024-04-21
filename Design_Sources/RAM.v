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
    input wire                     p1_special_pulse,
    input wire                     p2_special_pulse,
    output reg                     p1_timer_led,
    output reg                     p2_timer_led,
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

    integer p1_timer_addr = 16;
    integer p1_special_record = 17;   
    integer p2_timer_addr = 18;
    integer p2_special_record = 19;   

    wire trigger_p1_special, trigger_p2_special;

    assign trigger_p1_special = (MemoryArray[start_game] == 1'b1) & (MemoryArray[special_gamemode]) & (p1_special_pulse == 1'b1) & (MemoryArray[p1_special_record] == 1'b0);

    assign trigger_p2_special = (MemoryArray[start_game] == 1'b1) & (MemoryArray[special_gamemode]) &  (p2_special_pulse == 1'b1) & (MemoryArray[p2_special_record] == 1'b0);

    wire p1_timer_on, p2_timer_on; 
    reg clear_timer_1, clear_timer_2;
    timer_30s p1_timer(p1_timer_on, trigger_p1_special, clk, reset, clear_timer_1);
    timer_30s p2_timer(p2_timer_on, trigger_p2_special, clk, reset, clear_timer_2);

    always @(posedge clk) begin
        if (reset == 1'b1) begin
            for (i = 0; i < DEPTH; i = i + 1) begin
                MemoryArray[i] <= 0;
            end
        end else if(start_game_pulse == 1'b1) begin
            MemoryArray[start_game] <= 1'b1;
        end
        else if (trigger_p1_special | trigger_p2_special)  begin
            if(trigger_p1_special) begin
                MemoryArray[p1_special_record] <= 1'b1;
            end
            if(trigger_p2_special) begin
                MemoryArray[p2_special_record] <= 1'b1;
            end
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

        if (reset != 1'b1) begin
            MemoryArray[deuce_gamemode] <= deuce_mode | special_mode;
            MemoryArray[special_gamemode] <= special_mode;
        end

        clear_timer_1 <= ~MemoryArray[start_game];
        clear_timer_2 <= ~MemoryArray[start_game];
        
        MemoryArray[p1_timer_addr] <= (p1_timer_on & MemoryArray[special_gamemode] & MemoryArray[start_game]);
        MemoryArray[p2_timer_addr] <= (p2_timer_on & MemoryArray[special_gamemode] & MemoryArray[start_game]);
    end
    
    always begin
        deuce_led <= MemoryArray[deuce_gamemode];
        game_on_led <= MemoryArray[start_game];
        special_mode_led <= MemoryArray[special_gamemode];
        p1_timer_led <= MemoryArray[p1_timer_addr];
        p2_timer_led <= MemoryArray[p2_timer_addr];
    end

    // always begin
    //     ir_p1_status <= MemoryArray[p1_addr];
    // end
endmodule
