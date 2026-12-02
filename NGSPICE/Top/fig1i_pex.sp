* NGSPICE file created from fig1i.ext - technology: scmos

.subckt n1 a y vdd gnd
M1000 y a gnd Gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.98u as=0.243p ps=1.98u
C0 y vdd 0
C1 y gnd 0.031f
C2 a gnd 0.00121f
C3 y a 0.0162f
.ends

.subckt p1 a y vdd gnd
M1000 y a vdd vdd CMOSP w=1.08u l=0.18u
+  ad=0.486p pd=3.06u as=0.486p ps=3.06u
C0 vdd a 0.02072f
C1 y a 0.04537f
C2 y vdd 0.07102f
.ends

.subckt np a s y vdd gnd
M1000 y a s Gnd CMOSN w=0.54u l=0.18u
+  ad=0.5832p pd=3.24u as=0.6804p ps=3.6u
C0 y vdd 0
C1 y s 0
C2 a s 0.00209f
C3 y a 0.00387f
.ends

.subckt n1w a y vdd gnd
M1000 y a gnd Gnd CMOSN w=1.08u l=0.18u
+  ad=0.486p pd=3.06u as=0.486p ps=3.06u
C0 y vdd 0
C1 y gnd 0.06199f
C2 a gnd 0.0017f
C3 y a 0.01669f
.ends

.subckt npw a s y vdd gnd
M1000 y a s Gnd CMOSN w=1.08u l=0.18u
+  ad=1.1664p pd=4.32u as=1.3608p ps=4.68u
C0 y vdd 0
C1 y s 0
C2 a s 0.00257f
C3 y a 0.00435f
.ends

.subckt p1w a y vdd gnd
M1000 y a vdd vdd CMOSP w=2.16u l=0.18u
+  ad=0.972p pd=5.22u as=0.972p ps=5.22u
C0 vdd a 0.02169f
C1 y a 0.04634f
C2 y vdd 0.13359f
.ends

.subckt dff_tspc clk Q D m2/s m5/a vdd gnd m9/y m5/s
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
C0 vdd m9/y 0.16679f
C1 vdd m9/a 0.13398f
C2 m2/s D 0.02614f
C3 m9/a m9/y 0.05543f
C4 clk m8/y 0.05697f
C5 vdd D 0.04887f
C6 m5/a clk 0.04626f
C7 m2/s clk 0.00381f
C8 vdd clk 0.34758f
C9 clk m5/s 0.03956f
C10 vdd m8/y 0.07401f
C11 Q vdd 0.09127f
C12 clk m9/y 0.00429f
C13 m5/a vdd 0.06713f
C14 m5/a m5/s 0.03858f
C15 m2/s vdd 0.02168f
C16 clk m9/a 0.06284f
C17 vdd m5/s 0.04363f
C18 m8/y m9/y 0.0355f
C19 Q m9/y 0.15151f
C20 m9/a m8/y 0.06867f
C21 m5/a m9/a 0
.ends

.subckt regin d1 d4 d6 d8 q0 q1 q2 q3 q5 q6 q7 q8 r7/m2/s r6/m9/y r4/clk r4/m2/s r1/m2/s
+ r8/clk r8/m2/s r5/clk r4/m9/y r5/m2/s r2/clk d3 r2/m2/s d5 r3/m9/y r2/m5/a d7 r6/clk
+ r8/m9/y q4 r6/m2/s r1/m5/a r3/clk r2/m9/y r5/m9/y r3/m2/s d0 r0/clk r2/m5/s r7/m9/y
+ r0/m2/s r3/m5/a d2 r1/m9/y r1/clk gnd r0/m5/a r7/clk vdd
Xr0 r0/clk q0 d0 r0/m2/s r0/m5/a vdd gnd r0/m9/y r0/m5/s dff_tspc
Xr1 r1/clk q1 d1 r1/m2/s r1/m5/a vdd gnd r1/m9/y r1/m5/s dff_tspc
Xr2 r2/clk q2 d2 r2/m2/s r2/m5/a vdd gnd r2/m9/y r2/m5/s dff_tspc
Xr3 r3/clk q3 d3 r3/m2/s r3/m5/a vdd gnd r3/m9/y r3/m5/s dff_tspc
Xr4 r4/clk q4 d4 r4/m2/s r4/m5/a vdd gnd r4/m9/y r4/m5/s dff_tspc
Xr5 r5/clk q5 d5 r5/m2/s r5/m5/a vdd gnd r5/m9/y r5/m5/s dff_tspc
Xr6 r6/clk q6 d6 r6/m2/s r6/m5/a vdd gnd r6/m9/y r6/m5/s dff_tspc
Xr7 r7/clk q7 d7 r7/m2/s r7/m5/a vdd gnd r7/m9/y r7/m5/s dff_tspc
Xr8 r8/clk q8 d8 r8/m2/s r8/m5/a vdd gnd r8/m9/y r8/m5/s dff_tspc
C0 d2 vdd 0.01069f
C1 q5 r5/m9/y 0.01127f
C2 d4 gnd 0.00331f
C3 d3 vdd 0.01069f
C4 d8 vdd 0.01069f
C5 r6/m9/y vdd -0
C6 q8 vdd 0.00867f
C7 d7 vdd 0.01069f
C8 d7 r7/m2/s 0.01236f
C9 r6/m2/s d6 0.01236f
C10 d2 r2/m2/s 0.01236f
C11 r0/m9/y q0 0.01127f
C12 q4 vdd 0.00867f
C13 r1/m9/y vdd -0
C14 d1 vdd 0.01069f
C15 d8 r8/m2/s 0.01019f
C16 q7 r7/m9/y 0.01127f
C17 d5 vdd 0.01069f
C18 d2 gnd 0.00331f
C19 d3 gnd 0.00331f
C20 d8 gnd 0.00331f
C21 d0 vdd 0.01069f
C22 d7 gnd 0.00331f
C23 r5/m2/s d5 0.01236f
C24 r8/m9/y vdd -0
C25 d1 gnd 0.00331f
C26 r8/m9/y q8 0.01127f
C27 q0 vdd 0.00867f
C28 q7 vdd 0.00867f
C29 q3 r3/m9/y 0.01127f
C30 d5 gnd 0.00331f
C31 q1 vdd 0.00867f
C32 d6 vdd 0.01069f
C33 r5/m9/y vdd -0
C34 q5 vdd 0.00867f
C35 q6 vdd 0.00867f
C36 d0 gnd 0.00331f
C37 r3/m9/y vdd -0
C38 r2/m9/y vdd -0
C39 r2/m9/y q2 0.01127f
C40 q6 r6/m9/y 0.01127f
C41 r3/m2/s d3 0.01019f
C42 r4/m2/s d4 0.01236f
C43 r1/m9/y q1 0.01127f
C44 r0/m9/y vdd -0
C45 d6 gnd 0.00331f
C46 r7/m9/y vdd -0
C47 r4/m9/y vdd -0
C48 r0/m2/s d0 0.01236f
C49 d4 vdd 0.01069f
C50 q3 vdd 0.00867f
C51 r1/m2/s d1 0.01236f
C52 q4 r4/m9/y 0.01127f
C53 q2 vdd 0.00867f
.ends

.subckt regout d0 d1 d2 d4 q0 q1 q2 q3 r2/m5/a r4/clk r1/m9/y r0/m9/y r4/m9/y r4/m2/s
+ r2/clk d3 r3/m9/y r1/m5/a r3/clk r1/m5/s r3/m2/s q4 r0/clk r2/m9/y r0/m2/s gnd vdd
+ r1/clk r0/m5/a
Xr0 r0/clk q0 d0 r0/m2/s r0/m5/a vdd gnd r0/m9/y r0/m5/s dff_tspc
Xr1 r1/clk q1 d1 r1/m2/s r1/m5/a vdd gnd r1/m9/y r1/m5/s dff_tspc
Xr2 r2/clk q2 d2 r2/m2/s r2/m5/a vdd gnd r2/m9/y r2/m5/s dff_tspc
Xr3 r3/clk q3 d3 r3/m2/s r3/m5/a vdd gnd r3/m9/y r3/m5/s dff_tspc
Xr4 r4/clk q4 d4 r4/m2/s r4/m5/a vdd gnd r4/m9/y r4/m5/s dff_tspc
C0 q1 r1/m9/y 0.01127f
C1 vdd d0 0.01069f
C2 vdd q3 0.00867f
C3 d3 r3/m2/s 0.01019f
C4 vdd d4 0.01069f
C5 vdd d3 0.01069f
C6 vdd q4 0.00867f
C7 d1 gnd 0.00331f
C8 vdd r2/m9/y -0
C9 d0 r0/m2/s 0.01236f
C10 r2/m9/y q2 0.01127f
C11 q0 r0/m9/y 0.01127f
C12 vdd r3/m9/y -0
C13 vdd q0 0.00867f
C14 d2 gnd 0.00331f
C15 r1/m2/s d1 0.01236f
C16 r3/m9/y q3 0.01127f
C17 vdd d1 0.01069f
C18 vdd d2 0.01069f
C19 vdd r4/m9/y -0
C20 d2 r2/m2/s 0.01236f
C21 d0 gnd 0.00331f
C22 d4 gnd 0.00331f
C23 d3 gnd 0.00331f
C24 vdd r0/m9/y -0
C25 vdd q2 0.00867f
C26 d4 r4/m2/s 0.01236f
C27 vdd q1 0.00867f
C28 vdd r1/m9/y -0
C29 r4/m9/y q4 0.01127f
.ends

.subckt aoi21_2p3 a b c y vdd gnd a_2_102# a_9_46#
M1000 vdd a a_2_102# vdd CMOSP w=1.44u l=0.18u
+  ad=0.3888p pd=1.98u as=0.648p ps=3.78u
M1001 a_2_102# b vdd vdd CMOSP w=1.44u l=0.18u
+  ad=0.3888p pd=1.98u as=0.3888p ps=1.98u
M1002 y c gnd Gnd CMOSN w=0.36u l=0.18u
+  ad=0.162p pd=1.62u as=0.1782p ps=1.26u
M1003 y c a_2_102# vdd CMOSP w=1.44u l=0.18u
+  ad=0.648p pd=3.78u as=0.3888p ps=1.98u
M1004 gnd b a_9_46# Gnd CMOSN w=0.72u l=0.18u
+  ad=0.1782p pd=1.26u as=0.1944p ps=1.26u
M1005 a_9_46# a y Gnd CMOSN w=0.72u l=0.18u
+  ad=0.1944p pd=1.26u as=0.324p ps=2.34u
C0 y a_9_46# 0
C1 y a 0.04665f
C2 a a_2_102# 0.0078f
C3 y b 0.00898f
C4 a_9_46# gnd 0
C5 y vdd 0.00912f
C6 a_2_102# b 0.0078f
C7 a_2_102# vdd 0.21746f
C8 y c 0.05677f
C9 gnd b 0.00137f
C10 c a_2_102# 0.00287f
C11 a b 0.10941f
C12 gnd c 0.00105f
C13 a vdd 0.02065f
C14 vdd b 0.02026f
C15 c b 0.10374f
C16 y a_2_102# 0.11359f
C17 c vdd 0.01863f
C18 y gnd 0.02066f
.ends

.subckt inv_3 a y vdd gnd
M1000 y a vdd vdd CMOSP w=3.24u l=0.18u
+  ad=1.458p pd=7.38u as=1.458p ps=7.38u
M1001 y a gnd Gnd CMOSN w=1.62u l=0.18u
+  ad=0.729p pd=4.14u as=0.729p ps=4.14u
C0 a vdd 0.02266f
C1 vdd y 0.19616f
C2 a gnd 0.00218f
C3 a y 0.02408f
C4 gnd y 0.09299f
.ends

.subckt oaic2_2p3 x1 y1 x0 y vdd gnd a_17_102#
M1000 vdd x1 y vdd CMOSP w=0.72u l=0.18u
+  ad=0.3564p pd=1.98u as=0.324p ps=2.34u
M1001 a_17_102# y1 vdd vdd CMOSP w=1.44u l=0.18u
+  ad=0.3888p pd=1.98u as=0.3564p ps=1.98u
M1002 y x0 a_17_102# vdd CMOSP w=1.44u l=0.18u
+  ad=0.648p pd=3.78u as=0.3888p ps=1.98u
M1003 y y1 a_9_46# Gnd CMOSN w=0.72u l=0.18u
+  ad=0.1944p pd=1.26u as=0.1944p ps=1.26u
M1004 a_9_46# x1 gnd Gnd CMOSN w=0.72u l=0.18u
+  ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1005 a_9_46# x0 y Gnd CMOSN w=0.72u l=0.18u
+  ad=0.324p pd=2.34u as=0.1944p ps=1.26u
C0 y a_9_46# 0.08266f
C1 y y1 0.04826f
C2 y x0 0.06446f
C3 a_9_46# gnd 0.31969f
C4 y vdd 0.05941f
C5 a_17_102# vdd 0
C6 a_9_46# y1 0.00137f
C7 y x1 0.0116f
C8 a_9_46# x0 0.00137f
C9 y1 x0 0.10941f
C10 gnd x1 0.00137f
C11 y1 vdd 0.02039f
C12 a_9_46# x1 0.00137f
C13 x1 y1 0.10374f
C14 vdd x0 0.01863f
C15 y a_17_102# 0
C16 x1 vdd 0.02014f
.ends

.subckt oaic3_2p3 x2 y2 x1 y1 x0 y vdd gnd a_17_102# a_41_102#
M1000 a_17_102# x1 y vdd CMOSP w=1.44u l=0.18u
+  ad=0.5508p pd=2.7u as=0.648p ps=3.78u
M1001 vdd x2 y vdd CMOSP w=0.72u l=0.18u
+  ad=0.5184p pd=2.7u as=0.324p ps=2.34u
M1002 a_17_102# y2 vdd vdd CMOSP w=2.16u l=0.18u
+  ad=0.972p pd=5.22u as=0.5184p ps=2.7u
M1003 a_41_102# y1 a_17_102# vdd CMOSP w=2.16u l=0.18u
+  ad=0.5832p pd=2.7u as=0.5508p ps=2.7u
M1004 a_9_42# x2 gnd Gnd CMOSN w=1.08u l=0.18u
+  ad=0.2754p pd=1.62u as=0.486p ps=3.06u
M1005 y y1 a_33_42# Gnd CMOSN w=1.08u l=0.18u
+  ad=0.2916p pd=1.62u as=0.2916p ps=1.62u
M1006 y y2 a_9_42# Gnd CMOSN w=0.72u l=0.18u
+  ad=0.324p pd=2.34u as=0.2754p ps=1.62u
M1007 a_33_42# x0 y Gnd CMOSN w=1.08u l=0.18u
+  ad=0.486p pd=3.06u as=0.2916p ps=1.62u
M1008 a_33_42# x1 a_9_42# Gnd CMOSN w=1.08u l=0.18u
+  ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1009 y x0 a_41_102# vdd CMOSP w=2.16u l=0.18u
+  ad=0.972p pd=5.22u as=0.5832p ps=2.7u
C0 y1 a_33_42# 0.0017f
C1 y vdd 0.06881f
C2 a_41_102# a_17_102# 0
C3 y a_9_42# 0.08257f
C4 y1 vdd 0.01837f
C5 x0 a_33_42# 0.0017f
C6 x2 vdd 0.02014f
C7 y2 y 0.04907f
C8 y x1 0.05728f
C9 a_17_102# vdd 0.66194f
C10 x2 a_9_42# 0.0017f
C11 x0 vdd 0.01863f
C12 y1 x1 0.10374f
C13 gnd x2 0.0017f
C14 y2 x2 0.09807f
C15 y2 a_17_102# 0.00267f
C16 x1 a_17_102# 0.00202f
C17 a_33_42# a_9_42# 0.21664f
C18 gnd a_33_42# 0.1031f
C19 y1 y 0.05615f
C20 a_33_42# x1 0.0017f
C21 y x2 0.0116f
C22 y a_17_102# 0.16513f
C23 x1 vdd 0.01876f
C24 y2 vdd 0.02143f
C25 x0 y 0.06563f
C26 gnd a_9_42# 0.31973f
C27 y1 a_17_102# 0.00267f
C28 y2 a_9_42# 0.00137f
C29 x1 a_9_42# 0.0017f
C30 y1 x0 0.10941f
C31 a_41_102# y 0
C32 y a_33_42# 0.12399f
.ends

.subckt oaic4_1 x3 y3 x2 y2 x1 y1 x0 y vdd gnd a_25_102# a_17_102# a_57_102#
M1000 a_9_30# x3 gnd Gnd CMOSN w=2.16u l=0.18u
+  ad=0.5346p pd=2.7u as=0.972p ps=5.22u
M1001 vdd x3 y vdd CMOSP w=1.08u l=0.18u
+  ad=1.0206p pd=4.86u as=0.486p ps=3.06u
M1002 a_25_36# x2 a_9_30# Gnd CMOSN w=2.16u l=0.18u
+  ad=0.5832p pd=2.7u as=0.972p ps=5.22u
M1003 a_25_36# y2 y Gnd CMOSN w=1.62u l=0.18u
+  ad=0.729p pd=4.14u as=0.4131p ps=2.16u
M1004 a_17_102# y3 vdd vdd CMOSP w=4.32u l=0.18u
+  ad=1.1664p pd=4.86u as=1.0206p ps=4.86u
M1005 a_57_102# y1 a_25_102# vdd CMOSP w=4.32u l=0.18u
+  ad=1.1664p pd=4.86u as=1.1178p ps=4.86u
M1006 y y3 a_9_30# Gnd CMOSN w=1.08u l=0.18u
+  ad=0.4131p pd=2.16u as=0.5346p ps=2.7u
M1007 a_49_30# x1 a_25_36# Gnd CMOSN w=2.16u l=0.18u
+  ad=0.5832p pd=2.7u as=0.5832p ps=2.7u
M1008 y x2 a_17_102# vdd CMOSP w=2.16u l=0.18u
+  ad=0.8262p pd=3.78u as=0.972p ps=5.22u
M1009 y x0 a_57_102# vdd CMOSP w=4.32u l=0.18u
+  ad=1.944p pd=9.54u as=1.1664p ps=4.86u
M1010 a_25_102# y2 a_17_102# vdd CMOSP w=4.32u l=0.18u
+  ad=1.944p pd=9.54u as=1.1664p ps=4.86u
M1011 y y1 a_49_30# Gnd CMOSN w=2.16u l=0.18u
+  ad=0.5832p pd=2.7u as=0.5832p ps=2.7u
M1012 a_25_102# x1 y vdd CMOSP w=3.24u l=0.18u
+  ad=1.1178p pd=4.86u as=0.8262p ps=3.78u
M1013 a_49_30# x0 y Gnd CMOSN w=2.16u l=0.18u
+  ad=0.972p pd=5.22u as=0.5832p ps=2.7u
C0 y3 y2 0.10374f
C1 y3 a_17_102# 0.00545f
C2 vdd a_25_102# 0.2482f
C3 a_25_102# y2 0.00461f
C4 a_25_102# a_17_102# 0.39921f
C5 y y1 0.05712f
C6 a_9_30# gnd 0.36111f
C7 y3 a_9_30# 0.0017f
C8 y2 a_25_36# 0.00327f
C9 x1 y1 0.10374f
C10 a_49_30# y1 0.00267f
C11 y1 x0 0.10941f
C12 vdd y 0.09118f
C13 vdd x2 0.01876f
C14 y y2 0.05635f
C15 vdd x1 0.0185f
C16 vdd x3 0.02046f
C17 vdd x0 0.01863f
C18 y a_17_102# 0.29237f
C19 x2 a_17_102# 0.00376f
C20 y3 y 0.04859f
C21 x3 gnd 0.00267f
C22 a_49_30# gnd 0.1031f
C23 a_9_30# a_25_36# 0.24429f
C24 y3 x3 0.09807f
C25 a_25_102# a_57_102# 0.00136f
C26 a_25_102# y 0.12433f
C27 y a_9_30# 0.06213f
C28 x2 a_9_30# 0.00267f
C29 a_25_102# x1 0.00364f
C30 x3 a_9_30# 0.00267f
C31 vdd y1 0.01837f
C32 y a_25_36# 0.23055f
C33 x2 a_25_36# 0.00829f
C34 y a_57_102# 0.00136f
C35 x1 a_25_36# 0.00351f
C36 a_49_30# a_25_36# 0.12399f
C37 y x2 0.05752f
C38 vdd y2 0.01863f
C39 vdd a_17_102# 0.27576f
C40 y x1 0.05712f
C41 x1 x2 0.10374f
C42 y x3 0.01193f
C43 y a_49_30# 0.24797f
C44 y x0 0.06854f
C45 y2 a_17_102# 0.01023f
C46 vdd y3 0.02298f
C47 a_49_30# x1 0.00267f
C48 a_25_102# y1 0.00461f
C49 a_49_30# x0 0.00267f
.ends

.subckt nor4_2p3 a b c d y vdd gnd a_25_102# a_17_102# a_9_102#
M1000 y d a_25_102# vdd CMOSP w=2.88u l=0.18u
+  ad=1.296p pd=6.66u as=0.7776p ps=3.42u
M1001 a_9_102# a vdd vdd CMOSP w=2.88u l=0.18u
+  ad=0.7776p pd=3.42u as=1.296p ps=6.66u
M1002 a_17_102# b a_9_102# vdd CMOSP w=2.88u l=0.18u
+  ad=0.7776p pd=3.42u as=0.7776p ps=3.42u
M1003 gnd b y Gnd CMOSN w=0.36u l=0.18u
+  ad=97.2f pd=0.9u as=97.2f ps=0.9u
M1004 y a gnd Gnd CMOSN w=0.36u l=0.18u
+  ad=97.2f pd=0.9u as=0.162p ps=1.62u
M1005 y c gnd Gnd CMOSN w=0.36u l=0.18u
+  ad=97.2f pd=0.9u as=97.2f ps=0.9u
M1006 a_25_102# c a_17_102# vdd CMOSP w=2.88u l=0.18u
+  ad=0.7776p pd=3.42u as=0.7776p ps=3.42u
M1007 gnd d y Gnd CMOSN w=0.36u l=0.18u
+  ad=0.162p pd=1.62u as=97.2f ps=0.9u
C0 b c 0.10941f
C1 b vdd 0.01824f
C2 y gnd 0.08266f
C3 a vdd 0.02195f
C4 d c 0.10941f
C5 b gnd 0.00105f
C6 d vdd 0.01863f
C7 vdd c 0.01824f
C8 a gnd 0.00105f
C9 y b 0.01128f
C10 d gnd 0.00105f
C11 y a 0.01109f
C12 gnd c 0.00105f
C13 a_25_102# y 0
C14 d y 0.03019f
C15 a b 0.10941f
C16 y c 0.04653f
C17 a_9_102# vdd 0
C18 y vdd 0.01051f
.ends

.subckt oaic4_5p6 x3 y3 x2 y2 x1 y1 x0 y vdd gnd a_25_102# a_9_34# a_49_34# a_17_102#
+ a_57_102# a_25_39#
M1000 vdd x3 y vdd CMOSP w=0.9u l=0.18u
+  ad=0.8505p pd=4.14u as=0.405p ps=2.7u
M1001 a_17_102# y3 vdd vdd CMOSP w=3.6u l=0.18u
+  ad=0.972p pd=4.14u as=0.8505p ps=4.14u
M1002 a_57_102# y1 a_25_102# vdd CMOSP w=3.6u l=0.18u
+  ad=0.972p pd=4.14u as=0.9315p ps=4.14u
M1003 a_25_39# y2 y Gnd CMOSN w=1.35u l=0.18u
+  ad=0.6075p pd=3.6u as=0.3402p ps=1.89u
M1004 a_49_34# x0 y Gnd CMOSN w=1.8u l=0.18u
+  ad=0.81p pd=4.5u as=0.486p ps=2.34u
M1005 y x2 a_17_102# vdd CMOSP w=1.8u l=0.18u
+  ad=0.6885p pd=3.24u as=0.81p ps=4.5u
M1006 a_9_34# x3 gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=0.4455p pd=2.34u as=0.81p ps=4.5u
M1007 a_25_39# x2 a_9_34# Gnd CMOSN w=1.8u l=0.18u
+  ad=0.486p pd=2.34u as=0.81p ps=4.5u
M1008 y x0 a_57_102# vdd CMOSP w=3.6u l=0.18u
+  ad=1.62p pd=8.1u as=0.972p ps=4.14u
M1009 a_25_102# y2 a_17_102# vdd CMOSP w=3.6u l=0.18u
+  ad=1.62p pd=8.1u as=0.972p ps=4.14u
M1010 a_49_34# x1 a_25_39# Gnd CMOSN w=1.8u l=0.18u
+  ad=0.486p pd=2.34u as=0.486p ps=2.34u
M1011 a_25_102# x1 y vdd CMOSP w=2.7u l=0.18u
+  ad=0.9315p pd=4.14u as=0.6885p ps=3.24u
M1012 y y3 a_9_34# Gnd CMOSN w=0.9u l=0.18u
+  ad=0.3402p pd=1.89u as=0.4455p ps=2.34u
M1013 y y1 a_49_34# Gnd CMOSN w=1.8u l=0.18u
+  ad=0.486p pd=2.34u as=0.486p ps=2.34u
C0 y a_49_34# 0.20664f
C1 x0 y1 0.10941f
C2 x2 a_25_39# 0.00796f
C3 y a_25_39# 0.22019f
C4 x1 a_49_34# 0.00234f
C5 a_25_39# a_9_34# 0.20816f
C6 y a_57_102# 0.00113f
C7 a_57_102# a_25_102# 0.00113f
C8 y3 vdd 0.02233f
C9 y3 y 0.04843f
C10 a_49_34# y1 0.00234f
C11 y3 a_9_34# 0.00153f
C12 x2 vdd 0.01876f
C13 gnd a_9_34# 0.36106f
C14 y2 a_17_102# 0.00958f
C15 y x2 0.0572f
C16 x2 a_9_34# 0.00234f
C17 x1 a_25_39# 0.00319f
C18 x0 a_49_34# 0.00234f
C19 y vdd 0.08012f
C20 vdd a_25_102# 0.26874f
C21 y a_25_102# 0.10361f
C22 y a_9_34# 0.05177f
C23 x1 x2 0.10374f
C24 x1 vdd 0.0185f
C25 x1 y 0.0568f
C26 x1 a_25_102# 0.00315f
C27 y2 a_25_39# 0.00303f
C28 y1 vdd 0.01837f
C29 y3 x3 0.09807f
C30 y y1 0.0568f
C31 y1 a_25_102# 0.00396f
C32 y3 a_17_102# 0.00481f
C33 y3 y2 0.10374f
C34 x3 gnd 0.00234f
C35 a_25_39# a_49_34# 0.10332f
C36 x2 a_17_102# 0.00343f
C37 x0 vdd 0.01863f
C38 y x0 0.06757f
C39 x3 vdd 0.0203f
C40 y x3 0.01176f
C41 a_17_102# vdd 0.23404f
C42 x3 a_9_34# 0.00234f
C43 y a_17_102# 0.27171f
C44 y2 vdd 0.01863f
C45 a_17_102# a_25_102# 0.33726f
C46 x1 y1 0.10374f
C47 y y2 0.05619f
C48 y2 a_25_102# 0.00396f
C49 a_49_34# gnd 0.1031f
.ends

.subckt cla gb3 xg30/a_57_102# xc4b/a_9_46# xt30/a_17_102# xc3/a_25_102# xc4b/a_2_102#
+ xg30/a_25_102# xc1/a_17_102# xg30/a_9_34# xt30/y c2 xg30/y xg30/a_49_34# c4 xc2/a_17_102#
+ gnd xt30/a_25_102# c0 xg30/a_25_39# xt30/a_9_102# xc3/a_17_102# xc2/a_41_102# c1
+ xg30/a_17_102# c3 gb2 xc3/a_57_102# xc4/a tb3 gb1 vdd gb0 tb2 tb1 xc3/x0 tb0
Xxc4b xt30/y c0 xg30/y xc4/a vdd gnd xc4b/a_2_102# xc4b/a_9_46# aoi21_2p3
Xxc0b c0 xc3/x0 vdd gnd inv_3
Xxc1 gb0 tb0 xc3/x0 c1 vdd gnd xc1/a_17_102# oaic2_2p3
Xxc2 gb1 tb1 gb0 tb0 xc3/x0 c2 vdd gnd xc2/a_17_102# xc2/a_41_102# oaic3_2p3
Xxc3 gb2 tb2 gb1 tb1 gb0 tb0 xc3/x0 c3 vdd gnd xc3/a_25_102# xc3/a_17_102# xc3/a_57_102#
+ oaic4_1
Xxc4 xc4/a c4 vdd gnd inv_3
Xxt30 tb0 tb1 tb2 tb3 xt30/y vdd gnd xt30/a_25_102# xt30/a_17_102# xt30/a_9_102# nor4_2p3
Xxg30 gb3 tb3 gb2 tb2 gb1 tb1 gb0 xg30/y vdd gnd xg30/a_25_102# xg30/a_9_34# xg30/a_49_34#
+ xg30/a_17_102# xg30/a_57_102# xg30/a_25_39# oaic4_5p6
C0 xc3/x0 c2 0.04612f
C1 gb1 xg30/a_25_102# 0.01406f
C2 tb0 xc1/a_17_102# 0.00252f
C3 c0 tb0 0.01611f
C4 c3 tb1 0.01136f
C5 xc3/x0 xc1/a_17_102# 0.0021f
C6 c0 xc3/x0 0.19452f
C7 xt30/a_25_102# tb2 0.00505f
C8 gb2 xc3/a_25_102# 0.00362f
C9 xg30/a_25_102# tb0 0.00385f
C10 gb2 tb1 0.10399f
C11 xg30/a_17_102# gb0 0.00226f
C12 gb1 gb0 0.06322f
C13 xg30/a_57_102# c0 0.00159f
C14 xc2/a_41_102# gb0 0.00159f
C15 tb0 xt30/a_9_102# 0.00567f
C16 xt30/a_17_102# c0 0.00159f
C17 tb1 xc2/a_17_102# 0.01563f
C18 gb2 c3 0.01341f
C19 c0 tb3 0.00818f
C20 tb0 gb0 0.36004f
C21 gb1 xg30/a_17_102# 0.00132f
C22 xc3/x0 gb0 0.14969f
C23 tb3 xg30/a_25_102# 0.00819f
C24 xc3/a_25_102# tb2 0.00407f
C25 tb2 xc3/a_17_102# 0.01475f
C26 xg30/a_17_102# tb0 0.00202f
C27 tb2 tb1 0.16647f
C28 gb1 tb0 0.16744f
C29 xg30/a_57_102# gb0 0.00215f
C30 xc2/a_41_102# tb0 0.00379f
C31 c0 xt30/y 0.04244f
C32 gb1 xc3/x0 0.00851f
C33 xc3/x0 xc2/a_41_102# 0.00211f
C34 tb3 gb0 0.00414f
C35 c3 tb2 0.01481f
C36 vdd c2 0.04147f
C37 gb1 xg30/a_57_102# 0
C38 xc3/x0 tb0 0.1369f
C39 gb2 tb2 0.18605f
C40 c0 xg30/y 0.10466f
C41 xg30/a_17_102# tb3 0.01244f
C42 gb1 tb3 0.00404f
C43 c0 vdd 0.03418f
C44 xt30/y xc4b/a_2_102# 0.00846f
C45 xg30/a_57_102# tb0 0.0016f
C46 xt30/a_17_102# tb0 0
C47 c1 c2 0.02221f
C48 xt30/a_25_102# c0 0.00159f
C49 tb3 tb0 0.00404f
C50 xg30/y xt30/a_9_102# 0.0016f
C51 xc4/a c4 0.03636f
C52 xg30/y xc4b/a_2_102# 0.00767f
C53 c0 c1 0.00814f
C54 xc3/a_57_102# c0 0.00159f
C55 xg30/y gb0 0.04323f
C56 vdd xc4b/a_2_102# 0
C57 vdd gb0 0.05427f
C58 gb1 xg30/y 0.00976f
C59 tb1 c2 0.0151f
C60 gb1 vdd 0.07556f
C61 xc3/a_25_102# c0 0.00362f
C62 c0 xc3/a_17_102# 0.0043f
C63 c0 tb1 0.01636f
C64 c1 gb0 0.01295f
C65 c3 c2 0.02252f
C66 xc3/a_57_102# gb0 0.00159f
C67 xg30/y tb0 0.00686f
C68 c0 gb3 0.00896f
C69 vdd tb0 0.06993f
C70 xg30/a_25_102# tb1 0.0106f
C71 c3 c0 0.01038f
C72 xt30/y tb3 0.05001f
C73 vdd xc3/x0 0.03807f
C74 gb1 xc3/a_57_102# 0.00191f
C75 tb1 xt30/a_9_102# 0
C76 gb2 c0 0.00838f
C77 xc3/a_25_102# gb0 0.01227f
C78 xt30/a_17_102# xg30/y 0.0016f
C79 xc3/a_17_102# gb0 0.00394f
C80 tb3 xg30/y 0.00989f
C81 tb1 gb0 0.06308f
C82 tb0 c1 0.01482f
C83 gb2 xg30/a_25_102# 0.00198f
C84 xc3/a_57_102# tb0 0.00727f
C85 c0 xc2/a_17_102# 0.00362f
C86 gb3 gb0 0.00502f
C87 vdd tb3 0.08639f
C88 xc3/x0 c1 0.07346f
C89 xc3/a_57_102# xc3/x0 0.00211f
C90 c3 gb0 0.01929f
C91 gb1 xc3/a_25_102# 0.00408f
C92 xg30/a_17_102# tb1 0
C93 gb1 xc3/a_17_102# 0.00624f
C94 gb1 tb1 0.29553f
C95 xt30/a_25_102# tb3 0
C96 xg30/a_17_102# gb3 0
C97 gb2 gb0 0.00819f
C98 xc4/a c0 0
C99 c0 tb2 0.01222f
C100 xt30/y xg30/y 0.01038f
C101 xc3/a_25_102# tb0 0.00933f
C102 gb1 c3 0.02119f
C103 xc3/a_17_102# tb0 0.00209f
C104 tb1 tb0 0.07324f
C105 xt30/y vdd 0.0468f
C106 xc3/a_25_102# xc3/x0 0.00377f
C107 xc2/a_17_102# gb0 0.011f
C108 tb2 xg30/a_25_102# 0.02063f
C109 xc3/a_17_102# xc3/x0 0.00403f
C110 xc3/x0 tb1 0.00851f
C111 gb2 xg30/a_17_102# 0.00369f
C112 gb1 gb2 0.07786f
C113 c3 tb0 0.0146f
C114 vdd xg30/y 0.02559f
C115 c3 xc3/x0 0.04161f
C116 xg30/a_57_102# tb1 0.00631f
C117 gb1 xc2/a_17_102# 0.00353f
C118 gb2 tb0 0.00808f
C119 tb2 gb0 0.00803f
C120 xt30/a_17_102# tb1 0.00505f
C121 tb3 tb1 0.00404f
C122 gb2 xc3/x0 0.00404f
C123 xt30/a_25_102# xg30/y 0.0016f
C124 tb3 gb3 0.0418f
C125 tb0 xc2/a_17_102# 0.00804f
C126 xg30/a_17_102# tb2 0.0099f
C127 xc3/x0 xc2/a_17_102# 0.00377f
C128 gb1 tb2 0.00793f
C129 vdd c1 0.03071f
C130 gb2 tb3 0.00404f
C131 tb2 tb0 0.00793f
C132 tb2 xc3/x0 0.00389f
C133 c0 c2 0.01019f
C134 xg30/y tb1 0.01042f
C135 c0 xc1/a_17_102# 0.00159f
C136 gb3 xg30/y 0.00895f
C137 vdd tb1 0.08918f
C138 vdd gb3 0.01068f
C139 xt30/a_17_102# tb2 0
C140 c3 xg30/y 0.02237f
C141 tb2 tb3 0.27705f
C142 c0 xg30/a_25_102# 0.00369f
C143 c3 vdd 0.05243f
C144 gb2 xg30/y 0.0137f
C145 gb0 c2 0.01578f
C146 c0 xt30/a_9_102# 0.00159f
C147 gb2 vdd 0.08668f
C148 xc3/a_57_102# tb1 0
C149 c0 xc4b/a_2_102# 0.0107f
C150 xc1/a_17_102# gb0 0
C151 c0 gb0 0.01646f
C152 xc4/a xt30/y 0.02091f
C153 gb1 c2 0.01286f
C154 xg30/a_25_102# gb0 0.00396f
C155 xg30/a_17_102# c0 0.00438f
C156 gb1 c0 0.01237f
C157 xc4/a xg30/y 0.04029f
C158 vdd c4 0.00839f
C159 xc3/a_25_102# tb1 0.01944f
C160 tb2 xg30/y 0.01037f
C161 xc3/a_17_102# tb1 0.01202f
C162 tb0 c2 0.01065f
C163 c0 xc2/a_41_102# 0.00159f
C164 xc4/a vdd 0.03273f
C165 vdd tb2 0.0986f
.ends

.subckt nor2_2p3 a b y vdd gnd a_9_102#
M1000 a_9_102# a vdd vdd CMOSP w=1.44u l=0.18u
+  ad=0.3888p pd=1.98u as=0.648p ps=3.78u
M1001 y b a_9_102# vdd CMOSP w=1.44u l=0.18u
+  ad=0.648p pd=3.78u as=0.3888p ps=1.98u
M1002 gnd b y Gnd CMOSN w=0.36u l=0.18u
+  ad=0.162p pd=1.62u as=97.2f ps=0.9u
M1003 y a gnd Gnd CMOSN w=0.36u l=0.18u
+  ad=97.2f pd=0.9u as=0.162p ps=1.62u
C0 y a_9_102# 0
C1 b gnd 0.00105f
C2 a vdd 0.02065f
C3 y vdd 0.00948f
C4 a gnd 0.00105f
C5 y gnd 0.04133f
C6 a_9_102# vdd 0
C7 b a 0.10941f
C8 y b 0.02869f
C9 y a 0.01109f
C10 b vdd 0.01863f
.ends

.subckt aoi21_5p6 a b c y vdd gnd a_2_102# a_9_44#
M1000 vdd a a_2_102# vdd CMOSP w=1.8u l=0.18u
+  ad=0.486p pd=2.34u as=0.81p ps=4.5u
M1001 a_9_44# a y Gnd CMOSN w=0.9u l=0.18u
+  ad=0.243p pd=1.44u as=0.405p ps=2.7u
M1002 a_2_102# b vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.486p pd=2.34u as=0.486p ps=2.34u
M1003 y c a_2_102# vdd CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=4.5u as=0.486p ps=2.34u
M1004 y c gnd Gnd CMOSN w=0.45u l=0.18u
+  ad=0.2025p pd=1.8u as=0.2187p ps=1.44u
M1005 gnd b a_9_44# Gnd CMOSN w=0.9u l=0.18u
+  ad=0.2187p pd=1.44u as=0.243p ps=1.44u
C0 b a_2_102# 0.00812f
C1 y a_2_102# 0.13425f
C2 y a_9_44# 0
C3 vdd c 0.01863f
C4 b c 0.10374f
C5 y c 0.05718f
C6 c a_2_102# 0.00319f
C7 b gnd 0.00153f
C8 y gnd 0.02583f
C9 a vdd 0.02098f
C10 b a 0.10941f
C11 a y 0.04681f
C12 gnd a_9_44# 0
C13 gnd c 0.00113f
C14 b vdd 0.02059f
C15 vdd y 0.00932f
C16 b y 0.00898f
C17 a a_2_102# 0.00812f
C18 vdd a_2_102# 0.25908f
.ends

.subckt nand2_2p3 a b y vdd gnd a_9_46#
M1000 y b vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1001 vdd a y vdd CMOSP w=0.72u l=0.18u
+  ad=0.324p pd=2.34u as=0.1944p ps=1.26u
M1002 y a a_9_46# Gnd CMOSN w=0.72u l=0.18u
+  ad=0.324p pd=2.34u as=0.1944p ps=1.26u
M1003 a_9_46# b gnd Gnd CMOSN w=0.72u l=0.18u
+  ad=0.1944p pd=1.26u as=0.324p ps=2.34u
C0 y a_9_46# 0
C1 b vdd 0.02001f
C2 y vdd 0.09143f
C3 b gnd 0.00137f
C4 gnd a_9_46# 0
C5 a b 0.10941f
C6 y a 0.05625f
C7 y b 0.00424f
C8 a vdd 0.02001f
.ends

.subckt pg gb0 gb2 tb1 tb3 p1 p3 pb0 pb2 g2/a_9_46# p3/a_2_102# p0/a_2_102# p0/a_9_44#
+ t0/a_9_102# g3/a_9_46# p1/a_9_44# p1/a_2_102# gb1 tb0 b0 p2/a_9_44# pb1 a0 gb3 p2/a_2_102#
+ tb2 pb3 g1/a_9_46# p0 b2 a2 vdd b1 a1 p2 p3/a_9_44# b3 gnd a3
Xt0 a0 b0 tb0 vdd gnd t0/a_9_102# nor2_2p3
Xt1 a1 b1 tb1 vdd gnd t1/a_9_102# nor2_2p3
Xt2 a2 b2 tb2 vdd gnd t2/a_9_102# nor2_2p3
Xt3 a3 b3 tb3 vdd gnd t3/a_9_102# nor2_2p3
Xp0 a0 b0 tb0 p0 vdd gnd p0/a_2_102# p0/a_9_44# aoi21_5p6
Xp1 a1 b1 tb1 p1 vdd gnd p1/a_2_102# p1/a_9_44# aoi21_5p6
Xp2 a2 b2 tb2 p2 vdd gnd p2/a_2_102# p2/a_9_44# aoi21_5p6
Xp3 a3 b3 tb3 p3 vdd gnd p3/a_2_102# p3/a_9_44# aoi21_5p6
Xg0 a0 b0 gb0 vdd gnd g0/a_9_46# nand2_2p3
Xg1 a1 b1 gb1 vdd gnd g1/a_9_46# nand2_2p3
Xg3 a3 b3 gb3 vdd gnd g3/a_9_46# nand2_2p3
Xg2 a2 b2 gb2 vdd gnd g2/a_9_46# nand2_2p3
Xpb0 p0 pb0 vdd gnd inv_3
Xpb1 p1 pb1 vdd gnd inv_3
Xpb2 p2 pb2 vdd gnd inv_3
Xpb3 p3 pb3 vdd gnd inv_3
C0 a1 b1 0.15446f
C1 a3 p3/a_2_102# 0.00846f
C2 t0/a_9_102# b0 0.00242f
C3 a0 b0 0.15446f
C4 b3 vdd 0.02898f
C5 p1 tb1 0.05466f
C6 p0/a_2_102# b0 0.01297f
C7 gb1 b1 0.01369f
C8 p1/a_2_102# tb1 0.00607f
C9 gb0 b0 0.01369f
C10 vdd b0 0.02898f
C11 vdd p2/a_2_102# 0
C12 vdd p2 0.01724f
C13 t0/a_9_102# a0 0.003f
C14 tb3 vdd 0.03003f
C15 vdd pb0 0.01552f
C16 p1 vdd 0.01724f
C17 vdd p1/a_2_102# 0
C18 p0/a_2_102# a0 0.00846f
C19 vdd tb1 0.03003f
C20 gb0 a0 0.03165f
C21 b3 gb3 0.01369f
C22 p0 b0 0
C23 vdd a0 0.02349f
C24 t1/a_9_102# b1 0.00242f
C25 p0/a_2_102# vdd 0
C26 p0 pb0 0.03116f
C27 a1 gb1 0.03165f
C28 vdd gb0 0.02496f
C29 tb2 b2 0.1044f
C30 pb2 p2 0.03116f
C31 b3 p3/a_2_102# 0.01297f
C32 tb2 a2 0.00664f
C33 p1 b1 0
C34 gnd p3 -0
C35 gb2 b2 0.01369f
C36 b1 p1/a_2_102# 0.01297f
C37 gb2 a2 0.03165f
C38 b3 p3 0
C39 b1 tb1 0.1044f
C40 tb0 b0 0.1044f
C41 vdd p0 0.01693f
C42 a2 b2 0.15446f
C43 b3 a3 0.15446f
C44 tb3 p3/a_2_102# 0.00607f
C45 t1/a_9_102# a1 0.003f
C46 a3 t3/a_9_102# 0.003f
C47 vdd gb3 0.02496f
C48 b1 vdd 0.02898f
C49 tb3 p3 0.05466f
C50 vdd pb2 0.01552f
C51 tb0 a0 0.00664f
C52 vdd pb3 0.01425f
C53 tb3 a3 0.00664f
C54 tb2 p2/a_2_102# 0.00607f
C55 p0/a_2_102# tb0 0.00607f
C56 tb2 p2 0.05466f
C57 p1 pb1 0.03116f
C58 vdd p3/a_2_102# 0
C59 a1 p1/a_2_102# 0.00846f
C60 vdd tb0 0.03003f
C61 a1 tb1 0.00664f
C62 t2/a_9_102# b2 0.00242f
C63 p2/a_2_102# b2 0.01297f
C64 vdd p3 0.01724f
C65 b2 p2 0
C66 t2/a_9_102# a2 0.003f
C67 a2 p2/a_2_102# 0.00846f
C68 a3 vdd 0.02349f
C69 tb0 p0 0.05249f
C70 a1 vdd 0.02349f
C71 pb1 vdd 0.01552f
C72 tb2 vdd 0.03003f
C73 vdd gb2 0.02496f
C74 gnd p2 -0
C75 b3 t3/a_9_102# 0.00242f
C76 vdd b2 0.02898f
C77 a3 gb3 0.03165f
C78 p1 gnd -0
C79 gb1 vdd 0.02496f
C80 p3 pb3 0.03116f
C81 vdd a2 0.02349f
C82 tb3 b3 0.1044f
.ends

.subckt aoi22_5p6 a b c d y vdd gnd a_25_44# a_2_102# a_9_44#
M1000 a_2_102# d y vdd CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=4.5u as=0.486p ps=2.34u
M1001 vdd b a_2_102# vdd CMOSP w=1.8u l=0.18u
+  ad=0.486p pd=2.34u as=0.81p ps=4.5u
M1002 a_9_44# b gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.243p pd=1.44u as=0.405p ps=2.7u
M1003 a_2_102# a vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.486p pd=2.34u as=0.486p ps=2.34u
M1004 a_25_44# c y Gnd CMOSN w=0.9u l=0.18u
+  ad=0.243p pd=1.44u as=0.243p ps=1.44u
M1005 gnd d a_25_44# Gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=2.7u as=0.243p ps=1.44u
M1006 y c a_2_102# vdd CMOSP w=1.8u l=0.18u
+  ad=0.486p pd=2.34u as=0.486p ps=2.34u
M1007 y a a_9_44# Gnd CMOSN w=0.9u l=0.18u
+  ad=0.243p pd=1.44u as=0.243p ps=1.44u
C0 vdd y 0.00907f
C1 gnd a_9_44# 0
C2 a y 0.0044f
C3 vdd c 0.01824f
C4 b vdd 0.02098f
C5 a c 0.10941f
C6 a_25_44# gnd 0
C7 a b 0.10941f
C8 d y 0.06195f
C9 b gnd 0.00153f
C10 a vdd 0.02059f
C11 d c 0.10941f
C12 y a_2_102# 0.23757f
C13 d vdd 0.01863f
C14 c a_2_102# 0.00392f
C15 b a_2_102# 0.00812f
C16 d gnd 0.00153f
C17 y a_9_44# 0
C18 vdd a_2_102# 0.82702f
C19 a a_2_102# 0.00885f
C20 a_25_44# y 0
C21 d a_2_102# 0.00234f
C22 c y 0.05202f
.ends

.subckt inv_2p3 a y vdd gnd
M1000 y a vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.324p pd=2.34u as=0.324p ps=2.34u
M1001 y a gnd Gnd CMOSN w=0.36u l=0.18u
+  ad=0.162p pd=1.62u as=0.162p ps=1.62u
C0 y gnd 0.02066f
C1 vdd a 0.02039f
C2 y vdd 0.05016f
C3 y a 0.02068f
C4 gnd a 0.00105f
.ends

.subckt sum p0 p1 p2 p3 pb0 pb1 pb2 pb3 c1 c3 s0 s1 s2 s3 s0/a_9_44# s1/d s1/a_2_102#
+ s2/a_25_44# s3/d s2/a_2_102# s3/a_25_44# s2/a_9_44# s0/d s0/a_25_44# c0 s2/d c2
+ vdd s3/a_2_102# s3/a_9_44# gnd s0/a_2_102#
Xs0 p0 c0 pb0 s0/d s0 vdd gnd s0/a_25_44# s0/a_2_102# s0/a_9_44# aoi22_5p6
Xs1 p1 c1 pb1 s1/d s1 vdd gnd s1/a_25_44# s1/a_2_102# s1/a_9_44# aoi22_5p6
Xs2 p2 c2 pb2 s2/d s2 vdd gnd s2/a_25_44# s2/a_2_102# s2/a_9_44# aoi22_5p6
Xs3 p3 c3 pb3 s3/d s3 vdd gnd s3/a_25_44# s3/a_2_102# s3/a_9_44# aoi22_5p6
Xcb0 c0 s0/d vdd gnd inv_2p3
Xcb1 c1 s1/d vdd gnd inv_2p3
Xcb2 c2 s2/d vdd gnd inv_2p3
Xcb3 c3 s3/d vdd gnd inv_2p3
C0 vdd s1/d 0.02059f
C1 p0 s0 0
C2 p1 vdd 0.00717f
C3 pb1 s1/d 0.03787f
C4 vdd pb0 0.00204f
C5 s3/a_2_102# p3 0.01283f
C6 p2 s2/d 0.00911f
C7 vdd c0 0.01247f
C8 s3/a_2_102# pb3 0.00273f
C9 pb1 p1 0.03242f
C10 s2 p2 0
C11 s1/d c1 0.05377f
C12 pb2 p2 0.03242f
C13 s3 vdd 0.01967f
C14 p0 pb0 0.03242f
C15 p0 c0 0.03242f
C16 p1 c1 0.03242f
C17 s0/d s0 0.03734f
C18 s2/a_2_102# c2 0.00846f
C19 c3 vdd 0.01247f
C20 c0 gnd 0
C21 vdd p0 0.00717f
C22 pb1 vdd 0.00204f
C23 s0/d pb0 0.03787f
C24 vdd c1 0.01247f
C25 c2 s2/d 0.05377f
C26 s0/d c0 0.05377f
C27 s2/a_2_102# s2/d 0.01244f
C28 s3/d s3 0.03734f
C29 s0 s0/a_2_102# 0.00345f
C30 s2/a_2_102# s2 0.00345f
C31 c3 gnd 0
C32 s2/a_2_102# pb2 0.00273f
C33 s3/d vdd 0.02059f
C34 s0/d vdd 0.02059f
C35 s1/a_2_102# s1 0.00345f
C36 vdd p2 0.00717f
C37 c3 s3/d 0.05377f
C38 s0/d p0 0.00911f
C39 pb0 s0/a_2_102# 0.00273f
C40 s2 s2/d 0.03734f
C41 c0 s0/a_2_102# 0.00846f
C42 pb2 s2/d 0.03787f
C43 s3 p3 0
C44 pb2 s2 0.00578f
C45 pb3 s3 0.00578f
C46 vdd p3 0.00717f
C47 pb3 vdd 0.00204f
C48 vdd s0/a_2_102# 0
C49 s1/d s1/a_2_102# 0.01244f
C50 s1/d s1 0.03734f
C51 c3 p3 0.03242f
C52 p1 s1/a_2_102# 0.01283f
C53 p1 s1 0
C54 p0 s0/a_2_102# 0.01283f
C55 c2 vdd 0.01247f
C56 s3/a_2_102# s3 0.00345f
C57 s2/a_2_102# vdd 0
C58 s3/a_2_102# vdd 0
C59 s3/a_2_102# c3 0.00846f
C60 s3/d p3 0.00911f
C61 pb3 s3/d 0.03787f
C62 vdd s1/a_2_102# 0
C63 vdd s1 0.02144f
C64 c2 gnd 0
C65 s0/d s0/a_2_102# 0.01244f
C66 vdd s2/d 0.02059f
C67 p1 s1/d 0.00911f
C68 pb0 s0 0.00578f
C69 vdd s2 0.02144f
C70 pb2 vdd 0.00204f
C71 pb1 s1/a_2_102# 0.00273f
C72 pb1 s1 0.00578f
C73 s3/a_2_102# s3/d 0.01244f
C74 c2 p2 0.03242f
C75 s1/a_2_102# c1 0.00846f
C76 vdd s0 0.02144f
C77 s2/a_2_102# p2 0.01283f
C78 pb3 p3 0.03242f
.ends

.subckt fig1i_pex d0 d1 d2 d3 d4 d5 d6 d7 d8 clk q0 q1 q2 q3 q4 gnd vdd_core
Xrin d1 d4 d6 d8 c0 a0 b0 a1 a2 b2 a3 b3 rin/r7/m2/s rin/r6/m9/y clk rin/r4/m2/s rin/r1/m2/s
+ clk rin/r8/m2/s clk rin/r4/m9/y rin/r5/m2/s clk d3 rin/r2/m2/s d5 rin/r3/m9/y rin/r2/m5/a
+ d7 clk rin/r8/m9/y b1 rin/r6/m2/s rin/r1/m5/a clk rin/r2/m9/y rin/r5/m9/y rin/r3/m2/s
+ d0 clk gnd rin/r7/m9/y rin/r0/m2/s rin/r3/m5/a d2 rin/r1/m9/y clk gnd rin/r0/m5/a
+ clk gnd regin
Xrout s0 s1 s2 c4 q0 q1 q2 q3 rout/r2/m5/a clk rout/r1/m9/y rout/r0/m9/y rout/r4/m9/y
+ rout/r4/m2/s clk s3 rout/r3/m9/y rout/r1/m5/a clk gnd rout/r3/m2/s q4 clk rout/r2/m9/y
+ rout/r0/m2/s gnd gnd clk rout/r0/m5/a regout
Xrcla gb3 rcla/xg30/a_57_102# rcla/xc4b/a_9_46# rcla/xt30/a_17_102# rcla/xc3/a_25_102#
+ rcla/xc4b/a_2_102# rcla/xg30/a_25_102# rcla/xc1/a_17_102# rcla/xg30/a_9_34# rcla/xt30/y
+ c2 rcla/xg30/y rcla/xg30/a_49_34# c4 rcla/xc2/a_17_102# gnd rcla/xt30/a_25_102#
+ c0 rcla/xg30/a_25_39# rcla/xt30/a_9_102# rcla/xc3/a_17_102# rcla/xc2/a_41_102# c1
+ rcla/xg30/a_17_102# c3 gb2 rcla/xc3/a_57_102# rcla/xc4/a tb3 gb1 vdd_core gb0 tb2
+ tb1 rcla/xc3/x0 tb0 cla
Xrpg gb0 gb2 tb1 tb3 p1 p3 pb0 pb2 rpg/g2/a_9_46# rpg/p3/a_2_102# rpg/p0/a_2_102#
+ rpg/p0/a_9_44# rpg/t0/a_9_102# rpg/g3/a_9_46# rpg/p1/a_9_44# rpg/p1/a_2_102# gb1
+ tb0 b0 rpg/p2/a_9_44# pb1 a0 gb3 rpg/p2/a_2_102# tb2 pb3 rpg/g1/a_9_46# p0 b2 a2
+ vdd_core b1 a1 p2 rpg/p3/a_9_44# b3 gnd a3 pg
Xrsum p0 p1 p2 p3 pb0 pb1 pb2 pb3 c1 c3 s0 s1 s2 s3 rsum/s0/a_9_44# rsum/s1/d rsum/s1/a_2_102#
+ rsum/s2/a_25_44# rsum/s3/d rsum/s2/a_2_102# rsum/s3/a_25_44# rsum/s2/a_9_44# rsum/s0/d
+ rsum/s0/a_25_44# c0 rsum/s2/d c2 vdd_core rsum/s3/a_2_102# rsum/s3/a_9_44# gnd rsum/s0/a_2_102#
+ sum
C0 pb3 s2 0
C1 tb0 rcla/xc2/a_17_102# 0
C2 tb0 tb1 0.01049f
C3 p3 rsum/s3/d 0.00825f
C4 vdd_core s3 0.0015f
C5 pb2 a0 0
C6 gb3 vdd_core 0.05442f
C7 p0 c1 0.00284f
C8 p2 rsum/s2/d 0.00825f
C9 rcla/xc3/a_25_102# gb1 0.00457f
C10 rpg/g2/a_9_46# b1 0
C11 c2 clk 0.00448f
C12 p2 rsum/s2/a_2_102# 0.00218f
C13 b1 clk 0.02727f
C14 gb0 clk 0.00104f
C15 tb2 gb1 0.00504f
C16 s0 tb0 0
C17 clk rin/r8/m2/s 0
C18 a2 vdd_core 0.00175f
C19 gb3 p0 0.00443f
C20 vdd_core tb1 0.01784f
C21 c1 rcla/xc4b/a_2_102# 0
C22 tb3 clk 0.00646f
C23 s2 rsum/s3/a_25_44# 0
C24 rpg/g2/a_9_46# b0 0
C25 s0 rsum/s0/a_2_102# 0.00189f
C26 clk b0 0.01806f
C27 pb0 rsum/s0/a_2_102# 0.00705f
C28 tb0 c3 0.00313f
C29 rout/r2/m5/a clk 0.0195f
C30 gb0 c2 0.00341f
C31 c0 rsum/s0/d 0.01001f
C32 s0 vdd_core 0.00225f
C33 vdd_core gnd 0.00309f
C34 pb0 vdd_core 0.0871f
C35 pb3 clk 0
C36 p2 s1 0.00739f
C37 p0 tb1 0.00673f
C38 clk rin/r7/m2/s 0
C39 p1 vdd_core 0.08418f
C40 a1 clk 0.02139f
C41 clk d8 0.1322f
C42 p1 rsum/s1/a_2_102# 0
C43 tb3 c2 0.00113f
C44 s0 rcla/xg30/a_25_39# 0.00223f
C45 c3 rsum/s0/a_2_102# 0.00161f
C46 tb3 b1 0
C47 gb0 tb3 -0
C48 rsum/s3/a_2_102# p3 0.00218f
C49 c3 vdd_core 0.08145f
C50 s0 rout/r0/m2/s 0.00697f
C51 b1 b0 0.27973f
C52 b2 rpg/g3/a_9_46# 0
C53 c3 rsum/s1/a_2_102# 0.00161f
C54 gb0 b0 0.02104f
C55 clk a0 0.01207f
C56 s0 p0 0.00738f
C57 vdd_core b3 0
C58 pb0 p0 0.02639f
C59 p1 p0 0.05888f
C60 rpg/p2/a_9_44# b2 0
C61 rcla/xc3/x0 vdd_core -0
C62 rpg/p3/a_9_44# b1 0.00139f
C63 pb1 s1 0.003f
C64 pb3 b1 0.00104f
C65 tb3 b0 0
C66 b1 a1 0.06735f
C67 gb0 rpg/t0/a_9_102# 0
C68 rin/r8/m2/s d8 0.01858f
C69 gb1 clk 0
C70 q2 rout/r2/m9/y 0.0046f
C71 pb2 p3 0.02543f
C72 c3 p0 0.0046f
C73 rsum/s1/d s1 -0
C74 vdd_core a3 0.00175f
C75 d7 clk 0.1322f
C76 rin/r1/m2/s d1 0.01858f
C77 rpg/p3/a_9_44# b0 0
C78 pb3 b0 0.00101f
C79 gb0 a0 0
C80 p3 s2 0.00739f
C81 a1 b0 0.00924f
C82 gb3 c1 0.00605f
C83 rpg/p1/a_2_102# tb1 0
C84 q0 gnd 0.01404f
C85 q4 gnd 0.01404f
C86 q1 rout/r1/m9/y 0.0046f
C87 gb1 c2 0.0054f
C88 gb1 b1 0.00824f
C89 gb0 gb1 -0
C90 clk rin/r6/m2/s 0
C91 a0 b0 0.23994f
C92 rcla/xg30/a_25_102# c1 0.00179f
C93 rcla/xc2/a_17_102# c1 0.0018f
C94 p2 vdd_core 0.04909f
C95 tb1 c1 0.00321f
C96 rout/r3/m2/s clk 0
C97 b2 vdd_core 0
C98 pb3 a0 0
C99 a1 a0 0.13225f
C100 gb1 b0 0
C101 rcla/xg30/a_17_102# c0 0.00219f
C102 c4 s1 0.00472f
C103 pb1 rsum/s0/a_2_102# 0
C104 s0 c1 0.00699f
C105 gb3 rcla/xg30/a_25_102# 0.00395f
C106 gb1 a1 -0
C107 pb0 c1 0.00455f
C108 p2 p0 0.00611f
C109 gb3 tb1 0.00571f
C110 p1 c1 0.00246f
C111 pb1 vdd_core 0.07695f
C112 p3 clk 0.00192f
C113 pb1 rsum/s1/a_2_102# 0.00746f
C114 d7 rin/r7/m2/s 0.01858f
C115 rcla/xg30/y c0 -0
C116 pb2 rsum/s2/d 0.02133f
C117 s0 rcla/xg30/a_9_34# 0
C118 c3 c1 0.0029f
C119 vdd_core rsum/s1/d -0
C120 c2 rsum/s0/d 0
C121 rsum/s1/d rsum/s1/a_2_102# -0
C122 rout/r4/m2/s clk 0
C123 pb2 rsum/s2/a_2_102# 0.00728f
C124 rcla/xg30/a_25_102# tb1 -0
C125 s3 gnd 0.0046f
C126 gb3 pb0 0.00448f
C127 p1 gb3 0.00431f
C128 rcla/xc3/x0 c1 0.00636f
C129 pb1 p0 0.00903f
C130 rsum/s2/d s2 -0
C131 rcla/xt30/a_25_102# c2 0.00119f
C132 p3 b1 0.00167f
C133 rsum/s2/a_2_102# s2 0
C134 rcla/xc4/a c1 0.00232f
C135 gb3 c3 0.0046f
C136 rsum/s3/d vdd_core -0
C137 a2 gnd 0.01264f
C138 gb3 b3 0.01536f
C139 s0 tb1 0
C140 pb0 tb1 0.00472f
C141 rout/r4/m9/y q4 0.0046f
C142 p1 a2 0.00645f
C143 rcla/xc3/a_57_102# c2 0.00117f
C144 p3 b0 0
C145 pb2 s1 0
C146 vdd_core gb2 0.02806f
C147 c3 rcla/xg30/a_25_102# 0.00179f
C148 c3 tb1 0.00819f
C149 c4 vdd_core 0.00154f
C150 clk rin/r4/m2/s 0
C151 rcla/xc3/a_17_102# c1 0.00198f
C152 p3 pb3 0.14038f
C153 s0 gnd 0.00977f
C154 pb0 s0 0.04278f
C155 gb3 a3 -0
C156 p1 s0 0.00688f
C157 s2 s1 0
C158 rin/r3/m5/a clk 0.00474f
C159 rcla/xc3/x0 tb1 0
C160 rcla/xg30/a_57_102# c2 0.00115f
C161 d2 gnd 0.01337f
C162 tb0 c0 0.00448f
C163 gb2 p0 0.01271f
C164 pb0 c3 0.0046f
C165 p3 a0 0
C166 p1 c3 0.0046f
C167 a2 a3 0.67885f
C168 b3 gnd 0.00515f
C169 c0 rsum/s0/a_2_102# 0
C170 tb0 rcla/xc3/a_25_102# -0
C171 s0 rsum/s0/a_9_44# 0
C172 p2 gb3 0.00478f
C173 rcla/xg30/y clk 0.00627f
C174 vdd_core c0 0.08904f
C175 gb3 b2 0
C176 rsum/s2/d c2 0.01001f
C177 rcla/xg30/a_17_102# c2 0
C178 s0 rcla/xc4/a 0
C179 gb0 rcla/xg30/a_17_102# -0
C180 rsum/s2/a_9_44# s1 0
C181 d4 gnd 0.01292f
C182 a0 rin/r1/m9/y 0
C183 a3 gnd 0.05599f
C184 clk d5 0.1322f
C185 rsum/s2/a_2_102# c2 0
C186 rsum/s1/d c1 0.01053f
C187 rpg/p0/a_2_102# b0 0.00124f
C188 p2 a2 0
C189 d2 rin/r2/m2/s 0.01858f
C190 clk d6 0.1322f
C191 pb1 gb3 0.049f
C192 c3 rcla/xc4/a 0
C193 b2 a2 0.05974f
C194 rcla/xg30/y c2 0.00217f
C195 p0 c0 0.00969f
C196 d1 gnd 0.01337f
C197 pb2 vdd_core 0.04562f
C198 gb0 rcla/xg30/y -0
C199 tb2 vdd_core 0.01752f
C200 b3 a3 0.05241f
C201 vdd_core s2 0.00929f
C202 pb1 rcla/xg30/a_25_102# 0
C203 c2 s1 0.02524f
C204 b2 gnd 0.00548f
C205 rpg/p0/a_2_102# a0 0
C206 p1 b2 0.01768f
C207 pb2 p0 0.00891f
C208 gb2 c1 0.0016f
C209 tb2 p0 0.00661f
C210 p2 c3 0.00454f
C211 b1 rpg/g3/a_9_46# 0.00137f
C212 c4 c1 0
C213 s0 rcla/xg30/a_49_34# 0.00237f
C214 rsum/s3/d s3 -0
C215 p2 b3 0.01768f
C216 rpg/p2/a_9_44# b1 0.00139f
C217 pb1 pb0 0.08608f
C218 tb0 clk 0.00796f
C219 b2 b3 0.82702f
C220 pb1 p1 0.02663f
C221 gb3 gb2 0.00553f
C222 rin/r2/m5/a gnd 0.02116f
C223 rpg/g3/a_9_46# b0 0
C224 rpg/p3/a_2_102# b3 0.00123f
C225 c4 s3 0.29199f
C226 p1 rsum/s1/d 0.01854f
C227 pb1 c3 0.0046f
C228 p2 a3 0.00645f
C229 rpg/p2/a_9_44# b0 0
C230 b2 a3 0.01015f
C231 rin/r2/m9/y b0 0
C232 tb0 c2 0.01216f
C233 vdd_core clk 0.02633f
C234 rcla/xt30/y c1 0.00251f
C235 rcla/xg30/a_25_102# gb2 0.00122f
C236 tb0 gb0 0.01532f
C237 rcla/xt30/a_17_102# c1 0.0012f
C238 a2 gb2 -0
C239 c1 c0 0.00973f
C240 gb2 tb1 0.00643f
C241 q3 gnd 0.01404f
C242 rin/r5/m2/s clk 0
C243 rpg/p3/a_2_102# a3 0
C244 rin/r1/m5/a clk 0.00474f
C245 rpg/p0/a_9_44# b0 0
C246 c2 rsum/s0/a_2_102# 0.0016f
C247 rcla/xc3/a_25_102# c1 0.00177f
C248 p0 clk 0.00652f
C249 tb0 b0 0.00295f
C250 s0 gb2 0.00113f
C251 vdd_core c2 0.06534f
C252 pb0 gb2 0.00437f
C253 vdd_core b1 0
C254 p2 b2 0.00313f
C255 gb3 c0 0.0431f
C256 gb0 vdd_core 0.02983f
C257 c2 rsum/s1/a_2_102# 0.00165f
C258 p1 gb2 0.00478f
C259 rsum/s3/a_2_102# s3 0
C260 c4 s0 0.00549f
C261 c3 rsum/s3/d 0.01001f
C262 tb2 c1 0.00237f
C263 rout/r1/m5/a gnd 0.0017f
C264 c4 gnd 0.01485f
C265 tb3 vdd_core 0.0424f
C266 c3 gb2 0.00522f
C267 vdd_core b0 0
C268 p0 c2 0.00603f
C269 rcla/xg30/a_25_102# c0 0
C270 p0 b1 0.01786f
C271 c4 c3 0
C272 tb1 c0 0.00914f
C273 d6 rin/r6/m2/s 0.01858f
C274 tb0 a0 0.00161f
C275 pb2 gb3 0.0623f
C276 gb3 tb2 0.01572f
C277 pb3 vdd_core 0.02821f
C278 vdd_core a1 0.00175f
C279 tb3 p0 0.0046f
C280 q1 gnd 0.01404f
C281 rpg/g1/a_9_46# b0 0
C282 tb0 gb1 0.00702f
C283 s0 rcla/xt30/y 0
C284 s3 s2 0.1376f
C285 rcla/xc3/a_25_102# tb1 -0
C286 rcla/xt30/a_9_102# c1 0.0012f
C287 s0 c0 0
C288 p0 b0 0.00239f
C289 pb0 c0 0.00903f
C290 c0 gnd 0.00375f
C291 c4 rcla/xc4/a 0.0162f
C292 p1 c0 0.00946f
C293 rcla/xc1/a_17_102# c1 0
C294 tb2 rcla/xg30/a_25_102# -0
C295 a2 tb2 0.00161f
C296 vdd_core a0 0.00175f
C297 tb2 tb1 0.00455f
C298 p0 a1 0.00645f
C299 c3 rcla/xt30/y 0
C300 c3 rcla/xt30/a_17_102# 0
C301 pb1 rsum/s1/d 0.02133f
C302 c3 c0 0.03376f
C303 vdd_core gb1 0.02749f
C304 rsum/s3/a_2_102# c3 0
C305 q2 gnd 0.01404f
C306 c1 clk 0.0046f
C307 pb2 pb0 0.03336f
C308 s0 tb2 0
C309 pb2 p1 0.04801f
C310 pb0 tb2 0.0046f
C311 p0 a0 0
C312 rpg/p1/a_2_102# b1 0.00123f
C313 p1 tb2 0.0046f
C314 b2 gb2 0.01536f
C315 s2 gnd 0.00716f
C316 pb2 c3 0.00454f
C317 p0 gb1 0.00495f
C318 tb2 c3 0.01723f
C319 rin/r7/m9/y a3 0
C320 s3 clk 0.06376f
C321 gb3 clk 0.00565f
C322 c1 c2 0.13461f
C323 rsum/s2/d rsum/s2/a_2_102# -0
C324 gb0 c1 0.036f
C325 pb1 gb2 0.08141f
C326 c3 s2 0.02416f
C327 rpg/p1/a_2_102# a1 0
C328 tb3 c1 0.00113f
C329 rsum/s0/d rsum/s0/a_2_102# -0
C330 clk rin/r0/m5/a 0.00474f
C331 a2 clk 0.03147f
C332 tb1 clk 0.00658f
C333 d0 rin/r0/m2/s 0.01858f
C334 gb3 c2 0.00448f
C335 vdd_core rsum/s0/d -0
C336 gb3 b1 0.00102f
C337 p2 c0 0.00935f
C338 gb3 gb0 0.03679f
C339 c3 rcla/xt30/a_9_102# 0
C340 gb3 tb3 0.01233f
C341 rsum/s2/d s1 0.02066f
C342 p3 vdd_core 0.01346f
C343 s0 clk 0.00599f
C344 clk gnd 0.20908f
C345 pb0 clk 0.0056f
C346 rout/r0/m5/a s0 0
C347 rcla/xg30/a_25_102# c2 0.00178f
C348 p1 clk 0.00652f
C349 rsum/s2/a_2_102# s1 0.00171f
C350 gb3 b0 0
C351 rcla/xc2/a_41_102# c1 0.00116f
C352 gb0 rcla/xg30/a_25_102# -0
C353 a2 b1 0.01001f
C354 tb1 c2 0.01488f
C355 p0 rsum/s0/d 0.01854f
C356 tb1 b1 0.006f
C357 pb2 p2 0.08951f
C358 pb1 c0 0.00943f
C359 pb2 b2 0
C360 pb3 s3 0.00297f
C361 b2 tb2 0.00334f
C362 rout/r0/m9/y q0 0.0046f
C363 c3 clk 0.0046f
C364 rpg/p2/a_2_102# a2 0
C365 clk b3 0.04142f
C366 s0 c2 0.00137f
C367 p2 s2 0
C368 pb0 c2 0.00448f
C369 gb1 c1 0.00169f
C370 a2 b0 0.009f
C371 b1 gnd 0.01688f
C372 s0 gb0 0
C373 tb1 b0 0
C374 p1 c2 0.00605f
C375 p1 b1 0.00334f
C376 tb0 rpg/p0/a_2_102# 0
C377 s0 rsum/s0/a_25_44# 0.00183f
C378 s0 tb3 0
C379 pb1 tb2 0.00448f
C380 a2 a1 0.40549f
C381 pb0 tb3 0.0046f
C382 tb1 a1 0.00175f
C383 p1 tb3 0.0046f
C384 d4 clk 0.1322f
C385 c3 c2 0.1254f
C386 clk a3 0.03542f
C387 gb0 c3 0
C388 rout/r3/m9/y q3 0.0046f
C389 b0 gnd 0.01999f
C390 pb0 b0 0.00103f
C391 gb3 gb1 0.0171f
C392 b1 b3 0
C393 p1 b0 0
C394 rcla/xc3/x0 c2 0
C395 rsum/s3/a_2_102# rsum/s3/d -0
C396 gb0 rcla/xc3/x0 0.00171f
C397 tb3 c3 0.00822f
C398 a2 a0 0.00897f
C399 a1 gnd 0.01502f
C400 d8 gnd 0.01292f
C401 tb3 b3 0.00317f
C402 p1 a1 0
C403 gb2 c0 0.05148f
C404 rcla/xc4/a c2 0
C405 rsum/s2/d vdd_core -0
C406 b3 b0 0
C407 b1 a3 0.00988f
C408 tb1 gb1 0.0101f
C409 rsum/s3/a_9_44# s2 0
C410 d3 rin/r3/m2/s 0.01858f
C411 rpg/p1/a_9_44# b1 0.00166f
C412 p2 clk 0.00192f
C413 a0 gnd 0.01752f
C414 pb0 a0 0
C415 b2 clk 0.03779f
C416 c1 rsum/s0/d 0.00132f
C417 pb3 b3 0.00326f
C418 p1 a0 0
C419 tb3 a3 0.00161f
C420 d0 gnd 0.01337f
C421 s0 rcla/xc4b/a_9_46# 0
C422 tb2 gb2 0.01043f
C423 rsum/s3/d s2 0.02066f
C424 rcla/xc3/a_17_102# c2 0.00103f
C425 s0 gb1 0
C426 a3 b0 0.00912f
C427 rcla/xt30/a_25_102# c1 0.0012f
C428 pb0 gb1 0.01047f
C429 rpg/p1/a_9_44# b0 0
C430 pb1 clk 0.00548f
C431 p2 c2 -0
C432 p2 b1 0.00167f
C433 d7 gnd 0.01292f
C434 a1 a3 0.00908f
C435 b2 b1 0.55374f
C436 c4 s2 0.0046f
C437 c3 gb1 0.00591f
C438 vdd_core s1 0.00929f
C439 rin/r2/m5/a clk 0.00474f
C440 rcla/xc3/a_57_102# c1 0.00117f
C441 s1 rsum/s1/a_2_102# 0
C442 rin/r5/m2/s d5 0.01858f
C443 p2 tb3 0.02795f
C444 p3 s3 0
C445 b2 tb3 0.00118f
C446 rpg/p2/a_2_102# b2 0.00123f
C447 rin/r4/m9/y b1 0
C448 d3 gnd 0.01337f
C449 a0 a3 0.00908f
C450 p2 b0 0
C451 pb1 c2 0.00461f
C452 pb1 b1 0.00105f
C453 b2 b0 0
C454 b2 rin/r6/m9/y 0
C455 rpg/p3/a_2_102# tb3 0
C456 pb3 p2 0.00908f
C457 pb2 c0 0.0092f
C458 rpg/p3/a_9_44# b2 0
C459 tb2 c0 0.00984f
C460 rcla/xg30/a_57_102# c1 0.0012f
C461 pb3 b2 0
C462 pb1 tb3 0.00798f
C463 rsum/s1/d c2 0
C464 s0 rsum/s0/d 0.01694f
C465 pb0 rsum/s0/d 0.02081f
C466 pb1 b0 0.00101f
C467 rsum/s3/a_2_102# s2 0.00171f
C468 gb2 clk 0.0031f
C469 p2 a0 0
C470 rcla/xc3/a_17_102# gb1 0
C471 tb0 vdd_core 0.02046f
C472 rcla/xc3/a_57_102# tb1 0
C473 gb3 rcla/xg30/a_57_102# 0
C474 rout/r1/m5/a clk 0.00474f
C475 c4 clk 0.0686f
C476 rcla/xg30/a_17_102# c1 0.00196f
C477 pb2 s2 0.00299f
C478 c3 rcla/xt30/a_25_102# 0
C479 p3 c3 -0
C480 gb2 c2 0.00158f
C481 pb1 a0 0
C482 gb2 b1 0.00103f
C483 tb0 p0 0
C484 p3 b3 0.00905f
C485 gb0 gb2 -0
C486 a1 rin/r3/m9/y 0
C487 c4 c2 0.00103f
C488 rcla/xg30/y c1 0.00466f
C489 gb3 rcla/xg30/a_17_102# 0.00401f
C490 tb3 gb2 0.00469f
C491 p0 rsum/s0/a_2_102# 0
C492 c0 clk 0.01404f
C493 pb3 rsum/s3/d 0.02076f
C494 gb2 b0 0
C495 p3 a3 0
C496 vdd_core p0 0.09087f
C497 gb3 rcla/xg30/y 0.00237f
C498 rin/r8/m9/y b3 0
C499 c3 rcla/xg30/a_57_102# 0.00115f
C500 rcla/xt30/a_17_102# c2 0.00119f
C501 rcla/xt30/y c2 0.00309f
C502 c2 c0 0.00897f
C503 pb2 clk 0
C504 b1 c0 0.00443f
C505 tb2 clk 0.00646f
C506 gb0 c0 0.00413f
C507 p3 p2 0.00926f
C508 tb3 c0 0.06274f
C509 s2 clk 0.0046f
C510 p3 b2 0.002f
C511 rcla/xc3/a_25_102# c2 0.00203f
C512 gb2 gb1 0.00444f
C513 c0 b0 0.0046f
C514 s1 rsum/s2/a_25_44# 0
C515 c3 rcla/xg30/a_17_102# 0
C516 pb2 b1 0.00104f
C517 tb2 c2 0.00236f
C518 s0 rcla/xg30/y 0.00126f
C519 tb2 b1 0
C520 tb0 c1 0.0289f
C521 gb0 tb2 -0
C522 a2 rin/r5/m9/y 0
C523 c3 rsum/s2/a_2_102# 0.00162f
C524 d4 rin/r4/m2/s 0.01858f
C525 a1 c0 0.00471f
C526 rsum/s3/a_2_102# pb3 0.00727f
C527 pb2 tb3 0.00443f
C528 tb3 tb2 0.02358f
C529 d5 gnd 0.01292f
C530 rpg/p2/a_2_102# tb2 0
C531 c1 rsum/s0/a_2_102# 0.00278f
C532 c3 rcla/xg30/y 0.00102f
C533 pb2 b0 0.00101f
C534 s1 gnd 0.00831f
C535 tb2 b0 0
C536 d6 gnd 0.01292f
C537 gb3 tb0 0.00443f
C538 c0 a0 0.0046f
C539 vdd_core c1 0.05125f
C540 c1 rsum/s1/a_2_102# 0
C541 pb2 pb3 0.03042f
C542 rpg/g2/a_9_46# clk 0.00215f
C543 rcla/xt30/a_9_102# c2 0.00118f
C544 c3 s1 0
C545 gb1 c0 0.04532f
C546 rout/r0/m5/a clk 0.00474f
.ends

