#######################################################
#                                                     
#  Innovus Command Logging File                     
#  Created on Fri Sep 26 23:17:16 2025                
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
set init_gnd_net {VSS_CORE VSSO_CORE}
set init_lef_file {FloorPlanning/rca_fp_filler.enc.dat/libs/lef/scl18fs120_std.lef FloorPlanning/rca_fp_filler.enc.dat/libs/lef/scl18fs120_tech.lef FloorPlanning/rca_fp_filler.enc.dat/libs/lef/tsl18cio150_4lm.lef}
set init_design_settop 0
set init_verilog FloorPlanning/rca_fp_filler.enc.dat/rca.v.bin
set init_mmmc_file rca.view
set init_io_file rca.io
set init_pwr_net {VDD_CORE VDDO_CORE}
init_design
set init_gnd_net {VSS_CORE VSSO_CORE}
set init_lef_file {FloorPlanning/rca_fp_filler.enc.dat/libs/lef/scl18fs120_tech.lef FloorPlanning/rca_fp_filler.enc.dat/libs/lef/scl18fs120_std.lef FloorPlanning/rca_fp_filler.enc.dat/libs/lef/tsl18cio150_4lm.lef}
set init_design_settop 0
set init_verilog FloorPlanning/rca_fp_filler.enc.dat/rca.v.bin
set init_mmmc_file rca.view
set init_io_file rca.io
set init_pwr_net {VDD_CORE VDDO_CORE}
init_design
