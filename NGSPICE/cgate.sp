* ============================================================================
* cgate.sp : SIMD carry-gating cell (Part II Q2)
*
*   cin1 = cout0 AND NOT(SIMD_MODE)
*
* mode 0 (SIMD_MODE=0): cin1 = cout0, so CLA0 and CLA1 form one 8-bit adder.
* mode 1 (SIMD_MODE=1): cin1 = 0, so the two 4-bit lanes are independent.
*
* Static CMOS: INV(mode) -> NAND2(cout0, modeb) -> INV, 8 transistors.
* The mode inverter is off the carry path because SIMD_MODE is static during
* an addition. Sizing follows the handout load study: NAND2 SC 1.5, output
* inverter SC 3, so the weak carry inverter of CLA0 is buffered by this cell.
* Needs ../Lib/gates.sp included first.
* ============================================================================
.param SC_GM=1 SC_GN=1.5 SC_GI=3

.subckt cgate cout0 simd_mode cin1 vdd gnd
XGM simd_mode modeb vdd gnd inv SC={SC_GM}
XGN cout0 modeb nb  vdd gnd nand2 SC={SC_GN}
XGI nb cin1       vdd gnd inv SC={SC_GI}
.ends cgate
