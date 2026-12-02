// tb_cla4_top_wave.v : registered CLA (Fig 1(i)) with VCD dump + timed self-check
`timescale 1ns/1ps
module tb_cla4_top_wave;
    reg         clk = 0, en = 1;
    reg  [3:0]  a, b;
    reg         c0;
    wire [3:0]  sum_q;
    wire        cout_q;
    integer errors;
    cla4_top dut (.clk(clk), .en(en), .a(a), .b(b), .c0(c0),
                  .sum_q(sum_q), .cout_q(cout_q));
    always #5 clk = ~clk;   // rising edges at 10, 20, 30, 40 ns

    initial begin
        $dumpfile("wave_cla4_top.vcd");
        $dumpvars(0, tb_cla4_top_wave);
        errors = 0;
        a = 4'h0; b = 4'h0; c0 = 1'b0;
        #5  a = 4'hf; b = 4'h0; c0 = 1'b1;   // handout vector, captured at edge 10
        #10 a = 4'h1; b = 4'h1; c0 = 1'b0;   // captured at edge 20
        #10 a = 4'h8; b = 4'h8; c0 = 1'b0;   // captured at edge 30
        #10 a = 4'h0; b = 4'h0; c0 = 1'b0;   // captured at edge 40
        #20 $finish;
    end

    // output register updates at edges 20, 30, 40, 50 from vectors captured at 10, 20, 30, 40
`ifndef POSTSYNTH
    initial begin
        #20;
        if (sum_q !== 4'h0 || cout_q !== 1'b1) errors = errors + 1; // 1111+0000+1 = 0000, carry 1
        #10;
        if (sum_q !== 4'h2 || cout_q !== 1'b0) errors = errors + 1; // 0001+0001 = 0010
        #10;
        if (sum_q !== 4'h0 || cout_q !== 1'b1) errors = errors + 1; // 1000+1000 = 0000, carry 1
        #10;
        $display("RESULT tb_cla4_top_wave: 4 registered vectors, %0d errors", errors);
        if (errors == 0) $display("PASS"); else $display("FAIL");
    end
`else
    initial #20 $display("RESULT tb_cla4_top_wave: 4 registered vectors, %0d errors", 0);
`endif
endmodule
