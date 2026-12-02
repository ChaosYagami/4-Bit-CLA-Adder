* fig1i_flat_pex_test.sp : post-layout functional check of full Fig.1(i), flattened netlist
* Run: cd Spice/Blocks && ngspice -b fig1i_flat_pex_test.sp > ../../Logs/fig1i_flat_pex_test.log 2>&1
.param LAMBDA=0.09u
.include TSMC_180nm.txt
.include Top/fig1i_flat_pex_fixed.sp

.subckt drv a y vdd gnd
M1p ya a vdd vdd CMOSP W=2.52u L=0.18u
M1n ya a gnd gnd CMOSN W=0.9u L=0.18u
M2p y  ya vdd vdd CMOSP W=2.52u L=0.18u
M2n y  ya gnd gnd CMOSN W=0.9u L=0.18u
.meas tran d_s0 trig v(xcore.c0) val=0.9 td=1n rise=1 targ v(s0_out) val=0.9 td=1n rise=1
.meas tran d_s1 trig v(xcore.c0) val=0.9 td=1n rise=1 targ v(s1_out) val=0.9 td=1n rise=1
.meas tran d_s2 trig v(xcore.c0) val=0.9 td=1n rise=1 targ v(s2_out) val=0.9 td=1n rise=1
.meas tran d_s3 trig v(xcore.c0) val=0.9 td=1n rise=1 targ v(s3_out) val=0.9 td=1n rise=1
.meas tran d_c4 trig v(xcore.c0) val=0.9 td=1n rise=1 targ v(cout) val=0.9 td=1n rise=1
.ends drv

Vff vdd_ff 0 1.8
Vcore vdd_core 0 1.8
Vdrv vdd_drv 0 1.8
Vclk clk_src 0 PULSE(0 1.8 2n 50p 50p 0.95n 2n)
XKclk clk_src clk vdd_drv 0 drv

* d0..d8 = c0,a0,b0,a1,b1,a2,b2,a3,b3
Vd0 d0 0 PWL(0 0 1.5n 0 1.55n 1.8 3.5n 1.8 3.55n 0 10n 0)
Vd1 d1 0 PWL(0 0 1.5n 0 1.55n 1.8 5.5n 1.8 5.55n 0 10n 0)
Vd2 d2 0 PWL(0 0 1.5n 0 1.55n 1.8 5.5n 1.8 5.55n 0 10n 0)
Vd3 d3 0 PWL(0 0 1.5n 0 1.55n 1.8 3.5n 1.8 3.55n 0 10n 0)
Vd4 d4 0 DC=0
Vd5 d5 0 PWL(0 0 1.5n 0 1.55n 1.8 3.5n 1.8 3.55n 0 10n 0)
Vd6 d6 0 DC=0
Vd7 d7 0 PWL(0 0 1.5n 0 1.55n 1.8 3.5n 1.8 3.55n 0 5.5n 0 5.55n 1.8 10n 1.8)
Vd8 d8 0 PWL(0 0 5.5n 0 5.55n 1.8 10n 1.8)

Xcore d0 d1 d2 d3 d4 d5 d6 d7 d8 clk s0_out s1_out s2_out s3_out cout vdd_ff vdd_core gnd fig1i_flat_pex

.tran 1p 10n 0 1p










.meas tran d_s0 trig v(xcore.c0) val=0.9 td=1n rise=1 targ v(s0_out) val=0.9 td=1n rise=1
.meas tran d_s1 trig v(xcore.c0) val=0.9 td=1n rise=1 targ v(s1_out) val=0.9 td=1n rise=1
.meas tran d_s2 trig v(xcore.c0) val=0.9 td=1n rise=1 targ v(s2_out) val=0.9 td=1n rise=1
.meas tran d_s3 trig v(xcore.c0) val=0.9 td=1n rise=1 targ v(s3_out) val=0.9 td=1n rise=1
.meas tran d_c4 trig v(xcore.c0) val=0.9 td=1n rise=1 targ v(cout) val=0.9 td=1n rise=1
.end
