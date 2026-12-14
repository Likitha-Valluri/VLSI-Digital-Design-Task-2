`timescale 1ns/1ps
module tb_digital_controller;

    reg reset, enable, input_a, input_b;
    wire y;

    integer errors = 0;

    digital_controller dut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .y(y)
    );

    initial begin

      $display("TEST BENCH");

        // Test 1: Normal input
        reset = 0;
        enable = 1;
        input_a = 1;
        input_b = 1;
        #10;

        $display("Test 1: Expected=1, Observed=%b", y);
        if (y !== 1'b1) errors = errors + 1;

        // Test 2: Missing input
        reset = 0;
        enable = 1;
        input_a = 1'bx;
        input_b = 1;
        #10;

        $display("Test 2: Expected=x, Observed=%b", y);
        if (y !== 1'bx) errors = errors + 1;

        // Test 3: Invalid input
        reset = 0;
        enable = 1;
        input_a = 1'bz;
        input_b = 1;
        #10;

        $display("Test 3: Expected=x, Observed=%b", y);
        if (y !== 1'bx) errors = errors + 1;

        // Test 4: Reset asserted
        reset = 1;
        enable = 1;
        input_a = 1;
        input_b = 1;
        #10;

        $display("Test 4: Expected=0, Observed=%b", y);
        if (y !== 1'b0) errors = errors + 1;

        if (errors == 0)
            $display("ALL TESTS PASSED");
        else
            $display("FAILED TESTS = %0d", errors);

        $finish;

    end

endmodule
