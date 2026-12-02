* fig1i_seq_pex.sp : period-sweep deck for extracted Fig.1(i) fmax / hold
* One vector per cycle: inputs settle TP/2 after each rising edge. Output of
* the vector launched at edge i is checked after edge i+2 (two-cycle latency).
.param LAMBDA=0.09u
.param TP=2n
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
Vclk clk_src 0 PULSE(0 1.8 0.2n 50p 50p {TP/2-50p} {TP})
* handout vector A=1111 B=0000 c0=1 applied from the first falling edge
.param VD0=1 VD1=1 VD2=0 VD3=1 VD4=0 VD5=1 VD6=0 VD7=1 VD8=0
Vd0 d0_src 0 PULSE(0 {VD0} 0.2n+TP/2 50p 50p 10n 20n)
Vd1 d1_src 0 PULSE(0 {VD1} 0.2n+TP/2 50p 50p 10n 20n)
Vd2 d2_src 0 PULSE(0 {VD2} 0.2n+TP/2 50p 50p 10n 20n)
Vd3 d3_src 0 PULSE(0 {VD3} 0.2n+TP/2 50p 50p 10n 20n)
Vd4 d4_src 0 PULSE(0 {VD4} 0.2n+TP/2 50p 50p 10n 20n)
Vd5 d5_src 0 PULSE(0 {VD5} 0.2n+TP/2 50p 50p 10n 20n)
Vd6 d6_src 0 PULSE(0 {VD6} 0.2n+TP/2 50p 50p 10n 20n)
Vd7 d7_src 0 PULSE(0 {VD7} 0.2n+TP/2 50p 50p 10n 20n)
Vd8 d8_src 0 PULSE(0 {VD8} 0.2n+TP/2 50p 50p 10n 20n)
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
.tran 1p 6n 0 2p
.end
