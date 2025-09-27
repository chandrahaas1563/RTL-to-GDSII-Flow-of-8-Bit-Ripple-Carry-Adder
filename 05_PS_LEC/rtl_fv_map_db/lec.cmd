REAd IMplementation Information fv/rca -revised fv_map
SET PARAllel Option -threads 1,4 -norelease_license
SET COmpare Options -threads 1,4
SET UNDEfined Cell black_box -noascend -both
ADD SEarch Path /opt/pdk/SCLPDK_V3.0_KIT/scl180/stdcell/fs120/4M1IL/liberty/lib_flow_ss ./opt/pdk/SCLPDK_V3.0_KIT/scl180/stdcell/fs120/4M1IL/liberty/lib_flow_ff\
   -library -both
REAd LIbrary -liberty -both /opt/pdk/SCLPDK_V3.0_KIT/scl180/stdcell/fs120/4M1IL/liberty/lib_flow_ss/tsl18fs120_scl_ss.lib\
   /opt/pdk/SCLPDK_V3.0_KIT/scl180/iopad/cio150/4M1L/liberty/tsl18cio150_max.lib
SET UNDRiven Signal 0 -golden
SET NAming Style genus -golden
SET NAming Rule %s[%d] -instance_array -golden
SET NAming Rule %s_reg -register -golden
SET NAming Rule %L.%s %L[%d].%s %s -instance -golden
SET NAming Rule %L.%s %L[%d].%s %s -variable -golden
SET NAming Rule -ungroup_separator _ -golden
SET HDl Options -const_port_extend
SET HDl Options -VERILOG_INCLUDE_DIR sep:src:cwd
DELete SEarch Path -all -design -golden
ADD SEarch Path /opt/chandrahaas/TEST/04_SYNTHESIS -design -golden
REAd DEsign -define SYNTHESIS -merge bbox -golden -lastmod -noelab -verilog2k /opt/chandrahaas/TEST/04_SYNTHESIS/rca.v
ELAborate DEsign -golden -root rca -rootonly
REAd DEsign -verilog95 -revised -lastmod -noelab fv/rca/fv_map.v.gz
ELAborate DEsign -revised -root rca
UNIQuify -all -nolib -golden
REPort DEsign Data
REPort BLack Box
SET FLatten Model -seq_constant
SET FLatten Model -seq_constant_x_to 0
SET FLatten Model -nodff_to_dlat_zero
SET FLatten Model -nodff_to_dlat_feedback
SET FLatten Model -hier_seq_merge
SET FLatten Model -balanced_modeling
CHEck VErification Information
SET ANalyze Option -auto -report_map
SET SYstem Mode lec
ANAlyze DAtapath -module -verbose
ANAlyze DAtapath -flowgraph -verbose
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
ANAlyze RESults -logfiles log_files/rtl2intermediate.lec.log
