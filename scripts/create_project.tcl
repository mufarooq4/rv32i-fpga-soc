# Rebuilds the Vivado project from the files in this repo, so the
# generated project folder never needs to be committed.
#
# From the repo root:
#   vivado -mode batch -source scripts/create_project.tcl
# Then open vivado/rv32i_soc.xpr in the Vivado GUI.
#
# Nexys A7-100T part shown. For the A7-50T use: xc7a50ticsg324-1L

set part     xc7a100tcsg324-1
set proj_dir vivado
set top      fpga_top

create_project rv32i_soc $proj_dir -part $part -force

set rtl [glob -nocomplain rtl/*/*.v]
set mem [glob -nocomplain sw/*.mem]
set xdc [glob -nocomplain constraints/*.xdc]
set tbs [glob -nocomplain tb/*.v]

if {[llength $rtl]} { add_files $rtl }
if {[llength $mem]} { add_files $mem }
if {[llength $xdc]} { add_files -fileset constrs_1 $xdc }
if {[llength $tbs]} { add_files -fileset sim_1 $tbs }

set_property top $top [current_fileset]
update_compile_order -fileset sources_1
