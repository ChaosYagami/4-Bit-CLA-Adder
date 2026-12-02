* ============================================================================
* base8.sp : baseline direct 8-bit CLA, cout0 wired straight to cin1
* The simd_mode port is present for a like-for-like testbench but unused.
* ============================================================================
.subckt base8 a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin0 simd_mode s0 s1 s2 s3 s4 s5 s6 s7 cout0 cout1 vdd gnd
XCLA0 a0 a1 a2 a3 b0 b1 b2 b3 cin0     s0 s1 s2 s3 cout0 vdd gnd cla4
XCLA1 a4 a5 a6 a7 b4 b5 b6 b7 cout0    s4 s5 s6 s7 cout1 vdd gnd cla4
.ends base8
