* ============================================================================
* sum.sp : sum block of the 4-bit CLA
*
* One slice per bit:
*   cb = INV(c)
*   s  = AOI22(p, c, pb, cb) = !(p.c + pb.cb) = p XOR c
* A static CMOS XOR needs both polarities of both inputs. p and pb come from
* Pg.sp; the slice makes cb itself. Bit 0 uses c0 directly.
* Needs gates.sp included first. SC_S and SC_CB are the sizing knobs, both 1.
* ============================================================================
.param SC_S=5/6 SC_CB=2/3

.subckt sum_slice p pb c s vdd gnd
XCB c cb vdd gnd inv SC={SC_CB}
XS  p c pb cb s vdd gnd aoi22 SC={SC_S}
.ends sum_slice

.subckt sum p0 p1 p2 p3 pb0 pb1 pb2 pb3 c0 c1 c2 c3 s0 s1 s2 s3 vdd gnd
X0 p0 pb0 c0 s0 vdd gnd sum_slice
X1 p1 pb1 c1 s1 vdd gnd sum_slice
X2 p2 pb2 c2 s2 vdd gnd sum_slice
X3 p3 pb3 c3 s3 vdd gnd sum_slice
.ends sum
