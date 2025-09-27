#----------------------------------------
# JasperGold Version Info
# tool      : JasperGold 2019.09
# platform  : Linux 3.10.0-1160.119.1.el7.x86_64
# version   : 2019.09p002 64 bits
# build date: 2019.11.26 18:17:27 PST
#----------------------------------------
# started Wed Sep 17 23:31:35 IST 2025
# hostname  : nsdcs.iiti.ac.in
# pid       : 12973
# arguments : '-label' 'session_0' '-console' '//127.0.0.1:45388' '-style' 'windows' '-data' 'AQAAADx/////AAAAAAAAA3oBAAAAEABMAE0AUgBFAE0ATwBWAEU=' '-proj' '/opt/chandrahaas/TEST/03_CDC_RDC/jgproject/sessionLogs/session_0' '-init' '-hidden' '/opt/chandrahaas/TEST/03_CDC_RDC/jgproject/.tmp/.initCmds.tcl' 'script_cdc.tcl'
clear -all

#to analyzing all modules
analyze -verilog {/opt/chandrahaas/TEST/01_RCA_src/rca.v} ; 


#for elaborating top module
elaborate -top {rca}


#to declare clk with phase and factor
clock clk {clk} 1 1


#to declare reset active low
reset -clear;
reset -expression ~rst


#to set clk for different ports or defining signal configuration
check_cdc -clock_domain -port Sum -clock_signal clk
check_cdc -clock_domain -port Cout -clock_signal clk


#for finding different clock domains
check_cdc -clock_domain -find

#to synchronize asynchronous signal
check_cdc -clock_domain -sync_all_unclocked

#to find CDC Pair
check_cdc -pair -find

#for finding schemes
check_cdc -scheme -find

#to find CDC group
check_cdc -group -find

#to generate protocol checks
check_cdc -protocol_check -generate

#to inject metastability
check_cdc -metastability -inject

#to find reset signals
check_cdc -reset -find

#to prove signal configuration
check_cdc -signal_config -prove

#to prove protocol check
check_cdc -protocol_check -prove

#to export filtered checks
check_cdc -protocol_check -export -file export_file_cdc.txt -force

#to export Metastability checks
check_cdc -metastability -export -dir /opt/chandrahaas/TEST/03_CDC_RDC -force -time_window 1000

#to generate report
check_cdc -report -violation -order category -file rca_cdc_report.txt -force -detailed
check_cdc -report -violation -order category -detailed

#to add waiver
check_cdc -waiver -add -filter [check_cdc -filter -add -regexp -check reconvergence_check] -comment {Empty and Full flags involve synchronized read/write pointers that normally converge into comparators for Empty and Full flag calculation}
check_cdc -waiver -add -filter [check_cdc -filter -add -regexp -check convergence_check] -comment {o_rd_data is assigned asynchronously}
check_cdc -waiver -add -filter [check_cdc -filter -add -regexp -check data_stable] -comment {output of sync_ptr_clx module have NDFF Scheme}

