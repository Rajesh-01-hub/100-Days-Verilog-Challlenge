
module bit_count4_tb;

    reg rst;
    reg clk;
    reg start;
    reg [3:0] data;

    wire busy;
    wire done;
    wire [2:0] result;

    // DUT instantiation
    bit_count4 DUT (
        .rst(rst),
        .clk(clk),
        .start(start),
        .data(data),
        .busy(busy),
        .done(done),
        .result(result)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Task to apply input
    task apply_test(input [3:0] din);
    begin
        @(negedge clk);
        data = din;
        start = 1'b1;

        @(negedge clk);
        start = 1'b0;

        wait(done == 1'b1);

        #1;
        $display("DATA = %b | RESULT = %0d | BUSY = %b | DONE = %b",
                  din, result, busy, done);

        @(negedge clk);
    end
    endtask

    // Test sequence
    initial begin

        rst = 1;
        start = 0;
        data = 0;

        repeat(2) @(negedge clk);
        rst = 0;

        $display("--------------------------------");
        $display("BIT COUNT TEST START");
        $display("--------------------------------");

        apply_test(4'b0000); // Expected 0
        apply_test(4'b0001); // Expected 1
        apply_test(4'b0011); // Expected 2
        apply_test(4'b0111); // Expected 3
        apply_test(4'b1111); // Expected 4
        apply_test(4'b1011); // Expected 3
        apply_test(4'b1100); // Expected 2
        apply_test(4'b1010); // Expected 2

        $display("--------------------------------");
        $display("ALL TESTS COMPLETED");
        $display("--------------------------------");

        $finish;

    end

    // Simulation timeout
    initial begin
      $dumpfile("dump.vcd"); $dumpvars;
        #2000;
        $display("TIMEOUT");
        $finish;
    end

endmodule
