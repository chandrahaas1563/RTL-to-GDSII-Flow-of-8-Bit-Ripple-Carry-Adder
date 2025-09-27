REAd IMplementation Information fv/rca -golden fv_map -revised rca_incrementalv
SET PARAllel Option -threads 1,4 -norelease_license
SET COmpare Options -threads 1,4
SET UNDEfined Cell black_box -noascend -both
ADD SEarch Path /opt/pdk/SCLPDK_V3.0_KIT/scl180/stdcell/fs120/4M1IL/liberty/lib_flow_ss ./opt/pdk/SCLPDK_V3.0_KIT/scl180/stdcell/fs120/4M1IL/liberty/lib_flow_ff\
   -library -both
REAd LIbrary -liberty -both /opt/pdk/SCLPDK_V3.0_KIT/scl180/stdcell/fs120/4M1IL/liberty/lib_flow_ss/tsl18fs120_scl_ss.lib\
   /opt/pdk/SCLPDK_V3.0_KIT/scl180/iopad/cio150/4M1L/liberty/tsl18cio150_max.lib
REAd DEsign -verilog95 -golden -lastmod -noelab ./rca_incremental.v
ELAborate DEsign -golden -root rca
REAd DEsign -verilog95 -revised -lastmod -noelab ./rca_postRoute_withoutPG.v
ELAborate DEsign -revised -root rca
REPort DEsign Data
REPort BLack Box
SET FLatten Model -seq_constant
SET FLatten Model -seq_constant_x_to 0
SET FLatten Model -nodff_to_dlat_zero
SET FLatten Model -nodff_to_dlat_feedback
SET FLatten Model -hier_seq_merge
CHEck VErification Information
SET ANalyze Option -auto -report_map
SET SYstem Mode lec
REPort UNmapped Points -summary
REPort UNmapped Points -notmapped
ADD COmpared Points -all
COMpare
REPort COmpare Data -class nonequivalent -class abort -class notcompared
REPort VErification -verbose
REPort STatistics
WRIte VErification Information
REPort VErification Information
REPort IMplementation Information
ANAlyze RESults -logfiles log_files/intermediate2final.lec.log
