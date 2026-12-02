* NGSPICE file created from cla4.ext - technology: scmos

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
C0 y a 0.04665f
C1 a_2_102# y 0.11359f
C2 vdd a 0.02065f
C3 vdd a_2_102# 0.21746f
C4 a b 0.10941f
C5 a_2_102# b 0.0078f
C6 a_9_46# gnd 0
C7 gnd c 0.00105f
C8 a_2_102# a 0.0078f
C9 a_9_46# y 0
C10 y gnd 0.02066f
C11 gnd b 0.00137f
C12 y c 0.05677f
C13 vdd c 0.01863f
C14 b c 0.10374f
C15 vdd y 0.00912f
C16 y b 0.00898f
C17 vdd b 0.02026f
C18 a_2_102# c 0.00287f
.ends

.subckt inv_3 a y vdd gnd
M1000 y a vdd vdd CMOSP w=3.24u l=0.18u
+  ad=1.458p pd=7.38u as=1.458p ps=7.38u
M1001 y a gnd Gnd CMOSN w=1.62u l=0.18u
+  ad=0.729p pd=4.14u as=0.729p ps=4.14u
C0 y gnd 0.09299f
C1 y vdd 0.19616f
C2 y a 0.02408f
C3 a gnd 0.00218f
C4 vdd a 0.02266f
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
C0 y y1 0.04826f
C1 a_17_102# y 0
C2 vdd y1 0.02039f
C3 vdd a_17_102# 0
C4 y1 x0 0.10941f
C5 a_9_46# gnd 0.31969f
C6 a_9_46# x1 0.00137f
C7 gnd x1 0.00137f
C8 a_9_46# y 0.08266f
C9 a_9_46# x0 0.00137f
C10 y x1 0.0116f
C11 vdd x1 0.02014f
C12 a_9_46# y1 0.00137f
C13 vdd y 0.05941f
C14 y x0 0.06446f
C15 vdd x0 0.01863f
C16 y1 x1 0.10374f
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
C0 x2 vdd 0.02014f
C1 y1 a_33_42# 0.0017f
C2 a_17_102# y1 0.00267f
C3 a_9_42# gnd 0.31973f
C4 a_9_42# a_33_42# 0.21664f
C5 y x2 0.0116f
C6 a_17_102# vdd 0.66194f
C7 y a_33_42# 0.12399f
C8 a_17_102# y 0.16513f
C9 gnd x2 0.0017f
C10 y1 x1 0.10374f
C11 a_9_42# x1 0.0017f
C12 x1 vdd 0.01876f
C13 gnd a_33_42# 0.1031f
C14 x1 y 0.05728f
C15 y1 x0 0.10941f
C16 a_41_102# y 0
C17 x0 vdd 0.01863f
C18 x1 a_33_42# 0.0017f
C19 a_17_102# x1 0.00202f
C20 a_9_42# y2 0.00137f
C21 x0 y 0.06563f
C22 vdd y2 0.02143f
C23 y y2 0.04907f
C24 a_17_102# a_41_102# 0
C25 x2 y2 0.09807f
C26 y1 vdd 0.01837f
C27 x0 a_33_42# 0.0017f
C28 y1 y 0.05615f
C29 a_9_42# y 0.08257f
C30 a_17_102# y2 0.00267f
C31 y vdd 0.06881f
C32 a_9_42# x2 0.0017f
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
C0 y2 a_25_36# 0.00327f
C1 vdd x3 0.02046f
C2 x0 y 0.06854f
C3 vdd x2 0.01876f
C4 y x1 0.05712f
C5 a_17_102# vdd 0.27576f
C6 x3 gnd 0.00267f
C7 x0 a_49_30# 0.00267f
C8 x2 a_25_36# 0.00829f
C9 x1 a_49_30# 0.00267f
C10 gnd a_9_30# 0.36111f
C11 a_9_30# a_25_36# 0.24429f
C12 a_25_102# y 0.12433f
C13 vdd x0 0.01863f
C14 vdd x1 0.0185f
C15 y3 y 0.04859f
C16 a_17_102# y2 0.01023f
C17 x3 a_9_30# 0.00267f
C18 y a_49_30# 0.24797f
C19 x1 a_25_36# 0.00351f
C20 x2 a_9_30# 0.00267f
C21 a_17_102# x2 0.00376f
C22 x0 y1 0.10941f
C23 x1 y1 0.10374f
C24 a_25_102# vdd 0.2482f
C25 a_57_102# a_25_102# 0.00136f
C26 vdd y3 0.02298f
C27 vdd y 0.09118f
C28 a_57_102# y 0.00136f
C29 a_25_102# y1 0.00461f
C30 x1 x2 0.10374f
C31 y a_25_36# 0.23055f
C32 y y1 0.05712f
C33 gnd a_49_30# 0.1031f
C34 a_25_102# y2 0.00461f
C35 a_25_36# a_49_30# 0.12399f
C36 y1 a_49_30# 0.00267f
C37 y3 y2 0.10374f
C38 y y2 0.05635f
C39 a_17_102# a_25_102# 0.39921f
C40 y3 x3 0.09807f
C41 x3 y 0.01193f
C42 y x2 0.05752f
C43 y3 a_9_30# 0.0017f
C44 y a_9_30# 0.06213f
C45 a_17_102# y3 0.00545f
C46 a_17_102# y 0.29237f
C47 vdd y1 0.01837f
C48 vdd y2 0.01863f
C49 a_25_102# x1 0.00364f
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
C0 d vdd 0.01863f
C1 c gnd 0.00105f
C2 y d 0.03019f
C3 gnd a 0.00105f
C4 y a_25_102# 0
C5 b gnd 0.00105f
C6 gnd y 0.08266f
C7 gnd d 0.00105f
C8 a_9_102# vdd 0
C9 b c 0.10941f
C10 b a 0.10941f
C11 c vdd 0.01824f
C12 c y 0.04653f
C13 vdd a 0.02195f
C14 y a 0.01109f
C15 c d 0.10941f
C16 b vdd 0.01824f
C17 b y 0.01128f
C18 y vdd 0.01051f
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
C0 y3 a_9_34# 0.00153f
C1 vdd y1 0.01837f
C2 a_49_34# x0 0.00234f
C3 a_49_34# x1 0.00234f
C4 vdd y 0.08012f
C5 x3 y 0.01176f
C6 a_25_102# x1 0.00315f
C7 a_25_102# a_57_102# 0.00113f
C8 y2 y3 0.10374f
C9 a_49_34# gnd 0.1031f
C10 x1 x2 0.10374f
C11 y a_25_39# 0.22019f
C12 gnd a_9_34# 0.36106f
C13 a_17_102# vdd 0.23404f
C14 a_49_34# y1 0.00234f
C15 a_49_34# y 0.20664f
C16 vdd x3 0.0203f
C17 a_25_102# y1 0.00396f
C18 a_25_102# y 0.10361f
C19 y x2 0.0572f
C20 y a_9_34# 0.05177f
C21 y y2 0.05619f
C22 a_25_102# a_17_102# 0.33726f
C23 a_17_102# x2 0.00343f
C24 y y3 0.04843f
C25 a_25_102# vdd 0.26874f
C26 a_17_102# y2 0.00958f
C27 y1 x0 0.10941f
C28 vdd x2 0.01876f
C29 y1 x1 0.10374f
C30 x0 y 0.06757f
C31 y x1 0.0568f
C32 a_49_34# a_25_39# 0.10332f
C33 x3 a_9_34# 0.00234f
C34 y a_57_102# 0.00113f
C35 vdd y2 0.01863f
C36 x2 a_25_39# 0.00796f
C37 a_17_102# y3 0.00481f
C38 a_9_34# a_25_39# 0.20816f
C39 y2 a_25_39# 0.00303f
C40 vdd y3 0.02233f
C41 x3 y3 0.09807f
C42 vdd x0 0.01863f
C43 y1 y 0.0568f
C44 vdd x1 0.0185f
C45 x3 gnd 0.00234f
C46 x2 a_9_34# 0.00234f
C47 x1 a_25_39# 0.00319f
C48 a_25_102# y2 0.00396f
C49 a_17_102# y 0.27171f
.ends

.subckt cla gnd xg30/a_57_102# xt30/a_17_102# xc3/a_25_102# xc4b/a_2_102# xg30/a_25_102#
+ xc1/a_17_102# xt30/y c2 c4 xc2/a_17_102# xt30/a_25_102# xg30/y c0 xt30/a_9_102#
+ xc3/a_17_102# xc2/a_41_102# c1 xg30/a_17_102# c3 gb3 xc3/a_57_102# gb2 xc4/a tb3
+ gb1 vdd tb2 tb1 gb0 tb0 xc3/x0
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
C0 xt30/y xc4/a 0.02091f
C1 gb2 xg30/a_25_102# 0.00198f
C2 c3 xg30/y 0.02237f
C3 c3 gb0 0.01929f
C4 vdd xc3/x0 0.03807f
C5 xg30/y xc4/a 0.04029f
C6 xc4b/a_2_102# c0 0.0107f
C7 xc3/x0 xc3/a_57_102# 0.00211f
C8 tb2 xc3/a_17_102# 0.01475f
C9 gb1 vdd 0.07556f
C10 xg30/a_17_102# tb0 0.00202f
C11 tb0 tb2 0.00793f
C12 gb2 tb3 0.00404f
C13 gb1 xc3/a_57_102# 0.00191f
C14 gb2 xg30/y 0.0137f
C15 gb2 gb0 0.00819f
C16 gb0 xc3/a_25_102# 0.01227f
C17 c3 vdd 0.05243f
C18 xg30/a_57_102# tb0 0.0016f
C19 vdd xc4/a 0.03273f
C20 xg30/a_17_102# c0 0.00438f
C21 c2 gb0 0.01578f
C22 c0 tb2 0.01222f
C23 xg30/a_57_102# c0 0.00159f
C24 tb0 c1 0.01482f
C25 gb0 xc2/a_41_102# 0.00159f
C26 gb2 vdd 0.08668f
C27 vdd c2 0.04147f
C28 c0 c1 0.00814f
C29 xc4b/a_2_102# xt30/y 0.00846f
C30 xc4b/a_2_102# xg30/y 0.00767f
C31 tb1 xc3/x0 0.00851f
C32 xg30/a_25_102# tb2 0.02063f
C33 tb0 xc3/a_17_102# 0.00209f
C34 gb1 tb1 0.29553f
C35 xg30/a_17_102# tb3 0.01244f
C36 c3 tb1 0.01136f
C37 xg30/a_17_102# gb0 0.00226f
C38 c0 xc3/a_17_102# 0.0043f
C39 tb2 tb3 0.27705f
C40 xc4b/a_2_102# vdd 0
C41 tb2 gb0 0.00803f
C42 xg30/y tb2 0.01037f
C43 xc4/a c4 0.03636f
C44 tb0 c0 0.01611f
C45 xt30/a_17_102# tb2 0
C46 tb0 xc1/a_17_102# 0.00252f
C47 tb0 xc2/a_17_102# 0.00804f
C48 gb1 xc3/x0 0.00851f
C49 xg30/a_57_102# gb0 0.00215f
C50 c3 xc3/x0 0.04161f
C51 c0 xc1/a_17_102# 0.00159f
C52 c0 xc2/a_17_102# 0.00362f
C53 gb2 tb1 0.10399f
C54 tb1 xc3/a_25_102# 0.01944f
C55 gb0 c1 0.01295f
C56 vdd tb2 0.0986f
C57 c3 gb1 0.02119f
C58 tb1 c2 0.0151f
C59 xg30/a_25_102# tb0 0.00385f
C60 gb2 xc3/x0 0.00404f
C61 xc3/x0 xc3/a_25_102# 0.00377f
C62 xg30/a_17_102# gb3 0
C63 xc3/x0 c2 0.04612f
C64 gb1 gb2 0.07786f
C65 vdd c1 0.03071f
C66 gb1 xc3/a_25_102# 0.00408f
C67 xg30/a_25_102# c0 0.00369f
C68 gb0 xc3/a_17_102# 0.00394f
C69 tb0 tb3 0.00404f
C70 c3 gb2 0.01341f
C71 gb1 c2 0.01286f
C72 tb0 xg30/y 0.00686f
C73 tb0 gb0 0.36004f
C74 xc3/x0 xc2/a_41_102# 0.00211f
C75 tb0 xt30/a_17_102# 0
C76 tb0 xt30/a_9_102# 0.00567f
C77 c3 c2 0.02252f
C78 xt30/y c0 0.04244f
C79 c0 tb3 0.00818f
C80 xg30/y c0 0.10466f
C81 c0 gb0 0.01646f
C82 gb0 xc2/a_17_102# 0.011f
C83 xc1/a_17_102# gb0 0
C84 xt30/a_17_102# c0 0.00159f
C85 xt30/a_9_102# c0 0.00159f
C86 gb2 xc3/a_25_102# 0.00362f
C87 tb0 vdd 0.06993f
C88 xg30/a_17_102# tb1 0
C89 tb1 tb2 0.16647f
C90 tb0 xc3/a_57_102# 0.00727f
C91 xg30/a_57_102# tb1 0.00631f
C92 vdd c0 0.03418f
C93 c0 xc3/a_57_102# 0.00159f
C94 xg30/a_25_102# tb3 0.00819f
C95 xc3/x0 tb2 0.00389f
C96 xg30/a_25_102# gb0 0.00396f
C97 xt30/a_25_102# tb2 0.00505f
C98 gb1 xg30/a_17_102# 0.00132f
C99 gb1 tb2 0.00793f
C100 gb3 c0 0.00896f
C101 xt30/y tb3 0.05001f
C102 xt30/y xg30/y 0.01038f
C103 gb1 xg30/a_57_102# 0
C104 c3 tb2 0.01481f
C105 gb0 tb3 0.00414f
C106 xg30/y tb3 0.00989f
C107 xc3/x0 c1 0.07346f
C108 xg30/y gb0 0.04323f
C109 xt30/a_17_102# xg30/y 0.0016f
C110 xt30/a_9_102# xg30/y 0.0016f
C111 tb1 xc3/a_17_102# 0.01202f
C112 gb2 xg30/a_17_102# 0.00369f
C113 tb1 tb0 0.07324f
C114 gb2 tb2 0.18605f
C115 xt30/y vdd 0.0468f
C116 tb2 xc3/a_25_102# 0.00407f
C117 vdd tb3 0.08639f
C118 vdd gb0 0.05427f
C119 xg30/y vdd 0.02559f
C120 xc3/x0 xc3/a_17_102# 0.00403f
C121 gb0 xc3/a_57_102# 0.00159f
C122 tb1 c0 0.01636f
C123 tb1 xc2/a_17_102# 0.01563f
C124 tb0 xc3/x0 0.1369f
C125 gb1 xc3/a_17_102# 0.00624f
C126 gb3 tb3 0.0418f
C127 gb3 gb0 0.00502f
C128 gb3 xg30/y 0.00895f
C129 gb1 tb0 0.16744f
C130 c0 xc3/x0 0.19452f
C131 xc3/x0 xc1/a_17_102# 0.0021f
C132 xc3/x0 xc2/a_17_102# 0.00377f
C133 c2 c1 0.02221f
C134 c3 tb0 0.0146f
C135 xt30/a_25_102# c0 0.00159f
C136 gb1 c0 0.01237f
C137 gb1 xc2/a_17_102# 0.00353f
C138 xg30/a_25_102# tb1 0.0106f
C139 gb3 vdd 0.01068f
C140 c3 c0 0.01038f
C141 c0 xc4/a 0
C142 gb2 tb0 0.00808f
C143 tb0 xc3/a_25_102# 0.00933f
C144 xg30/a_17_102# tb2 0.0099f
C145 tb1 tb3 0.00404f
C146 tb0 c2 0.01065f
C147 tb1 xg30/y 0.01042f
C148 tb1 gb0 0.06308f
C149 tb1 xt30/a_17_102# 0.00505f
C150 gb2 c0 0.00838f
C151 gb1 xg30/a_25_102# 0.01406f
C152 c0 xc3/a_25_102# 0.00362f
C153 tb1 xt30/a_9_102# 0
C154 tb0 xc2/a_41_102# 0.00379f
C155 c0 c2 0.01019f
C156 xc3/x0 gb0 0.14969f
C157 xt30/a_25_102# tb3 0
C158 vdd c4 0.00839f
C159 xt30/a_25_102# xg30/y 0.0016f
C160 tb1 vdd 0.08918f
C161 gb1 tb3 0.00404f
C162 c0 xc2/a_41_102# 0.00159f
C163 gb1 gb0 0.06322f
C164 gb1 xg30/y 0.00976f
C165 tb1 xc3/a_57_102# 0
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
C0 vdd y 0.00948f
C1 a gnd 0.00105f
C2 vdd a_9_102# 0
C3 a y 0.01109f
C4 b gnd 0.00105f
C5 b y 0.02869f
C6 a vdd 0.02065f
C7 gnd y 0.04133f
C8 b vdd 0.01863f
C9 y a_9_102# 0
C10 b a 0.10941f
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
C0 a_9_44# y 0
C1 a_9_44# gnd 0
C2 vdd y 0.00932f
C3 a y 0.04681f
C4 vdd c 0.01863f
C5 vdd b 0.02059f
C6 vdd a_2_102# 0.25908f
C7 y gnd 0.02583f
C8 a b 0.10941f
C9 a a_2_102# 0.00812f
C10 y c 0.05718f
C11 c gnd 0.00113f
C12 y b 0.00898f
C13 b gnd 0.00153f
C14 y a_2_102# 0.13425f
C15 c b 0.10374f
C16 c a_2_102# 0.00319f
C17 b a_2_102# 0.00812f
C18 a vdd 0.02098f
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
C0 vdd y 0.09143f
C1 b gnd 0.00137f
C2 b y 0.00424f
C3 a y 0.05625f
C4 b vdd 0.02001f
C5 gnd a_9_46# 0
C6 a vdd 0.02001f
C7 y a_9_46# 0
C8 a b 0.10941f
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
C0 vdd tb3 0.03003f
C1 gnd p2 -0
C2 b0 gb0 0.01369f
C3 tb2 a2 0.00664f
C4 b1 p1 0
C5 tb1 p1/a_2_102# 0.00607f
C6 vdd pb0 0.01552f
C7 a3 tb3 0.00664f
C8 vdd b1 0.02898f
C9 vdd tb0 0.03003f
C10 p3 tb3 0.05466f
C11 b3 p3/a_2_102# 0.01297f
C12 vdd tb2 0.03003f
C13 tb2 b2 0.1044f
C14 p0 vdd 0.01693f
C15 a0 tb0 0.00664f
C16 b3 vdd 0.02898f
C17 b3 gb3 0.01369f
C18 a0 t0/a_9_102# 0.003f
C19 tb2 p2/a_2_102# 0.00607f
C20 a1 vdd 0.02349f
C21 vdd p0/a_2_102# 0
C22 gb1 b1 0.01369f
C23 a3 t3/a_9_102# 0.003f
C24 b1 p1/a_2_102# 0.01297f
C25 b0 tb0 0.1044f
C26 vdd pb2 0.01552f
C27 vdd a2 0.02349f
C28 tb1 b1 0.1044f
C29 a2 b2 0.15446f
C30 b3 a3 0.15446f
C31 a0 p0/a_2_102# 0.00846f
C32 b0 t0/a_9_102# 0.00242f
C33 b0 p0 0
C34 b3 p3 0
C35 t2/a_9_102# a2 0.003f
C36 p2 tb2 0.05466f
C37 p3/a_2_102# vdd 0
C38 b1 t1/a_9_102# 0.00242f
C39 vdd p1 0.01724f
C40 a2 p2/a_2_102# 0.00846f
C41 b0 p0/a_2_102# 0.01297f
C42 gb1 a1 0.03165f
C43 vdd b2 0.02898f
C44 a1 p1/a_2_102# 0.00846f
C45 vdd gb3 0.02496f
C46 tb1 a1 0.00664f
C47 a3 p3/a_2_102# 0.00846f
C48 b3 tb3 0.1044f
C49 gnd p1 -0
C50 vdd pb3 0.01425f
C51 p2 pb2 0.03116f
C52 t2/a_9_102# b2 0.00242f
C53 a0 vdd 0.02349f
C54 vdd p2/a_2_102# 0
C55 gb2 a2 0.03165f
C56 p2/a_2_102# b2 0.01297f
C57 a1 t1/a_9_102# 0.003f
C58 a3 vdd 0.02349f
C59 a3 gb3 0.03165f
C60 p0 pb0 0.03116f
C61 vdd p3 0.01724f
C62 b0 vdd 0.02898f
C63 gb0 vdd 0.02496f
C64 tb1 p1 0.05466f
C65 gb1 vdd 0.02496f
C66 p0 tb0 0.05249f
C67 vdd p1/a_2_102# 0
C68 vdd p2 0.01724f
C69 p2 b2 0
C70 p1 pb1 0.03116f
C71 p3 pb3 0.03116f
C72 tb1 vdd 0.03003f
C73 p3/a_2_102# tb3 0.00607f
C74 b0 a0 0.15446f
C75 gb0 a0 0.03165f
C76 vdd gb2 0.02496f
C77 a1 b1 0.15446f
C78 gb2 b2 0.01369f
C79 gnd p3 -0
C80 vdd pb1 0.01552f
C81 b3 t3/a_9_102# 0.00242f
C82 p0/a_2_102# tb0 0.00607f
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
C0 d y 0.06195f
C1 d c 0.10941f
C2 vdd b 0.02098f
C3 d gnd 0.00153f
C4 y a_25_44# 0
C5 a a_2_102# 0.00885f
C6 gnd b 0.00153f
C7 a_25_44# gnd 0
C8 b a 0.10941f
C9 y vdd 0.00907f
C10 c vdd 0.01824f
C11 c y 0.05202f
C12 d a_2_102# 0.00234f
C13 b a_2_102# 0.00812f
C14 vdd a 0.02059f
C15 y a 0.0044f
C16 c a 0.10941f
C17 y a_9_44# 0
C18 gnd a_9_44# 0
C19 vdd a_2_102# 0.82702f
C20 y a_2_102# 0.23757f
C21 c a_2_102# 0.00392f
C22 d vdd 0.01863f
.ends

.subckt inv_2p3 a y vdd gnd
M1000 y a vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.324p pd=2.34u as=0.324p ps=2.34u
M1001 y a gnd Gnd CMOSN w=0.36u l=0.18u
+  ad=0.162p pd=1.62u as=0.162p ps=1.62u
C0 y gnd 0.02066f
C1 a vdd 0.02039f
C2 y a 0.02068f
C3 y vdd 0.05016f
C4 gnd a 0.00105f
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
C0 c2 s2/d 0.05377f
C1 s0/d s0 0.03734f
C2 vdd c3 0.01247f
C3 pb3 vdd 0.00204f
C4 s0/d pb0 0.03787f
C5 pb1 s1 0.00578f
C6 s3 vdd 0.01967f
C7 c2 p2 0.03242f
C8 c3 s3/a_2_102# 0.00846f
C9 pb3 s3/a_2_102# 0.00273f
C10 p1 s1/d 0.00911f
C11 s3 s3/a_2_102# 0.00345f
C12 p0 s0/a_2_102# 0.01283f
C13 vdd s1/a_2_102# 0
C14 gnd c0 0
C15 s0/d p0 0.00911f
C16 pb1 p1 0.03242f
C17 p1 s1 0
C18 vdd s3/a_2_102# 0
C19 gnd c3 0
C20 vdd c1 0.01247f
C21 p3 c3 0.03242f
C22 s0 vdd 0.02144f
C23 p3 pb3 0.03242f
C24 pb0 vdd 0.00204f
C25 c0 p0 0.03242f
C26 s1/a_2_102# c1 0.00846f
C27 s3 p3 0
C28 s3/d c3 0.05377f
C29 s3/d pb3 0.03787f
C30 s2/a_2_102# vdd 0
C31 p3 vdd 0.00717f
C32 s3 s3/d 0.03734f
C33 vdd pb2 0.00204f
C34 pb0 s0 0.00578f
C35 s0/d s0/a_2_102# 0.01244f
C36 vdd s2/d 0.02059f
C37 vdd s1/d 0.02059f
C38 s2 vdd 0.02144f
C39 vdd p0 0.00717f
C40 s3/d vdd 0.02059f
C41 p3 s3/a_2_102# 0.01283f
C42 s1/a_2_102# s1/d 0.01244f
C43 vdd p2 0.00717f
C44 pb1 vdd 0.00204f
C45 c0 s0/a_2_102# 0.00846f
C46 s1 vdd 0.02144f
C47 s3/d s3/a_2_102# 0.01244f
C48 pb1 s1/a_2_102# 0.00273f
C49 c2 vdd 0.01247f
C50 s0/d c0 0.05377f
C51 s1 s1/a_2_102# 0.00345f
C52 s1/d c1 0.05377f
C53 s0 p0 0
C54 pb0 p0 0.03242f
C55 s2/a_2_102# pb2 0.00273f
C56 s2/a_2_102# s2/d 0.01244f
C57 p1 vdd 0.00717f
C58 s2/a_2_102# s2 0.00345f
C59 vdd s0/a_2_102# 0
C60 pb2 s2/d 0.03787f
C61 s3/d p3 0.00911f
C62 p1 s1/a_2_102# 0.01283f
C63 s2 pb2 0.00578f
C64 s2/a_2_102# p2 0.01283f
C65 s0/d vdd 0.02059f
C66 s2 s2/d 0.03734f
C67 p2 pb2 0.03242f
C68 gnd c2 0
C69 s2/a_2_102# c2 0.00846f
C70 p2 s2/d 0.00911f
C71 p1 c1 0.03242f
C72 s3 pb3 0.00578f
C73 vdd c0 0.01247f
C74 s0 s0/a_2_102# 0.00345f
C75 pb1 s1/d 0.03787f
C76 s2 p2 0
C77 pb0 s0/a_2_102# 0.00273f
C78 s1 s1/d 0.03734f
.ends

.subckt cla4_pex a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 vdd gnd
Xrcla gnd rcla/xg30/a_57_102# rcla/xt30/a_17_102# rcla/xc3/a_25_102# rcla/xc4b/a_2_102#
+ rcla/xg30/a_25_102# rcla/xc1/a_17_102# rcla/xt30/y c2 c4 rcla/xc2/a_17_102# rcla/xt30/a_25_102#
+ rcla/xg30/y c0 rcla/xt30/a_9_102# rcla/xc3/a_17_102# rcla/xc2/a_41_102# c1 rcla/xg30/a_17_102#
+ c3 gb3 rcla/xc3/a_57_102# gb2 rcla/xc4/a tb3 gb1 vdd tb2 tb1 gb0 tb0 rcla/xc3/x0
+ cla
Xrpg gb0 gb1 gb2 gb3 tb1 tb3 p0 p1 p3 pb0 pb1 pb2 rpg/p3/a_2_102# rpg/p0/a_2_102#
+ rpg/t3/a_9_102# rpg/t0/a_9_102# b2 a2 rpg/p1/a_2_102# rpg/t1/a_9_102# b0 tb0 a0
+ rpg/p2/a_2_102# tb2 pb3 gnd vdd b1 rpg/t2/a_9_102# a1 p2 b3 a3 pg
Xrsum p0 p1 p3 pb1 s0 s1 s2 s3 rsum/s1/a_2_102# pb3 c1 c3 rsum/s2/a_2_102# rsum/s0/d
+ pb0 rsum/s2/d pb2 rsum/s1/d vdd rsum/s3/a_2_102# p2 rsum/s3/d c0 gnd rsum/s0/a_2_102#
+ c2 sum
C0 a0 tb0 0.00375f
C1 gb1 c1 0.00117f
C2 pb3 vdd 0.03761f
C3 a2 gb2 -0
C4 rsum/s2/a_2_102# p2 0
C5 gb0 c2 0
C6 pb0 c2 0.00448f
C7 a3 b3 0.101f
C8 rcla/xg30/y tb1 -0
C9 gb0 c0 0.00797f
C10 p0 tb0 0
C11 rsum/s1/a_2_102# pb1 0.01017f
C12 a1 vdd 0
C13 c3 c4 0
C14 rcla/xt30/y c1 0.003f
C15 gb1 vdd 0.02894f
C16 c2 c0 0.0024f
C17 rsum/s0/a_2_102# rsum/s0/d -0
C18 gb0 rcla/xc3/x0 0.00171f
C19 a1 gb1 -0
C20 c1 rsum/s0/d 0
C21 rcla/xc3/x0 c2 0
C22 gb0 a0 0
C23 rsum/s0/a_2_102# s0 0
C24 rsum/s1/a_2_102# p1 0
C25 c1 rcla/xc3/a_57_102# 0
C26 rcla/xc3/a_25_102# c1 0.00179f
C27 rsum/s1/a_2_102# c1 0
C28 gb3 c3 0.0046f
C29 s0 c1 0.00872f
C30 rcla/xc3/x0 c0 0.02978f
C31 s1 c2 0.00224f
C32 gb0 rcla/xg30/a_17_102# -0
C33 gb2 rcla/xg30/a_25_102# 0.00122f
C34 rcla/xg30/a_17_102# c2 0
C35 vdd rsum/s0/d -0
C36 pb0 p0 0.0264f
C37 tb0 b0 0.0019f
C38 vdd rsum/s2/d -0
C39 rsum/s3/a_2_102# s3 0
C40 p0 c2 0.00458f
C41 rcla/xg30/a_57_102# c2 0
C42 b1 gnd 0.00232f
C43 s0 vdd 0.00896f
C44 rcla/xg30/a_17_102# c0 0.0018f
C45 c3 p2 0.00472f
C46 rpg/p0/a_2_102# b0 -0
C47 p3 pb3 0.08549f
C48 c1 rcla/xt30/a_9_102# 0.0012f
C49 rpg/t3/a_9_102# b3 0
C50 gb1 rcla/xc3/a_25_102# 0.00457f
C51 p0 c0 0.00198f
C52 rcla/xg30/a_57_102# c0 0.00121f
C53 rpg/p1/a_2_102# tb1 0
C54 gb0 gb2 -0
C55 tb3 gb3 0.01111f
C56 pb0 gb2 0.00454f
C57 p3 vdd 0.01703f
C58 c2 gb2 0.00111f
C59 rpg/p3/a_2_102# b3 -0
C60 c3 tb1 0.01095f
C61 gb0 b0 0.02213f
C62 gb2 c0 0.00103f
C63 s2 vdd 0.00896f
C64 tb3 p2 0.02807f
C65 gb3 pb1 0.049f
C66 gnd vdd 0.00309f
C67 s0 rsum/s0/d -0
C68 c1 c4 0
C69 a1 gnd 0.00561f
C70 gb3 tb2 0.0254f
C71 gb3 p1 0.00431f
C72 gb3 c1 0.00453f
C73 vdd c4 0.00154f
C74 rcla/xc1/a_17_102# c0 0
C75 a0 b0 0.10126f
C76 p0 gb2 0.01271f
C77 a3 rpg/t3/a_9_102# 0
C78 gb0 rcla/xg30/y -0
C79 rcla/xc4/a c2 0
C80 rcla/xc3/a_17_102# c2 0
C81 pb0 pb2 0.03336f
C82 rcla/xg30/y c2 0.00101f
C83 s2 rsum/s2/d -0
C84 rcla/xc4/a c0 0.00305f
C85 rcla/xc3/a_17_102# c0 0.00187f
C86 gb3 vdd 0.05121f
C87 rcla/xg30/y c0 0.02106f
C88 rcla/xc4b/a_2_102# c0 0.00191f
C89 rsum/s2/a_2_102# c2 0
C90 s0 gnd 0.01191f
C91 gb1 gb3 0.0171f
C92 b1 tb1 0.00114f
C93 pb3 p2 0.00926f
C94 tb2 tb1 0.00455f
C95 rsum/s3/a_2_102# rsum/s3/d -0
C96 p2 vdd 0.05365f
C97 c3 tb0 0
C98 c1 tb1 0.00244f
C99 b2 tb2 0.00114f
C100 c3 rcla/xg30/a_25_102# 0.00155f
C101 c1 rcla/xt30/a_25_102# 0.00121f
C102 b2 p1 0.01768f
C103 gnd s2 0.01191f
C104 p0 pb2 0.00891f
C105 vdd tb1 0.01783f
C106 b2 rpg/t2/a_9_102# 0
C107 rcla/xc2/a_17_102# tb0 0
C108 a1 tb1 0.00386f
C109 gb1 tb1 0.0101f
C110 s3 rsum/s3/d -0
C111 tb2 a2 0.00375f
C112 gb0 c3 0
C113 pb0 c3 0.00488f
C114 b2 vdd 0.00131f
C115 p1 a2 0.00645f
C116 rcla/xt30/a_17_102# c1 0.00121f
C117 b2 rpg/p2/a_2_102# -0
C118 c3 c2 0.1247f
C119 p2 rsum/s2/d 0.01301f
C120 gnd c4 0.00197f
C121 rsum/s3/a_2_102# c3 0
C122 tb3 b3 0.00114f
C123 a2 rpg/t2/a_9_102# 0
C124 c3 c0 0.00273f
C125 p3 p2 0.00926f
C126 vdd a2 0
C127 pb1 rcla/xg30/a_25_102# 0.00337f
C128 tb1 rcla/xc3/a_57_102# 0
C129 rcla/xc3/a_25_102# tb1 -0
C130 gb0 tb3 -0
C131 tb3 pb0 0.00476f
C132 tb3 c2 0.00139f
C133 tb2 rcla/xg30/a_25_102# -0
C134 rcla/xc2/a_17_102# c0 0.00172f
C135 rcla/xg30/a_17_102# c3 0
C136 tb0 c1 0.03328f
C137 p0 c3 0.0046f
C138 c1 rcla/xg30/a_25_102# 0.00173f
C139 tb3 c0 0.00103f
C140 rcla/xg30/a_57_102# c3 0
C141 pb0 pb1 0.08608f
C142 rsum/s1/d s1 -0
C143 c2 pb1 0.0046f
C144 vdd tb0 0.02128f
C145 tb3 a3 0.00375f
C146 gb0 tb2 -0
C147 rcla/xc2/a_41_102# c0 0
C148 pb0 tb2 0.0046f
C149 rsum/s2/a_2_102# pb2 0.00728f
C150 c3 gb2 0.00504f
C151 pb0 rsum/s0/a_2_102# 0.00728f
C152 tb2 c2 0.00192f
C153 gb1 tb0 0.00702f
C154 vdd b3 0.00131f
C155 rsum/s0/a_2_102# c2 0.00159f
C156 gb0 c1 0.06473f
C157 b1 rpg/t1/a_9_102# 0
C158 p1 c2 0.00476f
C159 pb0 c1 0.00471f
C160 c1 c2 0.1339f
C161 tb3 p0 0.0046f
C162 tb2 c0 0.00178f
C163 b2 gnd 0.00232f
C164 gb3 p2 0.00478f
C165 rsum/s0/a_2_102# c0 0
C166 s1 pb1 0.003f
C167 c1 c0 0.1352f
C168 gb0 vdd 0.02981f
C169 rsum/s3/a_2_102# pb3 0.00726f
C170 pb0 vdd 0.08751f
C171 c1 rcla/xc3/x0 0
C172 vdd c2 0.06619f
C173 tb3 gb2 0.00499f
C174 gb0 gb1 -0
C175 p0 pb1 0.00903f
C176 gb1 pb0 0.01047f
C177 rcla/xc3/a_25_102# tb0 -0
C178 gb3 tb1 0.00571f
C179 b1 p0 0.01786f
C180 gnd a2 0.00563f
C181 gb1 c2 0.00937f
C182 vdd c0 0.03247f
C183 c3 rcla/xc4/a 0
C184 p0 tb2 0.00661f
C185 rsum/s0/a_2_102# p0 0
C186 a1 rpg/t1/a_9_102# 0
C187 rcla/xg30/a_17_102# c1 0
C188 p0 p1 0.05888f
C189 vdd rcla/xc3/x0 -0
C190 rcla/xg30/y c3 0
C191 gb1 c0 0.00106f
C192 c3 pb2 0.00472f
C193 gb2 pb1 0.08362f
C194 p0 c1 0.01235f
C195 rcla/xg30/a_57_102# c1 0
C196 vdd a3 0
C197 a0 vdd 0
C198 rcla/xt30/y c2 0.00462f
C199 pb3 s3 0.00267f
C200 s1 vdd 0.00896f
C201 pb0 rsum/s0/d 0.02133f
C202 rsum/s2/a_2_102# c3 0.00163f
C203 tb2 gb2 0.01061f
C204 tb3 rpg/p3/a_2_102# 0
C205 s3 vdd 0.00439f
C206 rcla/xc3/a_25_102# pb0 0
C207 rcla/xt30/y c0 0.00199f
C208 p1 gb2 0.00478f
C209 rsum/s2/d c2 0.01019f
C210 c2 rcla/xc3/a_57_102# 0
C211 pb0 s0 0.003f
C212 c3 rsum/s3/d 0.01019f
C213 rcla/xc3/a_25_102# c2 0.00182f
C214 p0 vdd 0.09253f
C215 c1 gb2 0.0011f
C216 rsum/s1/a_2_102# c2 0.00161f
C217 s0 c2 0
C218 c0 rsum/s0/d 0.01124f
C219 a1 p0 0.00645f
C220 gb1 p0 0.00495f
C221 rcla/xc3/a_57_102# c0 0
C222 gnd b3 0.00232f
C223 rcla/xc3/a_25_102# c0 0.00172f
C224 tb3 pb2 0.00454f
C225 vdd gb2 0.02797f
C226 rsum/s3/a_2_102# p3 0
C227 rcla/xt30/a_9_102# c2 0
C228 s1 rsum/s2/d 0
C229 gb1 gb2 0.00444f
C230 rsum/s1/a_2_102# s1 0
C231 rcla/xc1/a_17_102# c1 0
C232 vdd b0 0.0013f
C233 p0 rsum/s0/d 0.01854f
C234 rcla/xt30/a_9_102# c0 0.00278f
C235 gb3 tb0 0.00443f
C236 gb3 rcla/xg30/a_25_102# 0.00379f
C237 rcla/xc4/a c1 0.00444f
C238 rcla/xc3/a_17_102# c1 0.00151f
C239 gnd c0 0.00161f
C240 gb0 rpg/t0/a_9_102# 0
C241 gb3 b3 0.01536f
C242 p1 pb2 0.05595f
C243 rcla/xg30/y c1 0.00178f
C244 rcla/xc4b/a_2_102# c1 0
C245 c4 c2 0.00101f
C246 gnd a3 0.00563f
C247 b2 a2 0.101f
C248 pb3 pb2 0.03059f
C249 a0 gnd 0.00563f
C250 gnd s1 0.01191f
C251 c4 c0 0.00108f
C252 gb0 gb3 0.03714f
C253 p2 b3 0.01768f
C254 pb0 gb3 0.00448f
C255 rsum/s2/a_2_102# pb3 0
C256 vdd pb2 0.04683f
C257 gb1 rcla/xc3/a_17_102# 0
C258 gnd s3 0
C259 gb3 c2 0.00448f
C260 tb3 c3 0.00878f
C261 a0 rpg/t0/a_9_102# 0
C262 tb0 tb1 0.01049f
C263 pb3 rsum/s3/d 0.02133f
C264 gb3 c0 0.04522f
C265 tb1 rcla/xg30/a_25_102# -0
C266 b1 rpg/p1/a_2_102# -0
C267 vdd rsum/s3/d -0
C268 p2 c2 0.01467f
C269 c3 pb1 0.0046f
C270 gb3 a3 -0
C271 c3 tb2 0.01706f
C272 rcla/xg30/a_17_102# gb3 0.00402f
C273 rsum/s0/a_2_102# c3 0.00161f
C274 gb0 tb1 -0
C275 pb2 rsum/s2/d 0.02133f
C276 p1 c3 0.0046f
C277 gnd b0 0.00232f
C278 pb0 tb1 0.00472f
C279 p0 gb3 0.00443f
C280 rcla/xg30/a_57_102# gb3 0
C281 c3 c1 0.00243f
C282 c2 tb1 0.01443f
C283 rsum/s1/d pb1 0.02133f
C284 rsum/s2/a_2_102# rsum/s2/d -0
C285 p2 a3 0.00645f
C286 rcla/xt30/a_25_102# c2 0
C287 tb1 c0 0.0052f
C288 tb3 pb1 0.02125f
C289 rpg/t0/a_9_102# b0 0
C290 p3 pb2 0.02543f
C291 p1 rsum/s1/d 0.01222f
C292 gb3 gb2 0.00553f
C293 rcla/xc3/x0 tb1 0
C294 rcla/xg30/y rcla/xt30/a_9_102# -0
C295 rcla/xt30/a_25_102# c0 0
C296 c3 vdd 0.08577f
C297 p0 p2 0.00611f
C298 tb3 tb2 0.0237f
C299 rsum/s1/d c1 0.0104f
C300 rcla/xc2/a_17_102# c1 0.00162f
C301 tb3 p1 0.0046f
C302 gb1 c3 0.01026f
C303 s2 pb2 0.003f
C304 tb3 c1 0.00137f
C305 p3 rsum/s3/d 0.01301f
C306 rcla/xt30/a_17_102# c2 0
C307 rsum/s2/a_2_102# s2 0
C308 rsum/s1/d vdd -0
C309 p0 tb1 0.00673f
C310 tb2 pb1 0.00467f
C311 rcla/xc4/a c4 0.0162f
C312 rpg/p0/a_2_102# tb0 0
C313 c3 rcla/xt30/y 0
C314 rcla/xt30/a_17_102# c0 0
C315 rsum/s0/a_2_102# pb1 0.00242f
C316 s2 rsum/s3/d 0
C317 rcla/xc2/a_41_102# c1 0
C318 p1 pb1 0.02663f
C319 tb3 vdd 0.04321f
C320 p1 tb2 0.0046f
C321 gb2 tb1 0.00643f
C322 rsum/s1/a_2_102# c3 0.00161f
C323 c1 tb2 0.00189f
C324 rsum/s0/a_2_102# c1 0.00166f
C325 gb0 tb0 0.01376f
C326 gb3 rcla/xg30/y 0.00237f
C327 p1 c1 0.00697f
C328 gb3 pb2 0.06449f
C329 vdd pb1 0.06589f
C330 gb0 rcla/xg30/a_25_102# -0
C331 tb0 c2 0.03202f
C332 pb0 rcla/xg30/a_25_102# 0
C333 b1 vdd 0.00128f
C334 b2 gb2 0.01536f
C335 c3 p3 0.02132f
C336 c2 rcla/xg30/a_25_102# 0.0017f
C337 vdd tb2 0.01757f
C338 tb0 c0 0.00275f
C339 a1 b1 0.10087f
C340 rsum/s1/a_2_102# rsum/s1/d -0
C341 gb1 b1 0.00934f
C342 rpg/p2/a_2_102# tb2 0
C343 s0 rsum/s1/d 0
C344 p1 vdd 0.08041f
C345 rcla/xg30/a_25_102# c0 0.00176f
C346 gb1 tb2 0.00504f
C347 vdd c1 0.05076f
C348 p2 pb2 0.0264f
C349 c3 s2 0.00196f
.ends

