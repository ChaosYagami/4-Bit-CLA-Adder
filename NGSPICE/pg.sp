* ============================================================================
* pg.sp : propagate / generate block of the 4-bit CLA
*
* One slice per bit i, built from the step-2 gates:
*   gb_i = NAND2(a_i, b_i)   = !(a_i . b_i)   = g_bar  (inverted generate)
*   tb_i = NOR2(a_i, b_i)    = !(a_i + b_i)   = t_bar  (inverted transmit, t=a+b)
*   p_i  = AOI21(a_i, b_i, tb_i) = !(a.b + !(a+b)) = a_i XOR b_i
*   pb_i = INV(p_i)          = !p_i            for the sum block
*
* The carry block uses t = a+b rather than p = a XOR b: g + t.c = g + p.c,
* because when a=b=1 the generate term already forces the carry. t needs only
* one NOR2 from a,b, while p needs the AOI21, so t is available earlier.
*
* Needs gates.sp included first. SC_G, SC_T, SC_P, SC_PB are the sizing knobs;
* they start at 1 and are tuned in the optimisation step.
* ============================================================================
.param SC_G=2/3 SC_T=2/3 SC_P=5/6 SC_PB=3

.subckt pg_slice a b gb tb p pb vdd gnd
XG  a b gb    vdd gnd nand2 SC={SC_G}
XT  a b tb    vdd gnd nor2  SC={SC_T}
XP  a b tb p  vdd gnd aoi21 SC={SC_P}
XPB p   pb    vdd gnd inv   SC={SC_PB}
.ends pg_slice

.subckt pg a0 a1 a2 a3 b0 b1 b2 b3 gb0 gb1 gb2 gb3 tb0 tb1 tb2 tb3 p0 p1 p2 p3 pb0 pb1 pb2 pb3 vdd gnd
X0 a0 b0 gb0 tb0 p0 pb0 vdd gnd pg_slice
X1 a1 b1 gb1 tb1 p1 pb1 vdd gnd pg_slice
X2 a2 b2 gb2 tb2 p2 pb2 vdd gnd pg_slice
X3 a3 b3 gb3 tb3 p3 pb3 vdd gnd pg_slice
.ends pg
