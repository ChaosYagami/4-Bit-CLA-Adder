* ============================================================================
* cla.sp : carry lookahead block of the 4-bit CLA
*
* Inputs: gb_i = !g_i and tb_i = !t_i (t_i = a_i + b_i) from pg.sp, plus c0.
* Outputs: true-polarity carries c1, c2, c3 and c4 = cout.
*
* Two-level lookahead, one complex gate per carry:
*   c0b = !c0
*   c1  = g0 + t0.c0                       = oaic2(gb0, tb0, c0b)
*   c2  = g1 + t1.g0 + t1.t0.c0            = oaic3(gb1, tb1, gb0, tb0, c0b)
*   c3  = g2 + t2.g1 + t2.t1.g0 + t2.t1.t0.c0 = oaic4(gb2,tb2,gb1,tb1,gb0,tb0,c0b)
* c4 written the same way would put five transistors in series, so it is split:
*   G30 = g3 + t3.g2 + t3.t2.g1 + t3.t2.t1.g0 = oaic4(gb3,tb3,gb2,tb2,gb1,tb1,gb0)
*   T30 = t3.t2.t1.t0                      = nor4(tb0,tb1,tb2,tb3)
*   c4b = !(T30.c0 + G30)                  = aoi21(T30, c0, G30)
*   c4  = !c4b
* Maximum stack depth is four devices. Needs gates.sp included first.
*
* SC_* are the sizing knobs; all start at 1 and are tuned in the optimisation
* step. SC_C0B matters because c0b drives the innermost input of three gates.
* ============================================================================
.param SC_C0B=3 SC_C1=2/3 SC_C2=2/3 SC_C3=1 SC_G30=5/6 SC_T30=2/3 SC_C4B=2/3 SC_C4=3

.subckt cla gb0 gb1 gb2 gb3 tb0 tb1 tb2 tb3 c0 c1 c2 c3 c4 vdd gnd
XC0B c0 c0b vdd gnd inv SC={SC_C0B}
XC1  gb0 tb0 c0b c1 vdd gnd oaic2 SC={SC_C1}
XC2  gb1 tb1 gb0 tb0 c0b c2 vdd gnd oaic3 SC={SC_C2}
XC3  gb2 tb2 gb1 tb1 gb0 tb0 c0b c3 vdd gnd oaic4 SC={SC_C3}
XG30 gb3 tb3 gb2 tb2 gb1 tb1 gb0 g30 vdd gnd oaic4 SC={SC_G30}
XT30 tb0 tb1 tb2 tb3 t30 vdd gnd nor4 SC={SC_T30}
XC4B t30 c0 g30 c4b vdd gnd aoi21 SC={SC_C4B}
XC4  c4b c4 vdd gnd inv SC={SC_C4}
.ends cla
