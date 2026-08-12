module smart_irrigation (
    input  wire       clk,
    input  wire       reset,
    input  wire [7:0] moisture,
    output reg        pump,
    output reg        dry_led,
    output reg        wet_led
);

    // Soil moisture threshold
    parameter MOISTURE_THRESHOLD = 8'd80;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            pump    <= 1'b0;
            dry_led <= 1'b0;
            wet_led <= 1'b0;
        end
        else begin
            if (moisture < MOISTURE_THRESHOLD) begin
                // Soil is dry
                pump    <= 1'b1;
                dry_led <= 1'b1;
                wet_led <= 1'b0;
            end
            else begin
                // Soil is wet
                pump    <= 1'b0;
                dry_led <= 1'b0;
                wet_led <= 1'b1;
            end
        end
    end

endmodule