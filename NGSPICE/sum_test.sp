* ============================================================================
* sum_test.sp : functional check of one sum slice and bit 0 of the sum block
*
* Run: cd Spice/Blocks && ngspice -b sum_test.sp > ../../Logs/sum_test.log 2>&1
* ============================================================================
.param LAMBDA=0.09u
.include TSMC_180nm.txt
.include gates.sp
.include sum.sp

.param VP=0 VPB=1 VPC=0
.param VP0=0 VPB0=1 VC0=0
Vdd vdd 0 1.8
Vp  p  0 DC={VP}
Vpb pb 0 DC={VPB}
Vc  c  0 DC={VPC}
Vp0 p0 0 DC={VP0}
Vpb0 pb0 0 DC={VPB0}
Vc0 c0 0 DC={VC0}

Xslice p pb c s vdd 0 sum_slice
Xfull  p0 pb0 c0 s0 vdd 0 sum_slice

.control
echo "p=0 c=0 : expect s=0"
alter VP=0
alter VPB=1.8
alter Vc=0
alter VP0=0
alter VPB0=1.8
alter VC0=0
op
print v(s) v(s0)

echo "p=0 c=1 : expect s=1"
alter Vc=1.8
alter VC0=1.8
op
print v(s) v(s0)

echo "p=1 c=0 : expect s=1"
alter VP=1.8
alter VPB=0
alter Vc=0
alter VP0=1.8
alter VPB0=0
alter VC0=0
op
print v(s) v(s0)

echo "p=1 c=1 : expect s=0"
alter Vc=1.8
alter VC0=1.8
op
print v(s) v(s0)
.endc
.end
