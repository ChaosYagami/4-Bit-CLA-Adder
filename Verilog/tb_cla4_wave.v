// tb_cla4_wave.v : short directed vectors with VCD dump + self-check for GTKWave/build
`timescale 1ns/1ps
module tb_cla4_wave;
    reg  [3:0] a, b;
    reg        cin;
    wire [3:0] sum;
    wire       cout;
    integer i, errors;
    reg [4:0] expected;
    reg [15:0] veca [0:7], vecb [0:7];
    reg [0:0]  vecc [0:7];
    cla4 dut (.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));
    initial begin
        $dumpfile("wave_cla4.vcd");
        $dumpvars(0, tb_cla4_wave);
        errors = 0;
        veca[0]=4'b0000; vecb[0]=4'b0000; vecc[0]=0;
        veca[1]=4'b1111; vecb[1]=4'b0000; vecc[1]=1;
        veca[2]=4'b0001; vecb[2]=4'b0001; vecc[2]=0;
        veca[3]=4'b1000; vecb[3]=4'b1000; vecc[3]=0;
        veca[4]=4'b1111; vecb[4]=4'b1111; vecc[4]=1;
        veca[5]=4'b0101; vecb[5]=4'b0011; vecc[5]=0;
        veca[6]=4'b0000; vecb[6]=4'b1111; vecc[6]=0;
        veca[7]=4'b1010; vecb[7]=4'b0101; vecc[7]=1;
        for (i = 0; i < 8; i = i + 1) begin
            a = veca[i]; b = vecb[i]; cin = vecc[i];
            #9;
            expected = {1'b0, a} + {1'b0, b} + cin;
            if ({cout, sum} !== expected) errors = errors + 1;
            #1;
        end
        $display("RESULT tb_cla4_wave: 8 directed vectors, %0d errors", errors);
        if (errors == 0) $display("PASS"); else $display("FAIL");
        #1 $finish;
    end
endmodule
