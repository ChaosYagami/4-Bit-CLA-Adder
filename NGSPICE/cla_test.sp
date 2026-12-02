* ============================================================================
* cla_test.sp : directed functional check of the carry lookahead block
*
* Inputs are the INVERTED signals gb = !g and tb = !t, plus c0.
* Run: cd Spice/Blocks && ngspice -b cla_test.sp > ../../Logs/Cla_test.log 2>&1
* ============================================================================
.param LAMBDA=0.09u
.include TSMC_180nm.txt
.include gates.sp
.include cla.sp

.param VG0=1 VG1=1 VG2=1 VG3=1
.param VT0=1 VT1=1 VT2=1 VT3=1
.param VC0=0
Vdd vdd 0 1.8
Vg0 gb0 0 DC={VG0}
Vg1 gb1 0 DC={VG1}
Vg2 gb2 0 DC={VG2}
Vg3 gb3 0 DC={VG3}
Vt0 tb0 0 DC={VT0}
Vt1 tb1 0 DC={VT1}
Vt2 tb2 0 DC={VT2}
Vt3 tb3 0 DC={VT3}
Vc0 c0  0 DC={VC0}

Xcla gb0 gb1 gb2 gb3 tb0 tb1 tb2 tb3 c0 c1 c2 c3 c4 vdd 0 cla

.control
echo "A: all g=0 all t=0 c0=0 -> c1..c4 = 0 0 0 0"
alter VG0=1.8
alter VG1=1.8
alter VG2=1.8
alter VG3=1.8
alter VT0=1.8
alter VT1=1.8
alter VT2=1.8
alter VT3=1.8
alter VC0=0
op
print v(c1) v(c2) v(c3) v(c4)

echo "B: all g=0 all t=1 c0=1 -> 1 1 1 1"
alter VT0=0
alter VT1=0
alter VT2=0
alter VT3=0
alter VC0=1.8
op
print v(c1) v(c2) v(c3) v(c4)

echo "C: g0=1, t1..t3=1, c0=0 -> 1 1 1 1"
alter VG0=0
alter VC0=0
op
print v(c1) v(c2) v(c3) v(c4)

echo "D: g3=1, bits 0..2 g=0 t=1, c0=0 -> 0 0 0 1"
alter VG0=1.8
alter VG3=0
op
print v(c1) v(c2) v(c3) v(c4)

echo "E: all g=0 all t=0 c0=1 -> 0 0 0 0"
alter VG3=1.8
alter VT0=1.8
alter VT1=1.8
alter VT2=1.8
alter VT3=1.8
alter VC0=1.8
op
print v(c1) v(c2) v(c3) v(c4)

echo "F: all g=0 all t=1 c0=1 -> 1 1 1 1"
alter VT0=0
alter VT1=0
alter VT2=0
alter VT3=0
op
print v(c1) v(c2) v(c3) v(c4)
.endc
.end
