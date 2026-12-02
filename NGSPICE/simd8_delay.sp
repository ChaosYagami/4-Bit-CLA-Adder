* simd8_delay.sp : handout-vector delay for simd8 / base8 / buf8
* Run: cd Spice/Blocks && ngspice -b simd8_delay.sp > ../../Logs/simd8_delay.log 2>&1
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
.include buf8.sp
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
Va0 a0_src 0 DC=1.8
Vb0 b0_src 0 DC=0
Va1 a1_src 0 DC=1.8
Vb1 b1_src 0 DC=0
Va2 a2_src 0 DC=1.8
Vb2 b2_src 0 DC=0
Va3 a3_src 0 DC=1.8
Vb3 b3_src 0 DC=0
Va4 a4_src 0 DC=1.8
Vb4 b4_src 0 DC=0
Va5 a5_src 0 DC=1.8
Vb5 b5_src 0 DC=0
Va6 a6_src 0 DC=1.8
Vb6 b6_src 0 DC=0
Va7 a7_src 0 DC=1.8
Vb7 b7_src 0 DC=0
Vci ci_src 0 PWL(0 0 1.95n 0 2n 1.8 5.95n 1.8 6n 0 8n 0)
Vmd md_src 0 DC=0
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
Xsimd a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin0 simd_mode ssimd_0 ssimd_1 ssimd_2 ssimd_3 ssimd_4 ssimd_5 ssimd_6 ssimd_7 c0simd c1simd vdd_core 0 simd8
XLsimd0 ssimd_0 lssimd_0 vdd_load 0 inv_load
XLsimd1 ssimd_1 lssimd_1 vdd_load 0 inv_load
XLsimd2 ssimd_2 lssimd_2 vdd_load 0 inv_load
XLsimd3 ssimd_3 lssimd_3 vdd_load 0 inv_load
XLsimd4 ssimd_4 lssimd_4 vdd_load 0 inv_load
XLsimd5 ssimd_5 lssimd_5 vdd_load 0 inv_load
XLsimd6 ssimd_6 lssimd_6 vdd_load 0 inv_load
XLsimd7 ssimd_7 lssimd_7 vdd_load 0 inv_load
XLsimdc c1simd lcsimd vdd_load 0 inv_load
Xbase a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin0 simd_mode sbase_0 sbase_1 sbase_2 sbase_3 sbase_4 sbase_5 sbase_6 sbase_7 c0base c1base vdd_core 0 base8
XLbase0 sbase_0 lsbase_0 vdd_load 0 inv_load
XLbase1 sbase_1 lsbase_1 vdd_load 0 inv_load
XLbase2 sbase_2 lsbase_2 vdd_load 0 inv_load
XLbase3 sbase_3 lsbase_3 vdd_load 0 inv_load
XLbase4 sbase_4 lsbase_4 vdd_load 0 inv_load
XLbase5 sbase_5 lsbase_5 vdd_load 0 inv_load
XLbase6 sbase_6 lsbase_6 vdd_load 0 inv_load
XLbase7 sbase_7 lsbase_7 vdd_load 0 inv_load
XLbasec c1base lcbase vdd_load 0 inv_load
Xbuf a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin0 simd_mode sbuf_0 sbuf_1 sbuf_2 sbuf_3 sbuf_4 sbuf_5 sbuf_6 sbuf_7 c0buf c1buf vdd_core 0 buf8
XLbuf0 sbuf_0 lsbuf_0 vdd_load 0 inv_load
XLbuf1 sbuf_1 lsbuf_1 vdd_load 0 inv_load
XLbuf2 sbuf_2 lsbuf_2 vdd_load 0 inv_load
XLbuf3 sbuf_3 lsbuf_3 vdd_load 0 inv_load
XLbuf4 sbuf_4 lsbuf_4 vdd_load 0 inv_load
XLbuf5 sbuf_5 lsbuf_5 vdd_load 0 inv_load
XLbuf6 sbuf_6 lsbuf_6 vdd_load 0 inv_load
XLbuf7 sbuf_7 lsbuf_7 vdd_load 0 inv_load
XLbufc c1buf lcbuf vdd_load 0 inv_load
.tran 1p 8n 0 1p
.meas tran simd_hl trig v(cin0) val=0.9 td=1n rise=1 targ v(ssimd_7) val=0.9 td=1n fall=1
.meas tran simd_lh trig v(cin0) val=0.9 td=5n fall=1 targ v(ssimd_7) val=0.9 td=5n rise=1
.meas tran base_hl trig v(cin0) val=0.9 td=1n rise=1 targ v(sbase_7) val=0.9 td=1n fall=1
.meas tran base_lh trig v(cin0) val=0.9 td=5n fall=1 targ v(sbase_7) val=0.9 td=5n rise=1
.meas tran buf_hl trig v(cin0) val=0.9 td=1n rise=1 targ v(sbuf_7) val=0.9 td=1n fall=1
.meas tran buf_lh trig v(cin0) val=0.9 td=5n fall=1 targ v(sbuf_7) val=0.9 td=5n rise=1
.end
