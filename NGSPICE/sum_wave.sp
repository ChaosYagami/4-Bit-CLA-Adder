* sum_wave.sp : transient PWL version of the sum-block functional test
.param LAMBDA=0.09u
.include TSMC_180nm.txt
.include gates.sp
.include sum.sp
Vdd vdd 0 1.8
* p=0,pb=1, c toggles -> s follows c
Vp  p  0 DC=0
Vpb pb 0 DC=1.8
Vc  c  0 PWL(0 0 1n 0 1.05n 1.8 3n 1.8 3.05n 0 5n 0)
Xslice p pb c s vdd 0 sum_slice
Xfull p p p p pb pb pb pb c c c c s0 s1 s2 s3 vdd 0 sum
.tran 1p 5n 0 1p
.end
