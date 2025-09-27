-gui

/opt/chandrahaas/TEST/13_PR_GLS/01_ZERO_DELAY_SIM/rca_postRoute_withoutPG.v
/opt/chandrahaas/TEST/13_PR_GLS/03_SDF_SIM/rca_tb_with_pad.v

-v /opt/pdk/SCLPDK_V3.0_KIT/scl180/stdcell/fs120/4M1IL/verilog/vcs_sim_model/tsl18fs120_scl.v
-v /opt/pdk/SCLPDK_V3.0_KIT/scl180/iopad/cio150/4M1L/verilog/tsl18cio150/zero/pc3c01.v 
-v /opt/pdk/SCLPDK_V3.0_KIT/scl180/iopad/cio150/4M1L/verilog/tsl18cio150/zero/pc3d01.v 
-v /opt/pdk/SCLPDK_V3.0_KIT/scl180/iopad/cio150/4M1L/verilog/tsl18cio150/zero/pc3o05.v

-relax
-sdf_verbose
-timescale 1ns/10ps
-sdfstats stats.txt
-mess
-access +rwc

