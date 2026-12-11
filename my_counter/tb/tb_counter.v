`timescale 1ns / 1ps

module tb_counter;
    reg        clk;
    reg        rst_n;
    wire [3:0] count;

    my_counter dut (
        .clk   (clk),
        .rst_n (rst_n),
        .count (count)
    );

    // 100 MHz clock (10 ns period)
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("counter.vcd");
        $dumpvars(0, tb_counter);

        // 1. Test asynchronous active-low reset
        rst_n = 0;
        #12;
        if (count !== 4'd0) begin
            $display("FAIL: Reset failed, expected 0, got %d", count);
            $fatal(1);
        end

        // 2. Release reset and verify counting & wrap-around (0 -> 15 -> 0)
        rst_n = 1;
        repeat (16) @(posedge clk);
        #1;
        if (count !== 4'd0) begin
            $display("FAIL: Wrap-around failed, expected 0, got %d", count);
            $fatal(1);
        end

        $display("PASS: All counter checks succeeded.");
        $finish;
    end
endmodule