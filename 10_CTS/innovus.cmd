#######################################################
#                                                     
#  Innovus Command Logging File                     
#  Created on Fri Sep 26 23:36:40 2025                
#                                                     
#######################################################

#@(#)CDS: Innovus v20.14-s095_1 (64bit) 04/19/2021 14:41 (Linux 2.6.32-431.11.2.el6.x86_64)
#@(#)CDS: NanoRoute 20.14-s095_1 NR210411-1939/20_14-UB (database version 18.20.547) {superthreading v2.13}
#@(#)CDS: AAE 20.14-s018 (64bit) 04/19/2021 (Linux 2.6.32-431.11.2.el6.x86_64)
#@(#)CDS: CTE 20.14-s027_1 () Apr 13 2021 21:29:07 ( )
#@(#)CDS: SYNTECH 20.14-s017_1 () Mar 25 2021 13:07:27 ( )
#@(#)CDS: CPE v20.14-s080
#@(#)CDS: IQuantus/TQuantus 20.1.1-s460 (64bit) Fri Mar 5 18:46:16 PST 2021 (Linux 2.6.32-431.11.2.el6.x86_64)

set_global _enable_mmmc_by_default_flow      $CTE::mmmc_default
suppressMessage ENCEXT-2799
win
encMessage warning 0
encMessage debug 0
encMessage info 0
is_common_ui_mode
restoreDesign /opt/chandrahaas/TEST/09_PLACEMENT/Placement/rca_place.enc.dat rca
setDrawView fplan
encMessage warning 1
encMessage debug 0
encMessage info 1
setDrawView place
fit
set init_top_cell rca
set_global report_timing_format {instance arc net cell slew delay arrival required}
set_analysis_view -setup {worst} -hold {best}
setAnalysisMode -analysisType onChipVariation -cppr both
setNanoRouteMode -drouteUseMultiCutViaEffort high
set_ccopt_property buffer_cells {bufbd1 bufbd2 bufbd3 bufbd4 bufbd7 bufbda bufbdf bufbdk}
set_ccopt_property inverter_cells {invbd2 invbd4 invbd7 invbda invbdf invbdk}
setRouteMode -earlyGlobalMaxRouteLayer 4
create_route_type -name leaf_rule -top_preferred_layer 2 -bottom_preferred_layer 1 -preferred_routing_layer_effort high
create_route_type -name trunk_rule -top_preferred_layer 3 -bottom_preferred_layer 2 -preferred_routing_layer_effort high
set_ccopt_property -net_type leaf route_type leaf_rule
set_ccopt_property -net_type trunk route_type trunk_rule
set_ccopt_property -net_type top route_type trunk_rule
set_ccopt_property primary_delay_corner max_delay
set_ccopt_property route_type_autotrim false
create_ccopt_clock_tree_spec -file ./ClockTreeSynthesis/rca_ccopt.spec
get_ccopt_clock_trees
ccopt_check_and_flatten_ilms_no_restore
set_ccopt_property cts_is_sdc_clock_root -pin clk_pad true
create_ccopt_clock_tree -name clk -source clk_pad -no_skew_group
set_ccopt_property clock_period -pin clk_pad 10
create_ccopt_skew_group -name clk/all -sources clk_pad -auto_sinks
set_ccopt_property include_source_latency -skew_group clk/all true
set_ccopt_property extracted_from_clock_name -skew_group clk/all clk
set_ccopt_property extracted_from_constraint_mode_name -skew_group clk/all all
set_ccopt_property extracted_from_delay_corners -skew_group clk/all {max_delay min_delay}
check_ccopt_clock_tree_convergence
get_ccopt_property auto_design_state_for_ilms
ctd_win -id before_ccopt
set_ccopt_property -delay_corner max_delay -net_type top target_max_trans 2
set_ccopt_property -delay_corner min_delay -net_type top target_max_trans 2
set_ccopt_property -delay_corner max_delay -net_type trunk target_max_trans 2
set_ccopt_property -delay_corner min_delay -net_type trunk target_max_trans 2
set_ccopt_property -delay_corner max_delay -net_type leaf target_max_trans 2
set_ccopt_property -delay_corner min_delay -net_type leaf target_max_trans 2
set_ccopt_property -skew_group clk/all -delay_corner min_delay target_skew 0.5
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
report_ccopt_clock_trees -summary -file ./ClockTreeSynthesis/rca_clock_trees.rpt
report_ccopt_skew_groups -summary -file ./ClockTreeSynthesis/rca_skew_group.rpt
reportCongestion -overflow -hotSpot > ./ClockTreeSynthesis/rca_congestion.rpt
saveDesign ./ClockTreeSynthesis/rca_CTS_ccopt.enc
setUsefulSkewMode -maxSkew false -noBoundary false -useCells {dl03d2 buffd1 bufbd2 buffd7 dl01d1 bufbd1 bufbd3 dl01d2 bufbd4 dl02d4 dl04d4 buffd4 bufbdk bufbda buffd3 dl01d4 dl02d1 dl04d2 dl03d4 dl02d2 buffda bufbdf dl03d1 buffd2 bufbd7 dl04d1 inv0d4 invbdf invbd7 inv0d0 invbd2 invbd4 inv0d7 inv0d1 invbdk inv0da invbda inv0d2} -maxAllowedDelay 1 -ecoRoute true -macroOnly false
setOptMode -effort high -powerEffort NONE -leakageToDynamicRatio 1 -reclaimArea true -simplifyNetlist true -swapPin true -restruct true -deleteInst true -downsizeInst true -setupTargetSlack 0.2 -holdTargetSlack 0.2 -maxDensity 0.95 -drcMargin 0.1 -usefulSkew true -usefulSkewPreCTS true -usefulSkewPostRoute true
report_timing -collection -late
report_timing -collection -late
report_timing -collection -late
report_timing -collection -late
report_timing -collection -early
optDesign -postCTS -hold
report_timing -collection -early
report_timing -collection -early
report_timing -collection -early
timeDesign -postCTS > ./ClockTreeSynthesis/rca_postCTS_setup.rpt
timeDesign -postCTS -hold > ./ClockTreeSynthesis/rca_postCTS_hold.rpt
reportGateCount -hinst fifo -level 10 -outfile ./ClockTreeSynthesis/rca_gatecount.rpt
reportCongestion -overflow -hotSpot > ./ClockTreeSynthesis/rca_afterOpt_congestion.rpt
ctd_win -id after_opt
saveDesign ./ClockTreeSynthesis/rca_CTS_FixTiming.enc
saveNetlist -includePowerGround ./ClockTreeSynthesis/top_chip_wrapper_postCTS_withPG.v
saveNetlist ./ClockTreeSynthesis/top_chip_wrapper_postCTS_withoutPG.v
write_sdf -version 2.1 -edges noedge -recrem split -setuphold merge_when_paired ./ClockTreeSynthesis/top_chip_wrapper_postCTS.sdf
saveDesign ./ClockTreeSynthesis/rca_CTS.enc
redirect -quiet {set honorDomain [getAnalysisMode -honorClockDomains]} > /dev/null
timeDesign -postCTS -pathReports -drvReports -slackReports -numPaths 500 -prefix rca_postCTS -outDir timingReports
redirect -quiet {set honorDomain [getAnalysisMode -honorClockDomains]} > /dev/null
timeDesign -postCTS -hold -pathReports -slackReports -numPaths 500 -prefix rca_postCTS -outDir timingReports
saveDesign rca_fp_power_placement_cts.enc
saveNetlist -includePowerGround ./ClockTreeSynthesis/rca_postCTS_withPG.v
saveNetlist ./ClockTreeSynthesis/rca_postCTS_withoutPG.v
saveDesign ./ClockTreeSynthesis/rca_CTS.enc
