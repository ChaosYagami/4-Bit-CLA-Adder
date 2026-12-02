* NGSPICE file created from fig1i_flat.ext - technology: scmos

.subckt fig1i_flat_pex d0 d1 d2 d3 d4 d5 d6 d7 d8 clk q0 q1 q2 q3 q4 vdd_ff vdd_core gnd
M1000 a_537_522# gb1 a_513_522# Gnd CMOSN w=1.8u l=0.18u   ad=0.486p pd=2.34u as=0.486p ps=2.34u
M1001 b1 rin.r4.m7.y gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1002 a_729_522# pb0 s0 Gnd CMOSN w=0.9u l=0.18u   ad=0.243p pd=1.44u as=0.243p ps=1.44u
M1003 gb0 a0 a_289_238# Gnd CMOSN w=0.72u l=0.18u   ad=0.324p pd=2.34u as=0.1944p ps=1.26u
M1004 a_361_450# gb0 c2 vdd_core CMOSP w=1.44u l=0.18u   ad=0.5508p pd=2.7u as=0.648p ps=3.78u
M1005 rout.r4.m7.y rout.r4.m5.y vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1006 rin.r4.m5.y clk vdd_ff vdd_ff CMOSP w=2.16u l=0.18u ad=0.972p pd=5.22u as=0.972p ps=5.22u
M1007 rout.r2.m2.y clk rout.r2.m1.y Gnd CMOSN w=0.54u l=0.18u   ad=0.5832p pd=3.24u as=0.6804p ps=3.6u
M1008 rcla.xc3.x0 c0 vdd_core vdd_core CMOSP w=3.24u l=0.18u   ad=1.458p pd=7.38u as=1.458p ps=7.38u
M1009 a_545_238# b2 gnd Gnd CMOSN w=0.72u l=0.18u   ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1010 rin.r5.m5.y clk vdd_ff vdd_ff CMOSP w=2.16u l=0.18u ad=0.972p pd=5.22u as=0.972p ps=5.22u
; ** SOURCE/DRAIN TIED
M1011 gnd clk gnd Gnd CMOSN w=1.08u l=0.18u   ad=0.486p pd=3.06u as=0.15837n ps=1.03716m
M1012 gb3 a3 a_673_238# Gnd CMOSN w=0.72u l=0.18u   ad=0.324p pd=2.34u as=0.1944p ps=1.26u
M1013 vdd_core rcla.xt30.y a_618_458# vdd_core CMOSP w=1.44u l=0.18u   ad=0.3888p pd=1.98u as=0.648p ps=3.78u
M1014 rin.r1.m7.s clk gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1015 rsum.s1.d c1 vdd_core vdd_core CMOSP w=0.72u l=0.18u   ad=0.324p pd=2.34u as=0.324p ps=2.34u
M1016 a_850_454# p2 vdd_core vdd_core CMOSP w=1.8u l=0.18u   ad=0.486p pd=2.34u as=0.486p ps=2.34u
M1017 a3 rin.r7.m7.y gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1018 rout.r2.m2.y clk vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1019 rin.r7.m1.y d7 gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1020 rout.r2.m7.s clk gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1021 c2 rcla.xc3.x0 a_385_450# vdd_core CMOSP w=2.16u l=0.18u   ad=0.972p pd=5.22u as=0.5832p ps=2.7u
M1022 a_585_442# tb1 a_577_442# vdd_core CMOSP w=2.88u l=0.18u   ad=0.7776p pd=3.42u as=0.7776p ps=3.42u
M1023 p2 tb2 a_602_294# vdd_core CMOSP w=1.8u l=0.18u   ad=0.81p pd=4.5u as=0.486p ps=2.34u
M1024 rin.r6.m5.y clk vdd_ff vdd_ff CMOSP w=2.16u l=0.18u ad=0.972p pd=5.22u as=0.972p ps=5.22u
M1025 b3 rin.r8.m7.y gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1026 a_545_434# tb1 a_513_434# vdd_core CMOSP w=3.6u l=0.18u   ad=0.972p pd=4.14u as=0.9315p ps=4.14u
M1027 gnd b1 tb1 Gnd CMOSN w=0.36u l=0.18u   ad=0.162p pd=1.62u as=97.2f ps=0.9u
M1028 rin.r8.m7.y rin.r8.m5.y vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1029 rin.r3.m7.y rin.r3.m5.y rin.r3.m7.s Gnd CMOSN w=0.54u l=0.18u   ad=0.5832p pd=3.24u as=0.6804p ps=3.6u
M1030 rin.r0.m2.y clk rin.r0.m1.y Gnd CMOSN w=0.54u l=0.18u   ad=0.5832p pd=3.24u as=0.6804p ps=3.6u
M1031 rout.r0.m7.y rout.r0.m5.y rout.r0.m7.s Gnd CMOSN w=0.54u l=0.18u   ad=0.5832p pd=3.24u as=0.6804p ps=3.6u
M1032 rout.r3.m7.s clk gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1033 s0 pb0 a_706_454# vdd_core CMOSP w=1.8u l=0.18u   ad=0.486p pd=2.34u as=0.486p ps=2.34u
M1034 rin.r5.m4.y clk gnd Gnd CMOSN w=1.08u l=0.18u   ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1035 rin.r3.m5.y rin.r3.m2.y rin.r3.m4.y Gnd CMOSN w=1.08u l=0.18u   ad=1.1664p pd=4.32u as=1.3608p ps=4.68u
M1036 a_505_434# tb3 vdd_core vdd_core CMOSP w=3.6u l=0.18u   ad=0.972p pd=4.14u as=0.8505p ps=4.14u
M1037 rout.r2.m4.y clk gnd Gnd CMOSN w=1.08u l=0.18u   ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1038 tb3 a3 gnd Gnd CMOSN w=0.36u l=0.18u   ad=97.2f pd=0.9u as=0.162p ps=1.62u
M1039 rin.r7.m2.y clk vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1040 c3 gb1 a_425_426# vdd_core CMOSP w=2.16u l=0.18u   ad=0.8262p pd=3.78u as=0.972p ps=5.22u
M1041 tb0 a0 gnd Gnd CMOSN w=0.36u l=0.18u   ad=97.2f pd=0.9u as=0.162p ps=1.62u
M1042 s1 p1 a_785_522# Gnd CMOSN w=0.9u l=0.18u   ad=0.243p pd=1.44u as=0.243p ps=1.44u
M1043 p3 tb3 gnd Gnd CMOSN w=0.45u l=0.18u   ad=0.2025p pd=1.8u as=0.2187p ps=1.44u
M1044 rin.r3.m2.y clk rin.r3.m1.y Gnd CMOSN w=0.54u l=0.18u   ad=0.5832p pd=3.24u as=0.6804p ps=3.6u
M1045 rout.r0.m2.y clk rout.r0.m1.y Gnd CMOSN w=0.54u l=0.18u   ad=0.5832p pd=3.24u as=0.6804p ps=3.6u
M1046 rout.r3.m1.y s3 gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1047 p0 tb0 gnd Gnd CMOSN w=0.45u l=0.18u   ad=0.2025p pd=1.8u as=0.2187p ps=1.44u
M1048 rin.r0.m4.y clk gnd Gnd CMOSN w=1.08u l=0.18u   ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1049 c3 tb0 a_457_522# Gnd CMOSN w=2.16u l=0.18u   ad=0.5832p pd=2.7u as=0.5832p ps=2.7u
M1050 rin.r8.m2.y clk vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1051 gnd tb3 rcla.xt30.y Gnd CMOSN w=0.36u l=0.18u   ad=0.162p pd=1.62u as=97.2f ps=0.9u
M1052 rin.r6.m5.y rin.r6.m2.y rin.r6.m4.y Gnd CMOSN w=1.08u l=0.18u   ad=1.1664p pd=4.32u as=1.3608p ps=4.68u
M1053 a_945_522# pb3 s3 Gnd CMOSN w=0.9u l=0.18u   ad=0.243p pd=1.44u as=0.243p ps=1.44u
M1054 pb1 p1 gnd Gnd CMOSN w=1.62u l=0.18u   ad=0.729p pd=4.14u as=0.729p ps=4.14u
M1055 gnd b2 a_609_236# Gnd CMOSN w=0.9u l=0.18u   ad=0.2187p pd=1.44u as=0.243p ps=1.44u
M1056 rin.r8.m4.y clk gnd Gnd CMOSN w=1.08u l=0.18u   ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1057 rout.r0.m2.y clk vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1058 c3 tb2 a_417_522# Gnd CMOSN w=1.08u l=0.18u   ad=0.4131p pd=2.16u as=0.5346p ps=2.7u
M1059 a_713_522# c0 gnd Gnd CMOSN w=0.9u l=0.18u   ad=0.243p pd=1.44u as=0.405p ps=2.7u
M1060 rin.r3.m7.y rin.r3.m5.y vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1061 rin.r2.m7.y rin.r2.m5.y vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1062 a_313_522# rcla.xc3.x0 c1 Gnd CMOSN w=0.72u l=0.18u   ad=0.324p pd=2.34u as=0.1944p ps=1.26u
M1063 rsum.s3.d c3 gnd Gnd CMOSN w=0.36u l=0.18u   ad=0.162p pd=1.62u as=0.162p ps=1.62u
M1064 rin.r4.m7.s clk gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1065 rin.r6.m2.y clk rin.r6.m1.y Gnd CMOSN w=0.54u l=0.18u   ad=0.5832p pd=3.24u as=0.6804p ps=3.6u
M1066 rin.r1.m7.y rin.r1.m5.y rin.r1.m7.s Gnd CMOSN w=0.54u l=0.18u   ad=0.5832p pd=3.24u as=0.6804p ps=3.6u
M1067 gnd rsum.s1.d a_801_522# Gnd CMOSN w=0.9u l=0.18u   ad=0.405p pd=2.7u as=0.243p ps=1.44u
M1068 rin.r0.m1.y d0 gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1069 b3 rin.r8.m7.y vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1070 rin.r1.m5.y rin.r1.m2.y rin.r1.m4.y Gnd CMOSN w=1.08u l=0.18u   ad=1.1664p pd=4.32u as=1.3608p ps=4.68u
M1071 rin.r7.m2.y clk rin.r7.m1.y Gnd CMOSN w=0.54u l=0.18u   ad=0.5832p pd=3.24u as=0.6804p ps=3.6u
M1072 rout.r0.m4.y clk gnd Gnd CMOSN w=1.08u l=0.18u   ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1073 rsum.s0.d c0 vdd_core vdd_core CMOSP w=0.72u l=0.18u   ad=0.324p pd=2.34u as=0.324p ps=2.34u
M1074 a_778_454# p1 vdd_core vdd_core CMOSP w=1.8u l=0.18u   ad=0.486p pd=2.34u as=0.486p ps=2.34u
M1075 rin.r0.m7.y rin.r0.m5.y vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1076 p1 tb1 a_474_294# vdd_core CMOSP w=1.8u l=0.18u   ad=0.81p pd=4.5u as=0.486p ps=2.34u
M1077 rin.r1.m7.y rin.r1.m5.y vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1078 c3 rcla.xc3.x0 a_465_426# vdd_core CMOSP w=4.32u l=0.18u   ad=1.944p pd=9.54u as=1.1664p ps=4.86u
M1079 vdd_core a2 gb2 vdd_core CMOSP w=0.72u l=0.18u   ad=0.324p pd=2.34u as=0.1944p ps=1.26u
M1080 rin.r4.m1.y d4 gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1081 rout.r3.m7.y rout.r3.m5.y rout.r3.m7.s Gnd CMOSN w=0.54u l=0.18u   ad=0.5832p pd=3.24u as=0.6804p ps=3.6u
M1082 a2 rin.r5.m7.y gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1083 rin.r1.m2.y clk rin.r1.m1.y Gnd CMOSN w=0.54u l=0.18u   ad=0.5832p pd=3.24u as=0.6804p ps=3.6u
M1084 rout.r1.m1.y s1 gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1085 a_321_458# tb0 vdd_core vdd_core CMOSP w=1.44u l=0.18u   ad=0.3888p pd=1.98u as=0.3564p ps=1.98u
M1086 tb1 b1 a_449_294# vdd_core CMOSP w=1.44u l=0.18u   ad=0.648p pd=3.78u as=0.3888p ps=1.98u
M1087 a_730_294# b3 vdd_core vdd_core CMOSP w=1.8u l=0.18u   ad=0.486p pd=2.34u as=0.486p ps=2.34u
M1088 a_433_426# tb1 a_425_426# vdd_core CMOSP w=4.32u l=0.18u   ad=1.944p pd=9.54u as=1.1664p ps=4.86u
M1089 s3 pb3 a_922_454# vdd_core CMOSP w=1.8u l=0.18u   ad=0.486p pd=2.34u as=0.486p ps=2.34u
M1090 a_346_294# b0 vdd_core vdd_core CMOSP w=1.8u l=0.18u   ad=0.486p pd=2.34u as=0.486p ps=2.34u
M1091 pb2 p2 vdd_core vdd_core CMOSP w=3.24u l=0.18u   ad=1.458p pd=7.38u as=1.458p ps=7.38u
M1092 rin.r7.m7.s clk gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1093 vdd_core c0 a_706_454# vdd_core CMOSP w=1.8u l=0.18u   ad=0.486p pd=2.34u as=0.81p ps=4.5u
M1094 tb2 a2 gnd Gnd CMOSN w=0.36u l=0.18u   ad=97.2f pd=0.9u as=0.162p ps=1.62u
M1095 rout.r2.m5.y clk vdd_ff vdd_ff CMOSP w=2.16u l=0.18u ad=0.972p pd=5.22u as=0.972p ps=5.22u
M1096 gb1 b1 vdd_core vdd_core CMOSP w=0.72u l=0.18u   ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1097 a_705_294# a3 vdd_core vdd_core CMOSP w=1.44u l=0.18u   ad=0.3888p pd=1.98u as=0.648p ps=3.78u
M1098 a_321_294# a0 vdd_core vdd_core CMOSP w=1.44u l=0.18u   ad=0.3888p pd=1.98u as=0.648p ps=3.78u
M1099 vdd_core a2 a_602_294# vdd_core CMOSP w=1.8u l=0.18u   ad=0.486p pd=2.34u as=0.81p ps=4.5u
M1100 q2 rout.r2.m7.y vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1101 pb0 p0 gnd Gnd CMOSN w=1.62u l=0.18u   ad=0.729p pd=4.14u as=0.729p ps=4.14u
M1102 c0 rin.r0.m7.y gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1103 rout.r3.m5.y clk vdd_ff vdd_ff CMOSP w=2.16u l=0.18u ad=0.972p pd=5.22u as=0.972p ps=5.22u
M1104 a_778_454# rsum.s1.d s1 vdd_core CMOSP w=1.8u l=0.18u   ad=0.81p pd=4.5u as=0.486p ps=2.34u
M1105 b0 rin.r2.m7.y vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1106 q3 rout.r3.m7.y vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1107 pb3 p3 gnd Gnd CMOSN w=1.62u l=0.18u   ad=0.729p pd=4.14u as=0.729p ps=4.14u
M1108 a1 rin.r3.m7.y vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1109 q1 rout.r1.m7.y gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1110 a_377_522# rcla.xc3.x0 c2 Gnd CMOSN w=1.08u l=0.18u   ad=0.486p pd=3.06u as=0.2916p ps=1.62u
M1111 a_353_236# a0 p0 Gnd CMOSN w=0.9u l=0.18u   ad=0.243p pd=1.44u as=0.405p ps=2.7u
M1112 gnd b1 a_481_236# Gnd CMOSN w=0.9u l=0.18u   ad=0.2187p pd=1.44u as=0.243p ps=1.44u
M1113 rin.r7.m5.y clk vdd_ff vdd_ff CMOSP w=2.16u l=0.18u ad=0.972p pd=5.22u as=0.972p ps=5.22u
M1114 rin.r8.m1.y d8 gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1115 gnd tb1 rcla.xt30.y Gnd CMOSN w=0.36u l=0.18u   ad=97.2f pd=0.9u as=97.2f ps=0.9u
M1116 rin.r8.m5.y clk vdd_ff vdd_ff CMOSP w=2.16u l=0.18u ad=0.972p pd=5.22u as=0.972p ps=5.22u
M1117 a_353_522# gb1 gnd Gnd CMOSN w=1.08u l=0.18u   ad=0.2754p pd=1.62u as=0.486p ps=3.06u
M1118 a_873_522# pb2 s2 Gnd CMOSN w=0.9u l=0.18u   ad=0.243p pd=1.44u as=0.243p ps=1.44u
M1119 a_737_236# a3 p3 Gnd CMOSN w=0.9u l=0.18u   ad=0.243p pd=1.44u as=0.405p ps=2.7u
M1120 c0 rin.r0.m7.y vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1121 rin.r4.m7.y rin.r4.m5.y rin.r4.m7.s Gnd CMOSN w=0.54u l=0.18u   ad=0.5832p pd=3.24u as=0.6804p ps=3.6u
M1122 rin.r2.m1.y d2 gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1123 rcla.xg30.y tb1 a_537_522# Gnd CMOSN w=1.8u l=0.18u   ad=0.486p pd=2.34u as=0.486p ps=2.34u
M1124 rin.r6.m4.y clk gnd Gnd CMOSN w=1.08u l=0.18u   ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1125 rin.r4.m5.y rin.r4.m2.y rin.r4.m4.y Gnd CMOSN w=1.08u l=0.18u   ad=1.1664p pd=4.32u as=1.3608p ps=4.68u
M1126 a_313_522# gb0 gnd Gnd CMOSN w=0.72u l=0.18u   ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1127 rsum.s2.d c2 gnd Gnd CMOSN w=0.36u l=0.18u   ad=0.162p pd=1.62u as=0.162p ps=1.62u
M1128 rout.r1.m5.y rout.r1.m2.y gnd Gnd CMOSN w=1.08u l=0.18u   ad=1.1664p pd=4.32u as=1.3608p ps=4.68u
M1129 rout.r3.m4.y clk gnd Gnd CMOSN w=1.08u l=0.18u   ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1130 a_433_522# gb1 a_417_522# Gnd CMOSN w=2.16u l=0.18u   ad=0.5832p pd=2.7u as=0.972p ps=5.22u
M1131 gnd rsum.s0.d a_729_522# Gnd CMOSN w=0.9u l=0.18u   ad=0.405p pd=2.7u as=0.243p ps=1.44u
M1132 a_513_434# gb1 rcla.xg30.y vdd_core CMOSP w=2.7u l=0.18u   ad=0.9315p pd=4.14u as=0.6885p ps=3.24u
M1133 rcla.xg30.y tb3 a_497_522# Gnd CMOSN w=0.9u l=0.18u   ad=0.3402p pd=1.89u as=0.4455p ps=2.34u
M1134 rcla.xc4.a rcla.xg30.y gnd Gnd CMOSN w=0.36u l=0.18u   ad=0.162p pd=1.62u as=0.1782p ps=1.26u
M1135 a_929_522# c3 gnd Gnd CMOSN w=0.9u l=0.18u   ad=0.243p pd=1.44u as=0.405p ps=2.7u
M1136 rin.r4.m2.y clk rin.r4.m1.y Gnd CMOSN w=0.54u l=0.18u   ad=0.5832p pd=3.24u as=0.6804p ps=3.6u
M1137 rout.r0.m5.y clk vdd_ff vdd_ff CMOSP w=2.16u l=0.18u ad=0.972p pd=5.22u as=0.972p ps=5.22u
M1138 q4 rout.r4.m7.y gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1139 a0 rin.r1.m7.y vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1140 rout.r1.m2.y clk rout.r1.m1.y Gnd CMOSN w=0.54u l=0.18u   ad=0.5832p pd=3.24u as=0.6804p ps=3.6u
M1141 rout.r4.m1.y c4 gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1142 gb2 a2 a_545_238# Gnd CMOSN w=0.72u l=0.18u   ad=0.324p pd=2.34u as=0.1944p ps=1.26u
M1143 rin.r1.m4.y clk gnd Gnd CMOSN w=1.08u l=0.18u   ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1144 q0 rout.r0.m7.y vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1145 a_618_458# c0 vdd_core vdd_core CMOSP w=1.44u l=0.18u   ad=0.3888p pd=1.98u as=0.3888p ps=1.98u
M1146 gb3 b3 vdd_core vdd_core CMOSP w=0.72u l=0.18u   ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1147 rin.r7.m7.y rin.r7.m5.y rin.r7.m7.s Gnd CMOSN w=0.54u l=0.18u   ad=0.5832p pd=3.24u as=0.6804p ps=3.6u
M1148 b0 rin.r2.m7.y gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1149 s2 pb2 a_850_454# vdd_core CMOSP w=1.8u l=0.18u   ad=0.486p pd=2.34u as=0.486p ps=2.34u
M1150 gb0 b0 vdd_core vdd_core CMOSP w=0.72u l=0.18u   ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1151 a_577_294# a2 vdd_core vdd_core CMOSP w=1.44u l=0.18u   ad=0.3888p pd=1.98u as=0.648p ps=3.78u
M1152 rin.r7.m5.y rin.r7.m2.y rin.r7.m4.y Gnd CMOSN w=1.08u l=0.18u   ad=1.1664p pd=4.32u as=1.3608p ps=4.68u
M1153 a_593_442# tb2 a_585_442# vdd_core CMOSP w=2.88u l=0.18u   ad=0.7776p pd=3.42u as=0.7776p ps=3.42u
M1154 vdd_core a1 a_474_294# vdd_core CMOSP w=1.8u l=0.18u   ad=0.486p pd=2.34u as=0.81p ps=4.5u
M1155 a_417_238# b1 gnd Gnd CMOSN w=0.72u l=0.18u   ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1156 rout.r4.m5.y rout.r4.m2.y rout.r4.m4.y Gnd CMOSN w=1.08u l=0.18u   ad=1.1664p pd=4.32u as=1.3608p ps=4.68u
M1157 rcla.xg30.y gb0 a_545_434# vdd_core CMOSP w=3.6u l=0.18u   ad=1.62p pd=8.1u as=0.972p ps=4.14u
M1158 rout.r2.m7.y rout.r2.m5.y vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1159 a_706_454# rsum.s0.d s0 vdd_core CMOSP w=1.8u l=0.18u   ad=0.81p pd=4.5u as=0.486p ps=2.34u
M1160 rin.r2.m2.y clk vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1161 a_513_434# tb2 a_505_434# vdd_core CMOSP w=3.6u l=0.18u   ad=1.62p pd=8.1u as=0.972p ps=4.14u
M1162 vdd_core c3 a_922_454# vdd_core CMOSP w=1.8u l=0.18u   ad=0.486p pd=2.34u as=0.81p ps=4.5u
M1163 gnd b3 tb3 Gnd CMOSN w=0.36u l=0.18u   ad=0.162p pd=1.62u as=97.2f ps=0.9u
M1164 rin.r4.m7.y rin.r4.m5.y vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1165 rin.r5.m7.y rin.r5.m5.y vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1166 gnd b0 tb0 Gnd CMOSN w=0.36u l=0.18u   ad=0.162p pd=1.62u as=97.2f ps=0.9u
M1167 a_361_450# tb1 vdd_core vdd_core CMOSP w=2.16u l=0.18u   ad=0.972p pd=5.22u as=0.5184p ps=2.7u
M1168 rin.r2.m2.y clk rin.r2.m1.y Gnd CMOSN w=0.54u l=0.18u   ad=0.5832p pd=3.24u as=0.6804p ps=3.6u
M1169 rin.r3.m2.y clk vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1170 b2 rin.r6.m7.y gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1171 rin.r5.m1.y d5 gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1172 vdd_core gb3 rcla.xg30.y vdd_core CMOSP w=0.9u l=0.18u   ad=0.8505p pd=4.14u as=0.405p ps=2.7u
M1173 rin.r4.m2.y clk vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1174 rin.r8.m7.s clk gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1175 rout.r1.m7.s clk gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1176 a_457_522# rcla.xc3.x0 c3 Gnd CMOSN w=2.16u l=0.18u   ad=0.972p pd=5.22u as=0.5832p ps=2.7u
M1177 rout.r3.m2.y clk rout.r3.m1.y Gnd CMOSN w=0.54u l=0.18u   ad=0.5832p pd=3.24u as=0.6804p ps=3.6u
M1178 a_377_522# gb0 a_353_522# Gnd CMOSN w=1.08u l=0.18u   ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1179 p2 tb2 gnd Gnd CMOSN w=0.45u l=0.18u   ad=0.2025p pd=1.8u as=0.2187p ps=1.44u
M1180 rin.r3.m4.y clk gnd Gnd CMOSN w=1.08u l=0.18u   ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1181 c4 rcla.xc4.a gnd Gnd CMOSN w=1.62u l=0.18u   ad=0.729p pd=4.14u as=0.729p ps=4.14u
M1182 a_801_522# pb1 s1 Gnd CMOSN w=0.9u l=0.18u   ad=0.243p pd=1.44u as=0.243p ps=1.44u
M1183 gnd rsum.s3.d a_945_522# Gnd CMOSN w=0.9u l=0.18u   ad=0.405p pd=2.7u as=0.243p ps=1.44u
M1184 rout.r4.m2.y clk rout.r4.m1.y Gnd CMOSN w=0.54u l=0.18u   ad=0.5832p pd=3.24u as=0.6804p ps=3.6u
M1185 a_433_522# tb1 c3 Gnd CMOSN w=1.62u l=0.18u   ad=0.729p pd=4.14u as=0.4131p ps=2.16u
M1186 a_857_522# c2 gnd Gnd CMOSN w=0.9u l=0.18u   ad=0.243p pd=1.44u as=0.405p ps=2.7u
M1187 rin.r1.m2.y clk vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1188 rout.r3.m2.y clk vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
; ** SOURCE/DRAIN TIED
M1189 gnd clk gnd Gnd CMOSN w=1.08u l=0.18u   ad=0.486p pd=3.06u as=0 ps=0
M1190 a_625_522# rcla.xt30.y rcla.xc4.a Gnd CMOSN w=0.72u l=0.18u   ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1191 rsum.s1.d c1 gnd Gnd CMOSN w=0.36u l=0.18u   ad=0.162p pd=1.62u as=0.162p ps=1.62u
M1192 rout.r0.m7.y rout.r0.m5.y vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1193 a_513_522# gb2 a_497_522# Gnd CMOSN w=1.8u l=0.18u   ad=0.486p pd=2.34u as=0.81p ps=4.5u
M1194 q2 rout.r2.m7.y gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1195 a_673_238# b3 gnd Gnd CMOSN w=0.72u l=0.18u   ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1196 s0 p0 a_713_522# Gnd CMOSN w=0.9u l=0.18u   ad=0.243p pd=1.44u as=0.243p ps=1.44u
M1197 rout.r4.m7.s clk gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1198 a_289_238# b0 gnd Gnd CMOSN w=0.72u l=0.18u   ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1199 c4 rcla.xc4.a vdd_core vdd_core CMOSP w=3.24u l=0.18u   ad=1.458p pd=7.38u as=1.458p ps=7.38u
M1200 b1 rin.r4.m7.y vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1201 rin.r5.m7.y rin.r5.m5.y rin.r5.m7.s Gnd CMOSN w=0.54u l=0.18u   ad=0.5832p pd=3.24u as=0.6804p ps=3.6u
M1202 a2 rin.r5.m7.y vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1203 p3 tb3 a_730_294# vdd_core CMOSP w=1.8u l=0.18u   ad=0.81p pd=4.5u as=0.486p ps=2.34u
M1204 rin.r7.m4.y clk gnd Gnd CMOSN w=1.08u l=0.18u   ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1205 rin.r5.m5.y rin.r5.m2.y rin.r5.m4.y Gnd CMOSN w=1.08u l=0.18u   ad=1.1664p pd=4.32u as=1.3608p ps=4.68u
M1206 c1 rcla.xc3.x0 a_321_458# vdd_core CMOSP w=1.44u l=0.18u   ad=0.648p pd=3.78u as=0.3888p ps=1.98u
M1207 rin.r2.m7.s clk gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1208 rout.r2.m5.y rout.r2.m2.y rout.r2.m4.y Gnd CMOSN w=1.08u l=0.18u   ad=1.1664p pd=4.32u as=1.3608p ps=4.68u
M1209 rout.r4.m4.y clk gnd Gnd CMOSN w=1.08u l=0.18u   ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1210 s1 pb1 a_778_454# vdd_core CMOSP w=1.8u l=0.18u   ad=0.486p pd=2.34u as=0.486p ps=2.34u
M1211 a_922_454# rsum.s3.d s3 vdd_core CMOSP w=1.8u l=0.18u   ad=0.81p pd=4.5u as=0.486p ps=2.34u
M1212 p0 tb0 a_346_294# vdd_core CMOSP w=1.8u l=0.18u   ad=0.81p pd=4.5u as=0.486p ps=2.34u
M1213 gnd b2 tb2 Gnd CMOSN w=0.36u l=0.18u   ad=0.162p pd=1.62u as=97.2f ps=0.9u
M1214 vdd_core c2 a_850_454# vdd_core CMOSP w=1.8u l=0.18u   ad=0.486p pd=2.34u as=0.81p ps=4.5u
M1215 rsum.s3.d c3 vdd_core vdd_core CMOSP w=0.72u l=0.18u   ad=0.324p pd=2.34u as=0.324p ps=2.34u
M1216 vdd_core a1 gb1 vdd_core CMOSP w=0.72u l=0.18u   ad=0.324p pd=2.34u as=0.1944p ps=1.26u
M1217 tb3 b3 a_705_294# vdd_core CMOSP w=1.44u l=0.18u   ad=0.648p pd=3.78u as=0.3888p ps=1.98u
M1218 rin.r5.m2.y clk rin.r5.m1.y Gnd CMOSN w=0.54u l=0.18u   ad=0.5832p pd=3.24u as=0.6804p ps=3.6u
M1219 rin.r0.m7.y rin.r0.m5.y rin.r0.m7.s Gnd CMOSN w=0.54u l=0.18u   ad=0.5832p pd=3.24u as=0.6804p ps=3.6u
M1220 a_385_450# tb0 a_361_450# vdd_core CMOSP w=2.16u l=0.18u   ad=0.5832p pd=2.7u as=0.5508p ps=2.7u
M1221 a_577_442# tb0 vdd_core vdd_core CMOSP w=2.88u l=0.18u   ad=0.7776p pd=3.42u as=1.296p ps=6.66u
M1222 tb0 b0 a_321_294# vdd_core CMOSP w=1.44u l=0.18u   ad=0.648p pd=3.78u as=0.3888p ps=1.98u
M1223 a_602_294# b2 vdd_core vdd_core CMOSP w=1.8u l=0.18u   ad=0.486p pd=2.34u as=0.486p ps=2.34u
M1224 rcla.xg30.y gb2 a_505_434# vdd_core CMOSP w=1.8u l=0.18u   ad=0.6885p pd=3.24u as=0.81p ps=4.5u
M1225 rin.r0.m5.y rin.r0.m2.y rin.r0.m4.y Gnd CMOSN w=1.08u l=0.18u   ad=1.1664p pd=4.32u as=1.3608p ps=4.68u
M1226 pb1 p1 vdd_core vdd_core CMOSP w=3.24u l=0.18u   ad=1.458p pd=7.38u as=1.458p ps=7.38u
M1227 tb1 a1 gnd Gnd CMOSN w=0.36u l=0.18u   ad=97.2f pd=0.9u as=0.162p ps=1.62u
M1228 rin.r8.m7.y rin.r8.m5.y rin.r8.m7.s Gnd CMOSN w=0.54u l=0.18u   ad=0.5832p pd=3.24u as=0.6804p ps=3.6u
M1229 a_706_454# p0 vdd_core vdd_core CMOSP w=1.8u l=0.18u   ad=0.486p pd=2.34u as=0.486p ps=2.34u
M1230 rin.r2.m5.y clk vdd_ff vdd_ff CMOSP w=2.16u l=0.18u ad=0.972p pd=5.22u as=0.972p ps=5.22u
M1231 a1 rin.r3.m7.y gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1232 rout.r1.m7.y rout.r1.m5.y rout.r1.m7.s Gnd CMOSN w=0.54u l=0.18u   ad=0.5832p pd=3.24u as=0.6804p ps=3.6u
M1233 rin.r3.m5.y clk vdd_ff vdd_ff CMOSP w=2.16u l=0.18u ad=0.972p pd=5.22u as=0.972p ps=5.22u
M1234 rin.r8.m5.y rin.r8.m2.y rin.r8.m4.y Gnd CMOSN w=1.08u l=0.18u   ad=1.1664p pd=4.32u as=1.3608p ps=4.68u
M1235 q0 rout.r0.m7.y gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1236 p1 tb1 gnd Gnd CMOSN w=0.45u l=0.18u   ad=0.2025p pd=1.8u as=0.2187p ps=1.44u
M1237 rin.r3.m1.y d3 gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1238 rout.r0.m1.y s0 gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1239 rin.r5.m7.s clk gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1240 rcla.xt30.y tb2 gnd Gnd CMOSN w=0.36u l=0.18u   ad=97.2f pd=0.9u as=97.2f ps=0.9u
M1241 rin.r6.m7.s clk gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1242 rout.r3.m7.y rout.r3.m5.y vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1243 a_497_522# gb3 gnd Gnd CMOSN w=1.8u l=0.18u   ad=0.4455p pd=2.34u as=0.81p ps=4.5u
M1244 a_785_522# c1 gnd Gnd CMOSN w=0.9u l=0.18u   ad=0.243p pd=1.44u as=0.405p ps=2.7u
M1245 pb2 p2 gnd Gnd CMOSN w=1.62u l=0.18u   ad=0.729p pd=4.14u as=0.729p ps=4.14u
M1246 gnd b3 a_737_236# Gnd CMOSN w=0.9u l=0.18u   ad=0.2187p pd=1.44u as=0.243p ps=1.44u
M1247 rin.r0.m5.y clk vdd_ff vdd_ff CMOSP w=2.16u l=0.18u ad=0.972p pd=5.22u as=0.972p ps=5.22u
M1248 rin.r8.m2.y clk rin.r8.m1.y Gnd CMOSN w=0.54u l=0.18u   ad=0.5832p pd=3.24u as=0.6804p ps=3.6u
M1249 rout.r1.m5.y clk vdd_ff vdd_ff CMOSP w=2.16u l=0.18u ad=0.972p pd=5.22u as=0.972p ps=5.22u
M1250 a_537_522# gb0 rcla.xg30.y Gnd CMOSN w=1.8u l=0.18u   ad=0.81p pd=4.5u as=0.486p ps=2.34u
M1251 rsum.s0.d c0 gnd Gnd CMOSN w=0.36u l=0.18u   ad=0.162p pd=1.62u as=0.162p ps=1.62u
M1252 gnd b0 a_353_236# Gnd CMOSN w=0.9u l=0.18u   ad=0.2187p pd=1.44u as=0.243p ps=1.44u
M1253 rin.r6.m7.y rin.r6.m5.y vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1254 q1 rout.r1.m7.y vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1255 rout.r0.m5.y rout.r0.m2.y rout.r0.m4.y Gnd CMOSN w=1.08u l=0.18u   ad=1.1664p pd=4.32u as=1.3608p ps=4.68u
M1256 a_457_522# gb0 a_433_522# Gnd CMOSN w=2.16u l=0.18u   ad=0.5832p pd=2.7u as=0.5832p ps=2.7u
M1257 gnd rsum.s2.d a_873_522# Gnd CMOSN w=0.9u l=0.18u   ad=0.405p pd=2.7u as=0.243p ps=1.44u
M1258 rin.r0.m7.s clk gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1259 rout.r4.m7.y rout.r4.m5.y rout.r4.m7.s Gnd CMOSN w=0.54u l=0.18u   ad=0.5832p pd=3.24u as=0.6804p ps=3.6u
M1260 c2 tb1 a_353_522# Gnd CMOSN w=0.72u l=0.18u   ad=0.324p pd=2.34u as=0.2754p ps=1.62u
M1261 a_513_522# tb2 rcla.xg30.y Gnd CMOSN w=1.35u l=0.18u   ad=0.6075p pd=3.6u as=0.3402p ps=1.89u
M1262 a_609_236# a2 p2 Gnd CMOSN w=0.9u l=0.18u   ad=0.243p pd=1.44u as=0.405p ps=2.7u
M1263 s3 p3 a_929_522# Gnd CMOSN w=0.9u l=0.18u   ad=0.243p pd=1.44u as=0.243p ps=1.44u
M1264 rin.r6.m1.y d6 gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1265 rout.r1.m2.y clk vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1266 a_417_522# gb2 gnd Gnd CMOSN w=2.16u l=0.18u   ad=0.5346p pd=2.7u as=0.972p ps=5.22u
M1267 rin.r1.m5.y clk vdd_ff vdd_ff CMOSP w=2.16u l=0.18u ad=0.972p pd=5.22u as=0.972p ps=5.22u
M1268 c1 tb0 a_313_522# Gnd CMOSN w=0.72u l=0.18u   ad=0.1944p pd=1.26u as=0.1944p ps=1.26u
M1269 rin.r7.m7.y rin.r7.m5.y vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1270 rin.r2.m7.y rin.r2.m5.y rin.r2.m7.s Gnd CMOSN w=0.54u l=0.18u   ad=0.5832p pd=3.24u as=0.6804p ps=3.6u
M1271 vdd_core gb1 c2 vdd_core CMOSP w=0.72u l=0.18u   ad=0.5184p pd=2.7u as=0.324p ps=2.34u
M1272 pb0 p0 vdd_core vdd_core CMOSP w=3.24u l=0.18u   ad=1.458p pd=7.38u as=1.458p ps=7.38u
M1273 rin.r4.m4.y clk gnd Gnd CMOSN w=1.08u l=0.18u   ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1274 a0 rin.r1.m7.y gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1275 rout.r4.m5.y clk vdd_ff vdd_ff CMOSP w=2.16u l=0.18u ad=0.972p pd=5.22u as=0.972p ps=5.22u
M1276 vdd_core a0 gb0 vdd_core CMOSP w=0.72u l=0.18u   ad=0.324p pd=2.34u as=0.1944p ps=1.26u
M1277 tb2 b2 a_577_294# vdd_core CMOSP w=1.44u l=0.18u   ad=0.648p pd=3.78u as=0.3888p ps=1.98u
M1278 rin.r2.m5.y rin.r2.m2.y gnd Gnd CMOSN w=1.08u l=0.18u   ad=1.1664p pd=4.32u as=1.3608p ps=4.68u
M1279 a_433_426# gb0 c3 vdd_core CMOSP w=3.24u l=0.18u   ad=1.1178p pd=4.86u as=0.8262p ps=3.78u
M1280 rsum.s2.d c2 vdd_core vdd_core CMOSP w=0.72u l=0.18u   ad=0.324p pd=2.34u as=0.324p ps=2.34u
M1281 gb1 a1 a_417_238# Gnd CMOSN w=0.72u l=0.18u   ad=0.324p pd=2.34u as=0.1944p ps=1.26u
M1282 rin.r5.m2.y clk vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1283 rin.r1.m1.y d1 gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1284 q4 rout.r4.m7.y vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1285 vdd_core gb0 c1 vdd_core CMOSP w=0.72u l=0.18u   ad=0.3564p pd=1.98u as=0.324p ps=2.34u
M1286 vdd_core c1 a_778_454# vdd_core CMOSP w=1.8u l=0.18u   ad=0.486p pd=2.34u as=0.81p ps=4.5u
M1287 vdd_core a0 a_346_294# vdd_core CMOSP w=1.8u l=0.18u   ad=0.486p pd=2.34u as=0.81p ps=4.5u
M1288 a_474_294# b1 vdd_core vdd_core CMOSP w=1.8u l=0.18u   ad=0.486p pd=2.34u as=0.486p ps=2.34u
M1289 pb3 p3 vdd_core vdd_core CMOSP w=3.24u l=0.18u   ad=1.458p pd=7.38u as=1.458p ps=7.38u
M1290 rin.r6.m2.y clk vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1291 rin.r0.m2.y clk vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1292 a_465_426# tb0 a_433_426# vdd_core CMOSP w=4.32u l=0.18u   ad=1.1664p pd=4.86u as=1.1178p ps=4.86u
M1293 rcla.xc4.a rcla.xg30.y a_618_458# vdd_core CMOSP w=1.44u l=0.18u   ad=0.648p pd=3.78u as=0.3888p ps=1.98u
M1294 gb2 b2 vdd_core vdd_core CMOSP w=0.72u l=0.18u   ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1295 vdd_core a3 gb3 vdd_core CMOSP w=0.72u l=0.18u   ad=0.324p pd=2.34u as=0.1944p ps=1.26u
M1296 rout.r4.m2.y clk vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1297 rout.r2.m1.y s2 gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1298 a_850_454# rsum.s2.d s2 vdd_core CMOSP w=1.8u l=0.18u   ad=0.81p pd=4.5u as=0.486p ps=2.34u
M1299 a_449_294# a1 vdd_core vdd_core CMOSP w=1.44u l=0.18u   ad=0.3888p pd=1.98u as=0.648p ps=3.78u
M1300 vdd_core a3 a_730_294# vdd_core CMOSP w=1.8u l=0.18u   ad=0.486p pd=2.34u as=0.81p ps=4.5u
M1301 q3 rout.r3.m7.y gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1302 a_425_426# tb2 vdd_core vdd_core CMOSP w=4.32u l=0.18u   ad=1.1664p pd=4.86u as=1.0206p ps=4.86u
M1303 rcla.xt30.y tb3 a_593_442# vdd_core CMOSP w=2.88u l=0.18u   ad=1.296p pd=6.66u as=0.7776p ps=3.42u
M1304 a_922_454# p3 vdd_core vdd_core CMOSP w=1.8u l=0.18u   ad=0.486p pd=2.34u as=0.486p ps=2.34u
M1305 vdd_core gb2 c3 vdd_core CMOSP w=1.08u l=0.18u   ad=1.0206p pd=4.86u as=0.486p ps=3.06u
M1306 rin.r6.m7.y rin.r6.m5.y rin.r6.m7.s Gnd CMOSN w=0.54u l=0.18u   ad=0.5832p pd=3.24u as=0.6804p ps=3.6u
M1307 rin.r3.m7.s clk gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1308 rout.r0.m7.s clk gnd Gnd CMOSN w=0.54u l=0.18u   ad=0.243p pd=1.98u as=0.243p ps=1.98u
M1309 rout.r3.m5.y rout.r3.m2.y rout.r3.m4.y Gnd CMOSN w=1.08u l=0.18u   ad=1.1664p pd=4.32u as=1.3608p ps=4.68u
M1310 b2 rin.r6.m7.y vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1311 rout.r1.m7.y rout.r1.m5.y vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1312 c2 tb0 a_377_522# Gnd CMOSN w=1.08u l=0.18u   ad=0.2916p pd=1.62u as=0.2916p ps=1.62u
M1313 a_481_236# a1 p1 Gnd CMOSN w=0.9u l=0.18u   ad=0.243p pd=1.44u as=0.405p ps=2.7u
M1314 a3 rin.r7.m7.y vdd_ff vdd_ff CMOSP w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.486p ps=3.06u
M1315 rcla.xc3.x0 c0 gnd Gnd CMOSN w=1.62u l=0.18u   ad=0.729p pd=4.14u as=0.729p ps=4.14u
M1316 rcla.xt30.y tb0 gnd Gnd CMOSN w=0.36u l=0.18u   ad=97.2f pd=0.9u as=0.162p ps=1.62u
M1317 s2 p2 a_857_522# Gnd CMOSN w=0.9u l=0.18u   ad=0.243p pd=1.44u as=0.243p ps=1.44u
M1318 gnd c0 a_625_522# Gnd CMOSN w=0.72u l=0.18u   ad=0.1782p pd=1.26u as=0.1944p ps=1.26u
M1319 rout.r2.m7.y rout.r2.m5.y rout.r2.m7.s Gnd CMOSN w=0.54u l=0.18u   ad=0.5832p pd=3.24u as=0.6804p ps=3.6u
C0 a_513_434# a_545_434# 0.00113f
C1 a_577_442# c3 0
C2 vdd_core clk 0.02633f
C3 a_585_442# c0 0.00159f
C4 gnd a_481_236# 0
C5 a_425_426# c1 0.00198f
C6 gb3 rcla.xg30.y 0.02308f
C7 rout.r3.m5.y rout.r3.m7.y 0.10467f
C8 rout.r2.m7.s rout.r2.m7.y 0.03557f
C9 b0 tb3 0
C10 a_433_426# c3 0.12433f
C11 a1 rin.r3.m7.y 0.22436f
C12 gb2 a_497_522# 0.00234f
C13 p2 b2 0.01234f
C14 p3 a0 0
C15 a1 a_449_294# 0.003f
C16 a_730_294# vdd_core 0.25929f
C17 clk d5 0.1322f
C18 p1 gnd 0.02801f
C19 a_465_426# tb0 0.00727f
C20 gnd rin.r3.m5.y 0.28876f
C21 gnd a_801_522# 0
C22 rcla.xt30.y a_618_458# 0.01626f
C23 rcla.xg30.y c2 0.00217f
C24 c0 tb0 0.02059f
C25 tb1 a_505_434# 0
C26 gb2 rcla.xg30.y 0.0709f
C27 tb1 c3 0.0759f
C28 gnd a_313_522# 0.31969f
C29 pb1 c3 0.0046f
C30 rin.r5.m7.y gnd 0.25984f
C31 clk rin.r7.m4.y 0.05625f
C32 pb2 b0 0.00101f
C33 gb0 rcla.xg30.y 0.11076f
C34 a_922_454# pb3 0.01392f
C35 p0 c0 0.15152f
C36 gnd rin.r5.m4.y 0.1061f
C37 rout.r4.m2.y rout.r4.m5.y 0.00454f
C38 p2 rsum.s2.d 0.01736f
C39 a_778_454# c1 0.0167f
C40 b1 p2 0.00167f
C41 p1 a1 0.04688f
C42 rin.r6.m2.y clk 0.09549f
C43 rcla.xc4.a c0 0.009f
C44 rout.r3.m7.y q3 0.22895f
C45 rin.r4.m4.y rin.r4.m5.y 0
C46 a_585_442# tb0 0
C47 a_850_454# c3 0.00162f
C48 a_593_442# tb3 0
C49 a_465_426# gb1 0.00191f
C50 a_346_294# vdd_core 0.25929f
C51 rcla.xt30.y c3 0
C52 gnd rin.r3.m7.s 0.10548f
C53 rsum.s0.d s0 0.11623f
C54 p2 tb2 0.11184f
C55 gb1 c0 0.05769f
C56 clk rout.r4.m4.y 0.05625f
C57 gnd gb3 0.00234f
C58 c1 c4 0
C59 a_385_450# c0 0.00159f
C60 a_433_426# rcla.xc3.x0 0.00377f
C61 a_618_458# rcla.xg30.y 0.01054f
C62 rin.r5.m5.y gnd 0.28876f
C63 d8 clk 0.1322f
C64 gnd rout.r1.m7.y 0.25984f
C65 gnd rin.r4.m1.y 0.05315f
C66 p2 vdd_core 0.12613f
C67 a_481_236# b0 0
C68 a3 p3 0.04689f
C69 s2 pb3 0
C70 p0 tb0 0.11184f
C71 gnd c2 0.00259f
C72 gnd rin.r2.m1.y 0.05315f
C73 c0 tb3 0.07092f
C74 s2 a_857_522# 0
C75 rcla.xc3.x0 a_377_522# 0.0017f
C76 gnd rout.r2.m7.y 0.25984f
C77 rout.r1.m1.y rout.r1.m2.y 0
C78 gnd gb2 0.00267f
C79 a_706_454# vdd_core 0.82723f
C80 tb1 rcla.xc3.x0 0.00852f
C81 pb2 pb3 0.03042f
C82 p2 clk 0.00192f
C83 clk rout.r1.m7.s 0.07318f
C84 s2 s1 0
C85 gnd rin.r5.m7.s 0.10548f
C86 p1 b0 0
C87 c1 tb2 0.00237f
C88 gnd gb0 0.00137f
C89 gnd pb0 0.09299f
C90 a_505_434# rcla.xg30.y 0.27171f
C91 b3 tb3 0.24001f
C92 a_513_434# tb2 0.02458f
C93 c3 rcla.xg30.y 0.02339f
C94 d6 rin.r6.m1.y 0.07328f
C95 a_713_522# s0 0
C96 s1 pb2 0
C97 a_425_426# a_433_426# 0.39921f
C98 a_577_294# b2 0.00242f
C99 rin.r7.m5.y rin.r7.m7.s 0.07076f
C100 gb1 tb0 0.17446f
C101 rin.r1.m7.y rin.r1.m7.s 0.03557f
C102 pb2 c0 0.0092f
C103 gnd rout.r1.m5.y 0.2889f
C104 tb1 a_545_434# 0.00631f
C105 gb0 a_321_458# 0
C106 gb1 a_417_522# 0.00267f
C107 c1 vdd_core 0.1952f
C108 gnd rin.r2.m7.s 0.10548f
C109 p0 gb1 0.00495f
C110 a_385_450# tb0 0.00379f
C111 rout.r1.m1.y clk 0.0059f
C112 a_513_434# vdd_core 0.26874f
C113 gnd rout.r3.m5.y 0.28876f
C114 tb1 a_425_426# 0.02224f
C115 c1 clk 0.0046f
C116 clk rin.r0.m2.y 0.10023f
C117 tb0 tb3 0.00404f
C118 rin.r4.m2.y clk 0.09549f
C119 rout.r3.m2.y rout.r3.m5.y 0.00454f
C120 rin.r2.m1.y rin.r2.m2.y 0
C121 rin.r6.m7.y rin.r6.m5.y 0.10467f
C122 gb3 b0 0
C123 p0 tb3 0.0046f
C124 rin.r7.m5.y rin.r7.m7.y 0.10467f
C125 a_353_522# a_377_522# 0.21664f
C126 gb0 a_457_522# 0.00267f
C127 a_353_522# tb1 0.00137f
C128 gnd a_873_522# 0
C129 gnd rin.r7.m2.y 0.13863f
C130 a_778_454# rsum.s1.d 0.01476f
C131 rout.r4.m7.s rout.r4.m5.y 0.07076f
C132 a_577_294# tb2 0
C133 gnd a_737_236# 0
C134 gnd c3 0.00259f
C135 rsum.s0.d gnd 0.0222f
C136 gnd s3 0.06869f
C137 b1 rin.r4.m7.y 0.22436f
C138 p1 s1 0.00444f
C139 rin.r1.m2.y rin.r1.m1.y 0
C140 gb1 tb3 0.00404f
C141 clk d4 0.1322f
C142 gnd rout.r4.m2.y 0.13863f
C143 p0 pb2 0.00891f
C144 gb2 b0 0
C145 a_321_294# b0 0.00242f
C146 s1 a_801_522# 0
C147 a_778_454# pb1 0.0141f
C148 rout.r0.m7.y q0 0.22895f
C149 rout.r2.m7.s rout.r2.m5.y 0.07076f
C150 a_577_294# vdd_core 0
C151 a_513_522# a_537_522# 0.10332f
C152 gnd q3 0.21648f
C153 p1 c0 0.00946f
C154 gb0 b0 0.03897f
C155 rin.r4.m7.s clk 0.07318f
C156 b0 pb0 0.00103f
C157 s2 a_922_454# 0.00171f
C158 clk rin.r7.m1.y 0.00606f
C159 clk rin.r3.m4.y 0.05625f
C160 gnd rin.r5.m1.y 0.05315f
C161 gnd d0 0.07746f
C162 a_545_434# rcla.xg30.y 0.00113f
C163 a_513_522# s0 0.00223f
C164 a_361_450# c0 0.00362f
C165 gnd p3 0.02801f
C166 p1 a2 0.00645f
C167 clk rin.r1.m1.y 0.0059f
C168 vdd_core a0 0.08687f
C169 a3 b2 0.01019f
C170 a_433_426# tb2 0.00407f
C171 gb0 a_289_238# 0
C172 tb1 a_474_294# 0.00963f
C173 rin.r5.m7.y a2 0.22436f
C174 gnd rin.r6.m7.y 0.25984f
C175 a_577_442# vdd_core 0
C176 tb1 b1 0.24283f
C177 a_593_442# c2 0.00119f
C178 b1 pb1 0.00105f
C179 clk a0 0.01207f
C180 gnd a_713_522# 0
C181 gb3 a_673_238# 0
C182 a_513_522# a_497_522# 0.20816f
C183 rin.r4.m7.y clk 0.00429f
C184 a_457_522# c3 0.24797f
C185 c4 s0 0.00549f
C186 rout.r4.m7.y rout.r4.m7.s 0.03557f
C187 rin.r0.m5.y clk 0.10918f
C188 a_433_426# vdd_core 0.2482f
C189 rout.r3.m5.y rout.r3.m4.y 0
C190 gb3 c0 0.05206f
C191 gnd rcla.xc3.x0 0.09299f
C192 tb1 tb2 0.38417f
C193 pb2 tb3 0.00443f
C194 a_705_294# b3 0.00242f
C195 a_850_454# rsum.s2.d 0.01473f
C196 pb1 tb2 0.00448f
C197 a_706_454# c1 0.00278f
C198 rsum.s1.d vdd_core 0.08933f
C199 a_513_522# rcla.xg30.y 0.22019f
C200 gnd rin.r1.m7.s 0.10548f
C201 clk rin.r7.m7.s 0.07318f
C202 p1 p0 0.05888f
C203 b1 a3 0.00988f
C204 gb3 b3 0.03328f
C205 s1 c2 0.02524f
C206 a_361_450# tb0 0.01088f
C207 clk rin.r8.m2.y 0.09549f
C208 a_465_426# c2 0.00117f
C209 b0 a_737_236# 0
C210 gnd q0 0.21648f
C211 gnd a_353_236# 0
C212 a_313_522# tb0 0.00137f
C213 s2 pb2 0.0608f
C214 tb1 vdd_core 0.24184f
C215 a_321_458# rcla.xc3.x0 0.0021f
C216 rout.r1.m7.y q1 0.22895f
C217 a_609_236# b2 0
C218 rin.r1.m7.s rin.r1.m5.y 0.07076f
C219 c0 c2 0.01917f
C220 pb1 vdd_core 0.30891f
C221 rcla.xt30.y tb2 0.04653f
C222 tb2 s0 0
C223 gb0 a_465_426# 0.00159f
C224 gb2 c0 0.05986f
C225 a_513_434# c1 0.00179f
C226 rin.r2.m7.y rin.r2.m7.s 0.03557f
C227 gnd rout.r2.m5.y 0.28876f
C228 clk rout.r4.m5.y 0.10918f
C229 gb0 c0 0.02094f
C230 c0 pb0 0.00903f
C231 tb1 clk 0.00658f
C232 pb1 clk 0.00548f
C233 a_850_454# vdd_core 0.82723f
C234 gnd rin.r7.m5.y 0.28876f
C235 rout.r3.m7.y clk 0.00429f
C236 rcla.xt30.y vdd_core 0.07796f
C237 a2 gb2 0.08789f
C238 vdd_core s0 0.03276f
C239 a_346_294# a0 0.01671f
C240 rin.r1.m7.y clk 0.00429f
C241 rout.r0.m7.s clk 0.07318f
C242 p3 b0 0
C243 a3 vdd_core 0.08687f
C244 a_361_450# gb1 0.00353f
C245 a_585_442# c2 0.00119f
C246 gb3 tb0 0.00443f
C247 clk rin.r7.m7.y 0.00429f
C248 rout.r4.m1.y rout.r4.m2.y 0
C249 b1 a_609_236# 0.00139f
C250 a_457_522# rcla.xc3.x0 0.00267f
C251 a_385_450# a_361_450# 0
C252 clk s0 0.00599f
C253 gb3 p0 0.00443f
C254 a3 clk 0.03542f
C255 gnd a_353_522# 0.31973f
C256 a_593_442# c3 0
C257 p1 tb3 0.0046f
C258 gnd rout.r4.m7.s 0.10548f
C259 rin.r3.m2.y rin.r3.m5.y 0.00454f
C260 a_618_458# c0 0.0185f
C261 rin.r2.m5.y rin.r2.m7.s 0.07076f
C262 tb2 rcla.xg30.y 0.06656f
C263 c2 tb0 0.07896f
C264 p2 a0 0
C265 a_730_294# a3 0.01671f
C266 gb2 tb0 0.00808f
C267 a_321_294# tb0 0
C268 p0 c2 0.00604f
C269 rout.r4.m4.y rout.r4.m5.y 0
C270 s1 a_873_522# 0
C271 pb3 s3 0.0608f
C272 rin.r0.m7.y clk 0.00429f
C273 gnd b2 0.21202f
C274 gb3 gb1 0.0171f
C275 rout.r2.m7.s clk 0.07318f
C276 gb0 tb0 0.68499f
C277 gb2 a_417_522# 0.00267f
C278 p0 gb2 0.01271f
C279 vdd_core rcla.xg30.y 0.12434f
C280 p1 pb2 0.04801f
C281 a_465_426# c3 0.00136f
C282 s1 c3 0
C283 rcla.xc4.a c2 0
C284 p0 pb0 0.22345f
C285 a_729_522# s0 0.00211f
C286 a_505_434# c0 0.00657f
C287 a_353_236# b0 0
C288 clk rout.r4.m7.y 0.00429f
C289 rout.r2.m4.y rout.r2.m5.y 0
C290 c3 c0 0.04414f
C291 gnd rout.r2.m1.y 0.05315f
C292 rout.r0.m7.y clk 0.00429f
C293 a_705_294# tb3 0
C294 rsum.s0.d c0 0.08447f
C295 clk rin.r6.m5.y 0.10918f
C296 gb1 c2 0.02987f
C297 gnd c4 0.17193f
C298 p3 pb3 0.33744f
C299 clk rcla.xg30.y 0.00627f
C300 clk rin.r3.m1.y 0.0059f
C301 gb1 gb2 0.18605f
C302 gb3 tb3 0.1522f
C303 a_385_450# c2 0
C304 gnd rsum.s2.d 0.0222f
C305 tb1 a_433_522# 0.00327f
C306 gb0 gb1 0.16681f
C307 rin.r0.m5.y rin.r0.m2.y 0.00454f
C308 gb1 pb0 0.01047f
C309 a_577_442# c1 0.0012f
C310 gnd b1 0.22343f
C311 rin.r5.m4.y rin.r5.m2.y 0.04116f
C312 rin.r3.m5.y rin.r3.m7.y 0.10467f
C313 clk rin.r0.m7.s 0.07318f
C314 a_585_442# c3 0
C315 gb0 a_385_450# 0.00159f
C316 rout.r0.m4.y clk 0.05625f
C317 gnd a_545_238# 0
C318 rin.r6.m7.y rin.r6.m7.s 0.03557f
C319 a_433_426# c1 0.00177f
C320 pb1 a_706_454# 0
C321 c2 tb3 0.00113f
C322 gnd tb2 0.04351f
C323 a_850_454# p2 0.02397f
C324 p1 a_481_236# 0
C325 rin.r6.m2.y rin.r6.m5.y 0.00454f
C326 b3 p3 0.01805f
C327 rsum.s1.d c1 0.08499f
C328 gb3 pb2 0.0623f
C329 gnd rsum.s3.d 0.0222f
C330 gb2 tb3 0.00873f
C331 gnd rout.r1.m2.y 0.18148f
C332 rout.r0.m5.y clk 0.10918f
C333 gnd rin.r1.m2.y 0.13863f
C334 a1 a_474_294# 0.01671f
C335 a_618_458# rcla.xc4.a 0.11359f
C336 a3 p2 0.00645f
C337 gb0 tb3 0.00404f
C338 d1 rin.r1.m1.y 0.07328f
C339 tb3 pb0 0.0046f
C340 a1 b1 0.55003f
C341 a_505_434# tb0 0.00202f
C342 rin.r1.m5.y rin.r1.m2.y 0.00454f
C343 c3 tb0 0.07485f
C344 gnd vdd_core 0.00309f
C345 tb1 c1 0.00321f
C346 a_706_454# s0 0.24306f
C347 a_465_426# rcla.xc3.x0 0.00211f
C348 rin.r5.m5.y rin.r5.m2.y 0.00454f
C349 c3 a_417_522# 0.06213f
C350 rin.r3.m7.s rin.r3.m7.y 0.03557f
C351 tb1 a_513_434# 0.01455f
C352 rin.r4.m7.y rin.r4.m7.s 0.03557f
C353 p0 c3 0.0046f
C354 rout.r3.m7.s rout.r3.m5.y 0.07076f
C355 pb1 a_513_434# 0
C356 rcla.xc3.x0 c0 0.2186f
C357 rsum.s0.d p0 0.02765f
C358 b0 b2 0
C359 gnd clk 5.8224f
C360 gnd d5 0.07701f
C361 rout.r2.m2.y rout.r2.m5.y 0.00454f
C362 a_321_458# vdd_core 0
C363 c3 rcla.xc4.a 0
C364 pb2 pb0 0.03336f
C365 rin.r1.m5.y clk 0.10918f
C366 rcla.xt30.y c1 0.00251f
C367 c1 s0 0.00699f
C368 rout.r3.m2.y clk 0.09549f
C369 a1 vdd_core 0.08687f
C370 a_922_454# c3 0.01664f
C371 a_505_434# gb1 0.00132f
C372 d3 rin.r3.m1.y 0.07328f
C373 gb1 c3 0.08463f
C374 a_922_454# s3 0.24104f
C375 a_609_236# p2 0
C376 a_545_434# c0 0.00159f
C377 s3 rout.r3.m1.y 0.05471f
C378 gnd rin.r7.m4.y 0.1061f
C379 rin.r3.m7.s rin.r3.m5.y 0.07076f
C380 a1 clk 0.02139f
C381 a_425_426# c0 0.0043f
C382 b1 b0 0.27973f
C383 p1 gb3 0.00431f
C384 gnd rin.r6.m2.y 0.13863f
C385 gnd a_729_522# 0
C386 a_922_454# p3 0.02397f
C387 rout.r4.m1.y c4 0.05471f
C388 a_505_434# tb3 0.01725f
C389 a_545_238# b0 0
C390 rcla.xc3.x0 tb0 0.46512f
C391 c3 tb3 0.00822f
C392 gnd a_945_522# 0
C393 tb2 b0 0
C394 gnd rout.r4.m4.y 0.1061f
C395 s2 a_873_522# 0
C396 p1 c2 0.00605f
C397 pb3 b2 0
C398 clk rin.r2.m2.y 0.10023f
C399 c1 rcla.xg30.y 0.00466f
C400 rin.r5.m5.y rin.r5.m7.y 0.10467f
C401 gnd q2 0.21648f
C402 s2 c3 0.02416f
C403 rin.r5.m5.y rin.r5.m4.y 0
C404 p1 gb2 0.00478f
C405 a_513_434# rcla.xg30.y 0.10361f
C406 gnd d8 0.07701f
C407 s2 s3 0.1376f
C408 a_361_450# c2 0.16513f
C409 rout.r2.m4.y clk 0.05625f
C410 a_778_454# s1 0.24104f
C411 vdd_core b0 0.0887f
C412 b2 a_673_238# 0
C413 a_545_434# tb0 0.0016f
C414 p0 a_353_236# 0
C415 p3 tb3 0.11184f
C416 rout.r2.m2.y rout.r2.m1.y 0
C417 a_602_294# b2 0.02232f
C418 c3 pb2 0.00454f
C419 pb1 a0 0
C420 gnd d3 0.07746f
C421 gb1 rcla.xc3.x0 0.00851f
C422 gb0 a_361_450# 0.01302f
C423 tb1 a_577_442# 0
C424 rin.r1.m7.y a0 0.22436f
C425 clk b0 0.01806f
C426 a_425_426# tb0 0.00209f
C427 gnd rout.r1.m7.s 0.10548f
C428 gb0 a_313_522# 0.00137f
C429 gnd p2 0.02801f
C430 rin.r5.m7.y rin.r5.m7.s 0.03557f
C431 clk rin.r6.m4.y 0.05625f
C432 a_385_450# rcla.xc3.x0 0.00211f
C433 s2 p3 0.00739f
C434 s1 c4 0.00472f
C435 a_593_442# tb2 0.00505f
C436 b3 b2 0.82705f
C437 b1 pb3 0.00104f
C438 tb1 a_433_426# 0.02404f
C439 a2 b2 0.54242f
C440 rout.r0.m2.y clk 0.10023f
C441 clk rout.r3.m4.y 0.05625f
C442 a3 a0 0.00908f
C443 p3 pb2 0.02543f
C444 clk rin.r8.m4.y 0.05625f
C445 d0 rin.r0.m1.y 0.07328f
C446 rsum.s2.d s1 0.02066f
C447 b1 a_673_238# 0.00137f
C448 pb1 rsum.s1.d 0.16861f
C449 a_545_434# gb1 0
C450 rin.r5.m1.y rin.r5.m2.y 0
C451 gb3 c2 0.00448f
C452 rout.r4.m1.y clk 0.0062f
C453 rin.r7.m7.y rin.r7.m7.s 0.03557f
C454 gnd rout.r1.m1.y 0.05315f
C455 gb3 gb2 0.00553f
C456 b1 c0 0.00443f
C457 rout.r0.m1.y clk 0.0059f
C458 pb3 rsum.s3.d 0.1686f
C459 rin.r8.m7.y clk 0.00429f
C460 gb0 gb3 0.04216f
C461 a_425_426# gb1 0.0101f
C462 gnd a_929_522# 0
C463 gb3 pb0 0.00448f
C464 a_602_294# tb2 0.00975f
C465 gnd c1 0.00259f
C466 rin.r6.m2.y rin.r6.m4.y 0.04116f
C467 gnd rin.r0.m2.y 0.13863f
C468 rin.r4.m5.y clk 0.10918f
C469 rin.r5.m5.y rin.r5.m7.s 0.07076f
C470 vdd_core pb3 0.25899f
C471 b1 b3 0
C472 c0 tb2 0.02205f
C473 gnd rin.r4.m2.y 0.13863f
C474 tb1 a_537_522# 0.00234f
C475 a2 b1 0.01001f
C476 rin.r0.m5.y rin.r0.m7.y 0.10467f
C477 gb2 c2 0.00158f
C478 rin.r1.m4.y rin.r1.m2.y 0.04116f
C479 p1 c3 0.0046f
C480 a_346_294# b0 0.02234f
C481 gb0 c2 0.07906f
C482 tb1 rcla.xt30.y 0.01128f
C483 a_433_522# a_457_522# 0.12399f
C484 a_625_522# s0 0
C485 a_321_458# c1 0
C486 c2 pb0 0.00449f
C487 s1 vdd_core 0.03999f
C488 rout.r2.m2.y clk 0.11499f
C489 a_353_522# gb1 0.0017f
C490 rin.r2.m7.y clk 0.00429f
C491 a_602_294# vdd_core 0.25929f
C492 tb1 s0 0
C493 clk pb3 0
C494 a2 tb2 0.01933f
C495 gb0 gb2 0.00809f
C496 gb0 a_321_294# 0
C497 rout.r1.m5.y rout.r1.m7.y 0.10467f
C498 gb2 pb0 0.00437f
C499 vdd_core c0 0.21998f
C500 rin.r6.m7.s clk 0.07318f
C501 gb1 a_513_522# 0.00319f
C502 a_537_522# s0 0.00237f
C503 a_577_442# rcla.xg30.y 0.0016f
C504 rin.r8.m7.s clk 0.07318f
C505 a_585_442# tb2 0
C506 rin.r8.m5.y clk 0.10918f
C507 d6 clk 0.1322f
C508 a3 rin.r7.m7.y 0.22436f
C509 clk rin.r0.m4.y 0.05625f
C510 gnd d4 0.07701f
C511 b3 vdd_core 0.0887f
C512 rin.r1.m4.y clk 0.05625f
C513 rcla.xt30.y s0 0
C514 a2 vdd_core 0.08687f
C515 clk c0 0.01404f
C516 p2 b0 0
C517 rin.r0.m5.y rin.r0.m7.s 0.07076f
C518 gnd rin.r4.m7.s 0.10548f
C519 rcla.xc4.a c4 0.07664f
C520 p0 b1 0.01786f
C521 gnd rin.r7.m1.y 0.05315f
C522 b3 clk 0.04142f
C523 gnd rin.r3.m4.y 0.1061f
C524 a2 clk 0.03147f
C525 tb2 tb0 0.00793f
C526 gnd d1 0.07746f
C527 rout.r4.m7.y rout.r4.m5.y 0.10467f
C528 rin.r2.m5.y clk 0.10918f
C529 gb3 a_505_434# 0.00404f
C530 gb3 c3 0.0046f
C531 tb2 a_417_522# 0.0017f
C532 gnd rin.r1.m1.y 0.05315f
C533 p0 tb2 0.00661f
C534 tb1 rcla.xg30.y 0.06722f
C535 tb3 b2 0.00133f
C536 s0 a_497_522# 0
C537 a_730_294# b3 0.02232f
C538 rout.r0.m7.s rout.r0.m7.y 0.03557f
C539 vdd_core tb0 0.22761f
C540 b1 gb1 0.02617f
C541 a_537_522# rcla.xg30.y 0.20664f
C542 a_505_434# c2 0
C543 gnd a0 0.22116f
C544 c3 c2 0.14792f
C545 gnd a_417_238# 0
C546 rsum.s0.d c2 0
C547 p0 vdd_core 0.16815f
C548 gnd rin.r4.m7.y 0.25984f
C549 a_361_450# rcla.xc3.x0 0.00377f
C550 a_505_434# gb2 0.00712f
C551 rcla.xt30.y rcla.xg30.y 0.01038f
C552 rcla.xg30.y s0 0.00126f
C553 c3 gb2 0.03056f
C554 gb1 tb2 0.01297f
C555 a_313_522# rcla.xc3.x0 0.00137f
C556 clk tb0 0.00796f
C557 gnd rin.r0.m5.y 0.28876f
C558 gb0 a_505_434# 0.00219f
C559 a_922_454# rsum.s3.d 0.01473f
C560 pb2 b2 0
C561 gb0 c3 0.07666f
C562 c3 pb0 0.0046f
C563 vdd_core rcla.xc4.a 0.06451f
C564 rsum.s0.d pb0 0.16809f
C565 p0 clk 0.00652f
C566 s2 rout.r2.m1.y 0.05471f
C567 p2 pb3 0.00908f
C568 b1 tb3 0
C569 gnd rin.r7.m7.s 0.10548f
C570 s2 c4 0.0046f
C571 a_922_454# vdd_core 0.82723f
C572 gnd rin.r8.m2.y 0.13863f
C573 gb1 vdd_core 0.27686f
C574 a1 a0 0.13225f
C575 gnd rsum.s1.d 0.0222f
C576 rout.r0.m7.s rout.r0.m5.y 0.07076f
C577 p2 a_602_294# 0.13425f
C578 p2 s1 0.00739f
C579 rcla.xg30.y a_497_522# 0.05177f
C580 s2 rsum.s2.d 0.09925f
C581 tb2 tb3 0.51378f
C582 d7 clk 0.1322f
C583 p2 c0 0.00935f
C584 gb1 clk 0
C585 clk rout.r3.m1.y 0.0062f
C586 gnd a_377_522# 0.1031f
C587 a_593_442# c1 0.0012f
C588 gnd a_625_522# 0
C589 rsum.s2.d pb2 0.1686f
C590 gnd rout.r4.m5.y 0.28876f
C591 clk rin.r8.m1.y 0.00606f
C592 gnd tb1 0.04351f
C593 rin.r4.m5.y rin.r4.m2.y 0.00454f
C594 gnd pb1 0.09299f
C595 rin.r0.m7.y rin.r0.m7.s 0.03557f
C596 b1 pb2 0.00104f
C597 gnd rout.r3.m7.y 0.25984f
C598 b3 p2 0.01768f
C599 rout.r3.m7.s clk 0.07318f
C600 a_706_454# c0 0.01664f
C601 a2 p2 0.04689f
C602 vdd_core tb3 0.22789f
C603 gnd rout.r0.m7.s 0.10548f
C604 s2 rsum.s3.d 0.02066f
C605 gnd rin.r1.m7.y 0.25984f
C606 gnd a_537_522# 0.1031f
C607 rout.r1.m1.y s1 0.05471f
C608 gnd d2 0.07746f
C609 gnd rin.r7.m7.y 0.25984f
C610 rcla.xc3.x0 c2 0.11236f
C611 a_346_294# tb0 0.00942f
C612 gb3 a_545_434# 0
C613 rin.r1.m7.y rin.r1.m5.y 0.10467f
C614 gnd rcla.xt30.y 0.08266f
C615 gb2 rcla.xc3.x0 0.00404f
C616 gnd s0 0.07386f
C617 a_465_426# c1 0.00117f
C618 clk tb3 0.00646f
C619 rin.r4.m4.y clk 0.05625f
C620 rin.r3.m2.y clk 0.10023f
C621 gnd a3 0.25963f
C622 s2 vdd_core 0.03999f
C623 p0 a_346_294# 0.13425f
C624 p1 a_778_454# 0.02186f
C625 gb0 rcla.xc3.x0 0.15139f
C626 tb1 a1 0.01947f
C627 p1 b2 0.01768f
C628 rin.r0.m4.y rin.r0.m2.y 0.04116f
C629 c1 c0 0.01787f
C630 a_505_434# c3 0
C631 b1 a_449_294# 0.00242f
C632 b0 a0 0.72262f
C633 vdd_core pb2 0.27764f
C634 a_417_238# b0 0
C635 a_513_434# c0 0.0037f
C636 a_730_294# tb3 0.00975f
C637 rout.r0.m5.y rout.r0.m7.y 0.10467f
C638 s2 clk 0.0046f
C639 a_545_434# c2 0.00115f
C640 rin.r4.m5.y rin.r4.m7.s 0.07076f
C641 clk rin.r6.m1.y 0.00606f
C642 gnd rout.r2.m7.s 0.10548f
C643 b1 a_481_236# 0.00166f
C644 gnd rin.r0.m7.y 0.25984f
C645 rout.r2.m7.y rout.r2.m5.y 0.10467f
C646 clk pb2 0
C647 gnd a_497_522# 0.36106f
C648 a_433_522# a_417_522# 0.24429f
C649 gb0 a_545_434# 0.00215f
C650 a1 a3 0.00908f
C651 a_425_426# c2 0.00103f
C652 p0 p2 0.00611f
C653 p3 a_737_236# 0
C654 a_585_442# c1 0.0012f
C655 p3 c3 0.14183f
C656 clk rin.r0.m1.y 0.0059f
C657 p1 a_474_294# 0.13425f
C658 rin.r5.m2.y clk 0.09549f
C659 gnd rout.r4.m7.y 0.25984f
C660 d8 rin.r8.m1.y 0.07328f
C661 p3 s3 0.0049f
C662 p1 b1 0.01234f
C663 vdd_core a_449_294# 0
C664 gnd rout.r0.m7.y 0.25984f
C665 gb0 a_425_426# 0.00394f
C666 gnd rin.r6.m5.y 0.28876f
C667 p0 a_706_454# 0.02186f
C668 rout.r0.m5.y rout.r0.m4.y 0
C669 gnd a_609_236# 0
C670 gnd rcla.xg30.y 0.00105f
C671 rin.r8.m4.y rin.r8.m2.y 0.04116f
C672 a_353_522# c2 0.08257f
C673 gnd rin.r3.m1.y 0.05315f
C674 clk rin.r3.m7.y 0.00429f
C675 a_433_522# gb1 0.00829f
C676 gb3 b2 0
C677 p1 tb2 0.0046f
C678 tb1 b0 0
C679 rin.r4.m5.y rin.r4.m7.y 0.10467f
C680 rin.r6.m2.y rin.r6.m1.y 0
C681 c1 tb0 0.09198f
C682 pb1 b0 0.00101f
C683 gnd rin.r0.m7.s 0.10548f
C684 s2 a_945_522# 0
C685 a_513_434# tb0 0.00385f
C686 gb0 a_353_522# 0.0017f
C687 p0 c1 0.00284f
C688 a_513_522# gb2 0.00796f
C689 c3 rcla.xc3.x0 0.11014f
C690 gnd rout.r0.m4.y 0.1061f
C691 pb3 a0 0
C692 a_778_454# c2 0.00165f
C693 p1 vdd_core 0.16135f
C694 c1 rcla.xc4.a 0.00238f
C695 gnd rout.r0.m5.y 0.28876f
C696 gb2 b2 0.03328f
C697 p2 tb3 0.02795f
C698 a3 b0 0.00912f
C699 a2 a_577_294# 0.003f
C700 a_361_450# vdd_core 0.66194f
C701 gb3 b1 0.00102f
C702 p1 clk 0.00652f
C703 c0 a0 0.0046f
C704 gb1 c1 0.00169f
C705 rout.r0.m2.y s0 0
C706 clk rin.r3.m5.y 0.10918f
C707 a_545_434# c3 0.00115f
C708 rin.r0.m5.y rin.r0.m4.y 0
C709 a_513_434# gb1 0.01721f
C710 c4 c2 0.00103f
C711 s2 p2 0.0049f
C712 rin.r7.m5.y rin.r7.m2.y 0.00454f
C713 a_577_442# c0 0.00159f
C714 a_385_450# c1 0.00116f
C715 gb3 tb2 0.01572f
C716 a2 a0 0.00897f
C717 rsum.s2.d c2 0.08447f
C718 rin.r5.m7.y clk 0.00429f
C719 a_433_426# a_465_426# 0.00136f
C720 rin.r8.m5.y rin.r8.m2.y 0.00454f
C721 a_425_426# c3 0.29237f
C722 p2 pb2 0.28657f
C723 rin.r5.m4.y clk 0.05625f
C724 rout.r0.m1.y s0 0.06167f
C725 a_705_294# vdd_core 0
C726 rsum.s1.d s1 0.09926f
C727 a_433_426# c0 0.00362f
C728 b1 gb2 0.00103f
C729 gnd rout.r3.m2.y 0.13863f
C730 gnd rin.r1.m5.y 0.28876f
C731 c1 tb3 0.00113f
C732 gnd a_785_522# 0
C733 rcla.xt30.y a_593_442# 0
C734 gb3 vdd_core 0.20179f
C735 a_513_434# tb3 0.00819f
C736 a_609_236# b0 0
C737 tb2 c2 0.00236f
C738 rin.r4.m4.y rin.r4.m2.y 0.04116f
C739 rin.r6.m4.y rin.r6.m5.y 0
C740 a_545_238# gb2 0
C741 tb1 a_465_426# 0
C742 rin.r3.m7.s clk 0.07318f
C743 pb1 s1 0.0608f
C744 gb2 tb2 0.29455f
C745 s2 a_929_522# 0
C746 gb0 tb2 0.00793f
C747 gnd a1 0.21865f
C748 tb1 c0 0.0255f
C749 tb2 pb0 0.0046f
C750 gb3 clk 0.00565f
C751 pb1 c0 0.00943f
C752 a0 tb0 0.01933f
C753 d7 rin.r7.m1.y 0.07328f
C754 rout.r4.m7.y q4 0.22895f
C755 vdd_core c2 0.22946f
C756 rin.r5.m5.y clk 0.10918f
C757 a_850_454# s1 0.00171f
C758 b2 a_737_236# 0
C759 rout.r1.m7.y clk 0.00429f
C760 p0 a0 0.0469f
C761 rin.r4.m1.y clk 0.00606f
C762 vdd_core gb2 0.27035f
C763 a_577_442# tb0 0.00567f
C764 a_778_454# c3 0.00161f
C765 a_321_294# vdd_core 0
C766 rin.r0.m1.y rin.r0.m2.y 0
C767 gb0 vdd_core 0.27652f
C768 vdd_core pb0 0.31906f
C769 rcla.xt30.y c0 0.15185f
C770 rin.r2.m1.y clk 0.0059f
C771 clk c2 0.00448f
C772 c0 s0 0
C773 rout.r1.m2.y rout.r1.m5.y 0.00454f
C774 rout.r2.m7.y clk 0.00429f
C775 tb1 a_585_442# 0.00505f
C776 rout.r0.m2.y rout.r0.m4.y 0.04116f
C777 gnd a_457_522# 0.1031f
C778 a_433_426# tb0 0.01392f
C779 clk gb2 0.0031f
C780 gnd rin.r2.m2.y 0.20095f
C781 a_425_426# rcla.xc3.x0 0.00403f
C782 clk rin.r5.m7.s 0.07318f
C783 gb0 clk 0.00104f
C784 a_593_442# rcla.xg30.y 0.0016f
C785 clk pb0 0.0056f
C786 rout.r0.m2.y rout.r0.m5.y 0.00454f
C787 gnd rout.r2.m4.y 0.1061f
C788 rin.r3.m2.y rin.r3.m4.y 0.04116f
C789 b3 a3 0.53509f
C790 c3 c4 0
C791 gb1 a_417_238# 0
C792 a2 a3 0.67885f
C793 c4 s3 0.29199f
C794 p3 b2 0.00217f
C795 tb0 a_377_522# 0.0017f
C796 b1 a_737_236# 0.00139f
C797 rin.r0.m7.y c0 0.22435f
C798 tb1 tb0 0.19314f
C799 rout.r1.m5.y clk 0.10918f
C800 rin.r6.m7.s rin.r6.m5.y 0.07076f
C801 gnd b0 0.22653f
C802 clk rin.r2.m7.s 0.07318f
C803 a_618_458# vdd_core 0.21764f
C804 gnd rin.r6.m4.y 0.1061f
C805 tb1 p0 0.00673f
C806 a_433_426# gb1 0.00865f
C807 p0 pb1 0.00903f
C808 rin.r6.m7.y b2 0.22436f
C809 gnd rout.r0.m2.y 0.13863f
C810 a_505_434# tb2 0.01948f
C811 rin.r8.m1.y rin.r8.m2.y 0
C812 rout.r3.m5.y clk 0.10918f
C813 gnd rout.r3.m4.y 0.1061f
C814 c3 tb2 0.08064f
C815 gnd rin.r8.m4.y 0.1061f
C816 a_625_522# rcla.xc4.a 0
C817 c0 rcla.xg30.y 0.20836f
C818 rcla.xt30.y tb0 0.01109f
C819 c3 rsum.s3.d 0.08447f
C820 p1 c1 0.14429f
C821 s0 tb0 0
C822 gnd q4 0.21648f
C823 rsum.s3.d s3 0.09925f
C824 rout.r3.m2.y rout.r3.m4.y 0.04116f
C825 gnd rout.r4.m1.y 0.05315f
C826 b1 p3 0.00167f
C827 gnd a_289_238# 0
C828 a1 b0 0.00924f
C829 p0 s0 0.01182f
C830 gb3 p2 0.00478f
C831 tb1 gb1 0.50744f
C832 gnd rout.r0.m1.y 0.05315f
C833 a_361_450# c1 0.0018f
C834 rout.r2.m7.y q2 0.22895f
C835 a_505_434# vdd_core 0.23404f
C836 gnd rin.r8.m7.y 0.25984f
C837 vdd_core c3 0.2789f
C838 a_313_522# c1 0.08266f
C839 rsum.s0.d vdd_core 0.08933f
C840 vdd_core s3 0.03024f
C841 clk rin.r7.m2.y 0.09549f
C842 pb2 a0 0
C843 rcla.xt30.y rcla.xc4.a 0.06756f
C844 rout.r1.m7.y rout.r1.m7.s 0.03557f
C845 gnd rin.r4.m5.y 0.28876f
C846 a_585_442# rcla.xg30.y 0.0016f
C847 gb1 a_537_522# 0.00234f
C848 rcla.xc4.a s0 0
C849 p3 rsum.s3.d 0.01736f
C850 c3 clk 0.0046f
C851 rout.r3.m7.s rout.r3.m7.y 0.03557f
C852 p2 c2 0.14183f
C853 clk s3 0.06684f
C854 gb1 s0 0
C855 gnd rout.r2.m2.y 0.13863f
C856 gnd rin.r2.m7.y 0.25984f
C857 tb1 tb3 0.00404f
C858 clk rout.r4.m2.y 0.09549f
C859 gnd pb3 0.09299f
C860 p3 vdd_core 0.09043f
C861 pb1 tb3 0.00798f
C862 rin.r7.m4.y rin.r7.m2.y 0.04116f
C863 gnd a_857_522# 0
C864 gb0 a_433_522# 0.00351f
C865 gnd rin.r6.m7.s 0.10548f
C866 a_706_454# c2 0.0016f
C867 gb3 c1 0.00605f
C868 rcla.xg30.y tb0 0.00686f
C869 rin.r8.m7.s gnd 0.10548f
C870 rin.r5.m1.y clk 0.00606f
C871 gnd a_673_238# 0
C872 rin.r5.m1.y d5 0.07328f
C873 gnd s1 0.0724f
C874 gb3 a_513_434# 0.00395f
C875 gnd rin.r8.m5.y 0.28876f
C876 rcla.xc3.x0 tb2 0.00389f
C877 p3 clk 0.00192f
C878 gnd d6 0.07701f
C879 rin.r3.m4.y rin.r3.m5.y 0
C880 gnd rin.r0.m4.y 0.1061f
C881 gnd rin.r1.m4.y 0.1061f
C882 a_706_454# pb0 0.0137f
C883 gnd c0 0.21233f
C884 rcla.xt30.y tb3 0.0802f
C885 rout.r1.m5.y rout.r1.m7.s 0.07076f
C886 s0 tb3 0
C887 a3 tb3 0.01933f
C888 s1 a_785_522# 0
C889 rin.r4.m1.y rin.r4.m2.y 0
C890 gnd q1 0.21648f
C891 rin.r1.m4.y rin.r1.m5.y 0
C892 c1 c2 0.15683f
C893 rcla.xc4.a rcla.xg30.y 0.09707f
C894 a_730_294# p3 0.13425f
C895 gnd b3 0.2117f
C896 a_513_434# c2 0.00178f
C897 rin.r6.m7.y clk 0.00429f
C898 vdd_core rcla.xc3.x0 0.29013f
C899 s2 a_850_454# 0.24104f
C900 gnd a2 0.21628f
C901 c1 gb2 0.0016f
C902 a_945_522# s3 0
C903 gnd rin.r2.m5.y 0.2889f
C904 a_321_458# c0 0.00159f
C905 a_513_434# gb2 0.0032f
C906 gb0 c1 0.06085f
C907 gb1 rcla.xg30.y 0.06656f
C908 p1 a0 0
C909 c1 pb0 0.00455f
C910 a_850_454# pb2 0.01392f
C911 gb0 a_513_434# 0.00391f
C912 rout.r4.m4.y rout.r4.m2.y 0.04116f
C913 a_497_522# tb3 0.00153f
C914 a1 c0 0.00471f
C915 a_425_426# tb2 0.02021f
C916 tb1 a_449_294# 0
C917 rin.r1.m7.s clk 0.07318f
C918 rin.r4.m1.y d4 0.07328f
C919 a2 a1 0.40549f
C920 rout.r0.m2.y rout.r0.m1.y 0
C921 rout.r2.m4.y rout.r2.m2.y 0.04116f
C922 a_433_522# c3 0.23055f
C923 gnd tb0 0.04351f
C924 rcla.xg30.y tb3 0.05832f
C925 p2 c3 0.00454f
C926 a_425_426# vdd_core 0.27576f
C927 p1 rsum.s1.d 0.02765f
C928 rin.r3.m2.y rin.r3.m1.y 0
C929 gnd a_417_522# 0.36111f
C930 a_618_458# c1 0
C931 rin.r2.m7.y b0 0.22436f
C932 gnd p0 0.02801f
C933 pb3 b0 0.00101f
C934 rout.r2.m5.y clk 0.10918f
C935 a_706_454# c3 0.00161f
C936 b1 b2 0.55374f
C937 rsum.s0.d a_706_454# 0.01475f
C938 a_513_522# tb2 0.00303f
C939 a_321_458# tb0 0.00252f
C940 p1 tb1 0.11184f
C941 b0 a_673_238# 0
C942 p1 pb1 0.22369f
C943 clk rin.r7.m5.y 0.10918f
C944 gnd rcla.xc4.a 0.02285f
C945 rin.r2.m5.y rin.r2.m2.y 0.00454f
C946 p2 p3 0.00926f
C947 tb2 b2 0.24019f
C948 tb1 a_361_450# 0.0183f
C949 c0 b0 0.0046f
C950 gnd d7 0.07701f
C951 gnd gb1 0.0017f
C952 gnd rout.r3.m1.y 0.05315f
C953 gnd rin.r8.m1.y 0.05315f
C954 a_505_434# c1 0.00196f
C955 s3 a_929_522# 0
C956 p0 a1 0.00645f
C957 c1 c3 0.0029f
C958 rin.r8.m5.y rin.r8.m4.y 0
C959 rsum.s0.d c1 0.00132f
C960 a_505_434# a_513_434# 0.33726f
C961 rin.r7.m4.y rin.r7.m5.y 0
C962 p1 s0 0.00688f
C963 a_513_434# c3 0.00179f
C964 b3 b0 0
C965 gnd rout.r3.m7.s 0.10548f
C966 b1 a_474_294# 0.02233f
C967 rout.r3.m2.y rout.r3.m1.y 0
C968 a_778_454# vdd_core 0.82723f
C969 a2 b0 0.009f
C970 clk rout.r4.m7.s 0.07318f
C971 vdd_core b2 0.0887f
C972 a_321_294# a0 0.003f
C973 rin.r8.m7.s rin.r8.m7.y 0.03557f
C974 a_577_442# c2 0.00118f
C975 gb0 a0 0.0879f
C976 rin.r8.m5.y rin.r8.m7.y 0.10467f
C977 a0 pb0 0
C978 a_457_522# tb0 0.00267f
C979 b1 a_545_238# 0
C980 gnd tb3 0.04351f
C981 clk b2 0.03779f
C982 a1 gb1 0.08789f
C983 gnd rin.r3.m2.y 0.13863f
C984 gnd rin.r4.m4.y 0.1061f
C985 b1 tb2 0
C986 a_433_426# c2 0.00203f
C987 tb1 gb3 0.00571f
C988 gb3 pb1 0.049f
C989 vdd_core c4 0.20666f
C990 a_433_426# gb2 0.00362f
C991 rsum.s1.d c2 0
C992 a_593_442# c0 0.00159f
C993 rin.r8.m7.y b3 0.22436f
C994 gb0 a_433_426# 0.01591f
C995 vdd_core a_474_294# 0.25929f
C996 gnd s2 0.07125f
C997 clk rout.r2.m1.y 0.0059f
C998 rsum.s2.d vdd_core 0.08937f
C999 rin.r7.m1.y rin.r7.m2.y 0
C1000 b0 tb0 0.23979f
C1001 a_705_294# a3 0.003f
C1002 gnd rin.r6.m1.y 0.05315f
C1003 b1 vdd_core 0.08868f
C1004 clk c4 0.07168f
C1005 c2 a_377_522# 0.12399f
C1006 s1 a_857_522# 0
C1007 tb1 c2 0.07905f
C1008 gnd pb2 0.09299f
C1009 pb1 c2 0.00462f
C1010 p0 b0 0.0114f
C1011 gb3 a3 0.08789f
C1012 rin.r8.m7.s rin.r8.m5.y 0.07076f
C1013 tb1 gb2 0.11041f
C1014 pb1 gb2 0.08141f
C1015 gb0 a_377_522# 0.0017f
C1016 vdd_core tb2 0.23416f
C1017 gnd rin.r0.m1.y 0.05315f
C1018 b1 clk 0.02727f
C1019 gnd rin.r5.m2.y 0.13863f
C1020 c1 rcla.xc3.x0 0.14428f
C1021 gb0 tb1 0.17243f
C1022 tb1 pb0 0.00472f
C1023 rin.r2.m1.y d2 0.07328f
C1024 a_465_426# c0 0.00159f
C1025 vdd_core rsum.s3.d 0.08937f
C1026 pb1 pb0 0.08608f
C1027 b3 pb3 0.00326f
C1028 a_850_454# c2 0.01664f
C1029 rin.r2.m5.y rin.r2.m7.y 0.10467f
C1030 a_545_238# clk 0.00215f
C1031 rcla.xt30.y c2 0.00309f
C1032 gb0 a_537_522# 0.00234f
C1033 c2 s0 0.00137f
C1034 clk tb2 0.00646f
C1035 gb1 b0 0
C1036 gnd rin.r3.m7.y 0.25984f
C1037 gb3 a_497_522# 0.00234f
C1038 rout.r1.m2.y clk 0.10023f
C1039 a2 a_602_294# 0.01671f
C1040 gb2 s0 0.00113f
C1041 clk rin.r1.m2.y 0.10023f
C1042 gb0 s0 0
C1043 a_545_434# c1 0.0012f
C1044 s0 pb0 0.10058f
.ends

