* ============================================================================
* cla4_delay.sp : delay characterisation of the assembled 4-bit CLA
*
* The handout vector A=1111, B=0000 with c0 toggling 0->1 (and back) is driven
* through the standard two-inverter driver, and every output drives the
* handout's 20/10 lambda inverter load. Delays are measured 50%-to-50% from the
* adder's c0 PIN (after the driver) to each output PIN, in both directions.
*
* A and B are set with the .param bits AB0..AB3 and BB0..BB3 below, so another
* vector can be measured by editing those eight lines (or by a sed copy).
*
* Run: cd Spice/Blocks && ngspice -b cla4_delay.sp > ../../Logs/cla4_delay.log 2>&1
* ============================================================================
.param LAMBDA=0.09u
.include TSMC_180nm.txt
.include gates.sp
.include pg.sp
.include cla.sp
.include sum.sp
.include cla4.sp

* ---- sizing overrides (set by the optimisation sweep) ---------------------
.param SC_G=2/3 SC_T=2/3 SC_P=5/6 SC_PB=3
.param SC_C0B=3 SC_C1=2/3 SC_C2=2/3 SC_C3=1 SC_G30=5/6 SC_T30=2/3 SC_C4B=2/3 SC_C4=3
.param SC_S=5/6 SC_CB=2/3

* handout vector: A = 1111, B = 0000
.param AB0=1 AB1=1 AB2=1 AB3=1
.param BB0=0 BB1=0 BB2=0 BB3=0

* ---- local copies of the shared driver and load cells ---------------------
.subckt inv_drv a y vdd gnd
M1p y a vdd vdd CMOSP W={28*LAMBDA} L={2*LAMBDA} AS={5*28*LAMBDA*LAMBDA} PS={10*LAMBDA+2*28*LAMBDA} AD={5*28*LAMBDA*LAMBDA} PD={10*LAMBDA+2*28*LAMBDA}
M1n y a gnd gnd CMOSN W={10*LAMBDA} L={2*LAMBDA} AS={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
.ends inv_drv
.subckt drv a y vdd gnd
X1 a ya vdd gnd inv_drv
X2 ya y vdd gnd inv_drv
.ends drv
.subckt inv_load a y vdd gnd
M1p y a vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA} AS={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
M1n y a gnd gnd CMOSN W={10*LAMBDA} L={2*LAMBDA} AS={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
.ends inv_load

* ---- supplies -------------------------------------------------------------
Vcore vdd_core 0 1.8
Vdrv  vdd_drv  0 1.8
Vload vdd_load 0 1.8

* ---- static inputs through drivers ----------------------------------------
Va0 a0_src 0 DC={AB0*1.8}
Va1 a1_src 0 DC={AB1*1.8}
Va2 a2_src 0 DC={AB2*1.8}
Va3 a3_src 0 DC={AB3*1.8}
Vb0 b0_src 0 DC={BB0*1.8}
Vb1 b1_src 0 DC={BB1*1.8}
Vb2 b2_src 0 DC={BB2*1.8}
Vb3 b3_src 0 DC={BB3*1.8}
XDa0 a0_src a0 vdd_drv 0 drv
XDa1 a1_src a1 vdd_drv 0 drv
XDa2 a2_src a2 vdd_drv 0 drv
XDa3 a3_src a3 vdd_drv 0 drv
XDb0 b0_src b0 vdd_drv 0 drv
XDb1 b1_src b1 vdd_drv 0 drv
XDb2 b2_src b2 vdd_drv 0 drv
XDb3 b3_src b3 vdd_drv 0 drv

* ---- c0 toggles at 2 ns (rise) and 6 ns (fall) -----------------------------
Vc0 c0_src 0 PWL(0 0 1.95n 0 2n 1.8 5.95n 1.8 6n 0 8n 0)
XDc0 c0_src c0 vdd_drv 0 drv

Xadd a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 vdd_core 0 cla4

* ---- handout inverter load on every output -------------------------------
XLs0 s0 ls0 vdd_load 0 inv_load
XLs1 s1 ls1 vdd_load 0 inv_load
XLs2 s2 ls2 vdd_load 0 inv_load
XLs3 s3 ls3 vdd_load 0 inv_load
XLc4 c4 lc4 vdd_load 0 inv_load

* ---- experiment -----------------------------------------------------------
.tran 1p 8n 0 1p
.print tran v(c0) v(s0) v(s3) v(c4)
* rising c0 edge at ~2 ns: sums fall (tpHL), c4 rises (tpLH)
.meas tran s0_hl trig v(c0) val=0.9 td=1.9n rise=1 targ v(s0) val=0.9 td=1.9n fall=1
.meas tran s1_hl trig v(c0) val=0.9 td=1.9n rise=1 targ v(s1) val=0.9 td=1.9n fall=1
.meas tran s2_hl trig v(c0) val=0.9 td=1.9n rise=1 targ v(s2) val=0.9 td=1.9n fall=1
.meas tran s3_hl trig v(c0) val=0.9 td=1.9n rise=1 targ v(s3) val=0.9 td=1.9n fall=1
.meas tran c4_lh trig v(c0) val=0.9 td=1.9n rise=1 targ v(c4) val=0.9 td=1.9n rise=1
* falling c0 edge at ~6 ns: sums rise (tpLH), c4 falls (tpHL)
.meas tran s0_lh trig v(c0) val=0.9 td=5.9n fall=1 targ v(s0) val=0.9 td=5.9n rise=1
.meas tran s1_lh trig v(c0) val=0.9 td=5.9n fall=1 targ v(s1) val=0.9 td=5.9n rise=1
.meas tran s2_lh trig v(c0) val=0.9 td=5.9n fall=1 targ v(s2) val=0.9 td=5.9n rise=1
.meas tran s3_lh trig v(c0) val=0.9 td=5.9n fall=1 targ v(s3) val=0.9 td=5.9n rise=1
.meas tran c4_hl trig v(c0) val=0.9 td=5.9n fall=1 targ v(c4) val=0.9 td=5.9n fall=1
.end
