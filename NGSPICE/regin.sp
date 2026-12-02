* regin.sp : schematic equivalent of the 9 input DFFs of Fig 1(i)
* port order matches the extracted Magic/Blocks/regin.mag (clk is an internal net)
.subckt regin d0 d1 d2 d3 d4 d5 d6 d7 d8 q0 q1 q2 q3 q4 q5 q6 q7 q8 vdd gnd
XR0 d0 clk0 q0 vdd gnd dff_tspc
XR1 d1 clk1 q1 vdd gnd dff_tspc
XR2 d2 clk2 q2 vdd gnd dff_tspc
XR3 d3 clk3 q3 vdd gnd dff_tspc
XR4 d4 clk4 q4 vdd gnd dff_tspc
XR5 d5 clk5 q5 vdd gnd dff_tspc
XR6 d6 clk6 q6 vdd gnd dff_tspc
XR7 d7 clk7 q7 vdd gnd dff_tspc
XR8 d8 clk8 q8 vdd gnd dff_tspc
.ends regin
