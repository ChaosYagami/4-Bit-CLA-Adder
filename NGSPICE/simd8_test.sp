* ============================================================================
* simd8_test.sp : functional check of the SIMD adder in both modes
*
* Run: cd Spice/Blocks && ngspice -b simd8_test.sp > ../../Logs/simd8_test.log 2>&1
* ============================================================================
.param LAMBDA=0.09u
.include TSMC_180nm.txt
.include gates.sp
.include pg.sp
.include cla.sp
.include sum.sp
.include cla4.sp
.include cgate.sp
.include simd8.sp
.include base8.sp

Vdd vdd 0 1.8
Va0 a0 0 DC=0
Va1 a1 0 DC=0
Va2 a2 0 DC=0
Va3 a3 0 DC=0
Va4 a4 0 DC=0
Va5 a5 0 DC=0
Va6 a6 0 DC=0
Va7 a7 0 DC=0
Vb0 b0 0 DC=0
Vb1 b1 0 DC=0
Vb2 b2 0 DC=0
Vb3 b3 0 DC=0
Vb4 b4 0 DC=0
Vb5 b5 0 DC=0
Vb6 b6 0 DC=0
Vb7 b7 0 DC=0
Vci cin0 0 DC=0
Vmd simd_mode 0 DC=0

Xsim a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin0 simd_mode s0 s1 s2 s3 s4 s5 s6 s7 cout0 cout1 vdd 0 simd8

.control
echo "mode0: A=0000 B=0000 cin0=0 -> sum=00000000 cout0=0 cout1=0"
op
print v(s0) v(s1) v(s2) v(s3) v(s4) v(s5) v(s6) v(s7) v(cout0) v(cout1)

alter Va0=1.8
alter Va1=1.8
alter Va2=1.8
alter Va3=1.8
alter Va4=1.8
alter Va5=1.8
alter Va6=1.8
alter Va7=1.8
alter Vci=1.8
echo "mode0: A=00FF B=0000 cin0=1 -> sum=00000000 cout0=1 cout1=1"
op
print v(s0) v(s1) v(s2) v(s3) v(s4) v(s5) v(s6) v(s7) v(cout0) v(cout1)

alter Va0=1.8
alter Va1=1.8
alter Va2=1.8
alter Va3=1.8
alter Va4=0
alter Va5=0
alter Va6=0
alter Va7=0
alter Vb0=1.8
alter Vb1=0
alter Vb2=0
alter Vb3=0
alter Vb4=0
alter Vb5=0
alter Vb6=0
alter Vb7=0
alter Vci=0
alter Vmd=1.8
echo "mode1: A=000F B=0001 cin0=0 -> lane0 sum0=0 cout0=1, lane1 sum00 cout1=0"
op
print v(s0) v(s1) v(s2) v(s3) v(s4) v(s5) v(s6) v(s7) v(cout0) v(cout1)
.endc
.end
