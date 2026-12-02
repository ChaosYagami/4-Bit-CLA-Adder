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
.meas tran t1_s0 find v(so0) at=5n
.meas tran t1_s1 find v(so1) at=5n
.meas tran t1_s2 find v(so2) at=5n
.meas tran t1_s3 find v(so3) at=5n
.meas tran t1_c4 find v(cout) at=5n
* sample at 7 ns (vec2: 0010, cout 0)
.meas tran t2_s0 find v(so0) at=7n
.meas tran t2_s1 find v(so1) at=7n
.meas tran t2_s2 find v(so2) at=7n
.meas tran t2_s3 find v(so3) at=7n
.meas tran t2_c4 find v(cout) at=7n
* sample at 9 ns (vec3: 0000, cout 1)
.meas tran t3_s0 find v(so0) at=9n
.meas tran t3_s1 find v(so1) at=9n
.meas tran t3_s2 find v(so2) at=9n
.meas tran t3_s3 find v(so3) at=9n
.meas tran t3_c4 find v(cout) at=9n
.end
