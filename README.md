# 4-bit CLA and SIMD-Reconfigurable 8-bit Adder

**Chandrahas Nandibhatla — Roll number 2025102044**
EC2.201 VLSI Design, Monsoon 2026, IIIT Hyderabad

GitHub: https://github.com/ChaosYagami/4-Bit-CLA-Adder.git

This is the submission folder. The single answer document is
`Chandrahas_Nandibhatla_2025102044.pdf` (IEEE-format course project report,
8 pages). Everything else is supporting source, technology data, evidence and
figures.

## Folder layout

```
Chandrahas_Nandibhatla_2025102044/
├── Chandrahas_Nandibhatla_2025102044.pdf   <-- final report (submit this)
├── README.md                                <-- this file
├── Tech/       TSMC_180nm.txt (SPICE model card),
│               SCN6M_DEEP.09.tech27 (MAGIC technology)
├── NGSPICE/    model card, gate/block/full decks, testbenches,
│               eval_measurements.ngs (all measurements, NGSPICE only)
│   ├── Top/    extracted post-layout nets (cla4, fig1i, simd8)
│   └── Cells/  extracted post-layout DFF net
├── Magic/      33 .mag layouts: cells, blocks and top-level macros
├── Verilog/    RTL modules and self-checking testbenches
├── Fpga/        Vivado TCL scripts, XDC constraints, board RTL and testbenches
└── Figures/    report figures (PNG/JPG only): waveforms, clean MAGIC
                geometry renders, Vivado RTL schematics, scope and board photos
```

## How to run everything

All commands below are run from this folder. Tools needed: NGSPICE, MAGIC with
the course technology, Icarus Verilog (`iverilog` and `vvp`), and Vivado
2026.2 for the FPGA flow. No Python is needed.

### 1. NGSPICE — all measurements

```bash
cd NGSPICE
ngspice -p < eval_measurements.ngs
```

This one script prints every headline result: the exhaustive 512-vector
functional check, schematic and post-layout CLA delays, ten-cycle SIMD power,
TSPC DFF $t_{cq}$, and the 1.80--0.70 V supply sweep. Each number comes from
an NGSPICE `.meas` statement.

To run a single deck, for example the handout-vector delay:

```bash
cd NGSPICE
ngspice -b cla4_delay.sp
```

Post-layout decks such as `cla4_delay_pex.sp` include the extracted nets from
`NGSPICE/Top/` and `NGSPICE/Cells/`; the model card is `NGSPICE/TSMC_180nm.txt`
(a copy of `Tech/TSMC_180nm.txt`). Library decks (for example `gates.sp`,
`cla4.sp`) and the extracted `*_pex.sp` netlists deliberately do **not** include
the model card themselves: they define subcircuits that are included by a
top-level deck, which loads the model once. Every runnable analysis deck reaches
the model through its include chain; adding the model to the library files too
would define the devices twice.

### 2. MAGIC — open and extract a layout

```bash
magic -d XR -T Tech/SCN6M_DEEP.09.tech27 Magic/Top/cla4.mag
```

Useful commands inside MAGIC: `view fit` to see the whole cell, `expand` to
reveal subcells, `drc check` for design rules, `extract all` followed by
`ext2spice cthresh 0` and `ext2spice format ngspice` to write a SPICE netlist
with parasitics. Other useful cells are `Magic/Top/fig1i.mag` (full registered
adder) and `Magic/Top/simd8.mag` (SIMD adder). All cells are DRC clean and LVS
MATCH.

### 3. Verilog — functional verification

```bash
cd Verilog
iverilog -g2012 -o tb.out tb_cla4.v cla4.v
vvp tb.out
# exhaustive SIMD adder (all 262144 vectors):
iverilog -g2012 -o tb_simd.out tb_simd8.v cla4.v carry_gate.v simd_adder8.v
vvp tb_simd.out
```

Both testbenches compare the DUT against independently computed expected
values and report zero errors.

### 4. FPGA — synthesis, implementation and board programming

From this folder (after the `iverilog` checks above):

```bash
export LD_LIBRARY_PATH=/home/c_haas/Xilinx/2026.2/Vivado/lib/lnx64.o/Rhel/10:$LD_LIBRARY_PATH
vivado -mode batch -source Fpga/scripts/build_fpga.tcl -notrace
```

`build_fpga.tcl` accepts optional arguments: `all` (default), `sim`, `ooc`,
`cla4_top`, `simd8_top`, or `postsim`. It writes its PASS/FAIL summary and
bitstreams under `Fpga/vivado_out/`. With the board connected by USB:

```bash
vivado -mode batch -source Fpga/scripts/program_fpga.tcl -notrace -tclargs cla4_top
vivado -mode batch -source Fpga/scripts/program_fpga.tcl -notrace -tclargs simd8_top
```

The Vivado summary has 13 PASS lines and no FAIL; both bitstreams are
generated with positive setup and hold slack. Configuration is volatile, so
reprogram after power-off.

## Figures

All figures are PNG or JPG. The MAGIC images are clean `plot pnm` geometry
renders produced by MAGIC itself (no window frame or palette). The Vivado RTL
schematics, oscilloscope waveforms and board photographs are named with the
question tags `III1`/`III2`.

## Design choices

Static complementary CMOS is used for the adder, with one complex gate per
carry; the register is the 11-transistor TSPC flip-flop of Rabaey Figure 7.33.
The SIMD adder gates the inter-block carry with an eight-transistor static
cell. The full rationale, sizing tables, comparison tables and results are in
the report.
