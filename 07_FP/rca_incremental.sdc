# ####################################################################

#  Created by Genus(TM) Synthesis Solution 20.11-s111_1 on Wed Sep 17 23:36:00 IST 2025

# ####################################################################

set sdc_version 2.0

set_units -capacitance 1000fF
set_units -time 1000ps

# Set the current design
current_design rca

create_clock -name "clk" -period 10.0 -waveform {0.0 5.0} [get_ports clk_pad]
set_clock_gating_check -setup 0.0 
set_wire_load_mode "enclosed"
set_dont_use true [get_lib_cells tsl18fs120_scl_ss/slbhb2]
set_dont_use true [get_lib_cells tsl18fs120_scl_ss/slbhb1]
set_dont_use true [get_lib_cells tsl18fs120_scl_ss/slbhb4]
