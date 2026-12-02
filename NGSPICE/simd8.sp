* ============================================================================
* simd8.sp : SIMD-reconfigurable 8-bit adder (Part II Q1)
* Two instances of the SAME cla4 module plus the carry-gating cell.
* Purely combinational: no flip-flop on the carry between CLA0 and CLA1.
* Needs gates.sp, pg.sp, cla.sp, sum.sp, cla4.sp, cgate.sp included first.
* ============================================================================
.subckt simd8 a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin0 simd_mode s0 s1 s2 s3 s4 s5 s6 s7 cout0 cout1 vdd gnd
XCLA0 a0 a1 a2 a3 b0 b1 b2 b3 cin0     s0 s1 s2 s3 cout0 vdd gnd cla4
XCG   cout0 simd_mode cin1 vdd gnd cgate
XCLA1 a4 a5 a6 a7 b4 b5 b6 b7 cin1     s4 s5 s6 s7 cout1 vdd gnd cla4
.ends simd8
