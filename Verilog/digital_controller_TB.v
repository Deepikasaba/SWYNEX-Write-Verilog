`timescale 1ns / 1ps

module digital_controller_tb;
    reg reset;
    reg enable;
    reg input_a;
    reg input_b;

    reg expected_output;
    wire output_y;

    reg [4:0] test_vectors [0:15];

    integer i;
    integer pass_count;
    integer fail_count;

    digital_controller uut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .output_y(output_y)
    );

    initial begin

        pass_count = 0;
        fail_count = 0;

        test_vectors[0]  = 5'b00000; // T01
        test_vectors[1]  = 5'b00010; // T02
        test_vectors[2]  = 5'b00100; // T03
        test_vectors[3]  = 5'b00110; // T04

        test_vectors[4]  = 5'b01000; // T05
        test_vectors[5]  = 5'b01010; // T06
        test_vectors[6]  = 5'b01100; // T07
        test_vectors[7]  = 5'b01111; // T08

        test_vectors[8]  = 5'b10000; // T09
        test_vectors[9]  = 5'b10010; // T10
        test_vectors[10] = 5'b10100; // T11
        test_vectors[11] = 5'b10110; // T12

        test_vectors[12] = 5'b11000; // T13
        test_vectors[13] = 5'b11010; // T14
        test_vectors[14] = 5'b11100; // T15
        test_vectors[15] = 5'b11110; // T16

        $display("========================================");
        $display(" SWYNEX TASK 2 - DIGITAL CONTROLLER");
        $display(" DATASET AND ROBUSTNESS VALIDATION");
        $display("========================================");

        $display("Case | R | E | A | B | Expected | Actual | Result");

        for (i = 0; i < 16; i = i + 1) begin

            {reset, enable, input_a, input_b, expected_output}
                = test_vectors[i];

            #10;

            if (output_y === expected_output) begin

                pass_count = pass_count + 1;

                $display("T%02d  | %b | %b | %b | %b |    %b     |   %b    | PASS",
                    i+1, reset, enable, input_a, input_b,
                    expected_output, output_y);

            end
            else begin

                fail_count = fail_count + 1;

                $display("T%02d  | %b | %b | %b | %b |    %b     |   %b    | FAIL",
                    i+1, reset, enable, input_a, input_b,
                    expected_output, output_y);

            end

        end

        reset   = 0;
        enable  = 1;
        input_a = 1'bx;
        input_b = 1;

        expected_output = 1'bx;

        #10;

        if (output_y === expected_output) begin

            pass_count = pass_count + 1;

            $display("T17 | Missing Input | Expected=X | Actual=%b | PASS",
                     output_y);

        end
        else begin

            fail_count = fail_count + 1;

            $display("T17 | Missing Input | Expected=X | Actual=%b | FAIL",
                     output_y);

        end

        reset   = 0;
        enable  = 1;
        input_a = 1'bz;
        input_b = 1;

        expected_output = 1'bx;

        #10;

        if (output_y === expected_output) begin

            pass_count = pass_count + 1;

            $display("T18 | Invalid Z Input | Expected=X | Actual=%b | PASS",
                     output_y);

        end
        else begin

            fail_count = fail_count + 1;

            $display("T18 | Invalid Z Input | Expected=X | Actual=%b | FAIL",
                     output_y);

        end

        $display("========================================");
        $display("       VALIDATION SUMMARY");
        $display("========================================");

        $display("Total Test Cases : 18");
        $display("Passed           : %0d", pass_count);
        $display("Failed           : %0d", fail_count);

        if (fail_count == 0)
            $display("FINAL RESULT: ALL TESTS PASSED");
        else
            $display("FINAL RESULT: VALIDATION FAILED");

        $display("========================================");

        $finish;

    end

endmodule
