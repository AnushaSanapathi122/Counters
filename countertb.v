module countertb;
    reg clk;
    reg reset;
    wire [3:0] count;

    // Instantiate the counter module
    counter uut (
        .clk(clk),
        .reset(reset),
        .count(count)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // Toggle clock every 5 time units
    end
    initial begin
        $dumpfile("countertb.vcd");
        $dumpvars(0, countertb);
    end

    // Test sequence
    initial begin
        $monitor("Time: %0t | clk=%b | reset=%b | count=%b", $time, clk, reset, count);
        reset = 1; // Assert reset
        #10; // Wait for 10 time units
        reset = 0; // Deassert reset

        // Wait and observe the counter incrementing
        #100; // Wait for some time to see the counter value change

        $finish; // End the simulation
    end
endmodule