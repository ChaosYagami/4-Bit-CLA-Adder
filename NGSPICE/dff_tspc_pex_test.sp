* ============================================================================
* dff_tspc_pex_test.sp : post-layout functional check of the TSPC flip-flop (step 10)
*
* D changes 1 ns after each clock edge, so setup and hold are satisfied.
* Expected: before the first capture Q=0; after the 3 ns edge Q=1;
* after the 5 ns edge Q=0; after the 7 ns edge Q=1.
*
* Run: cd Spice/Blocks && ngspice -b dff_tspc_test.sp > ../../Logs/dff_tspc_test.log 2>&1
* ============================================================================
.param LAMBDA=0.09u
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
Vd d_src 0 PWL(0 0 2n 0 2.05n 1.8 4n 1.8 4.05n 0 6n 0 6.05n 1.8 9n 1.8)
XDd d_src d vdd_drv 0 drv
XDc clk_src clk vdd_drv 0 drv
XFF d clk q vdd_ff 0 dff_tspc_pex
XL0 q qb0 vdd_load 0 inv_load

.ic v(xff.xm9.y)=1.8

.tran 1p 9n 0 1p
.meas tran q_init find v(q) at=0.8n
.meas tran q_after3 find v(q) at=3.8n
.meas tran q_after5 find v(q) at=5.8n
.meas tran q_after7 find v(q) at=7.8n
.end
