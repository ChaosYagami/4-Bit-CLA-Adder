# program_fpga.tcl : load a bitstream onto the Boolean board over USB
#     vivado -mode batch -source <path>/Fpga/scripts/program_fpga.tcl -notrace -tclargs cla4_top
#     vivado -mode batch -source <path>/Fpga/scripts/program_fpga.tcl -notrace -tclargs simd8_top
# Board connected by USB and switched on. Loads into the FPGA's configuration memory only
# (lost at power-off; just run it again).
set which [expr {[llength $argv] > 0 ? [lindex $argv 0] : "cla4_top"}]
switch -- $which {
    cla4_top  { set target top_part1 }
    simd8_top { set target top_part2 }
    default   { puts "ERROR: use -tclargs cla4_top or simd8_top"; exit 1 }
}
set FPGA [file dirname [file dirname [file normalize [info script]]]]
set bit  [file join $FPGA vivado_out $target $target.bit]
if {![file exists $bit]} { puts "ERROR: $bit not found; run build_fpga.tcl first"; exit 1 }
open_hw_manager
connect_hw_server
open_hw_target
set dev [lindex [get_hw_devices xc7s50*] 0]
if {$dev eq ""} { puts "ERROR: no XC7S50 found on the USB cable"; exit 1 }
current_hw_device $dev
set_property PROGRAM.FILE $bit $dev
program_hw_devices $dev
puts "PROGRAMMED [file tail $bit] into $dev"
close_hw_target
disconnect_hw_server
close_hw_manager
