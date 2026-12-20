`timescale 1ns/1ps

module digital_controller_tb;

reg reset;
reg enable;
reg input_a;
reg input_b;

wire output_y;

integer i;
integer errors;
reg expected_output;

digital_controller dut (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .output_y(output_y)
);

initial begin

    errors = 0;

    $display("Case | R E A B | Expected | Observed | Result");
    $display("---------------------------------------------");

    for (i = 0; i < 16; i = i + 1) begin

        reset  = (i / 8) % 2;
        enable = (i / 4) % 2;
        input_a = (i / 2) % 2;
        input_b = i % 2;

        expected_output = (~reset) & enable & input_a & input_b;

        #10;

        if (output_y === expected_output)
            $display("%2d   | %b %b %b %b |    %b     |    %b     | PASS",
                i+1, reset, enable, input_a, input_b,
                expected_output, output_y);
        else begin
            $display("%2d   | %b %b %b %b |    %b     |    %b     | FAIL",
                i+1, reset, enable, input_a, input_b,
                expected_output, output_y);
            errors = errors + 1;
        end

    end

    $display("---------------------------------------------");
    $display("Total test cases: 16");
    $display("Failed test cases: %d", errors);

    if (errors == 0)
        $display("FINAL RESULT: ALL TESTS PASSED");
    else
        $display("FINAL RESULT: TESTS FAILED");

// Test 17: Missing input represented by X
    reset = 0;
    enable = 1;
    input_a = 1'bx;
    input_b = 1;
    #10;
    $display("Test 17 - Missing input (X): Output = %b", output_y);

    // Test 18: Unknown input while reset is active
    reset = 1;
    enable = 1;
    input_a = 1'bx;
    input_b = 1;
    #10;
    $display("Test 18 - Unknown input with reset: Output = %b", output_y);

// Test 19: High-impedance input (Z)
reset = 0;
enable = 1;
input_a = 1'bz;
input_b = 1;
#10;
$display("Test 19 - High-impedance input (Z): Output = %b", output_y);

    $finish;

    

end

endmodule