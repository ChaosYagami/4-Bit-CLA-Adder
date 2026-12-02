* simd8_worst.sp : worst-case tpd search for the SIMD adder
.param LAMBDA=0.09u
.param AB=0
.param BB=0
.param MD=0
.include TSMC_180nm.txt
.include gates.sp
.include pg.sp
.include cla.sp
.include sum.sp
.include cla4.sp
.include cgate.sp
.include simd8.sp
.subckt inv_drv a y vdd gnd
M1p y a vdd vdd CMOSP W={28*LAMBDA} L={2*LAMBDA} AS={5*28*LAMBDA*LAMBDA} PS={10*LAMBDA+2*28*LAMBDA} AD={5*28*LAMBDA*LAMBDA} PD={10*LAMBDA+2*28*LAMBDA}
M1n y a gnd gnd CMOSN W={10*LAMBDA} L={2*LAMBDA} AS={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
.ends
.subckt drv a y vdd gnd
X1 a ya vdd gnd inv_drv
X2 ya y vdd gnd inv_drv
.ends
.subckt inv_load a y vdd gnd
M1p y a vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA} AS={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
M1n y a gnd gnd CMOSN W={10*LAMBDA} L={2*LAMBDA} AS={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
.ends
Vcore vdd_core 0 1.8
Vdrv vdd_drv 0 1.8
Vload vdd_load 0 1.8
Va0 a0_src 0 DC={int(AB/2^0)%2*1.8}
Vb0 b0_src 0 DC={int(BB/2^0)%2*1.8}
Va1 a1_src 0 DC={int(AB/2^1)%2*1.8}
Vb1 b1_src 0 DC={int(BB/2^1)%2*1.8}
Va2 a2_src 0 DC={int(AB/2^2)%2*1.8}
Vb2 b2_src 0 DC={int(BB/2^2)%2*1.8}
Va3 a3_src 0 DC={int(AB/2^3)%2*1.8}
Vb3 b3_src 0 DC={int(BB/2^3)%2*1.8}
Va4 a4_src 0 DC={int(AB/2^4)%2*1.8}
Vb4 b4_src 0 DC={int(BB/2^4)%2*1.8}
Va5 a5_src 0 DC={int(AB/2^5)%2*1.8}
Vb5 b5_src 0 DC={int(BB/2^5)%2*1.8}
Va6 a6_src 0 DC={int(AB/2^6)%2*1.8}
Vb6 b6_src 0 DC={int(BB/2^6)%2*1.8}
Va7 a7_src 0 DC={int(AB/2^7)%2*1.8}
Vb7 b7_src 0 DC={int(BB/2^7)%2*1.8}
Vci ci_src 0 PWL(0 0 1.95n 0 2n 1.8 8n 1.8)
Vmd md_src 0 DC={MD*1.8}
XDa0 a0_src a0 vdd_drv 0 drv
XDb0 b0_src b0 vdd_drv 0 drv
XDa1 a1_src a1 vdd_drv 0 drv
XDb1 b1_src b1 vdd_drv 0 drv
XDa2 a2_src a2 vdd_drv 0 drv
XDb2 b2_src b2 vdd_drv 0 drv
XDa3 a3_src a3 vdd_drv 0 drv
XDb3 b3_src b3 vdd_drv 0 drv
XDa4 a4_src a4 vdd_drv 0 drv
XDb4 b4_src b4 vdd_drv 0 drv
XDa5 a5_src a5 vdd_drv 0 drv
XDb5 b5_src b5 vdd_drv 0 drv
XDa6 a6_src a6 vdd_drv 0 drv
XDb6 b6_src b6 vdd_drv 0 drv
XDa7 a7_src a7 vdd_drv 0 drv
XDb7 b7_src b7 vdd_drv 0 drv
XDci ci_src cin0 vdd_drv 0 drv
XDmd md_src simd_mode vdd_drv 0 drv
Xsimd a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin0 simd_mode s0 s1 s2 s3 s4 s5 s6 s7 cout0 cout1 vdd_core 0 simd8
XL0 s0 ls0 vdd_load 0 inv_load
XL1 s1 ls1 vdd_load 0 inv_load
XL2 s2 ls2 vdd_load 0 inv_load
XL3 s3 ls3 vdd_load 0 inv_load
XL4 s4 ls4 vdd_load 0 inv_load
XL5 s5 ls5 vdd_load 0 inv_load
XL6 s6 ls6 vdd_load 0 inv_load
XL7 s7 ls7 vdd_load 0 inv_load
.tran 1p 6n 0 1p
.meas tran d0_hl trig v(cin0) val=0.9 td=1n rise=1 targ v(s0) val=0.9 td=1n fall=1
.meas tran d0_lh trig v(cin0) val=0.9 td=1n rise=1 targ v(s0) val=0.9 td=1n rise=1
.meas tran d1_hl trig v(cin0) val=0.9 td=1n rise=1 targ v(s1) val=0.9 td=1n fall=1
.meas tran d1_lh trig v(cin0) val=0.9 td=1n rise=1 targ v(s1) val=0.9 td=1n rise=1
.meas tran d2_hl trig v(cin0) val=0.9 td=1n rise=1 targ v(s2) val=0.9 td=1n fall=1
.meas tran d2_lh trig v(cin0) val=0.9 td=1n rise=1 targ v(s2) val=0.9 td=1n rise=1
.meas tran d3_hl trig v(cin0) val=0.9 td=1n rise=1 targ v(s3) val=0.9 td=1n fall=1
.meas tran d3_lh trig v(cin0) val=0.9 td=1n rise=1 targ v(s3) val=0.9 td=1n rise=1
.meas tran d4_hl trig v(cin0) val=0.9 td=1n rise=1 targ v(s4) val=0.9 td=1n fall=1
.meas tran d4_lh trig v(cin0) val=0.9 td=1n rise=1 targ v(s4) val=0.9 td=1n rise=1
.meas tran d5_hl trig v(cin0) val=0.9 td=1n rise=1 targ v(s5) val=0.9 td=1n fall=1
.meas tran d5_lh trig v(cin0) val=0.9 td=1n rise=1 targ v(s5) val=0.9 td=1n rise=1
.meas tran d6_hl trig v(cin0) val=0.9 td=1n rise=1 targ v(s6) val=0.9 td=1n fall=1
.meas tran d6_lh trig v(cin0) val=0.9 td=1n rise=1 targ v(s6) val=0.9 td=1n rise=1
.meas tran d7_hl trig v(cin0) val=0.9 td=1n rise=1 targ v(s7) val=0.9 td=1n fall=1
.meas tran d7_lh trig v(cin0) val=0.9 td=1n rise=1 targ v(s7) val=0.9 td=1n rise=1
.end
