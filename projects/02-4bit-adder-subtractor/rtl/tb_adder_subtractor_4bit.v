`timescale 1ns / 1ps

module tb_adders;
    // ---- half adder signals ----
    reg  ha_a, ha_b;
    wire ha_sum, ha_carry;

    // ---- full adder signals ----
    reg  fa_a, fa_b, fa_cin;
    wire fa_sum, fa_cout;

    // ---- DUTs  ----
    half_adder1 dut_ha (.a(ha_a), .b(ha_b), .sum(ha_sum), .carry(ha_carry));
    full_adder dut_fa (.a(fa_a), .b(fa_b), .cin(fa_cin),
                       .sum(fa_sum), .cout(fa_cout));

    // ---- bookkeeping ----
    integer i;
    integer errors = 0;
    integer tests  = 0;
    reg [1:0] exp_ha;
    reg [1:0] exp_fa;

    initial begin
        // ===== Half adder: 4 vectors =====
        $display("---- Half Adder ----");
        for (i = 0; i < 4; i = i + 1) begin
            {ha_a, ha_b} = i[1:0];
            #5;
            exp_ha = ha_a + ha_b;
            tests  = tests + 1;

            if ({ha_carry, ha_sum} !== exp_ha) begin
                errors = errors + 1;
                $display("FAIL: a=%b b=%b | got c=%b s=%b | exp c=%b s=%b",
                         ha_a, ha_b, ha_carry, ha_sum, exp_ha[1], exp_ha[0]);
            end else
                $display("PASS: a=%b b=%b | c=%b s=%b",
                         ha_a, ha_b, ha_carry, ha_sum);
        end

        // ===== Full adder: 8 vectors =====
        $display("---- Full Adder ----");
        for (i = 0; i < 8; i = i + 1) begin
            {fa_a, fa_b, fa_cin} = i[2:0];
            #5;
            exp_fa = fa_a + fa_b + fa_cin;
            tests  = tests + 1;

            if ({fa_cout, fa_sum} !== exp_fa) begin
                errors = errors + 1;
                $display("FAIL: a=%b b=%b cin=%b | got co=%b s=%b | exp co=%b s=%b",
                         fa_a, fa_b, fa_cin, fa_cout, fa_sum, exp_fa[1], exp_fa[0]);
            end else
                $display("PASS: a=%b b=%b cin=%b | co=%b s=%b",
                         fa_a, fa_b, fa_cin, fa_cout, fa_sum);
        end

        // ===== Summary =====
        $display("=====================================");
        if (errors == 0) $display("ALL %0d TESTS PASSED", tests);
        else             $display("%0d of %0d TESTS FAILED", errors, tests);
        $display("=====================================");
        $finish;
    end
endmodule
