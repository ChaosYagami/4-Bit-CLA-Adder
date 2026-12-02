* ============================================================================
* cla4_exhaustive.sp : automatic verification of the 4-bit CLA over all 512 vectors
*
* The expected answer is computed arithmetically, not typed into a table:
*   total = A + B + cin ; expected sum = total mod 16 ; expected cout = floor(total/16)
* Each input bit is extracted from A and B with floor(), applied to a DC source,
* an operating point is solved, and the output voltages are converted back to
* bits. A negative test is obtained by setting `neg` to 1: the expected values
* are inverted, so a working checker must then report every vector as an error.
*
* Run: cd Spice/Blocks && ngspice -b cla4_exhaustive.sp > ../../Logs/cla4_exhaustive.log 2>&1
* ============================================================================
.param LAMBDA=0.09u
.include TSMC_180nm.txt
.include gates.sp
.include pg.sp
.include cla.sp
.include sum.sp
.include cla4.sp

Vdd vdd 0 1.8
Va0 a0 0 DC=0
Va1 a1 0 DC=0
Va2 a2 0 DC=0
Va3 a3 0 DC=0
Vb0 b0 0 DC=0
Vb1 b1 0 DC=0
Vb2 b2 0 DC=0
Vb3 b3 0 DC=0
Vc0 c0 0 DC=0

Xadd a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 vdd 0 cla4

.control
* set neg = 1 to run the negative test (expected values inverted)
let neg = 0
let ia = 0
let ib = 0
let ici = 0
let errors = 0
let nchecked = 0

while ia < 16
  let ib = 0
  while ib < 16
    let ici = 0
    while ici < 2
      let ba0 = ia - 2*floor(ia/2)
      let ba1 = floor(ia/2) - 2*floor(ia/4)
      let ba2 = floor(ia/4) - 2*floor(ia/8)
      let ba3 = floor(ia/8) - 2*floor(ia/16)
      let bb0 = ib - 2*floor(ib/2)
      let bb1 = floor(ib/2) - 2*floor(ib/4)
      let bb2 = floor(ib/4) - 2*floor(ib/8)
      let bb3 = floor(ib/8) - 2*floor(ib/16)

      alter Va0 = ba0*1.8
      alter Va1 = ba1*1.8
      alter Va2 = ba2*1.8
      alter Va3 = ba3*1.8
      alter Vb0 = bb0*1.8
      alter Vb1 = bb1*1.8
      alter Vb2 = bb2*1.8
      alter Vb3 = bb3*1.8
      alter Vc0 = ici*1.8
      op

      let total = ia + ib + ici
      let exps = total - 16*floor(total/16)
      let expc = floor(total/16)
      if (neg <> 0)
        let exps = 15 - exps
        let expc = 1 - expc
      end

      let g0 = floor(v(s0)/1.8 + 0.5)
      let g1 = floor(v(s1)/1.8 + 0.5)
      let g2 = floor(v(s2)/1.8 + 0.5)
      let g3 = floor(v(s3)/1.8 + 0.5)
      let got = g0 + 2*g1 + 4*g2 + 8*g3
      let gotc = floor(v(c4)/1.8 + 0.5)

      if (got <> exps)
        let errors = errors + 1
      end
      if (gotc <> expc)
        let errors = errors + 1
      end
      let nchecked = nchecked + 1
      let ici = ici + 1
    end
    let ib = ib + 1
  end
  let ia = ia + 1
end
echo "RESULT exhaustive: vectors, errors (expect 512, 0):"
print nchecked errors
.endc
.end
