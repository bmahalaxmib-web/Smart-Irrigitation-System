`timescale 1ns/1ps

module smart_irrigation_tb;

    reg       clk;
    reg       reset;
    reg [7:0] moisture;

    wire pump;
    wire dry_led;
    wire wet_led;

    smart_irrigation uut (
        .clk(clk),
        .reset(reset),
        .moisture(moisture),
        .pump(pump),
        .dry_led(dry_led),
        .wet_led(wet_led)
    );

    // 10 ns clock period
    always #5 clk = ~clk;

    initial begin
        $display("==============================================");
        $display("       SMART IRRIGATION SYSTEM");
        $display("==============================================");
        $display("Time\tMoisture\tPump\tDry_LED\tWet_LED");
        $display("----------------------------------------------");

        clk      = 1'b0;
        reset    = 1'b1;
        moisture = 8'd0;

        #12;
        reset = 1'b0;

        // Dry soil
        moisture = 8'd30;
        #10;
        $display("%0t\t%0d\t\t%b\t%b\t%b",
                 $time, moisture, pump, dry_led, wet_led);

        // Very dry soil
        moisture = 8'd10;
        #10;
        $display("%0t\t%0d\t\t%b\t%b\t%b",
                 $time, moisture, pump, dry_led, wet_led);

        // Wet soil
        moisture = 8'd100;
        #10;
        $display("%0t\t%0d\t\t%b\t%b\t%b",
                 $time, moisture, pump, dry_led, wet_led);

        // Very wet soil
        moisture = 8'd200;
        #10;
        $display("%0t\t%0d\t\t%b\t%b\t%b",
                 $time, moisture, pump, dry_led, wet_led);

        // Soil becomes dry again
        moisture = 8'd50;
        #10;
        $display("%0t\t%0d\t\t%b\t%b\t%b",
                 $time, moisture, pump, dry_led, wet_led);

        $display("----------------------------------------------");
        $display("Simulation completed successfully.");

        $finish;
    end

endmodule