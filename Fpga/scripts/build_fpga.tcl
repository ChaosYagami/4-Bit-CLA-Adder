# build_fpga.tcl : one-command Vivado batch flow for the FPGA implementation
#
# Run from any directory, on the laptop with Vivado:
#     vivado -mode batch -source <path>/Fpga/scripts/build_fpga.tcl -notrace
# Optional argument (default "all"):  -tclargs all | sim | ooc | cla4_top | simd8_top | postsim
#   sim   : behavioural simulation of every testbench in Vivado's own simulator (xsim), as a
#           cross-check of the Icarus results
#   ooc   : out-of-context synthesis of the two adder circuits alone (cla4_top, simd8_top):
#           resource use, logic levels and the critical path at 100 MHz, plus RTL schematics
#   cla4_top : synthesis, place, route, reports and bitstream for the registered 4-bit CLA
#   simd8_top : the same for the registered 8-bit SIMD adder
#   postsim : post-synthesis functional simulation of tb_cla4_top and tb_simd8_top on the
#           synthesized netlists (runs last; a failure only adds a FAIL line)
#   all   : sim + ooc + cla4_top + simd8_top + postsim
#
# Needs only the Verilog and Fpga folders, side by side, as in the project.
# Everything to copy back lands in Fpga/vivado_out/ (scratch files go to Fpga/vivado_work/).
# The last thing printed (and saved to vivado_out/BUILD_SUMMARY.txt) is a PASS/FAIL summary.

set PART  xc7s50csga324-1
set HERE  [file dirname [file normalize [info script]]]
set FPGA  [file dirname $HERE]
set ROOT  [file dirname $FPGA]
set OUT   [file join $FPGA vivado_out]
set WORK  [file join $FPGA vivado_work]
file mkdir $OUT
file mkdir [file join $OUT screens]
file mkdir $WORK

set RTL5 [file join $ROOT Verilog]
set TB5  [file join $ROOT Verilog]
set RTL6 [file join $FPGA rtl]
set XDC  [file join $FPGA constraints boolean.xdc]

set ADDER_SRC [list [file join $RTL5 cla4.v] [file join $RTL5 carry_gate.v] \
                    [file join $RTL5 simd_adder8.v] [file join $RTL5 cla4_top.v] \
                    [file join $RTL5 simd8_top.v]]
set BOARD_SRC [concat $ADDER_SRC [list [file join $RTL6 fpga_common.v] \
                    [file join $RTL6 top_part1.v] [file join $RTL6 top_part2.v]]]

set MODE all
if {[llength $argv] > 0} { set MODE [lindex $argv 0] }

set SUMMARY {}
proc note {line} {
    global SUMMARY
    lappend SUMMARY $line
    puts "SUMMARY: $line"
}
proc fresh_project {name} {
    global PART WORK
    catch {close_sim -quiet}
    catch {close_project -quiet}
    create_project -in_memory -part $PART
}

# ------------------------------------------------------------------ behavioural simulation
proc find_logs {dir} {
    set out [glob -nocomplain -types f [file join $dir *.log]]
    foreach sub [glob -nocomplain -types d [file join $dir *]] { set out [concat $out [find_logs $sub]] }
    return $out
}
proc run_sims {} {
    global PART WORK OUT ADDER_SRC BOARD_SRC TB5 FPGA
    set tbs {}
    # top-level module name == file basename for every board-top testbench
    foreach t {tb_cla4 tb_simd8 tb_cla4_wave tb_simd8_wave tb_cla4_top_wave} {
        lappend tbs [list $t [file join $TB5 $t.v] $ADDER_SRC]
    }
    foreach t {tb_top_part1 tb_top_part2} {
        lappend tbs [list $t [file join $FPGA sim $t.v] $BOARD_SRC]
    }
    foreach entry $tbs {
        lassign $entry tb tbfile srcs
        catch {close_sim -quiet}
        catch {close_project -quiet}
        set pdir [file join $WORK xsim_$tb]
        file delete -force $pdir
        create_project -force xsim_$tb $pdir -part $PART
        add_files -norecurse $srcs
        add_files -fileset sim_1 -norecurse $tbfile
        set_property top $tb [get_filesets sim_1]
        set_property top_lib xil_defaultlib [get_filesets sim_1]
        set_property -name {xsim.simulate.runtime} -value {0ns} -objects [get_filesets sim_1]
        set ok 1
        if {[catch {launch_simulation -simset sim_1 -mode behavioral} msg]} {
            puts "launch_simulation failed for $tb: $msg"; set ok 0
        } else {
            run all
            close_sim -quiet
        }
        # copy the simulator log (it holds the testbench's RESULT line). xsim normally writes
        # <project>.sim/sim_1/behav/xsim/simulate.log; search the whole run folder to be safe.
        set res "no RESULT line found (look for it in vivado_out/vivado.log)"
        foreach lf [find_logs $pdir] {
            set fh [open $lf r]
            set found 0
            foreach line [split [read $fh] "\n"] {
                if {[string match "RESULT*" $line]} { set res $line; set found 1 }
            }
            close $fh
            if {$found} { file copy -force $lf [file join $OUT xsim_$tb.log]; break }
        }
        if {$ok && ([string match "* 0 errors*" $res] || [string match "* 0 failures*" $res])} {
            note "PASS xsim $tb: $res"
        } else {
            note "FAIL xsim $tb: $res"
        }
        close_project -quiet
    }
}

# ------------------------------------------------------------------ adder-only synthesis
proc run_ooc {} {
    global OUT ADDER_SRC
    foreach top {cla4_top simd8_top} {
        fresh_project ooc_$top
        read_verilog $ADDER_SRC
        set d [file join $OUT ooc_$top]
        file mkdir $d
        # RTL (elaborated) view, for the schematic figure
        synth_design -rtl -top $top -name rtl_$top
        if {[catch {write_schematic -force -format pdf -orientation landscape [file join $d ${top}_rtl_schematic.pdf]} m]} {
            puts "write_schematic not available in batch here ($m); take the screenshot by hand (checklist)"
        }
        close_design
        synth_design -top $top -part [get_property PART [current_project]] -mode out_of_context
        create_clock -period 10.000 -name clk100 [get_ports clk]
        report_utilization    -file [file join $d utilization.rpt]
        report_utilization -hierarchical -file [file join $d utilization_hier.rpt]
        report_timing_summary -file [file join $d timing_summary.rpt]
        report_timing -max_paths 5 -nworst 1 -path_type full -file [file join $d timing_paths.rpt]
        report_design_analysis -logic_level_distribution -file [file join $d logic_levels.rpt]
        if {[catch {write_schematic -force -format pdf -orientation landscape [file join $d ${top}_synth_schematic.pdf]} m]} {
            puts "write_schematic not available in batch here ($m)"
        }
        write_checkpoint -force [file join $d ${top}_synth.dcp]
        set wns [get_property SLACK [get_timing_paths -max_paths 1 -setup]]
        set luts [llength [get_cells -hierarchical -filter {PRIMITIVE_GROUP == LUT}]]
        set ffs  [llength [get_cells -hierarchical -filter {PRIMITIVE_GROUP == FLOP_LATCH}]]
        if {$wns ne "" && $wns >= 0} { set v PASS } else { set v FAIL }
        note "$v ooc $top: LUTs $luts, flip-flops $ffs, setup WNS $wns ns at 100 MHz (out of context, before place and route)"
        close_design
    }
}

# ------------------------------------------------------------------ full board build
proc run_board {top} {
    global OUT BOARD_SRC XDC
    fresh_project board_$top
    read_verilog $BOARD_SRC
    read_xdc $XDC
    set d [file join $OUT $top]
    file mkdir $d
    synth_design -top $top -part [get_property PART [current_project]]
    write_checkpoint -force [file join $d ${top}_synth.dcp]
    report_utilization -file [file join $d utilization_synth.rpt]
    opt_design
    place_design
    phys_opt_design
    route_design
    write_checkpoint -force [file join $d ${top}_routed.dcp]
    report_timing_summary -max_paths 10 -file [file join $d timing_summary.rpt]
    report_utilization    -file [file join $d utilization.rpt]
    report_utilization -hierarchical -file [file join $d utilization_hier.rpt]
    report_io             -file [file join $d io.rpt]
    report_drc            -file [file join $d drc.rpt]
    report_methodology    -file [file join $d methodology.rpt]
    report_power          -file [file join $d power.rpt]
    report_clock_utilization -file [file join $d clock_utilization.rpt]
    set wns [get_property SLACK [get_timing_paths -max_paths 1 -setup]]
    set whs [get_property SLACK [get_timing_paths -max_paths 1 -hold]]
    set unrouted [llength [get_nets -hierarchical -filter {ROUTE_STATUS == UNROUTED}]]
    set luts [llength [get_cells -hierarchical -filter {PRIMITIVE_GROUP == LUT}]]
    set ffs  [llength [get_cells -hierarchical -filter {PRIMITIVE_GROUP == FLOP_LATCH}]]
    set bit [file join $d $top.bit]
    set bitok 1
    if {[catch {write_bitstream -force $bit} m]} { puts "write_bitstream failed: $m"; set bitok 0 }
    if {$wns ne "" && $wns >= 0 && $whs ne "" && $whs >= 0 && $unrouted == 0 && $bitok && [file exists $bit]} {
        set v PASS
    } else { set v FAIL }
    note "$v $top: setup WNS $wns ns, hold WHS $whs ns (100 MHz), unrouted nets $unrouted, LUTs $luts, flip-flops $ffs, bitstream [expr {$bitok ? [file tail $bit] : {MISSING}}]"
    close_design
}

# ------------------------------------------------------------------ post-synthesis functional simulation
# Re-runs the registered-design testbenches (all 512 / all 262144 input combinations) on the
# SYNTHESIZED netlist (Vivado project flow, xsim post-synthesis functional mode), to show that
# synthesis did not change the behaviour. The exhaustive combinational testbenches look at internal
# nets (dut.c, dut.cin1) that synthesis renames, so they are not used here.
proc run_postsynth {} {
    global PART WORK OUT ADDER_SRC TB5
    foreach pair {{cla4_top tb_cla4_top_wave} {simd8_top tb_simd8_top_wave}} {
        lassign $pair top tb
        catch {close_sim -quiet}
        catch {close_project -quiet}
        set pdir [file join $WORK postsynth_$tb]
        file delete -force $pdir
        set res "no RESULT line found (look in vivado_out/vivado.log)"
        set ok 1
        if {[catch {
            create_project -force postsynth_$tb $pdir -part $PART
            add_files -norecurse $ADDER_SRC
            set_property top $top [current_fileset]
            add_files -fileset sim_1 -norecurse [file join $TB5 ${tb}.v]
            set_property top $tb [get_filesets sim_1]
            set_property top_lib xil_defaultlib [get_filesets sim_1]
            set_property verilog_define {POSTSYNTH=1} [get_filesets sim_1]
            set_property -name {xsim.simulate.runtime} -value {0ns} -objects [get_filesets sim_1]
            launch_runs synth_1 -jobs 2
            wait_on_run synth_1
            if {[get_property PROGRESS [get_runs synth_1]] ne "100%"} { error "synth_1 did not complete" }
            launch_simulation -simset sim_1 -mode post-synthesis -type functional
            run all
            close_sim -quiet
        } msg]} { puts "post-synthesis simulation failed for $tb: $msg"; set ok 0 }
        foreach lf [find_logs $pdir] {
            set fh [open $lf r]
            set found 0
            foreach line [split [read $fh] "\n"] {
                if {[string match "RESULT*" $line]} { set res $line; set found 1 }
            }
            close $fh
            if {$found} { file copy -force $lf [file join $OUT postsynth_$tb.log]; break }
        }
        if {$ok && [string match "* 0 errors*" $res]} {
            note "PASS post-synthesis functional sim $tb: $res"
        } else {
            note "FAIL post-synthesis functional sim $tb: $res"
        }
        catch {close_project -quiet}
    }
}

# ------------------------------------------------------------------ main
note "Vivado [version -short], part $PART, mode $MODE, started [clock format [clock seconds] -format {%Y-%m-%d %H:%M:%S}]"
if {$MODE eq "all" || $MODE eq "sim"}   { run_sims }
if {$MODE eq "all" || $MODE eq "ooc"}   { run_ooc }
if {$MODE eq "all" || $MODE eq "cla4_top"} { run_board top_part1 }
if {$MODE eq "all" || $MODE eq "simd8_top"} { run_board top_part2 }
if {$MODE eq "all" || $MODE eq "postsim"} { if {[catch {run_postsynth} m]} { note "FAIL post-synthesis functional sim: $m" } }

set fh [open [file join $OUT BUILD_SUMMARY.txt] w]
foreach line $SUMMARY { puts $fh $line }
close $fh
puts "\n==================== BUILD SUMMARY ===================="
foreach line $SUMMARY { puts $line }
puts "Saved to [file join $OUT BUILD_SUMMARY.txt]"
puts "======================================================="
