#----------------------------------------
# JasperGold Version Info
# tool      : JasperGold 2019.09
# platform  : Linux 3.10.0-1160.119.1.el7.x86_64
# version   : 2019.09p002 64 bits
# build date: 2019.11.26 18:17:27 PST
#----------------------------------------
# started Wed Sep 17 23:27:30 IST 2025
# hostname  : nsdcs.iiti.ac.in
# pid       : 12518
# arguments : '-label' 'session_0' '-console' '//127.0.0.1:36441' '-style' 'windows' '-data' 'AQAAADx/////AAAAAAAAA3oBAAAAEABMAE0AUgBFAE0ATwBWAEU=' '-proj' '/opt/chandrahaas/TEST/02_LINT/jgproject/sessionLogs/session_0' '-init' '-hidden' '/opt/chandrahaas/TEST/02_LINT/jgproject/.tmp/.initCmds.tcl' 'script_lint.tcl'
check_superlint -init
#to analyzing all mmodules
analyze -verilog {/opt/chandrahaas/TEST/01_RCA_src/rca.v} ;

#elaborate
elaborate -top {rca} 

#to declare clk with phase and factor
clock clk {clk} 1 1 

#to declare reset active low
reset -expression ~rst



# for enabling only lint
config_rtlds -rule  -enable -category {CONNECTIVITY BLACKBOX NAMING FILEFORMAT CODINGSTYLE SIM_SYNTH SYNTHESIS STRUCTURAL RACES}


#for disabling auto formal check as it is on by default
config_rtlds -rule  -disable -category {AUTO_FORMAL_ARITHMETIC_OVERFLOW AUTO_FORMAL_BUS AUTO_FORMAL_CASE AUTO_FORMAL_DEAD_CODE AUTO_FORMAL_OUT_OF_BOUND_INDEXING} 


# to generate and prove violations
check_superlint -extract -task .
check_superlint -prove -task {.} -bg


#to generate report
check_superlint -report -violation -order category -file rca_lint_report.txt -force -detailed
check_superlint -report -violation -order category -detailed

#to add waiver
#check_superlint -waiver -add -source_file <path> -instance <instance_name> -tag <tag_name> comment {<comment>} -force 

#to export waiver
#check_superlint -waiver -export -<path> 
