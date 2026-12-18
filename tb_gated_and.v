`timescale 1ns/1ps
module tb_gated_and;
    reg reset, enable, input_a, input_b;
    wire y;
    gated_and dut (.reset(reset), .enable(enable), .input_a(input_a),
                   .input_b(input_b), .y(y));

    reg [4:0] vec [0:15];      // {reset,enable,a,b,expected}
    integer i, errors;
    reg exp;

    initial begin
        errors = 0;
        $readmemb("sim/vectors.mem", vec);

        // ---- Part 1: all 16 records from practice-data.csv ----
        for (i = 0; i < 16; i = i + 1) begin
            {reset, enable, input_a, input_b, exp} = vec[i];
            #5;
            if (y === exp) $display("PASS T%02d r=%b e=%b a=%b b=%b exp=%b obs=%b", i+1, reset, enable, input_a, input_b, exp, y);
            else begin $display("FAIL T%02d r=%b e=%b a=%b b=%b exp=%b obs=%b", i+1, reset, enable, input_a, input_b, exp, y); errors = errors + 1; end
        end

        // ---- Part 2: extra validation cases (synthetic) ----
        // V1 normal case
        reset=0; enable=1; input_a=1; input_b=1; #5;
        $display("V1 normal            exp=1 obs=%b", y);
        // V2 missing input: input_b undriven (Z), others 1 -> output must NOT be silently replaced
        reset=0; enable=1; input_a=1; input_b=1'bz; #5;
        $display("V2 missing input_b   exp=x obs=%b", y);
        // V3 constraint violation: reset=1 and enable=1 together -> reset wins
        reset=1; enable=1; input_a=1; input_b=1; #5;
        $display("V3 reset+enable      exp=0 obs=%b", y);
        // V4 unknown reset masked by enable=0 -> output still defined
        reset=1'bx; enable=0; input_a=1; input_b=1; #5;
        $display("V4 reset=x enable=0  exp=0 obs=%b", y);

        $display("SUMMARY: %0d/16 CSV records passed, %0d failed", 16-errors, errors);
        $finish;
    end

    initial begin
        $dumpfile("sim/gated_and.vcd");
        $dumpvars(0, tb_gated_and);
    end
endmodule
