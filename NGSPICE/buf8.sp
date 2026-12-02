* ============================================================================
* buf8.sp : buffered baseline, two inverters in the gating cell's place
* Separates the logic cost of the AND from the buffering of CLA0's weak carry.
* ============================================================================
.subckt buf8 a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin0 simd_mode s0 s1 s2 s3 s4 s5 s6 s7 cout0 cout1 vdd gnd
XCLA0 a0 a1 a2 a3 b0 b1 b2 b3 cin0     s0 s1 s2 s3 cout0 vdd gnd cla4
XBA cout0 cba vdd gnd inv SC=2
XBB cba cin1 vdd gnd inv SC=3
XCLA1 a4 a5 a6 a7 b4 b5 b6 b7 cin1     s4 s5 s6 s7 cout1 vdd gnd cla4
.ends buf8
