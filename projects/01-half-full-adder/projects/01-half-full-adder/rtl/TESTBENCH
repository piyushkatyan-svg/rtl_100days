`timescale 1ns/1ps

module tb_adders;
    reg  a, b, cin;
    wire ha_sum, ha_carry;
    wire fa_sum, fa_cout;

    integer i;
    integer tests  = 0;
    integer errors = 0;

    half_adder dut_ha (.a(a), .b(b), .sum(ha_sum), .carry(ha_carry));
    full_adder dut_fa (.a(a), .b(b), .cin(cin), .sum(fa_sum), .cout(fa_cout));

    // Reference model is plain arithmetic, independent of the gate equations.
    // !== also catches X and Z on the outputs.
    task check;
        input [8*2-1:0] name;
        input [1:0]     got;
        input [1:0]     expected;
        begin
            tests = tests + 1;
            if (got !== expected) begin
                errors = errors + 1;
                $display("FAIL %s: a=%b b=%b cin=%b got=%b expected=%b",
                         name, a, b, cin, got, expected);
            end
        end
    endtask

    initial begin
        $dumpfile("adders.vcd");
        $dumpvars(0, tb_adders);

        // Half adder: all 2^2 = 4 combinations
        $display("Half adder\n a b | carry sum");
        cin = 1'b0;
        for (i = 0; i < 4; i = i + 1) begin
            {a, b} = i[1:0];
            #10;
            $display(" %b %b |   %b    %b", a, b, ha_carry, ha_sum);
            check("HA", {ha_carry, ha_sum}, {1'b0, a} + {1'b0, b});
        end

        // Full adder: all 2^3 = 8 combinations
        $display("\nFull adder\n a b cin | cout sum");
        for (i = 0; i < 8; i = i + 1) begin
            {a, b, cin} = i[2:0];
            #10;
            $display(" %b %b  %b  |   %b   %b", a, b, cin, fa_cout, fa_sum);
            check("FA", {fa_cout, fa_sum},
                  {1'b0, a} + {1'b0, b} + {1'b0, cin});
        end

        $display("\nTests: %0d  Errors: %0d", tests, errors);
        if (errors == 0) $display("RESULT: PASS");
        else             $display("RESULT: FAIL");
        $finish;
    end
endmodule
