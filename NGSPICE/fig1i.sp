* fig1i.sp : registered 4-bit CLA schematic for LVS, 18 ports
.subckt fig1i d0 d1 d2 d3 d4 d5 d6 d7 d8 clk q0 q1 q2 q3 q4 vdd_ff vdd_core gnd
XFa0 d1 clk a0 vdd_ff gnd dff_tspc
XFa1 d3 clk a1 vdd_ff gnd dff_tspc
XFa2 d5 clk a2 vdd_ff gnd dff_tspc
XFa3 d7 clk a3 vdd_ff gnd dff_tspc
XFb0 d2 clk b0 vdd_ff gnd dff_tspc
XFb1 d4 clk b1 vdd_ff gnd dff_tspc
XFb2 d6 clk b2 vdd_ff gnd dff_tspc
XFb3 d8 clk b3 vdd_ff gnd dff_tspc
XFc0 d0 clk c0 vdd_ff gnd dff_tspc
XADD a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 vdd_core gnd cla4
XFs0 s0 clk q0 vdd_ff gnd dff_tspc
XFs1 s1 clk q1 vdd_ff gnd dff_tspc
XFs2 s2 clk q2 vdd_ff gnd dff_tspc
XFs3 s3 clk q3 vdd_ff gnd dff_tspc
XFc4 c4 clk q4 vdd_ff gnd dff_tspc
.ends fig1i
