* ============================================================================
* pg_test.sp : functional check of one P/G slice and of the 4-bit P/G block
*
* Run: cd Spice/Blocks && ngspice -b pg_test.sp > ../../Logs/Pg_test.log 2>&1
* ============================================================================
.param LAMBDA=0.09u
.include TSMC_180nm.txt
.include gates.sp
.include pg.sp

.param VA=0 VB=0
Vdd vdd 0 1.8
Va a 0 DC={VA}
Vb b 0 DC={VB}

Xslice a b gb tb p pb vdd 0 pg_slice
Xfull a a a a b b b b ga0 ga1 ga2 ga3 ta0 ta1 ta2 ta3 pa0 pa1 pa2 pa3 pba0 pba1 pba2 pba3 vdd 0 pg

.control
echo "a=0 b=0 : expect gb=1 tb=1 p=0 pb=1"
alter VA=0
alter VB=0
op
print v(gb) v(tb) v(p) v(pb) v(ga0) v(ta0) v(pa0) v(pba0)

echo "a=0 b=1 : expect gb=1 tb=0 p=1 pb=0"
alter VB=1.8
op
print v(gb) v(tb) v(p) v(pb) v(ga0) v(ta0) v(pa0) v(pba0)

echo "a=1 b=0 : expect gb=1 tb=0 p=1 pb=0"
alter VA=1.8
alter VB=0
op
print v(gb) v(tb) v(p) v(pb) v(ga0) v(ta0) v(pa0) v(pba0)

echo "a=1 b=1 : expect gb=0 tb=0 p=0 pb=1"
alter VB=1.8
op
print v(gb) v(tb) v(p) v(pb) v(ga0) v(ta0) v(pa0) v(pba0)
.endc
.end
