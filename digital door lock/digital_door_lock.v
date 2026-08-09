module digital_door_lock (
    input  wire       clk,
    input  wire       reset,
    input  wire [3:0] key,
    input  wire       enter,

    output reg        unlock,
    output reg        alarm
);

    // Password = 4'b1010
    parameter PASSWORD = 4'b1010;

    always @(posedge clk) begin

        if (reset) begin
            unlock <= 1'b0;
            alarm  <= 1'b0;
        end

        else if (enter) begin

            if (key == PASSWORD) begin
                unlock <= 1'b1;
                alarm  <= 1'b0;
            end

            else begin
                unlock <= 1'b0;
                alarm  <= 1'b1;
            end

        end

        else begin
            unlock <= 1'b0;
            alarm  <= 1'b0;
        end

    end

endmodule