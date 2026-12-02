* ============================================================================
* fig1i_func.sp : functional check of the full registered Fig. 1(i) circuit
*
* Clock edges at 2, 4, 6, 8 ns. Data is applied 0.5 ns before each edge.
* One vector takes two clock edges to reach the output register (input flops,
* then output flops), so the expected results are sampled at 5, 7 and 9 ns.
*
* Run: cd Spice/Blocks && ngspice -b fig1i_func.sp > ../../Logs/fig1i_func.log 2>&1
* ============================================================================
.include fig1i_core.sp

Vff vdd_ff 0 1.8
Vcore vdd_core 0 1.8
Vdrv vdd_drv 0 1.8
Vload vdd_load 0 1.8

Vclk clk_src 0 PULSE(0 1.8 2n 50p 50p 0.95n 2n)

* vec1 at 1.5n: A=1111 B=0000 c0=1
* vec2 at 3.5n: A=0001 B=0001 c0=0
* vec3 at 5.5n: A=1000 B=1000 c0=0
Va0 a0_src 0 PWL(0 0 1.5n 0 1.55n 1.8 5.5n 1.8 5.55n 0 10n 0)
Va1 a1_src 0 PWL(0 0 1.5n 0 1.55n 1.8 3.5n 1.8 3.55n 0 10n 0)
Va2 a2_src 0 PWL(0 0 1.5n 0 1.55n 1.8 3.5n 1.8 3.55n 0 10n 0)
Va3 a3_src 0 PWL(0 0 1.5n 0 1.55n 1.8 3.5n 1.8 3.55n 0 5.5n 0 5.55n 1.8 10n 1.8)
Vb0 b0_src 0 PWL(0 0 3.5n 0 3.55n 1.8 5.5n 1.8 5.55n 0 10n 0)
Vb1 b1_src 0 DC=0
Vb2 b2_src 0 DC=0
Vb3 b3_src 0 PWL(0 0 5.5n 0 5.55n 1.8 10n 1.8)
Vc0 c0_src 0 PWL(0 0 1.5n 0 1.55n 1.8 3.5n 1.8 3.55n 0 10n 0)

.ic v(xfa0.qbar)=1.8
.ic v(xfa1.qbar)=1.8
.ic v(xfa2.qbar)=1.8
.ic v(xfa3.qbar)=1.8
.ic v(xfb0.qbar)=1.8
.ic v(xfb1.qbar)=1.8
.ic v(xfb2.qbar)=1.8
.ic v(xfb3.qbar)=1.8
.ic v(xfc0.qbar)=1.8
.ic v(xfs0.qbar)=1.8
.ic v(xfs1.qbar)=1.8
.ic v(xfs2.qbar)=1.8
.ic v(xfs3.qbar)=1.8
.ic v(xfc4.qbar)=1.8

.tran 1p 10n 0 1p

* sample at 5 ns (vec1: 0000, cout 1)





* sample at 7 ns (vec2: 0010, cout 0)





* sample at 9 ns (vec3: 0000, cout 1)





.meas tran d_s0 trig v(c0) val=0.9 td=1n rise=1 targ v(s0) val=0.9 td=1n rise=1
.meas tran d_s1 trig v(c0) val=0.9 td=1n rise=1 targ v(s1) val=0.9 td=1n rise=1
.meas tran d_s2 trig v(c0) val=0.9 td=1n rise=1 targ v(s2) val=0.9 td=1n rise=1
.meas tran d_s3 trig v(c0) val=0.9 td=1n rise=1 targ v(s3) val=0.9 td=1n rise=1
.meas tran d_c4 trig v(c0) val=0.9 td=1n rise=1 targ v(c4) val=0.9 td=1n rise=1
.end
