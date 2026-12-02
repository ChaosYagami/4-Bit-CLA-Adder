* fig1i_pex_test.sp : post-layout functional check of the full registered circuit
* Run: cd Spice/Blocks && ngspice -b fig1i_pex_test.sp > ../../Logs/fig1i_pex_test.log 2>&1
.param LAMBDA=0.09u
.include TSMC_180nm.txt
.include Top/fig1i_pex.sp

* --- handout-style two-inverter driver for the clock ---
.subckt drv a y vdd gnd
M1p ya a vdd vdd CMOSP W=2.52u L=0.18u
M1n ya a gnd gnd CMOSN W=0.9u L=0.18u
M2p y  ya vdd vdd CMOSP W=2.52u L=0.18u
M2n y  ya gnd gnd CMOSN W=0.9u L=0.18u
.ends drv

Vff vdd_ff 0 1.8
Vcore vdd_core 0 1.8
Vdrv vdd_drv 0 1.8
Vclk clk_src 0 PULSE(0 1.8 2n 50p 50p 0.95n 2n)
XKclk clk_src clk vdd_drv 0 drv

* vec1 A=1111 B=0000 c0=1, vec2 A=0001 B=0001 c0=0, vec3 A=1000 B=1000 c0=0
* inputs enter at the registered inputs d0..d8 = c0,a0,b0,a1,b1,a2,b2,a3,b3
Vd0 d0 0 PWL(0 0 1.5n 0 1.55n 1.8 3.5n 1.8 3.55n 0 10n 0)
Vd1 d1 0 PWL(0 0 1.5n 0 1.55n 1.8 5.5n 1.8 5.55n 0 10n 0)
Vd2 d2 0 PWL(0 0 1.5n 0 1.55n 1.8 5.5n 1.8 5.55n 0 10n 0)
Vd3 d3 0 PWL(0 0 1.5n 0 1.55n 1.8 3.5n 1.8 3.55n 0 10n 0)
Vd4 d4 0 DC=0
Vd5 d5 0 DC=0
Vd6 d6 0 PWL(0 0 1.5n 0 1.55n 1.8 3.5n 1.8 3.55n 0 10n 0)
Vd7 d7 0 DC=0
Vd8 d8 0 PWL(0 0 5.5n 0 5.55n 1.8 10n 1.8)

* extracted top subckt ports: d0..d8 clk q0..q4 (register supply) vdd_core
Xcore d0 d1 d2 d3 d4 d5 d6 d7 d8 clk s0_out s1_out s2_out s3_out cout vdd_ff vdd_core fig1i_pex

* initialise every TSPC internal qbar node high (as in the schematic test)

.ic v(xcore.rin/r1/m9/y)=1.8
.ic v(xcore.rin/r2/m9/y)=1.8
.ic v(xcore.rin/r3/m9/y)=1.8
.ic v(xcore.rin/r4/m9/y)=1.8
.ic v(xcore.rin/r5/m9/y)=1.8
.ic v(xcore.rin/r6/m9/y)=1.8
.ic v(xcore.rin/r7/m9/y)=1.8
.ic v(xcore.rin/r8/m9/y)=1.8
.ic v(xcore.rout/r0/m9/y)=1.8
.ic v(xcore.rout/r1/m9/y)=1.8
.ic v(xcore.rout/r2/m9/y)=1.8
.ic v(xcore.rout/r3/m9/y)=1.8
.ic v(xcore.rout/r4/m9/y)=1.8
.ic v(xcore.xrin.r0.m9/y)=1.8
.ic v(xcore.xrin.r0/m9/y)=1.8
.ic v(xcore.xrin.r1.m9/y)=1.8
.ic v(xcore.xrin.r2.m9/y)=1.8
.ic v(xcore.xrin.r3.m9/y)=1.8
.ic v(xcore.xrin.r4.m9/y)=1.8
.ic v(xcore.xrin.r5.m9/y)=1.8
.ic v(xcore.xrin.r6.m9/y)=1.8
.ic v(xcore.xrin.r7.m9/y)=1.8
.ic v(xcore.xrin.r8.m9/y)=1.8
.ic v(xcore.xrout.r0.m9/y)=1.8
.ic v(xcore.xrout.r1.m9/y)=1.8
.ic v(xcore.xrout.r2.m9/y)=1.8
.ic v(xcore.xrout.r3.m9/y)=1.8
.ic v(xcore.xrout.r4.m9/y)=1.8

.tran 1p 10n 0 1p
.meas tran t1_s0 find v(s0_out) at=5n
.meas tran t1_s1 find v(s1_out) at=5n
.meas tran t1_s2 find v(s2_out) at=5n
.meas tran t1_s3 find v(s3_out) at=5n
.meas tran t1_c4 find v(cout) at=5n
.meas tran t2_s0 find v(s0_out) at=7n
.meas tran t2_s1 find v(s1_out) at=7n
.meas tran t2_c4 find v(cout) at=7n
.meas tran t3_s0 find v(s0_out) at=9n
.meas tran t3_c4 find v(cout) at=9n
.end
