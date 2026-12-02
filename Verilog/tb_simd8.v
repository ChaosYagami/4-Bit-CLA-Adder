// tb_simd8.v : exhaustive self-check of simd_adder8 (2^18 vectors)
`timescale 1ns/1ps
module tb_simd8;
    reg  [7:0] a, b;
    reg        cin0, mode;
    wire [7:0] sum;
    wire       cout0, cout1;
    integer ai, bi, ci, mi, errors;
    reg [8:0] lane0, lane1, expected;
    simd_adder8 dut (.a(a), .b(b), .cin0(cin0), .simd_mode(mode),
                     .sum(sum), .cout0(cout0), .cout1(cout1));
    initial begin
        errors = 0;
        for (mi = 0; mi < 2; mi = mi + 1)
          for (ci = 0; ci < 2; ci = ci + 1)
            for (ai = 0; ai < 256; ai = ai + 1)
              for (bi = 0; bi < 256; bi = bi + 1) begin
                  mode = mi[0]; cin0 = ci[0]; a = ai[7:0]; b = bi[7:0];
                  #1;
                  lane0 = {1'b0, a[3:0]} + {1'b0, b[3:0]} + cin0;
                  lane1 = {1'b0, a[7:4]} + {1'b0, b[7:4]} + (mode ? 1'b0 : lane0[4]);
                  expected = {lane1[4], lane1[3:0], lane0[3:0]};
                  if ({cout1, sum[7:4], sum[3:0], cout0} !== {lane1[4], lane1[3:0], lane0[3:0], lane0[4]}) begin
                      errors = errors + 1;
                      if (errors < 5) $display("FAIL mode=%b a=%h b=%h ci=%b", mode, a, b, cin0);
                  end
              end
        $display("RESULT tb_simd8: 262144 vectors, %0d errors", errors);
        if (errors == 0) $display("PASS"); else $display("FAIL");
        $finish;
    end
endmodule
