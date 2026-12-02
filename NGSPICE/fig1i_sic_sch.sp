* fig1i_sic_pex.sp : in-circuit adder delay of the extracted Fig.1(i) (I.9 style)
* Two clock edges: 0.2 ns loads the start state, 1.5 ns launches the transition.
* Input PULSEs: first level at 0.85 ns (before launch), second level held after.
* Delay measured at the adder nets inside xcore, from the toggled input
* register Q 50% crossing to each adder output's last 50% crossing.
.param LAMBDA=0.09u
.include TSMC_180nm.txt
.include gates.sp
.include pg.sp
.include cla.sp
.include sum.sp
.include cla4.sp
.include dff_tspc.sp
.include fig1i.sp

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

Vff vdd_ff 0 1.8
Vcore vdd_core 0 1.8
Vdrv vdd_drv 0 1.8
Vload vdd_load 0 1.8
Vclk clk_src 0 PULSE(0 1.8 0.2n 50p 50p 0.6n 1.3n)

.param V0d0=0 V1d0=1 V0d1=0 V1d1=1 V0d2=0 V1d2=1 V0d3=0 V1d3=1 V0d4=0 V1d4=1
.param V0d5=0 V1d5=1 V0d6=0 V1d6=1 V0d7=0 V1d7=1 V0d8=0 V1d8=1
Vd0 d0_src 0 PULSE({V0d0} {V1d0} 0.85n 50p 50p 10n 20n)
Vd1 d1_src 0 PULSE({V0d1} {V1d1} 0.85n 50p 50p 10n 20n)
Vd2 d2_src 0 PULSE({V0d2} {V1d2} 0.85n 50p 50p 10n 20n)
Vd3 d3_src 0 PULSE({V0d3} {V1d3} 0.85n 50p 50p 10n 20n)
Vd4 d4_src 0 PULSE({V0d4} {V1d4} 0.85n 50p 50p 10n 20n)
Vd5 d5_src 0 PULSE({V0d5} {V1d5} 0.85n 50p 50p 10n 20n)
Vd6 d6_src 0 PULSE({V0d6} {V1d6} 0.85n 50p 50p 10n 20n)
Vd7 d7_src 0 PULSE({V0d7} {V1d7} 0.85n 50p 50p 10n 20n)
Vd8 d8_src 0 PULSE({V0d8} {V1d8} 0.85n 50p 50p 10n 20n)
XDd0 d0_src d0 vdd_drv 0 drv
XDd1 d1_src d1 vdd_drv 0 drv
XDd2 d2_src d2 vdd_drv 0 drv
XDd3 d3_src d3 vdd_drv 0 drv
XDd4 d4_src d4 vdd_drv 0 drv
XDd5 d5_src d5 vdd_drv 0 drv
XDd6 d6_src d6 vdd_drv 0 drv
XDd7 d7_src d7 vdd_drv 0 drv
XDd8 d8_src d8 vdd_drv 0 drv
XDclk clk_src clk vdd_drv 0 drv

Xcore d0 d1 d2 d3 d4 d5 d6 d7 d8 clk q0 q1 q2 q3 q4 vdd_ff vdd_core gnd fig1i
XL0 q0 lq0 vdd_load 0 inv_load
XL1 q1 lq1 vdd_load 0 inv_load
XL2 q2 lq2 vdd_load 0 inv_load
XL3 q3 lq3 vdd_load 0 inv_load
XL4 q4 lq4 vdd_load 0 inv_load

.tran 1p 2.7n 0 2p
.end
