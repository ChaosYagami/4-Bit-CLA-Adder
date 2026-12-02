* ============================================================================
* cgate_test.sp : functional check of the SIMD carry-gating cell
*
* Run: cd Spice/Blocks && ngspice -b cgate_test.sp > ../../Logs/cgate_test.log 2>&1
* ============================================================================
.param LAMBDA=0.09u
.include TSMC_180nm.txt
.include gates.sp
.include cgate.sp

Vdd vdd 0 1.8
Vco cout0 0 DC=0
Vmd simd_mode 0 DC=0
Xg cout0 simd_mode cin1 vdd 0 cgate

.control
echo "mode=0 cout0=0 -> cin1=0"
alter Vco=0
alter Vmd=0
op
print v(cin1)
echo "mode=0 cout0=1 -> cin1=1"
alter Vco=1.8
op
print v(cin1)
echo "mode=1 cout0=0 -> cin1=0"
alter Vco=0
alter Vmd=1.8
op
print v(cin1)
echo "mode=1 cout0=1 -> cin1=0"
alter Vco=1.8
op
print v(cin1)
.endc
.end
