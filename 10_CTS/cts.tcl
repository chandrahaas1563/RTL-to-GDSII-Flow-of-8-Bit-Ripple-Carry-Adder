set init_top_cell rca
set_global report_timing_format {instance arc net cell slew delay arrival required}

source ./config.tcl   
create_ccopt_clock_tree_spec -file ./ClockTreeSynthesis/${init_top_cell}_ccopt.spec
source ./ClockTreeSynthesis/${init_top_cell}_ccopt.spec
ctd_win -id before_ccopt

set_ccopt_property -delay_corner max_delay -net_type top   target_max_trans 2
set_ccopt_property -delay_corner min_delay -net_type top   target_max_trans 2
set_ccopt_property -delay_corner max_delay -net_type trunk target_max_trans 2
set_ccopt_property -delay_corner min_delay -net_type trunk target_max_trans 2
set_ccopt_property -delay_corner max_delay -net_type leaf  target_max_trans 2
set_ccopt_property -delay_corner min_delay -net_type leaf  target_max_trans 2

set_ccopt_property -skew_group clk/all 	   -delay_corner min_delay target_skew 0.5
set_ccopt_property -delay_corner min_delay target_skew 0.5
set_ccopt_property source_driver pc3d01/CIN -clock_tree clk

set_ccopt_property balance_mode cluster
ccopt_design -cts
ctd_win -id cluster_mode
set_ccopt_property balance_mode trial
ccopt_design -cts
ctd_win -id trial_mode
set_ccopt_property balance_mode full
ccopt_design -cts
ctd_win -id full_mode

report_ccopt_clock_trees -summary -file ./ClockTreeSynthesis/${init_top_cell}_clock_trees.rpt
report_ccopt_skew_groups -summary -file ./ClockTreeSynthesis/${init_top_cell}_skew_group.rpt
reportCongestion -overflow -hotSpot > ./ClockTreeSynthesis/${init_top_cell}_congestion.rpt
saveDesign ./ClockTreeSynthesis/${init_top_cell}_CTS_ccopt.enc

source ./cts_sta.tcl
timeDesign -postCTS > ./ClockTreeSynthesis/${init_top_cell}_postCTS_setup.rpt
timeDesign -postCTS -hold > ./ClockTreeSynthesis/${init_top_cell}_postCTS_hold.rpt
reportGateCount -hinst fifo -level 10 -outfile ./ClockTreeSynthesis/${init_top_cell}_gatecount.rpt
reportCongestion -overflow -hotSpot > ./ClockTreeSynthesis/${init_top_cell}_afterOpt_congestion.rpt

#source ./scripts/drv.tcl

ctd_win -id after_opt
saveDesign ./ClockTreeSynthesis/${init_top_cell}_CTS_FixTiming.enc

saveNetlist -includePowerGround ./ClockTreeSynthesis/top_chip_wrapper_postCTS_withPG.v

saveNetlist ./ClockTreeSynthesis/top_chip_wrapper_postCTS_withoutPG.v

write_sdc ./ClockTreeSynthesis/top_chip_wrapper_postCTS.sdc

write_sdf -version 2.1 -edges noedge -recrem split -setuphold merge_when_paired ./ClockTreeSynthesis/top_chip_wrapper_postCTS.sdf

saveDesign ./ClockTreeSynthesis/${init_top_cell}_CTS.enc

