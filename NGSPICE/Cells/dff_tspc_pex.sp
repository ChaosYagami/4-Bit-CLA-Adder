* NGSPICE file created from dff_tspc.ext - technology: scmos

.subckt n1 a y vdd gnd
M1000 y a gnd Gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.98u as=0.243p ps=1.98u
C0 vdd y 0
C1 a gnd 0.00121f
C2 a y 0.0162f
C3 gnd y 0.031f
.ends

.subckt p1 a y vdd gnd
M1000 y a vdd vdd CMOSP w=1.08u l=0.18u
+  ad=0.486p pd=3.06u as=0.486p ps=3.06u
C0 vdd a 0.02072f
C1 a y 0.04537f
C2 vdd y 0.07102f
.ends

.subckt np a s y vdd gnd
M1000 y a s Gnd CMOSN w=0.54u l=0.18u
+  ad=0.5832p pd=3.24u as=0.6804p ps=3.6u
C0 y s 0
C1 y vdd 0
C2 a s 0.00209f
C3 a y 0.00387f
.ends

.subckt n1w a y vdd gnd
M1000 y a gnd Gnd CMOSN w=1.08u l=0.18u
+  ad=0.486p pd=3.06u as=0.486p ps=3.06u
C0 vdd y 0
C1 gnd y 0.06199f
C2 a y 0.01669f
C3 gnd a 0.0017f
.ends

.subckt npw a s y vdd gnd
M1000 y a s Gnd CMOSN w=1.08u l=0.18u
+  ad=1.1664p pd=4.32u as=1.3608p ps=4.68u
C0 y s 0
C1 s a 0.00257f
C2 vdd y 0
C3 y a 0.00435f
.ends

.subckt p1w a y vdd gnd
M1000 y a vdd vdd CMOSP w=2.16u l=0.18u
+  ad=0.972p pd=5.22u as=0.972p ps=5.22u
C0 a vdd 0.02169f
C1 y vdd 0.13359f
C2 y a 0.04634f
.ends

.subckt dff_tspc_pex D clk Q vdd gnd
Xm10n m9/y Q vdd gnd n1
Xm10p m9/y Q vdd gnd p1
Xm1 D m2/s vdd gnd n1
Xm2 clk m2/s m5/a vdd gnd np
Xm3 clk m5/a vdd gnd p1
Xm4 clk m5/s vdd gnd n1w
Xm5 m5/a m5/s m9/a vdd gnd npw
Xm6 clk m9/a vdd gnd p1w
Xm7 m9/a m8/y m9/y vdd gnd np
Xm9 m9/a m9/y vdd gnd p1
Xm8 clk m8/y vdd gnd n1
C0 m5/a m9/a 0
C1 vdd D 0.04887f
C2 vdd m9/a 0.13398f
C3 m8/y clk 0.05697f
C4 m8/y m9/a 0.06867f
C5 m5/a vdd 0.06713f
C6 m8/y vdd 0.07401f
C7 clk m2/s 0.00381f
C8 m2/s D 0.02614f
C9 m9/y Q 0.15151f
C10 m9/y clk 0.00429f
C11 vdd m2/s 0.02168f
C12 m9/y m9/a 0.05543f
C13 clk m5/s 0.03956f
C14 m9/y vdd 0.16679f
C15 m5/a m5/s 0.03858f
C16 vdd m5/s 0.04363f
C17 m8/y m9/y 0.0355f
C18 clk m9/a 0.06284f
C19 vdd Q 0.09127f
C20 m5/a clk 0.04626f
C21 clk vdd 0.34758f
.ends

