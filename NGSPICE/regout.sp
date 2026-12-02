* regout.sp : schematic equivalent of the 5 output DFFs of Fig 1(i)
* port order matches the extracted Magic/Blocks/regout.mag (clk is internal)
.subckt regout d0 d1 d2 d3 d4 q0 q1 q2 q3 q4 vdd gnd
XR0 d0 clk0 q0 vdd gnd dff_tspc
XR1 d1 clk1 q1 vdd gnd dff_tspc
XR2 d2 clk2 q2 vdd gnd dff_tspc
XR3 d3 clk3 q3 vdd gnd dff_tspc
XR4 d4 clk4 q4 vdd gnd dff_tspc
.ends regout
