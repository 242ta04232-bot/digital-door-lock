`timescale 1ns/1ps

module digital_door_lock_tb;

    reg       clk;
    reg       reset;
    reg [3:0] key;
    reg       enter;

    wire      unlock;
    wire      alarm;

    // Instantiate Digital Door Lock
    digital_door_lock uut (
        .clk(clk),
        .reset(reset),
        .key(key),
        .enter(enter),
        .unlock(unlock),
        .alarm(alarm)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Test cases
    initial begin

        // Generate waveform
        $dumpfile("simulation/waveform.vcd");
        $dumpvars(0, digital_door_lock_tb);

        $monitor(
            "Time=%0t | Reset=%b | Key=%b | Enter=%b | Unlock=%b | Alarm=%b",
            $time, reset, key, enter, unlock, alarm
        );

        // Initial reset
        reset = 1;
        key = 4'b0000;
        enter = 0;
        #10;

        // Release reset
        reset = 0;

        // Correct password
        key = 4'b1010;
        enter = 1;
        #10;

        // Stop entering
        enter = 0;
        #10;

        // Wrong password
        key = 4'b1100;
        enter = 1;
        #10;

        // Stop entering
        enter = 0;
        #10;

        // Another wrong password
        key = 4'b0110;
        enter = 1;
        #10;

        // Stop entering
        enter = 0;
        #10;

        // Correct password again
        key = 4'b1010;
        enter = 1;
        #10;

        // Reset system
        reset = 1;
        enter = 0;
        key = 4'b0000;
        #10;

        $finish;

    end

endmodule