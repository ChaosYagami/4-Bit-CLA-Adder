* undervolt.sp : combinational 4-bit CLA at a parameterised supply
* Own worst-case transition (found by search, NOT the handout vector):
*   A=0000 -> 1000, B=0000 -> 1111, c0=0 -> 0   (d0..d8 = 000000000 -> 011110000)
* Delay from c0 to C4, plus supply current for power.
.param LAMBDA=0.09u
.param VDD=1.8
.include TSMC_180nm.txt
.include gates.sp
.include pg.sp
.include cla.sp
.include sum.sp
.include cla4.sp
.param SC_G=2/3 SC_T=2/3 SC_P=5/6 SC_PB=3
.param SC_C0B=3 SC_C1=2/3 SC_C2=2/3 SC_C3=1 SC_G30=5/6 SC_T30=2/3 SC_C4B=2/3 SC_C4=3
.param SC_S=5/6 SC_CB=2/3
.subckt inv_drv a y vdd gnd
M1p ya a vdd vdd CMOSP W=2.52u L=0.18u
M1n ya a gnd gnd CMOSN W=0.9u L=0.18u
M2p y  ya vdd vdd CMOSP W=2.52u L=0.18u
M2n y  ya gnd gnd CMOSN W=0.9u L=0.18u
.ends
.subckt drv a y vdd gnd
X1 a ya vdd gnd inv_drv
X2 ya y vdd gnd inv_drv
.ends
.subckt inv_load a y vdd gnd
M1p y a vdd vdd CMOSP W=1.8u L=0.18u
M1n y a gnd gnd CMOSN W=0.9u L=0.18u
.ends
Vdd vdd 0 {VDD}
Vdrv vdd_drv 0 {VDD}
Vload vdd_load 0 {VDD}
* start state A=0 B=0 c0=0; worst-case end state A=1000 B=1111 c0=0
Va0 a0_src 0 PULSE(0 0 1n 50p 50p 10n 20n)
Va1 a1_src 0 DC=0
Va2 a2_src 0 DC=0
Va3 a3_src 0 PULSE(0 VDD 1n 50p 50p 10n 20n)
Vb0 b0_src 0 PULSE(0 VDD 1n 50p 50p 10n 20n)
Vb1 b1_src 0 PULSE(0 VDD 1n 50p 50p 10n 20n)
Vb2 b2_src 0 PULSE(0 VDD 1n 50p 50p 10n 20n)
Vb3 b3_src 0 PULSE(0 VDD 1n 50p 50p 10n 20n)
Vc0 c0_src 0 DC=0
XDa0 a0_src a0 vdd_drv 0 drv
XDa1 a1_src a1 vdd_drv 0 drv
XDa2 a2_src a2 vdd_drv 0 drv
XDa3 a3_src a3 vdd_drv 0 drv
XDb0 b0_src b0 vdd_drv 0 drv
XDb1 b1_src b1 vdd_drv 0 drv
XDb2 b2_src b2 vdd_drv 0 drv
XDb3 b3_src b3 vdd_drv 0 drv
XDc0 c0_src c0 vdd_drv 0 drv
Xadd a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 vdd 0 cla4
XL0 s0 ls0 vdd_load 0 inv_load
XL1 s1 ls1 vdd_load 0 inv_load
XL2 s2 ls2 vdd_load 0 inv_load
XL3 s3 ls3 vdd_load 0 inv_load
XL4 c4 lc4 vdd_load 0 inv_load
.tran 1p 12n 0 1p
.meas tran c4_hl trig v(a3) val=0.9*VDD td=1n rise=1 targ v(c4) val=0.5*VDD td=1n rise=1
.meas tran s3_hl trig v(a3) val=0.9*VDD td=1n rise=1 targ v(s3) val=0.5*VDD td=1n rise=1
.meas tran iavg avg i(Vdd) from=1n to=12n
.end
