* pg_wave.sp : transient PWL version of the P/G functional test
.param LAMBDA=0.09u
.include TSMC_180nm.txt
.include gates.sp
.include pg.sp
Vdd vdd 0 1.8
Va a 0 PWL(0 0 1n 0 1.05n 0 2n 0 2.05n 1.8 3n 1.8 3.05n 1.8 4n 1.8 4.05n 1.8 5n 1.8)
Vb b 0 PWL(0 0 1n 0 1.05n 1.8 2n 1.8 2.05n 0 3n 0 3.05n 1.8 5n 1.8)
Xslice a b gb tb p pb vdd 0 pg_slice
Xfull a a a a b b b b ga0 ga1 ga2 ga3 ta0 ta1 ta2 ta3 pa0 pa1 pa2 pa3 pba0 pba1 pba2 pba3 vdd 0 pg
.tran 1p 5n 0 1p
.end
