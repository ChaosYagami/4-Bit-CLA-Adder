* ============================================================================
* cla4_test.sp : directed functional check of the assembled 4-bit CLA
*
* Run: cd Spice/Blocks && ngspice -b cla4_test.sp > ../../Logs/cla4_test.log 2>&1
* ============================================================================
.param LAMBDA=0.09u
.include TSMC_180nm.txt
.include gates.sp
.include pg.sp
.include cla.sp
.include sum.sp
.include cla4.sp

Vdd vdd 0 1.8
Va0 a0 0 DC=0
Va1 a1 0 DC=0
Va2 a2 0 DC=0
Va3 a3 0 DC=0
Vb0 b0 0 DC=0
Vb1 b1 0 DC=0
Vb2 b2 0 DC=0
Vb3 b3 0 DC=0
Vc0 c0 0 DC=0

Xadd a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 vdd 0 cla4

.control
echo "1: A=0000 B=0000 c0=0 -> sum=0000 c4=0"
alter Va0=0
alter Va1=0
alter Va2=0
alter Va3=0
alter Vb0=0
alter Vb1=0
alter Vb2=0
alter Vb3=0
alter Vc0=0
op
print v(s0) v(s1) v(s2) v(s3) v(c4)

echo "2: A=1111 B=0000 c0=1 -> sum=0000 c4=1 (handout vector)"
alter Va0=1.8
alter Va1=1.8
alter Va2=1.8
alter Va3=1.8
alter Vc0=1.8
op
print v(s0) v(s1) v(s2) v(s3) v(c4)

echo "3: A=0001 B=0001 c0=0 -> sum=0010 c4=0"
alter Va0=1.8
alter Va1=0
alter Va2=0
alter Va3=0
alter Vb0=1.8
alter Vb1=0
alter Vb2=0
alter Vb3=0
alter Vc0=0
op
print v(s0) v(s1) v(s2) v(s3) v(c4)

echo "4: A=1000 B=1000 c0=0 -> sum=0000 c4=1"
alter Va0=0
alter Va1=0
alter Va2=0
alter Va3=1.8
alter Vb0=0
alter Vb1=0
alter Vb2=0
alter Vb3=1.8
op
print v(s0) v(s1) v(s2) v(s3) v(c4)
.endc
.end
