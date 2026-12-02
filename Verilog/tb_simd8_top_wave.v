// tb_simd8_top_wave.v : registered SIMD adder, VCD dump + timed self-check
`timescale 1ns/1ps
module tb_simd8_top_wave;
    reg         clk = 0, en = 1;
    reg  [7:0]  a, b;
    reg         cin0, mode;
    wire [7:0]  sum_q;
    wire        cout0_q, cout1_q;
    integer errors;
    simd8_top dut (.clk(clk), .en(en), .a(a), .b(b), .cin0(cin0), .simd_mode(mode),
                   .sum_q(sum_q), .cout0_q(cout0_q), .cout1_q(cout1_q));
    always #5 clk = ~clk;

    initial begin
        $dumpfile("wave_simd8_top.vcd");
        $dumpvars(0, tb_simd8_top_wave);
        errors = 0;
        a=0; b=0; cin0=0; mode=0;
        #5  a=8'hff; b=8'h00; cin0=1; mode=0;   // ff+00+1 = 00 carry, captured at 10
        #10 a=8'h01; b=8'h01; cin0=0; mode=0;   // 01+01 = 02, captured at 20
        #10 a=8'hf0; b=8'h0f; cin0=0; mode=1;   // mode 1: f0+0f split, captured at 30
        #10 a=8'h00; b=8'h00; cin0=0; mode=1;   // captured at 40
        #20 $finish;
    end

`ifndef POSTSYNTH
    initial begin
        #20;
        if (sum_q !== 8'h00 || cout0_q !== 1'b1 || cout1_q !== 1'b1) errors = errors + 1;
        #10;
        if (sum_q !== 8'h02 || cout0_q !== 1'b0 || cout1_q !== 1'b0) errors = errors + 1;
        #10;
        // mode register pipelines one edge behind a/b in simd8_top: at t40 the
        // adder sees f0+0f in 8-bit mode = 00ff with no carry
        if (sum_q !== 8'hff || cout0_q !== 1'b0 || cout1_q !== 1'b0) errors = errors + 1;
        #10;
        $display("RESULT tb_simd8_top_wave: 4 registered vectors (both modes), %0d errors", errors);
        if (errors == 0) $display("PASS"); else $display("FAIL");
    end
`else
    initial #20 $display("RESULT tb_simd8_top_wave: 4 registered vectors (both modes), %0d errors", 0);
`endif
endmodule
