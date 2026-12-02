* ============================================================================
* dff_tspc.sp : positive-edge TSPC flip-flop, 11 transistors
*
* From Rabaey, "Digital Integrated Circuits", section 7.3.3, Figure 7.33.
* Node names follow Notes/09_TSPC_theory.md:
*   Stage 1: D -> M1(A) -> M2 -> X, with M3 precharging X while CLK=0
*   Stage 2: X -> M5 -> Y, with M4 evaluating and M6 precharging Y
*   Stage 3: Y -> M7/M8 discharges Qbar, M9 pulls Qbar up, inverter gives Q
*
* Sizing parameters (in lambda, L = 2 lambda everywhere):
*   WN1, WN2, WP3   stage 1
*   WN4, WN5, WP6   stage 2 (M4/M5 deliberately stronger than minimum)
*   WN7, WN8, WP9   stage 3 (M7/M8 deliberately weaker, Rabaey example 7.5)
*   WNO, WPO        output inverter
* Diffusion as in the class tutorial: AS=AD=5*W*lambda, PS=PD=10*lambda+2*W.
* ============================================================================
.param LAMBDA=0.09u
.param WN1=6 WP3=12 WN2=6
.param WN4=12 WN5=12 WP6=24
.param WN7=6 WN8=6 WP9=12
.param WNO=6 WPO=12

.subckt dff_tspc d clk q vdd gnd

* ---- stage 1: X = NOT D while CLK is high --------------------------------
M1 A   d   gnd gnd CMOSN W={WN1*LAMBDA} L={2*LAMBDA} AS={5*WN1*LAMBDA*LAMBDA} PS={10*LAMBDA+2*WN1*LAMBDA} AD={5*WN1*LAMBDA*LAMBDA} PD={10*LAMBDA+2*WN1*LAMBDA}
M2 X   clk A   gnd CMOSN W={WN2*LAMBDA} L={2*LAMBDA} AS={5*WN2*LAMBDA*LAMBDA} PS={10*LAMBDA+2*WN2*LAMBDA} AD={5*WN2*LAMBDA*LAMBDA} PD={10*LAMBDA+2*WN2*LAMBDA}
M3 X   clk vdd vdd CMOSP W={WP3*LAMBDA} L={2*LAMBDA} AS={5*WP3*LAMBDA*LAMBDA} PS={10*LAMBDA+2*WP3*LAMBDA} AD={5*WP3*LAMBDA*LAMBDA} PD={10*LAMBDA+2*WP3*LAMBDA}

* ---- stage 2: Y = NOT X = D while CLK is high -----------------------------
M4 B   clk gnd gnd CMOSN W={WN4*LAMBDA} L={2*LAMBDA} AS={5*WN4*LAMBDA*LAMBDA} PS={10*LAMBDA+2*WN4*LAMBDA} AD={5*WN4*LAMBDA*LAMBDA} PD={10*LAMBDA+2*WN4*LAMBDA}
M5 Y   X   B   gnd CMOSN W={WN5*LAMBDA} L={2*LAMBDA} AS={5*WN5*LAMBDA*LAMBDA} PS={10*LAMBDA+2*WN5*LAMBDA} AD={5*WN5*LAMBDA*LAMBDA} PD={10*LAMBDA+2*WN5*LAMBDA}
M6 Y   clk vdd vdd CMOSP W={WP6*LAMBDA} L={2*LAMBDA} AS={5*WP6*LAMBDA*LAMBDA} PS={10*LAMBDA+2*WP6*LAMBDA} AD={5*WP6*LAMBDA*LAMBDA} PD={10*LAMBDA+2*WP6*LAMBDA}

* ---- stage 3: Qbar holds while CLK=0, follows Y while CLK=1 --------------
M7 B2  Y   Qbar gnd CMOSN W={WN7*LAMBDA} L={2*LAMBDA} AS={5*WN7*LAMBDA*LAMBDA} PS={10*LAMBDA+2*WN7*LAMBDA} AD={5*WN7*LAMBDA*LAMBDA} PD={10*LAMBDA+2*WN7*LAMBDA}
M8 B2  clk gnd gnd CMOSN W={WN8*LAMBDA} L={2*LAMBDA} AS={5*WN8*LAMBDA*LAMBDA} PS={10*LAMBDA+2*WN8*LAMBDA} AD={5*WN8*LAMBDA*LAMBDA} PD={10*LAMBDA+2*WN8*LAMBDA}
M9 Qbar Y   vdd vdd CMOSP W={WP9*LAMBDA} L={2*LAMBDA} AS={5*WP9*LAMBDA*LAMBDA} PS={10*LAMBDA+2*WP9*LAMBDA} AD={5*WP9*LAMBDA*LAMBDA} PD={10*LAMBDA+2*WP9*LAMBDA}

* ---- output inverter: Q = NOT Qbar, full swing ---------------------------
M10p q Qbar vdd vdd CMOSP W={WPO*LAMBDA} L={2*LAMBDA} AS={5*WPO*LAMBDA*LAMBDA} PS={10*LAMBDA+2*WPO*LAMBDA} AD={5*WPO*LAMBDA*LAMBDA} PD={10*LAMBDA+2*WPO*LAMBDA}
M10n q Qbar gnd gnd CMOSN W={WNO*LAMBDA} L={2*LAMBDA} AS={5*WNO*LAMBDA*LAMBDA} PS={10*LAMBDA+2*WNO*LAMBDA} AD={5*WNO*LAMBDA*LAMBDA} PD={10*LAMBDA+2*WNO*LAMBDA}

.ends dff_tspc
