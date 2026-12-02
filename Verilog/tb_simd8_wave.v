// tb_simd8_wave.v : directed vectors for SIMD modes 0/1, VCD dump + self-check
`timescale 1ns/1ps
module tb_simd8_wave;
    reg  [7:0] a, b;
    reg        cin0, mode;
    wire [7:0] sum;
    wire       cout0, cout1;
    integer i, errors;
    reg [8:0] lane0, lane1, expected;
    reg [7:0] veca [0:7], vecb [0:7];
    reg       vecc [0:7], vecm [0:7];
    simd_adder8 dut (.a(a), .b(b), .cin0(cin0), .simd_mode(mode),
                     .sum(sum), .cout0(cout0), .cout1(cout1));
    initial begin
        $dumpfile("wave_simd8.vcd");
        $dumpvars(0, tb_simd8_wave);
        errors = 0;
        veca[0]=8'h00; vecb[0]=8'h00; vecc[0]=0; vecm[0]=0;
        veca[1]=8'hff; vecb[1]=8'h00; vecc[1]=1; vecm[1]=0;
        veca[2]=8'hf0; vecb[2]=8'h0f; vecc[2]=0; vecm[2]=0;
        veca[3]=8'hb8; vecb[3]=8'h0f; vecc[3]=0; vecm[3]=0;
        veca[4]=8'h08; vecb[4]=8'h0f; vecc[4]=1; vecm[4]=1;
        veca[5]=8'hf0; vecb[5]=8'ha0; vecc[5]=0; vecm[5]=1;
        veca[6]=8'h12; vecb[6]=8'h34; vecc[6]=1; vecm[6]=1;
        veca[7]=8'hff; vecb[7]=8'hff; vecc[7]=0; vecm[7]=1;
        for (i = 0; i < 8; i = i + 1) begin
            a = veca[i]; b = vecb[i]; cin0 = vecc[i]; mode = vecm[i];
            #9;
            lane0 = {1'b0, a[3:0]} + {1'b0, b[3:0]} + cin0;
            lane1 = {1'b0, a[7:4]} + {1'b0, b[7:4]} + (mode ? 1'b0 : lane0[4]);
            if ({cout1, sum[7:4]} !== {1'b0, lane1[3:0]} + (lane1[4]<<4)) errors = errors + 1;
            if ({cout0, sum[3:0]} !== lane0) errors = errors + 1;
            #1;
        end
        $display("RESULT tb_simd8_wave: 8 directed vectors (both modes), %0d errors", errors);
        if (errors == 0) $display("PASS"); else $display("FAIL");
        #1 $finish;
    end
endmodule
