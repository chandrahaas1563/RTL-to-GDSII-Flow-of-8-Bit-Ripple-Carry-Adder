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
