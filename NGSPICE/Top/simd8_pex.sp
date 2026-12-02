* NGSPICE file created from simd8.ext - technology: scmos

.subckt inv_3 a y vdd gnd
M1000 y a vdd vdd CMOSP w=3.24u l=0.18u
+  ad=1.458p pd=7.38u as=1.458p ps=7.38u
M1001 y a gnd Gnd CMOSN w=1.62u l=0.18u
+  ad=0.729p pd=4.14u as=0.729p ps=4.14u
C0 y vdd 0.19616f
C1 y a 0.02408f
C2 y gnd 0.09299f
C3 vdd a 0.02266f
C4 a gnd 0.00218f
.ends

.subckt inv_x1 a y vdd gnd
M1000 y a vdd vdd CMOSP w=1.08u l=0.18u
+  ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1001 y a gnd Gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.98u as=0.243p ps=1.98u
C0 y vdd 0.07102f
C1 y a 0.02117f
C2 y gnd 0.031f
C3 vdd a 0.02072f
C4 a gnd 0.00121f
.ends

.subckt nand2_x1p5 a b y vdd gnd
M1000 y b vdd vdd CMOSP w=1.62u l=0.18u
+  ad=0.4374p pd=2.16u as=0.729p ps=4.14u
M1001 a_9_36# b gnd Gnd CMOSN w=1.62u l=0.18u
+  ad=0.4374p pd=2.16u as=0.729p ps=4.14u
M1002 vdd a y vdd CMOSP w=1.62u l=0.18u
+  ad=0.729p pd=4.14u as=0.4374p ps=2.16u
M1003 y a a_9_36# Gnd CMOSN w=1.62u l=0.18u
+  ad=0.729p pd=4.14u as=0.4374p ps=2.16u
C0 b gnd 0.00218f
C1 b y 0.00505f
C2 a_9_36# gnd 0
C3 b vdd 0.02081f
C4 b a 0.10941f
C5 a_9_36# y 0
C6 vdd y 0.19508f
C7 a y 0.05786f
C8 vdd a 0.02081f
.ends

.subckt cgate simd_mode cin1 gnd gi/gnd cout0 vdd gn/y gn/gnd gn/b
Xgi gn/y cin1 vdd gi/gnd inv_3
Xgm simd_mode gn/b vdd gnd inv_x1
Xgn cout0 gn/b gn/y vdd gn/gnd nand2_x1p5
C0 gn/b cout0 0.05692f
C1 gn/y gn/b 0.00747f
C2 vdd simd_mode 0.00777f
C3 cin1 vdd 0.03538f
C4 cin1 gn/y 0.08324f
C5 vdd cout0 0.0141f
C6 gn/y vdd 0.06811f
C7 gn/y cout0 0.04086f
C8 gn/b simd_mode 0.0366f
C9 vdd gn/b 0.035f
.ends

.subckt aoi21_2p3 a b c y vdd gnd a_2_102#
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
C0 a b 0.10941f
C1 c b 0.10374f
C2 b a_2_102# 0.0078f
C3 a a_2_102# 0.0078f
C4 b vdd 0.02026f
C5 a vdd 0.02065f
C6 c a_2_102# 0.00287f
C7 y a_9_46# 0
C8 c vdd 0.01863f
C9 a_2_102# vdd 0.21746f
C10 y gnd 0.02066f
C11 a_9_46# gnd 0
C12 y b 0.00898f
C13 y a 0.04665f
C14 y c 0.05677f
C15 y a_2_102# 0.11359f
C16 b gnd 0.00137f
C17 y vdd 0.00912f
C18 c gnd 0.00105f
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
C0 y1 x0 0.10941f
C1 y1 x1 0.10374f
C2 x0 vdd 0.01863f
C3 y1 vdd 0.02039f
C4 y a_9_46# 0.08266f
C5 x1 vdd 0.02014f
C6 a_17_102# vdd 0
C7 a_9_46# gnd 0.31969f
C8 y x0 0.06446f
C9 y y1 0.04826f
C10 x0 a_9_46# 0.00137f
C11 y1 a_9_46# 0.00137f
C12 y x1 0.0116f
C13 y a_17_102# 0
C14 x1 a_9_46# 0.00137f
C15 y vdd 0.05941f
C16 x1 gnd 0.00137f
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
C0 x1 vdd 0.01876f
C1 gnd x2 0.0017f
C2 x0 y 0.06563f
C3 a_33_42# x1 0.0017f
C4 x1 a_17_102# 0.00202f
C5 x1 y 0.05728f
C6 x1 a_9_42# 0.0017f
C7 y2 vdd 0.02143f
C8 vdd a_17_102# 0.66194f
C9 vdd y 0.06881f
C10 a_33_42# y 0.12399f
C11 y2 a_17_102# 0.00267f
C12 a_33_42# a_9_42# 0.21664f
C13 y2 y 0.04907f
C14 a_17_102# y 0.16513f
C15 y2 a_9_42# 0.00137f
C16 gnd a_33_42# 0.1031f
C17 a_9_42# y 0.08257f
C18 y1 x0 0.10941f
C19 y1 x1 0.10374f
C20 gnd a_9_42# 0.31973f
C21 x2 vdd 0.02014f
C22 y1 vdd 0.01837f
C23 y1 a_33_42# 0.0017f
C24 x2 y2 0.09807f
C25 x2 y 0.0116f
C26 y1 a_17_102# 0.00267f
C27 y1 y 0.05615f
C28 vdd x0 0.01863f
C29 a_33_42# x0 0.0017f
C30 x2 a_9_42# 0.0017f
C31 a_17_102# a_41_102# 0
C32 a_41_102# y 0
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
C0 a_49_30# gnd 0.1031f
C1 a_25_102# a_57_102# 0.00136f
C2 a_17_102# y3 0.00545f
C3 x2 a_25_36# 0.00829f
C4 x3 vdd 0.02046f
C5 x2 a_9_30# 0.00267f
C6 vdd x1 0.0185f
C7 y2 y 0.05635f
C8 a_49_30# x0 0.00267f
C9 x0 y1 0.10941f
C10 vdd y 0.09118f
C11 a_9_30# a_25_36# 0.24429f
C12 x1 a_25_102# 0.00364f
C13 x2 a_17_102# 0.00376f
C14 x3 y3 0.09807f
C15 x3 gnd 0.00267f
C16 y a_25_102# 0.12433f
C17 a_49_30# a_25_36# 0.12399f
C18 vdd y2 0.01863f
C19 y y3 0.04859f
C20 y2 a_25_102# 0.00461f
C21 a_49_30# y1 0.00267f
C22 vdd a_25_102# 0.2482f
C23 x1 x2 0.10374f
C24 x0 y 0.06854f
C25 y2 y3 0.10374f
C26 x2 y 0.05752f
C27 x3 a_9_30# 0.00267f
C28 vdd y3 0.02298f
C29 x1 a_25_36# 0.00351f
C30 y a_25_36# 0.23055f
C31 a_9_30# y 0.06213f
C32 x1 a_49_30# 0.00267f
C33 vdd x0 0.01863f
C34 x1 y1 0.10374f
C35 vdd x2 0.01876f
C36 a_49_30# y 0.24797f
C37 y a_17_102# 0.29237f
C38 y y1 0.05712f
C39 y2 a_25_36# 0.00327f
C40 y a_57_102# 0.00136f
C41 y2 a_17_102# 0.01023f
C42 vdd a_17_102# 0.27576f
C43 x3 y 0.01193f
C44 vdd y1 0.01837f
C45 a_9_30# y3 0.0017f
C46 x1 y 0.05712f
C47 a_9_30# gnd 0.36111f
C48 a_17_102# a_25_102# 0.39921f
C49 a_25_102# y1 0.00461f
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
C0 c vdd 0.01824f
C1 y vdd 0.01051f
C2 vdd d 0.01863f
C3 b a 0.10941f
C4 gnd a 0.00105f
C5 y a_25_102# 0
C6 c b 0.10941f
C7 c gnd 0.00105f
C8 y b 0.01128f
C9 y gnd 0.08266f
C10 gnd d 0.00105f
C11 vdd b 0.01824f
C12 y a 0.01109f
C13 vdd a_9_102# 0
C14 c y 0.04653f
C15 vdd a 0.02195f
C16 c d 0.10941f
C17 y d 0.03019f
C18 gnd b 0.00105f
.ends

.subckt oaic4_5p6 x3 y3 x2 y2 x1 y1 x0 y vdd gnd a_25_102# a_17_102# a_57_102#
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
C0 y y3 0.04843f
C1 gnd a_49_34# 0.1031f
C2 vdd a_25_102# 0.26874f
C3 a_25_102# y2 0.00396f
C4 a_25_102# x1 0.00315f
C5 a_9_34# y3 0.00153f
C6 a_49_34# a_25_39# 0.10332f
C7 a_17_102# x2 0.00343f
C8 y a_9_34# 0.05177f
C9 x3 gnd 0.00234f
C10 a_25_39# x2 0.00796f
C11 a_25_102# y 0.10361f
C12 vdd x0 0.01863f
C13 y a_57_102# 0.00113f
C14 vdd x2 0.01876f
C15 vdd y1 0.01837f
C16 y x0 0.06757f
C17 a_49_34# x1 0.00234f
C18 x1 x2 0.10374f
C19 y1 x1 0.10374f
C20 y a_49_34# 0.20664f
C21 x3 vdd 0.0203f
C22 a_25_102# a_57_102# 0.00113f
C23 y x2 0.0572f
C24 y1 y 0.0568f
C25 vdd a_17_102# 0.23404f
C26 x3 y3 0.09807f
C27 x3 y 0.01176f
C28 a_9_34# x2 0.00234f
C29 y2 a_17_102# 0.00958f
C30 y2 a_25_39# 0.00303f
C31 a_25_102# y1 0.00396f
C32 x1 a_25_39# 0.00319f
C33 a_17_102# y3 0.00481f
C34 y a_17_102# 0.27171f
C35 x3 a_9_34# 0.00234f
C36 gnd a_9_34# 0.36106f
C37 y a_25_39# 0.22019f
C38 a_49_34# x0 0.00234f
C39 vdd y2 0.01863f
C40 y1 x0 0.10941f
C41 vdd x1 0.0185f
C42 a_9_34# a_25_39# 0.20816f
C43 a_25_102# a_17_102# 0.33726f
C44 vdd y3 0.02233f
C45 vdd y 0.08012f
C46 y1 a_49_34# 0.00234f
C47 y2 y3 0.10374f
C48 y2 y 0.05619f
C49 y x1 0.0568f
.ends

.subckt cla gnd xg30/a_57_102# xt30/a_17_102# xc3/a_25_102# xc4b/a_2_102# xg30/a_25_102#
+ xc1/a_17_102# xt30/y c2 c4 xc2/a_17_102# xt30/a_25_102# xg30/y c0 xt30/a_9_102#
+ xc3/a_17_102# xc2/a_41_102# c1 xg30/a_17_102# c3 gb3 xc3/a_57_102# gb2 xc4/a tb3
+ gb1 vdd tb2 gb0 tb1 xc3/x0 tb0
Xxc4b xt30/y c0 xg30/y xc4/a vdd gnd xc4b/a_2_102# aoi21_2p3
Xxc0b c0 xc3/x0 vdd gnd inv_3
Xxc1 gb0 tb0 xc3/x0 c1 vdd gnd xc1/a_17_102# oaic2_2p3
Xxc2 gb1 tb1 gb0 tb0 xc3/x0 c2 vdd gnd xc2/a_17_102# xc2/a_41_102# oaic3_2p3
Xxc3 gb2 tb2 gb1 tb1 gb0 tb0 xc3/x0 c3 vdd gnd xc3/a_25_102# xc3/a_17_102# xc3/a_57_102#
+ oaic4_1
Xxc4 xc4/a c4 vdd gnd inv_3
Xxt30 tb0 tb1 tb2 tb3 xt30/y vdd gnd xt30/a_25_102# xt30/a_17_102# xt30/a_9_102# nor4_2p3
Xxg30 gb3 tb3 gb2 tb2 gb1 tb1 gb0 xg30/y vdd gnd xg30/a_25_102# xg30/a_17_102# xg30/a_57_102#
+ oaic4_5p6
C0 tb0 xt30/a_9_102# 0.00567f
C1 xg30/y c0 0.10466f
C2 tb1 xc3/a_17_102# 0.01202f
C3 tb1 xg30/a_57_102# 0.00631f
C4 tb3 xg30/a_25_102# 0.00819f
C5 gb0 xg30/a_25_102# 0.00396f
C6 vdd tb2 0.0986f
C7 xg30/y xt30/a_17_102# 0.0016f
C8 xt30/a_25_102# tb2 0.00505f
C9 xg30/y xt30/y 0.01038f
C10 xc3/x0 xc3/a_57_102# 0.00211f
C11 gb2 tb2 0.18605f
C12 gb1 xc2/a_17_102# 0.00353f
C13 tb3 c0 0.00818f
C14 gb0 c0 0.01646f
C15 tb1 c2 0.0151f
C16 tb0 xc2/a_17_102# 0.00804f
C17 vdd tb1 0.08918f
C18 gb1 tb2 0.00793f
C19 c1 c0 0.00814f
C20 xc3/x0 xc1/a_17_102# 0.0021f
C21 tb3 xt30/y 0.05001f
C22 tb0 tb2 0.00793f
C23 xc3/a_25_102# c0 0.00362f
C24 gb2 tb1 0.10399f
C25 gb3 c0 0.00896f
C26 xc3/a_17_102# c0 0.0043f
C27 xg30/a_57_102# c0 0.00159f
C28 gb1 tb1 0.29553f
C29 c3 xc3/x0 0.04161f
C30 tb1 tb0 0.07324f
C31 vdd c4 0.00839f
C32 gb2 xg30/a_25_102# 0.00198f
C33 xg30/y tb3 0.00989f
C34 c2 c0 0.01019f
C35 xg30/y gb0 0.04323f
C36 vdd c0 0.03418f
C37 xt30/a_25_102# c0 0.00159f
C38 gb1 xg30/a_25_102# 0.01406f
C39 xc4/a c4 0.03636f
C40 gb2 c0 0.00838f
C41 tb0 xg30/a_25_102# 0.00385f
C42 vdd xt30/y 0.0468f
C43 tb2 xg30/a_17_102# 0.0099f
C44 gb3 xg30/y 0.00895f
C45 tb3 gb0 0.00414f
C46 xc4/a c0 0
C47 gb1 c0 0.01237f
C48 xc2/a_17_102# xc3/x0 0.00377f
C49 tb0 c0 0.01611f
C50 c1 gb0 0.01295f
C51 xc4/a xt30/y 0.02091f
C52 tb1 xc3/a_57_102# 0
C53 tb1 xg30/a_17_102# 0
C54 gb0 xc3/a_25_102# 0.01227f
C55 xc2/a_41_102# c0 0.00159f
C56 tb0 xt30/a_17_102# 0
C57 xc3/x0 tb2 0.00389f
C58 gb3 tb3 0.0418f
C59 gb0 xc3/a_17_102# 0.00394f
C60 gb3 gb0 0.00502f
C61 xg30/y vdd 0.02559f
C62 gb0 xg30/a_57_102# 0.00215f
C63 xg30/y xt30/a_25_102# 0.0016f
C64 c3 tb2 0.01481f
C65 gb2 xg30/y 0.0137f
C66 tb1 xc3/x0 0.00851f
C67 xg30/y xc4/a 0.04029f
C68 c2 gb0 0.01578f
C69 gb1 xg30/y 0.00976f
C70 vdd tb3 0.08639f
C71 c3 tb1 0.01136f
C72 vdd gb0 0.05427f
C73 xt30/a_25_102# tb3 0
C74 xg30/y tb0 0.00686f
C75 c1 c2 0.02221f
C76 xc3/a_57_102# c0 0.00159f
C77 xg30/a_17_102# c0 0.00438f
C78 c1 vdd 0.03071f
C79 gb2 tb3 0.00404f
C80 gb2 gb0 0.00819f
C81 tb1 xt30/a_9_102# 0
C82 gb3 vdd 0.01068f
C83 gb1 tb3 0.00404f
C84 xc1/a_17_102# c0 0.00159f
C85 gb1 gb0 0.06322f
C86 gb2 xc3/a_25_102# 0.00362f
C87 tb0 tb3 0.00404f
C88 tb0 gb0 0.36004f
C89 xc3/x0 c0 0.19452f
C90 xc2/a_41_102# gb0 0.00159f
C91 gb1 xc3/a_25_102# 0.00408f
C92 c1 tb0 0.01482f
C93 gb1 xc3/a_17_102# 0.00624f
C94 c3 c0 0.01038f
C95 tb0 xc3/a_25_102# 0.00933f
C96 vdd c2 0.04147f
C97 tb1 xc2/a_17_102# 0.01563f
C98 gb1 xg30/a_57_102# 0
C99 tb0 xc3/a_17_102# 0.00209f
C100 tb0 xg30/a_57_102# 0.0016f
C101 tb1 tb2 0.16647f
C102 gb2 vdd 0.08668f
C103 xt30/a_9_102# c0 0.00159f
C104 gb1 c2 0.01286f
C105 vdd xc4/a 0.03273f
C106 gb1 vdd 0.07556f
C107 tb0 c2 0.01065f
C108 vdd tb0 0.06993f
C109 tb3 xg30/a_17_102# 0.01244f
C110 gb0 xc3/a_57_102# 0.00159f
C111 gb0 xg30/a_17_102# 0.00226f
C112 tb2 xg30/a_25_102# 0.02063f
C113 c0 xc4b/a_2_102# 0.0107f
C114 gb1 gb2 0.07786f
C115 c3 xg30/y 0.02237f
C116 gb2 tb0 0.00808f
C117 xc2/a_17_102# c0 0.00362f
C118 xc1/a_17_102# gb0 0
C119 xt30/y xc4b/a_2_102# 0.00846f
C120 gb3 xg30/a_17_102# 0
C121 tb2 c0 0.01222f
C122 gb1 tb0 0.16744f
C123 tb1 xg30/a_25_102# 0.0106f
C124 xc3/x0 gb0 0.14969f
C125 xg30/y xt30/a_9_102# 0.0016f
C126 xt30/a_17_102# tb2 0
C127 c1 xc3/x0 0.07346f
C128 c3 gb0 0.01929f
C129 tb0 xc2/a_41_102# 0.00379f
C130 xc3/x0 xc3/a_25_102# 0.00377f
C131 tb1 c0 0.01636f
C132 xc3/x0 xc3/a_17_102# 0.00403f
C133 xg30/y xc4b/a_2_102# 0.00767f
C134 tb1 xt30/a_17_102# 0.00505f
C135 gb2 xg30/a_17_102# 0.00369f
C136 xg30/y tb2 0.01037f
C137 xg30/a_25_102# c0 0.00369f
C138 xc3/x0 c2 0.04612f
C139 gb1 xc3/a_57_102# 0.00191f
C140 gb1 xg30/a_17_102# 0.00132f
C141 vdd xc3/x0 0.03807f
C142 tb0 xc3/a_57_102# 0.00727f
C143 tb0 xg30/a_17_102# 0.00202f
C144 c3 c2 0.02252f
C145 xc2/a_17_102# gb0 0.011f
C146 c3 vdd 0.05243f
C147 gb2 xc3/x0 0.00404f
C148 xg30/y tb1 0.01042f
C149 tb2 tb3 0.27705f
C150 tb2 gb0 0.00803f
C151 tb0 xc1/a_17_102# 0.00252f
C152 c3 gb2 0.01341f
C153 xt30/a_17_102# c0 0.00159f
C154 gb1 xc3/x0 0.00851f
C155 xt30/y c0 0.04244f
C156 tb0 xc3/x0 0.1369f
C157 tb2 xc3/a_25_102# 0.00407f
C158 c3 gb1 0.02119f
C159 xc2/a_41_102# xc3/x0 0.00211f
C160 tb2 xc3/a_17_102# 0.01475f
C161 tb1 tb3 0.00404f
C162 c3 tb0 0.0146f
C163 tb1 gb0 0.06308f
C164 vdd xc4b/a_2_102# 0
C165 tb1 xc3/a_25_102# 0.01944f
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
C0 y gnd 0.04133f
C1 b a 0.10941f
C2 b y 0.02869f
C3 b gnd 0.00105f
C4 vdd a_9_102# 0
C5 a_9_102# y 0
C6 vdd a 0.02065f
C7 vdd y 0.00948f
C8 y a 0.01109f
C9 gnd a 0.00105f
C10 b vdd 0.01863f
.ends

.subckt aoi21_5p6 a b c y vdd gnd a_2_102#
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
C0 b c 0.10374f
C1 vdd y 0.00932f
C2 gnd y 0.02583f
C3 b y 0.00898f
C4 c y 0.05718f
C5 a vdd 0.02098f
C6 a b 0.10941f
C7 a y 0.04681f
C8 a_2_102# vdd 0.25908f
C9 a_2_102# b 0.00812f
C10 a_2_102# c 0.00319f
C11 a_2_102# y 0.13425f
C12 a_9_44# gnd 0
C13 a a_2_102# 0.00812f
C14 a_9_44# y 0
C15 b vdd 0.02059f
C16 c vdd 0.01863f
C17 gnd b 0.00153f
C18 gnd c 0.00113f
.ends

.subckt nand2_2p3 a b y vdd gnd
M1000 y b vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1001 vdd a y vdd CMOSP w=0.72u l=0.18u
+  ad=0.324p pd=2.34u as=0.1944p ps=1.26u
M1002 y a a_9_46# Gnd CMOSN w=0.72u l=0.18u
+  ad=0.324p pd=2.34u as=0.1944p ps=1.26u
M1003 a_9_46# b gnd Gnd CMOSN w=0.72u l=0.18u
+  ad=0.1944p pd=1.26u as=0.324p ps=2.34u
C0 a b 0.10941f
C1 a y 0.05625f
C2 a_9_46# y 0
C3 a_9_46# gnd 0
C4 vdd b 0.02001f
C5 vdd y 0.09143f
C6 y b 0.00424f
C7 gnd b 0.00137f
C8 a vdd 0.02001f
.ends

.subckt pg gb0 gb1 gb2 gb3 tb1 tb3 p0 p1 p3 pb0 pb1 pb2 p3/a_2_102# p0/a_2_102# t3/a_9_102#
+ t0/a_9_102# b2 a2 p1/a_2_102# t1/a_9_102# b0 tb0 a0 p2/a_2_102# tb2 pb3 gnd vdd
+ b1 t2/a_9_102# a1 p2 b3 a3
Xt0 a0 b0 tb0 vdd gnd t0/a_9_102# nor2_2p3
Xt1 a1 b1 tb1 vdd gnd t1/a_9_102# nor2_2p3
Xt2 a2 b2 tb2 vdd gnd t2/a_9_102# nor2_2p3
Xt3 a3 b3 tb3 vdd gnd t3/a_9_102# nor2_2p3
Xp0 a0 b0 tb0 p0 vdd gnd p0/a_2_102# aoi21_5p6
Xp1 a1 b1 tb1 p1 vdd gnd p1/a_2_102# aoi21_5p6
Xp2 a2 b2 tb2 p2 vdd gnd p2/a_2_102# aoi21_5p6
Xp3 a3 b3 tb3 p3 vdd gnd p3/a_2_102# aoi21_5p6
Xg0 a0 b0 gb0 vdd gnd nand2_2p3
Xg1 a1 b1 gb1 vdd gnd nand2_2p3
Xg3 a3 b3 gb3 vdd gnd nand2_2p3
Xg2 a2 b2 gb2 vdd gnd nand2_2p3
Xpb0 p0 pb0 vdd gnd inv_3
Xpb1 p1 pb1 vdd gnd inv_3
Xpb2 p2 pb2 vdd gnd inv_3
Xpb3 p3 pb3 vdd gnd inv_3
C0 b1 t1/a_9_102# 0.00242f
C1 tb2 p2 0.05466f
C2 b2 p2 0
C3 a1 tb1 0.00664f
C4 b3 p3 0
C5 vdd p2/a_2_102# 0
C6 vdd pb0 0.01552f
C7 p1 gnd -0
C8 b1 p1 0
C9 b1 gb1 0.01369f
C10 a1 t1/a_9_102# 0.003f
C11 vdd a2 0.02349f
C12 p3/a_2_102# a3 0.00846f
C13 b0 a0 0.15446f
C14 vdd gb0 0.02496f
C15 p3/a_2_102# b3 0.01297f
C16 b0 tb0 0.1044f
C17 a1 gb1 0.03165f
C18 p1 tb1 0.05466f
C19 vdd tb3 0.03003f
C20 tb2 b2 0.1044f
C21 vdd p0 0.01693f
C22 a3 b3 0.15446f
C23 vdd p0/a_2_102# 0
C24 vdd gb2 0.02496f
C25 p1 pb1 0.03116f
C26 gb0 a0 0.03165f
C27 tb3 p3 0.05466f
C28 tb2 p2/a_2_102# 0.00607f
C29 p2/a_2_102# b2 0.01297f
C30 tb2 a2 0.00664f
C31 b2 a2 0.15446f
C32 tb0 p0 0.05249f
C33 p3/a_2_102# tb3 0.00607f
C34 p0/a_2_102# a0 0.00846f
C35 vdd p1/a_2_102# 0
C36 vdd pb3 0.01425f
C37 t0/a_9_102# a0 0.003f
C38 vdd pb2 0.01552f
C39 tb0 p0/a_2_102# 0.00607f
C40 vdd gb3 0.02496f
C41 b0 gb0 0.01369f
C42 a3 tb3 0.00664f
C43 vdd p3 0.01724f
C44 p3 pb3 0.03116f
C45 b3 tb3 0.1044f
C46 vdd p2 0.01724f
C47 b1 p1/a_2_102# 0.01297f
C48 p2/a_2_102# a2 0.00846f
C49 p2 pb2 0.03116f
C50 gb2 b2 0.01369f
C51 b1 vdd 0.02898f
C52 b2 t2/a_9_102# 0.00242f
C53 vdd a0 0.02349f
C54 b0 p0 0
C55 vdd tb0 0.03003f
C56 b0 p0/a_2_102# 0.01297f
C57 a1 p1/a_2_102# 0.00846f
C58 vdd a1 0.02349f
C59 p3/a_2_102# vdd 0
C60 b0 t0/a_9_102# 0.00242f
C61 tb1 p1/a_2_102# 0.00607f
C62 gnd p3 -0
C63 vdd tb1 0.03003f
C64 t3/a_9_102# a3 0.003f
C65 gnd p2 -0
C66 pb0 p0 0.03116f
C67 t3/a_9_102# b3 0.00242f
C68 vdd tb2 0.03003f
C69 vdd b2 0.02898f
C70 vdd a3 0.02349f
C71 vdd pb1 0.01552f
C72 gb2 a2 0.03165f
C73 a3 gb3 0.03165f
C74 vdd b3 0.02898f
C75 b1 a1 0.15446f
C76 tb0 a0 0.00664f
C77 vdd p1 0.01724f
C78 vdd gb1 0.02496f
C79 t2/a_9_102# a2 0.003f
C80 b0 vdd 0.02898f
C81 b1 tb1 0.1044f
C82 b3 gb3 0.01369f
.ends

.subckt aoi22_5p6 a b c d y vdd gnd a_2_102#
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
C0 gnd a_9_44# 0
C1 vdd y 0.00907f
C2 c y 0.05202f
C3 vdd c 0.01824f
C4 vdd b 0.02098f
C5 y d 0.06195f
C6 y a 0.0044f
C7 vdd d 0.01863f
C8 vdd a 0.02059f
C9 y a_25_44# 0
C10 gnd b 0.00153f
C11 c d 0.10941f
C12 c a 0.10941f
C13 gnd d 0.00153f
C14 gnd a_25_44# 0
C15 y a_2_102# 0.23757f
C16 a b 0.10941f
C17 vdd a_2_102# 0.82702f
C18 c a_2_102# 0.00392f
C19 a_2_102# b 0.00812f
C20 y a_9_44# 0
C21 a_2_102# d 0.00234f
C22 a_2_102# a 0.00885f
.ends

.subckt inv_2p3 a y vdd gnd
M1000 y a vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.324p pd=2.34u as=0.324p ps=2.34u
M1001 y a gnd Gnd CMOSN w=0.36u l=0.18u
+  ad=0.162p pd=1.62u as=0.162p ps=1.62u
C0 a y 0.02068f
C1 gnd y 0.02066f
C2 a vdd 0.02039f
C3 gnd a 0.00105f
C4 vdd y 0.05016f
.ends

.subckt sum p0 p1 p3 pb1 s0 s1 s2 s3 s1/a_2_102# pb3 c1 c3 s2/a_2_102# s0/d pb0 s2/d
+ pb2 s1/d vdd s3/a_2_102# p2 s3/d c0 gnd s0/a_2_102# c2
Xs0 p0 c0 pb0 s0/d s0 vdd gnd s0/a_2_102# aoi22_5p6
Xs1 p1 c1 pb1 s1/d s1 vdd gnd s1/a_2_102# aoi22_5p6
Xs2 p2 c2 pb2 s2/d s2 vdd gnd s2/a_2_102# aoi22_5p6
Xs3 p3 c3 pb3 s3/d s3 vdd gnd s3/a_2_102# aoi22_5p6
Xcb0 c0 s0/d vdd gnd inv_2p3
Xcb1 c1 s1/d vdd gnd inv_2p3
Xcb2 c2 s2/d vdd gnd inv_2p3
Xcb3 c3 s3/d vdd gnd inv_2p3
C0 s2/a_2_102# s2 0.00345f
C1 pb3 vdd 0.00204f
C2 p1 c1 0.03242f
C3 vdd s2/d 0.02059f
C4 vdd s3 0.01967f
C5 s2/a_2_102# p2 0.01283f
C6 p1 s1/a_2_102# 0.01283f
C7 vdd s0 0.02144f
C8 s1 s1/a_2_102# 0.00345f
C9 pb0 s0 0.00578f
C10 p1 s1/d 0.00911f
C11 vdd pb1 0.00204f
C12 s1 s1/d 0.03734f
C13 vdd pb0 0.00204f
C14 s2/d pb2 0.03787f
C15 s3/a_2_102# p3 0.01283f
C16 s2/d c2 0.05377f
C17 vdd c3 0.01247f
C18 s3/a_2_102# s3/d 0.01244f
C19 p3 s3/d 0.00911f
C20 s2/d s2 0.03734f
C21 vdd pb2 0.00204f
C22 vdd c0 0.01247f
C23 gnd c3 0
C24 vdd c2 0.01247f
C25 s2/d p2 0.00911f
C26 s0 s0/d 0.03734f
C27 s0 p0 0
C28 vdd s2 0.02144f
C29 c1 s1/a_2_102# 0.00846f
C30 gnd c0 0
C31 vdd s0/d 0.02059f
C32 vdd p0 0.00717f
C33 gnd c2 0
C34 p1 vdd 0.00717f
C35 vdd p2 0.00717f
C36 p1 pb1 0.03242f
C37 vdd s1 0.02144f
C38 s1/d c1 0.05377f
C39 pb0 s0/d 0.03787f
C40 pb0 p0 0.03242f
C41 s1 pb1 0.00578f
C42 s1/d s1/a_2_102# 0.01244f
C43 s2 pb2 0.00578f
C44 pb3 s3/a_2_102# 0.00273f
C45 pb3 p3 0.03242f
C46 s0 s0/a_2_102# 0.00345f
C47 s3/a_2_102# s3 0.00345f
C48 p3 s3 0
C49 s0/d c0 0.05377f
C50 p0 c0 0.03242f
C51 pb3 s3/d 0.03787f
C52 p2 pb2 0.03242f
C53 s3/d s3 0.03734f
C54 vdd s0/a_2_102# 0
C55 p2 c2 0.03242f
C56 s2/a_2_102# s2/d 0.01244f
C57 s2 p2 0
C58 vdd s3/a_2_102# 0
C59 vdd p3 0.00717f
C60 s0/d p0 0.00911f
C61 pb0 s0/a_2_102# 0.00273f
C62 vdd s3/d 0.02059f
C63 vdd s2/a_2_102# 0
C64 vdd c1 0.01247f
C65 p1 s1 0
C66 c3 s3/a_2_102# 0.00846f
C67 c3 p3 0.03242f
C68 vdd s1/a_2_102# 0
C69 pb1 s1/a_2_102# 0.00273f
C70 s0/a_2_102# c0 0.00846f
C71 c3 s3/d 0.05377f
C72 vdd s1/d 0.02059f
C73 pb1 s1/d 0.03787f
C74 s0/a_2_102# s0/d 0.01244f
C75 s0/a_2_102# p0 0.01283f
C76 s2/a_2_102# pb2 0.00273f
C77 pb3 s3 0.00578f
C78 s2/a_2_102# c2 0.00846f
.ends

.subckt cla4 a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 pb3 pb2 p3 vdd p2 gnd
Xrcla gnd rcla/xg30/a_57_102# rcla/xt30/a_17_102# rcla/xc3/a_25_102# rcla/xc4b/a_2_102#
+ rcla/xg30/a_25_102# rcla/xc1/a_17_102# rcla/xt30/y c2 c4 rcla/xc2/a_17_102# rcla/xt30/a_25_102#
+ rcla/xg30/y c0 rcla/xt30/a_9_102# rcla/xc3/a_17_102# rcla/xc2/a_41_102# c1 rcla/xg30/a_17_102#
+ c3 gb3 rcla/xc3/a_57_102# gb2 rcla/xc4/a tb3 gb1 vdd tb2 gb0 tb1 rcla/xc3/x0 tb0
+ cla
Xrpg gb0 gb1 gb2 gb3 tb1 tb3 p0 p1 p3 pb0 pb1 pb2 rpg/p3/a_2_102# rpg/p0/a_2_102#
+ rpg/t3/a_9_102# rpg/t0/a_9_102# b2 a2 rpg/p1/a_2_102# rpg/t1/a_9_102# b0 tb0 a0
+ rpg/p2/a_2_102# tb2 pb3 gnd vdd b1 rpg/t2/a_9_102# a1 p2 b3 a3 pg
Xrsum p0 p1 p3 pb1 s0 s1 s2 s3 rsum/s1/a_2_102# pb3 c1 c3 rsum/s2/a_2_102# rsum/s0/d
+ pb0 rsum/s2/d pb2 rsum/s1/d vdd rsum/s3/a_2_102# p2 rsum/s3/d c0 gnd rsum/s0/a_2_102#
+ c2 sum
C0 rcla/xt30/a_9_102# c1 0.0012f
C1 pb2 pb3 0.03059f
C2 vdd rcla/xc3/x0 -0
C3 c0 c3 0.00273f
C4 gb0 gb3 0.03714f
C5 b3 gb3 0.01536f
C6 rsum/s3/d pb3 0.02133f
C7 tb0 c3 0
C8 gb1 pb0 0.01047f
C9 gb2 gb1 0.00444f
C10 c2 gb0 0
C11 b1 p0 0.01786f
C12 rsum/s2/a_2_102# c2 0
C13 c0 gnd 0.00161f
C14 rcla/xc3/a_57_102# c0 0
C15 c2 gb3 0.00448f
C16 c0 c4 0.00108f
C17 tb2 vdd 0.01757f
C18 c0 rcla/xg30/y 0.02106f
C19 rcla/xg30/a_25_102# tb1 -0
C20 p0 c3 0.0046f
C21 rcla/xt30/y c3 0
C22 gb2 c0 0.00103f
C23 rcla/xg30/a_17_102# c1 0
C24 s3 gnd 0
C25 s3 rsum/s3/d -0
C26 pb1 rsum/s1/a_2_102# 0.01017f
C27 tb2 b2 0.00114f
C28 c1 c3 0.00243f
C29 p3 c3 0.02132f
C30 p0 pb2 0.00891f
C31 rcla/xc3/a_25_102# tb1 -0
C32 b2 rpg/p2/a_2_102# -0
C33 s0 c2 0
C34 rpg/t1/a_9_102# a1 0
C35 gb1 gb0 -0
C36 pb1 tb2 0.00467f
C37 rpg/p3/a_2_102# tb3 0
C38 pb2 p3 0.02543f
C39 rcla/xc3/a_57_102# c1 0
C40 a0 vdd 0
C41 s1 rsum/s1/a_2_102# 0
C42 gb1 gb3 0.0171f
C43 gb2 p0 0.01271f
C44 p0 pb0 0.0264f
C45 c1 c4 0
C46 rsum/s2/a_2_102# pb3 0
C47 rsum/s3/d p3 0.01301f
C48 gb1 a1 -0
C49 c1 rcla/xg30/y 0.00178f
C50 rsum/s0/d pb0 0.02133f
C51 tb3 vdd 0.04321f
C52 gb1 c2 0.00937f
C53 c0 rcla/xc1/a_17_102# 0
C54 gb2 c1 0.0011f
C55 c1 pb0 0.00471f
C56 p2 vdd 0.05365f
C57 c0 rcla/xc2/a_41_102# 0
C58 c0 gb0 0.00797f
C59 rsum/s1/a_2_102# c3 0.00161f
C60 c0 gb3 0.04522f
C61 tb0 gb0 0.01376f
C62 p1 p0 0.05888f
C63 tb1 vdd 0.01783f
C64 tb2 c3 0.01706f
C65 c0 c2 0.0024f
C66 tb0 gb3 0.00443f
C67 pb1 tb3 0.02125f
C68 b0 a0 0.10126f
C69 p1 c1 0.00697f
C70 rpg/p1/a_2_102# b1 -0
C71 tb0 c2 0.03202f
C72 a3 tb3 0.00375f
C73 p2 a3 0.00645f
C74 vdd a2 0
C75 p0 gb3 0.00443f
C76 c3 rcla/xg30/a_57_102# 0
C77 c1 rcla/xc1/a_17_102# 0
C78 p0 a1 0.00645f
C79 rcla/xc2/a_41_102# c1 0
C80 c1 gb0 0.06473f
C81 b0 rpg/p0/a_2_102# -0
C82 p0 c2 0.00458f
C83 tb2 pb0 0.0046f
C84 gb2 tb2 0.01061f
C85 rcla/xt30/y c2 0.00462f
C86 c1 gb3 0.00453f
C87 b2 a2 0.101f
C88 p2 rsum/s2/d 0.01301f
C89 c1 c2 0.1339f
C90 rsum/s1/d vdd -0
C91 p1 rsum/s1/a_2_102# 0
C92 c0 gb1 0.00106f
C93 b0 rpg/t0/a_9_102# 0
C94 tb3 c3 0.00878f
C95 rsum/s0/a_2_102# pb1 0.00242f
C96 gb0 rcla/xc3/x0 0.00171f
C97 a0 gnd 0.00563f
C98 p2 c3 0.00472f
C99 pb1 rcla/xg30/a_25_102# 0.00337f
C100 b1 tb1 0.00114f
C101 rpg/t3/a_9_102# a3 0
C102 gb1 tb0 0.00702f
C103 s2 vdd 0.00896f
C104 p1 tb2 0.0046f
C105 pb2 tb3 0.00454f
C106 s0 rsum/s0/d -0
C107 p2 pb2 0.0264f
C108 c2 rcla/xc3/x0 0
C109 s0 c1 0.00872f
C110 tb1 c3 0.01095f
C111 s3 pb3 0.00267f
C112 pb1 rsum/s1/d 0.02133f
C113 p0 gb1 0.00495f
C114 tb2 gb0 -0
C115 c0 tb0 0.00275f
C116 gb2 tb3 0.00499f
C117 pb0 tb3 0.00476f
C118 c2 rsum/s1/a_2_102# 0.00161f
C119 rcla/xc3/a_17_102# c2 0
C120 rcla/xc3/a_57_102# tb1 0
C121 tb2 gb3 0.0254f
C122 gb1 c1 0.00117f
C123 rsum/s0/a_2_102# c3 0.00161f
C124 rcla/xg30/a_25_102# c3 0.00155f
C125 rsum/s1/d s1 -0
C126 tb1 rcla/xg30/y -0
C127 p3 pb3 0.08549f
C128 tb2 c2 0.00192f
C129 c0 p0 0.00198f
C130 c0 rcla/xt30/y 0.00199f
C131 pb0 tb1 0.00472f
C132 gb2 tb1 0.00643f
C133 p1 tb3 0.0046f
C134 vdd b2 0.00131f
C135 c0 rsum/s0/d 0.01124f
C136 gnd a2 0.00563f
C137 p0 tb0 0
C138 gb3 rcla/xg30/a_57_102# 0
C139 c0 c1 0.1352f
C140 a0 gb0 0
C141 s2 rsum/s2/d -0
C142 c0 rcla/xc2/a_17_102# 0.00172f
C143 c2 rcla/xg30/a_57_102# 0
C144 pb1 vdd 0.06589f
C145 c1 tb0 0.03328f
C146 rsum/s0/a_2_102# pb0 0.00728f
C147 tb3 b3 0.00114f
C148 tb3 gb0 -0
C149 a3 vdd 0
C150 gb2 a2 -0
C151 rcla/xc3/a_17_102# gb1 0
C152 s2 c3 0.00196f
C153 rcla/xg30/a_25_102# pb0 0
C154 gb2 rcla/xg30/a_25_102# 0.00122f
C155 tb0 rcla/xc2/a_17_102# 0
C156 p2 b3 0.01768f
C157 b0 vdd 0.0013f
C158 tb3 gb3 0.01111f
C159 p2 rsum/s2/a_2_102# 0
C160 p0 rsum/s0/d 0.01854f
C161 c0 rcla/xc3/x0 0.02978f
C162 p2 gb3 0.00478f
C163 s1 vdd 0.00896f
C164 gb1 tb2 0.00504f
C165 p0 c1 0.01235f
C166 s2 pb2 0.003f
C167 c2 tb3 0.00139f
C168 b1 vdd 0.00128f
C169 s2 gnd 0.01191f
C170 rcla/xc3/a_25_102# pb0 0
C171 c1 rcla/xt30/y 0.003f
C172 tb1 gb0 -0
C173 p2 c2 0.01467f
C174 s2 rsum/s3/d 0
C175 c1 rsum/s0/d 0
C176 p1 a2 0.00645f
C177 c0 rcla/xc3/a_17_102# 0.00187f
C178 rsum/s2/d vdd -0
C179 rpg/t0/a_9_102# gb0 0
C180 rcla/xc4/a c3 0
C181 tb1 gb3 0.00571f
C182 rcla/xt30/a_17_102# c2 0
C183 c3 vdd 0.08577f
C184 tb1 a1 0.00386f
C185 c1 rcla/xc2/a_17_102# 0.00162f
C186 c0 tb2 0.00178f
C187 c2 tb1 0.01443f
C188 rpg/t3/a_9_102# b3 0
C189 pb1 s1 0.003f
C190 rcla/xg30/a_25_102# gb0 -0
C191 p1 rsum/s1/d 0.01222f
C192 rsum/s3/a_2_102# c3 0
C193 pb2 vdd 0.04683f
C194 rcla/xc4/a c4 0.0162f
C195 gnd vdd 0.00309f
C196 rcla/xg30/a_25_102# gb3 0.00379f
C197 c1 rcla/xc3/x0 0
C198 rsum/s3/d vdd -0
C199 vdd c4 0.00154f
C200 rsum/s0/a_2_102# c2 0.00159f
C201 c0 rcla/xg30/a_57_102# 0.00121f
C202 pb1 c3 0.0046f
C203 rcla/xg30/a_25_102# c2 0.0017f
C204 gnd b2 0.00232f
C205 c1 rsum/s1/a_2_102# 0
C206 p0 tb2 0.00661f
C207 rcla/xc3/a_17_102# c1 0.00151f
C208 gb2 vdd 0.02797f
C209 pb0 vdd 0.08751f
C210 rsum/s3/a_2_102# rsum/s3/d -0
C211 p2 pb3 0.00926f
C212 rsum/s2/d s1 0
C213 rcla/xc3/a_25_102# c2 0.00182f
C214 c1 tb2 0.00189f
C215 tb0 a0 0.00375f
C216 rcla/xt30/a_9_102# rcla/xg30/y -0
C217 gb1 tb1 0.0101f
C218 gb2 b2 0.01536f
C219 rsum/s0/a_2_102# s0 0
C220 s2 rsum/s2/a_2_102# 0
C221 c0 tb3 0.00103f
C222 gnd a3 0.00563f
C223 c2 rcla/xt30/a_25_102# 0
C224 b0 gnd 0.00232f
C225 p1 vdd 0.08041f
C226 rcla/xg30/a_17_102# c3 0
C227 pb1 pb0 0.08608f
C228 gb2 pb1 0.08362f
C229 rpg/p3/a_2_102# b3 -0
C230 c0 rcla/xt30/a_17_102# 0
C231 gnd s1 0.01191f
C232 b1 gnd 0.00232f
C233 rpg/p0/a_2_102# tb0 0
C234 c1 rcla/xg30/a_57_102# 0
C235 c0 tb1 0.0052f
C236 p1 b2 0.01768f
C237 s0 rsum/s1/d 0
C238 rsum/s2/d pb2 0.02133f
C239 b3 vdd 0.00131f
C240 vdd gb0 0.02981f
C241 p0 tb3 0.0046f
C242 tb0 tb1 0.01049f
C243 pb2 c3 0.00472f
C244 p0 p2 0.00611f
C245 vdd gb3 0.05121f
C246 pb1 p1 0.02663f
C247 c0 rcla/xc4b/a_2_102# 0.00191f
C248 c3 c4 0
C249 rsum/s3/d c3 0.01019f
C250 rcla/xc3/a_25_102# gb1 0.00457f
C251 vdd a1 0
C252 rcla/xc4/a c2 0
C253 c1 tb3 0.00137f
C254 rsum/s0/a_2_102# c0 0
C255 c3 rcla/xg30/y 0
C256 rpg/t2/a_9_102# a2 0
C257 c2 vdd 0.06619f
C258 c0 rcla/xg30/a_25_102# 0.00176f
C259 p2 p3 0.00926f
C260 p0 tb1 0.00673f
C261 pb0 c3 0.00488f
C262 gb2 c3 0.00504f
C263 gnd c4 0.00197f
C264 c1 rcla/xt30/a_17_102# 0.00121f
C265 tb2 rpg/p2/a_2_102# 0
C266 a3 b3 0.101f
C267 c0 rcla/xc3/a_25_102# 0.00172f
C268 pb1 gb3 0.049f
C269 c1 tb1 0.00244f
C270 pb2 pb0 0.03336f
C271 b0 gb0 0.02213f
C272 rcla/xt30/a_9_102# c2 0
C273 s0 vdd 0.00896f
C274 a3 gb3 -0
C275 rsum/s0/a_2_102# p0 0
C276 c0 rcla/xt30/a_25_102# 0
C277 rcla/xc3/a_25_102# tb0 -0
C278 pb1 c2 0.0046f
C279 p1 c3 0.0046f
C280 rsum/s0/a_2_102# rsum/s0/d -0
C281 c1 rcla/xc4b/a_2_102# 0
C282 rsum/s0/a_2_102# c1 0.00166f
C283 gb2 pb0 0.00454f
C284 rcla/xg30/a_17_102# gb0 -0
C285 gb1 vdd 0.02894f
C286 rcla/xg30/a_25_102# c1 0.00173f
C287 tb1 rcla/xc3/x0 0
C288 p1 pb2 0.05595f
C289 rsum/s2/a_2_102# rsum/s2/d -0
C290 b1 a1 0.10087f
C291 tb2 tb3 0.0237f
C292 c2 s1 0.00224f
C293 pb3 vdd 0.03761f
C294 c3 gb0 0
C295 rcla/xg30/a_17_102# gb3 0.00402f
C296 rsum/s2/a_2_102# c3 0.00163f
C297 c3 gb3 0.0046f
C298 rsum/s2/d c2 0.01019f
C299 rcla/xc3/a_25_102# c1 0.00179f
C300 rcla/xg30/a_17_102# c2 0
C301 c0 rcla/xc4/a 0.00305f
C302 rsum/s3/a_2_102# pb3 0.00726f
C303 rsum/s1/d c1 0.0104f
C304 gb2 p1 0.00478f
C305 c0 vdd 0.03247f
C306 gnd b3 0.00232f
C307 c2 c3 0.1247f
C308 c1 rcla/xt30/a_25_102# 0.00121f
C309 rsum/s2/a_2_102# pb2 0.00728f
C310 tb2 tb1 0.00455f
C311 pb2 gb3 0.06449f
C312 gb0 rcla/xg30/y -0
C313 tb0 vdd 0.02128f
C314 gnd a1 0.00561f
C315 rpg/t1/a_9_102# b1 0
C316 rpg/t2/a_9_102# b2 0
C317 gb2 gb0 -0
C318 rcla/xc3/a_57_102# c2 0
C319 gb3 rcla/xg30/y 0.00237f
C320 s3 vdd 0.00439f
C321 c2 c4 0.00101f
C322 c0 rcla/xt30/a_9_102# 0.00278f
C323 tb2 a2 0.00375f
C324 pb0 gb3 0.00448f
C325 gb2 gb3 0.00553f
C326 c2 rcla/xg30/y 0.00101f
C327 rcla/xg30/a_25_102# tb2 -0
C328 b1 gb1 0.00934f
C329 p0 vdd 0.09253f
C330 rpg/p1/a_2_102# tb1 0
C331 rsum/s3/a_2_102# s3 0
C332 p2 tb3 0.02807f
C333 rsum/s1/d rsum/s1/a_2_102# -0
C334 c2 pb0 0.00448f
C335 gb2 c2 0.00111f
C336 rsum/s0/d vdd -0
C337 rcla/xc4/a c1 0.00444f
C338 c1 vdd 0.05076f
C339 s0 gnd 0.01191f
C340 rpg/t0/a_9_102# a0 0
C341 p3 vdd 0.01703f
C342 gb1 c3 0.01026f
C343 p1 gb3 0.00431f
C344 b0 tb0 0.0019f
C345 pb1 p0 0.00903f
C346 rsum/s3/a_2_102# p3 0
C347 p1 c2 0.00476f
C348 s0 pb0 0.003f
C349 c0 rcla/xg30/a_17_102# 0.0018f
.ends

.subckt simd8_pex a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin0 mode s0 s1 s2 s3
+ s4 s5 s6 s7 cout0 cout1 vdd gnd
XCG mode CLA1/c0 gnd gnd cout0 vdd CG/gn/y gnd CG/gn/b cgate
XCLA0 a0 a1 a2 a3 b0 b1 b2 b3 cin0 s0 s1 s2 s3 cout0 CLA0/pb3 CLA0/pb2 CLA0/p3 vdd
+ CLA0/p2 gnd cla4
XCLA1 a4 a5 a6 a7 b4 b5 b6 b7 CLA1/c0 s4 s5 s6 s7 cout1 CLA1/pb3 CLA1/pb2 CLA1/p3
+ vdd CLA1/p2 gnd cla4
C0 cout0 CG/gn/y 0.01953f
C1 CLA0/p3 vdd 0.0025f
C2 b1 a1 0
C3 CLA0/pb2 vdd 0.01822f
C4 vdd CG/gn/b 0
C5 mode CG/gn/b 0.00588f
C6 cout0 gnd 0.00183f
C7 cout0 vdd 0
C8 cout0 mode 0
C9 CG/gn/y CLA1/c0 0.00222f
C10 gnd vdd 0.15387f
C11 gnd mode 0.00183f
C12 vdd CLA0/p2 0.00181f
C13 vdd mode 0.0158f
C14 s3 gnd 0.00179f
C15 vdd CLA0/pb3 0.00273f
C16 vdd CLA1/c0 0.01243f
.ends

