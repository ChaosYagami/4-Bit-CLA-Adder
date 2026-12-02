* ============================================================================
* fig1i_core.sp : the full registered circuit of Fig. 1(i)
*
* 9 input DFFs (a0..a3, b0..b3, c0) -> 4-bit CLA -> 5 output DFFs (s0..s3, c4)
* Every clock and data pin has a standard driver. Each output DFF Q drives the
* handout's 20/10 lambda inverter on a separate supply.
* Supplies: vdd_ff (14 DFFs), vdd_core (adder), vdd_drv (drivers), vdd_load.
* Purely combinational adder; registers only at the boundary (handout Fig 1).
* ============================================================================
.param LAMBDA=0.09u
.include TSMC_180nm.txt
.include gates.sp
.include pg.sp
.include cla.sp
.include sum.sp
.include cla4.sp
.include dff_tspc.sp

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

* ---- data drivers ----------------------------------------------------------
XDa0 a0_src da0 vdd_drv 0 drv
XDa1 a1_src da1 vdd_drv 0 drv
XDa2 a2_src da2 vdd_drv 0 drv
XDa3 a3_src da3 vdd_drv 0 drv
XDb0 b0_src db0 vdd_drv 0 drv
XDb1 b1_src db1 vdd_drv 0 drv
XDb2 b2_src db2 vdd_drv 0 drv
XDb3 b3_src db3 vdd_drv 0 drv
XDc0 c0_src dc0 vdd_drv 0 drv

* ---- clock drivers, one per flip-flop --------------------------------------
XKa0 clk_src ck_a0 vdd_drv 0 drv
XKa1 clk_src ck_a1 vdd_drv 0 drv
XKa2 clk_src ck_a2 vdd_drv 0 drv
XKa3 clk_src ck_a3 vdd_drv 0 drv
XKb0 clk_src ck_b0 vdd_drv 0 drv
XKb1 clk_src ck_b1 vdd_drv 0 drv
XKb2 clk_src ck_b2 vdd_drv 0 drv
XKb3 clk_src ck_b3 vdd_drv 0 drv
XKc0 clk_src ck_c0 vdd_drv 0 drv
XKs0 clk_src ck_s0 vdd_drv 0 drv
XKs1 clk_src ck_s1 vdd_drv 0 drv
XKs2 clk_src ck_s2 vdd_drv 0 drv
XKs3 clk_src ck_s3 vdd_drv 0 drv
XKc4 clk_src ck_c4 vdd_drv 0 drv

* ---- input register: 9 TSPC flip-flops -------------------------------------
XFa0 da0 ck_a0 a0 vdd_ff 0 dff_tspc
XFa1 da1 ck_a1 a1 vdd_ff 0 dff_tspc
XFa2 da2 ck_a2 a2 vdd_ff 0 dff_tspc
XFa3 da3 ck_a3 a3 vdd_ff 0 dff_tspc
XFb0 db0 ck_b0 b0 vdd_ff 0 dff_tspc
XFb1 db1 ck_b1 b1 vdd_ff 0 dff_tspc
XFb2 db2 ck_b2 b2 vdd_ff 0 dff_tspc
XFb3 db3 ck_b3 b3 vdd_ff 0 dff_tspc
XFc0 dc0 ck_c0 c0 vdd_ff 0 dff_tspc

* ---- the tuned 4-bit carry lookahead adder --------------------------------
XADD a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 vdd_core 0 cla4

* ---- output register: 5 TSPC flip-flops -----------------------------------
XFs0 s0 ck_s0 so0 vdd_ff 0 dff_tspc
XFs1 s1 ck_s1 so1 vdd_ff 0 dff_tspc
XFs2 s2 ck_s2 so2 vdd_ff 0 dff_tspc
XFs3 s3 ck_s3 so3 vdd_ff 0 dff_tspc
XFc4 c4 ck_c4 cout vdd_ff 0 dff_tspc

* ---- handout loads on the registered outputs ------------------------------
XLs0 so0 ls0 vdd_load 0 inv_load
XLs1 so1 ls1 vdd_load 0 inv_load
XLs2 so2 ls2 vdd_load 0 inv_load
XLs3 so3 ls3 vdd_load 0 inv_load
XLc4 cout lc4 vdd_load 0 inv_load
