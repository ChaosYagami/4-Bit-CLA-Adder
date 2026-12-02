* ============================================================================
* gates_test.sp : DC functional check of the gate library (step 2)
*
* The library is not runnable on its own, so this deck instantiates all nine
* gates, drives each input from a parameterised DC source, and walks through
* six vectors using ngspice's control language. Each operating point is printed
* so the outputs can be compared with the truth table in
* Notes/02_Gate_library.md.
*
* Run:  cd Spice/Blocks && ngspice -b gates_test.sp > ../../Logs/Gates_test.log 2>&1
* ============================================================================
.param LAMBDA=0.09u
.include TSMC_180nm.txt
.include gates.sp

.param VA=0 VB=0 VC=0 VD=0 VE=0 VF=0 VG=0
Vdd vdd 0 1.8
Va a 0 DC={VA}
Vb b 0 DC={VB}
Vc c 0 DC={VC}
Vd d 0 DC={VD}
Ve e 0 DC={VE}
Vf f 0 DC={VF}
Vg g 0 DC={VG}

Xi0  a       y_inv   vdd 0 inv
Xi1  a b     y_nand  vdd 0 nand2
Xi2  a b     y_nor2  vdd 0 nor2
Xi3  a b c d y_nor4  vdd 0 nor4
Xi4  a b c   y_aoi21 vdd 0 aoi21
Xi5  a b c d y_aoi22 vdd 0 aoi22
Xi6  a b c   y_oaic2 vdd 0 oaic2
Xi7  a b c d e y_oaic3 vdd 0 oaic3
Xi8  a b c d e f g y_oaic4 vdd 0 oaic4

.control
echo "Vector 1: a b c d e f g = 0 0 0 0 0 0 0"
op
print v(y_inv) v(y_nand) v(y_nor2) v(y_nor4) v(y_aoi21) v(y_aoi22) v(y_oaic2) v(y_oaic3) v(y_oaic4)

alter VA=1.8
alter VB=0
alter VC=0
alter VD=0
alter VE=0
alter VF=0
alter VG=0
echo "Vector 2: 1 0 0 0 0 0 0"
op
print v(y_inv) v(y_nand) v(y_nor2) v(y_nor4) v(y_aoi21) v(y_aoi22) v(y_oaic2) v(y_oaic3) v(y_oaic4)

alter VA=0
alter VB=1
echo "Vector 3: 0 1 0 0 0 0 0"
op
print v(y_inv) v(y_nand) v(y_nor2) v(y_nor4) v(y_aoi21) v(y_aoi22) v(y_oaic2) v(y_oaic3) v(y_oaic4)

alter VA=0
alter VB=0
alter VC=1
echo "Vector 4: 0 0 1 0 0 0 0"
op
print v(y_inv) v(y_nand) v(y_nor2) v(y_nor4) v(y_aoi21) v(y_aoi22) v(y_oaic2) v(y_oaic3) v(y_oaic4)

alter VA=1.8
alter VB=1.8
alter VC=1.8
alter VD=1.8
alter VE=1.8
alter VF=1.8
alter VG=1.8
echo "Vector 5: 1 1 1 1 1 1 1"
op
print v(y_inv) v(y_nand) v(y_nor2) v(y_nor4) v(y_aoi21) v(y_aoi22) v(y_oaic2) v(y_oaic3) v(y_oaic4)

alter VA=1.8
alter VB=0
alter VC=1.8
alter VD=0
alter VE=1.8
alter VF=0
alter VG=1.8
echo "Vector 6: 1 0 1 0 1 0 1"
op
print v(y_inv) v(y_nand) v(y_nor2) v(y_nor4) v(y_aoi21) v(y_aoi22) v(y_oaic2) v(y_oaic3) v(y_oaic4)
.endc
.end
