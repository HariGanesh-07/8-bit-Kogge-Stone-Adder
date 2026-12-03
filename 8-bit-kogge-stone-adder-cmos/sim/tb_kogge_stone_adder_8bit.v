`timescale 1ns / 1ps

module tb_kogge_stone_adder_8bit;
    reg  [7:0] a;
    reg  [7:0] b;
    reg        cin;
    wire [7:0] sum;
    wire       cout;
    reg  [8:0] expected;
    integer    idx;
    integer    errors;

    kogge_stone_adder_8bit dut (
        .a(a), .b(b), .cin(cin), .sum(sum), .cout(cout)
    );

    initial begin
        errors = 0;
        a = 0; b = 0; cin = 0;

        // Deterministic 256-vector sample. This is not an exhaustive sweep
        // of all possible A/B/Cin combinations.
        for (idx = 0; idx < 256; idx = idx + 1) begin
            a = idx[7:0];
            b = (idx[7:0] * 8'h3D) ^ 8'hA5;
            cin = idx[0];
            expected = {1'b0, a} + {1'b0, b} + cin;
            #2;
            if ({cout, sum} !== expected) begin
                $display("FAIL vector=%0d A=%h B=%h Cin=%b got=%h expected=%h",
                         idx, a, b, cin, {cout, sum}, expected);
                errors = errors + 1;
            end
        end

        if (errors == 0)
            $display("KOGGE-STONE RTL TESTS PASSED (256 vectors)");
        else
            $display("KOGGE-STONE RTL TESTS FAILED: %0d error(s)", errors);
        $finish;
    end
endmodule
