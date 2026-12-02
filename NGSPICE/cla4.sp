* ============================================================================
* cla4.sp : the 4-bit carry lookahead adder, assembled from the three blocks
*
*   a[3:0], b[3:0], c0 --> P/G block --> carry block + sum block --> s[3:0], c4
*
* This is a pure combinational block. Needs gates.sp, pg.sp, cla.sp and sum.sp
* included first. The scale factors are declared in those files; all start at 1
* and are tuned in the optimisation step.
* ============================================================================
.subckt cla4 a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 vdd gnd
XPG  a0 a1 a2 a3 b0 b1 b2 b3 gb0 gb1 gb2 gb3 tb0 tb1 tb2 tb3 p0 p1 p2 p3 pb0 pb1 pb2 pb3 vdd gnd pg
XCLA gb0 gb1 gb2 gb3 tb0 tb1 tb2 tb3 c0 c1 c2 c3 c4 vdd gnd cla
XSUM p0 p1 p2 p3 pb0 pb1 pb2 pb3 c0 c1 c2 c3 s0 s1 s2 s3 vdd gnd sum
.ends cla4
