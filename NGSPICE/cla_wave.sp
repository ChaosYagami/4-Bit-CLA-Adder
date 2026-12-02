* cla_wave.sp : transient PWL version of the carry-block functional test
.param LAMBDA=0.09u
.include TSMC_180nm.txt
.include gates.sp
.include cla.sp
.param SG=1 ST=1 SC0B=1 SC1=1 SC2=1 SC3=1 SG30=1 ST30=1 SC4B=1 SC4=1
Vdd vdd 0 1.8
* g0=1,t0=0, c0 toggles: vector A (c0=0) then vector B (c0=1)
Vg0 gb0 0 PWL(0 0 1n 0 1.05n 1.8 5n 1.8)
Vg1 gb1 0 DC=1.8
Vg2 gb2 0 DC=1.8
Vg3 gb3 0 DC=1.8
Vt0 tb0 0 DC=1.8
Vt1 tb1 0 DC=1.8
Vt2 tb2 0 DC=1.8
Vt3 tb3 0 DC=1.8
Vc0 c0 0 PWL(0 0 2n 0 2.05n 1.8 5n 1.8)
Xcla gb0 gb1 gb2 gb3 tb0 tb1 tb2 tb3 c0 c1 c2 c3 c4 vdd 0 cla
.tran 1p 5n 0 1p
.end
