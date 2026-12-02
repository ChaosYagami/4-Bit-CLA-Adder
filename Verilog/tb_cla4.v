// tb_cla4.v : exhaustive self-check of cla4 (512 vectors)
`timescale 1ns/1ps
module tb_cla4;
    reg  [3:0] a, b;
    reg        cin;
    wire [3:0] sum;
    wire       cout;
    integer ai, bi, ci, errors;
    reg [4:0] expected;
    cla4 dut (.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));
    initial begin
        errors = 0;
        for (ci = 0; ci < 2; ci = ci + 1)
          for (ai = 0; ai < 16; ai = ai + 1)
            for (bi = 0; bi < 16; bi = bi + 1) begin
                cin = ci[0]; a = ai[3:0]; b = bi[3:0];
                #1;
                expected = {1'b0, a} + {1'b0, b} + cin;
                if ({cout, sum} !== expected) begin
                    errors = errors + 1;
                    if (errors < 5) $display("FAIL a=%h b=%h cin=%b got=%b exp=%b", a, b, cin, {cout,sum}, expected);
                end
            end
        $display("RESULT tb_cla4: 512 vectors, %0d errors", errors);
        if (errors == 0) $display("PASS"); else $display("FAIL");
        $finish;
    end
endmodule
