* ============================================================================
* dff_tspc_timing.sp : tcq, setup and hold characterisation of the TSPC DFF
*
* One deck per measurement point: TD is the time at which D changes, and the
* test clock edge is at 3 ns. The shell sweep copies this file with different
* TD values; another copy swaps the PWL polarity for falling data.
*
* Run (nominal rising data, TD=2n):
*   cd Spice/Blocks && ngspice -b dff_tspc_timing.sp > ../../Logs/dff_tspc_timing.log 2>&1
* ============================================================================
.param LAMBDA=0.09u
.param TD=2n
.include TSMC_180nm.txt
.include Cells/dff_tspc_pex.sp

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

Vff vdd_ff 0 1.8
Vdrv vdd_drv 0 1.8
Vload vdd_load 0 1.8

Vclk clk_src 0 PULSE(0 1.8 1n 50p 50p 0.95n 2n)
Vd d_src 0 PWL(0 0 {TD} 0 {TD+50p} 1.8 8n 1.8)
XDd d_src d vdd_drv 0 drv
XDc clk_src clk vdd_drv 0 drv
XFF d clk q vdd_ff 0 dff_tspc_pex
XL0 q qb0 vdd_load 0 inv_load

.ic v(xff.m9/y)=1.8

.tran 1p 6n 0 1p
.meas tran tcq trig v(clk) val=0.9 td=2.5n rise=1 targ v(q) val=0.9 td=2.5n rise=1
.meas tran clk_edge when v(clk)=0.9 rise=1
.meas tran d_edge when v(d)=0.9 rise=1
.meas tran qcap find v(q) at=4.5n
.end
