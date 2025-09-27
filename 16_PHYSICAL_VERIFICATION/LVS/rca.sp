* SPICE NETLIST
***************************************

.SUBCKT subil_presistorpower 1 2
** N=3 EP=2 IP=0 FDC=1
R0 1 2 8253.06 L=1.46e-05 W=2.1e-06 $[RW] $X=-20 $Y=10560 $D=66
.ENDS
***************************************
.SUBCKT subil_pngatering_ESD22
** N=2 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT subil_pngatebuff_ESD22 2 3 4
** N=4 EP=3 IP=0 FDC=1
M0 2 3 4 2 N L=2.5e-07 W=3e-05 $X=26020 $Y=5400 $D=13
.ENDS
***************************************
.SUBCKT subil_pngate2buff_ESD22 2 3 4
** N=4 EP=3 IP=8 FDC=2
X0 2 3 4 subil_pngatebuff_ESD22 $T=0 6220 1 0 $X=16000 $Y=-2070
X1 2 3 4 subil_pngatebuff_ESD22 $T=0 2640 0 0 $X=16000 $Y=1430
.ENDS
***************************************
.SUBCKT ICV_1 2 3 4
** N=4 EP=3 IP=8 FDC=4
X0 2 3 4 subil_pngate2buff_ESD22 $T=0 -9440 0 0 $X=16000 $Y=-11510
X1 2 3 4 subil_pngate2buff_ESD22 $T=0 0 0 0 $X=16000 $Y=-2070
.ENDS
***************************************
.SUBCKT subil_iorulepower
** N=2 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT subil_4via_ESD
** N=2 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT subil_pv0icon_ESD
** N=5 EP=0 IP=12 FDC=0
.ENDS
***************************************
.SUBCKT subil_psegment
** N=2 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT subil_via1array
** N=2 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT subil_via2array
** N=2 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT subil_cornerarray
** N=2 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT subil_pad
** N=3 EP=0 IP=18 FDC=0
.ENDS
***************************************
.SUBCKT subil_ppgatebuffpower_0di_ESD22 1 2 3
** N=5 EP=3 IP=0 FDC=1
M0 2 3 1 2 P L=2.5e-07 W=4e-05 $X=9010 $Y=4310 $D=25
.ENDS
***************************************
.SUBCKT subil_ppgate2buffpower_0di_ESD22 1 2 3
** N=5 EP=3 IP=10 FDC=2
X0 1 2 3 subil_ppgatebuffpower_0di_ESD22 $T=0 3020 1 0 $X=3710 $Y=-4550
X1 1 2 3 subil_ppgatebuffpower_0di_ESD22 $T=0 -560 0 0 $X=3710 $Y=-1860
.ENDS
***************************************
.SUBCKT subil_ppbuffpower_0di_ESD22 1 2 3
** N=5 EP=3 IP=30 FDC=12
X0 2 1 3 subil_ppgate2buffpower_0di_ESD22 $T=0 1030 0 0 $X=3710 $Y=-3520
X1 2 1 3 subil_ppgate2buffpower_0di_ESD22 $T=0 8290 0 0 $X=3710 $Y=3740
X2 2 1 3 subil_ppgate2buffpower_0di_ESD22 $T=0 15550 0 0 $X=3710 $Y=11000
X3 2 1 3 subil_ppgate2buffpower_0di_ESD22 $T=0 22810 0 0 $X=3710 $Y=18260
X4 2 1 3 subil_ppgate2buffpower_0di_ESD22 $T=0 30070 0 0 $X=3710 $Y=25520
X5 2 1 3 subil_ppgate2buffpower_0di_ESD22 $T=0 37330 0 0 $X=3710 $Y=32780
.ENDS
***************************************
.SUBCKT subil_pdiodepower
** N=3 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT subil_powerbase_1 1 2 3 4
** N=9 EP=4 IP=6 FDC=19
D0 4 3 P3 AREA=1.331e-11 PJ=2.862e-05 $X=14620 $Y=11030 $D=84
D1 4 3 P3 AREA=1.331e-11 PJ=2.862e-05 $X=17420 $Y=11030 $D=84
D2 4 3 P3 AREA=1.331e-11 PJ=2.862e-05 $X=20220 $Y=11030 $D=84
D3 4 3 P3 AREA=1.331e-11 PJ=2.862e-05 $X=23020 $Y=11030 $D=84
D4 4 3 P3 AREA=1.331e-11 PJ=2.862e-05 $X=25820 $Y=11030 $D=84
D5 4 3 P3 AREA=1.331e-11 PJ=2.862e-05 $X=28620 $Y=11030 $D=84
D6 4 3 P3 AREA=1.331e-11 PJ=2.862e-05 $X=31420 $Y=11030 $D=84
D7 4 3 P3 AREA=1.331e-11 PJ=2.862e-05 $X=34220 $Y=11030 $D=84
D8 4 3 P3 AREA=1.331e-11 PJ=2.862e-05 $X=37020 $Y=11030 $D=84
D9 3 4 P3 AREA=1.331e-11 PJ=2.862e-05 $X=43960 $Y=11030 $D=84
D10 3 4 P3 AREA=1.331e-11 PJ=2.862e-05 $X=46760 $Y=11030 $D=84
D11 3 4 P3 AREA=1.331e-11 PJ=2.862e-05 $X=49560 $Y=11030 $D=84
D12 3 4 P3 AREA=1.331e-11 PJ=2.862e-05 $X=52360 $Y=11030 $D=84
D13 3 4 P3 AREA=1.331e-11 PJ=2.862e-05 $X=55160 $Y=11030 $D=84
D14 3 4 P3 AREA=1.331e-11 PJ=2.862e-05 $X=57960 $Y=11030 $D=84
D15 3 4 P3 AREA=1.331e-11 PJ=2.862e-05 $X=60760 $Y=11030 $D=84
D16 3 4 P3 AREA=1.331e-11 PJ=2.862e-05 $X=63560 $Y=11030 $D=84
D17 3 4 P3 AREA=1.331e-11 PJ=2.862e-05 $X=66360 $Y=11030 $D=84
C18 1 2 L=1.513e-05 W=1.513e-05 $[CH] $X=51860 $Y=41355 $D=97
.ENDS
***************************************
.SUBCKT pv0i VSSO VSS VDD
** N=9 EP=3 IP=55 FDC=47
*.CALIBRE ISOLATED NETS: VDDO
X0 VDD 5 subil_presistorpower $T=3010 196210 0 0 $X=2810 $Y=205700
X1 5 7 subil_presistorpower $T=3010 216270 0 0 $X=2810 $Y=225760
X2 6 8 subil_presistorpower $T=60150 196210 0 0 $X=59950 $Y=205700
X3 8 VSS subil_presistorpower $T=60150 216270 0 0 $X=59950 $Y=225760
X6 VSS 6 VDD subil_pngate2buff_ESD22 $T=13340 151690 1 270 $X=2410 $Y=87580
X7 VSS 6 VDD subil_pngate2buff_ESD22 $T=60540 151690 1 270 $X=49610 $Y=87580
X8 VSS 6 VDD ICV_1 $T=22780 151690 1 270 $X=11850 $Y=87580
X9 VSS 6 VDD ICV_1 $T=41660 151690 1 270 $X=30730 $Y=87580
X13 VDD VSS 7 subil_ppbuffpower_0di_ESD22 $T=3500 203800 0 0 $X=-60 $Y=196810
X14 VDD 6 VSS VSSO subil_powerbase_1 $T=-8490 129540 0 0 $X=-325 $Y=129540
.ENDS
***************************************
.SUBCKT subil_pngatering22
** N=4 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT subil_pvdicon_ESD
** N=5 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT subil_pngatebuff_ESD122 2 3 4
** N=5 EP=3 IP=0 FDC=1
M0 2 3 4 2 N L=2.5e-07 W=3e-05 $X=26020 $Y=5400 $D=13
.ENDS
***************************************
.SUBCKT subil_pngate2buff_ESD122 2 3 4
** N=5 EP=3 IP=10 FDC=2
X0 2 3 4 subil_pngatebuff_ESD122 $T=0 6220 1 0 $X=16000 $Y=-2070
X1 2 3 4 subil_pngatebuff_ESD122 $T=0 2640 0 0 $X=16000 $Y=1080
.ENDS
***************************************
.SUBCKT subil_powerbasecon_ESD 1 2 3 4
** N=10 EP=4 IP=12 FDC=4
X0 3 9 subil_presistorpower $T=1110 -9670 0 0 $X=910 $Y=-180
X1 9 2 subil_presistorpower $T=1110 10390 0 0 $X=910 $Y=19880
X2 1 10 subil_presistorpower $T=56330 -9550 0 0 $X=56130 $Y=-60
X3 10 4 subil_presistorpower $T=56330 10510 0 0 $X=56130 $Y=20000
.ENDS
***************************************
.SUBCKT pvdi VSSO VSS VDD
** N=7 EP=3 IP=69 FDC=47
*.CALIBRE ISOLATED NETS: VDDO
X2 VDD VSS 5 subil_ppbuffpower_0di_ESD22 $T=3500 203800 0 0 $X=-60 $Y=196810
X3 VDD 6 VSS VSSO subil_powerbase_1 $T=-8490 129540 0 0 $X=-325 $Y=129540
X7 VSSO 6 VDD subil_pngate2buff_ESD122 $T=13340 151690 1 270 $X=2410 $Y=87580
X8 VSSO 6 VDD subil_pngate2buff_ESD122 $T=22780 151690 1 270 $X=11850 $Y=87580
X9 VSSO 6 VDD subil_pngate2buff_ESD122 $T=32220 151690 1 270 $X=21290 $Y=87580
X10 VSSO 6 VDD subil_pngate2buff_ESD122 $T=41660 151690 1 270 $X=30730 $Y=87580
X11 VSSO 6 VDD subil_pngate2buff_ESD122 $T=51100 151690 1 270 $X=40170 $Y=87580
X12 VSSO 6 VDD subil_pngate2buff_ESD122 $T=60540 151690 1 270 $X=49610 $Y=87580
X13 6 5 VDD VSS subil_powerbasecon_ESD $T=3330 205880 0 0 $X=4240 $Y=126110
.ENDS
***************************************
.SUBCKT pfeed00010
** N=5 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT pfeed00040
** N=5 EP=0 IP=20 FDC=0
.ENDS
***************************************
.SUBCKT pfeed00120
** N=5 EP=0 IP=60 FDC=0
.ENDS
***************************************
.SUBCKT pfeed00540
** N=5 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT pfeed01000
** N=5 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT pfeed02000
** N=5 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT pfeed30000
** N=5 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT pfeed10000
** N=5 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT ICV_2
** N=5 EP=0 IP=15 FDC=0
.ENDS
***************************************
.SUBCKT subil_pngatering
** N=4 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT subil_pngatebuff_ESD 1 2 3
** N=4 EP=3 IP=0 FDC=1
M0 2 3 1 2 NH L=4e-07 W=3e-05 $X=26020 $Y=5250 $D=9
.ENDS
***************************************
.SUBCKT subil_pngate2buff_ESD 1 2 3
** N=4 EP=3 IP=8 FDC=2
X0 1 2 3 subil_pngatebuff_ESD $T=0 6220 1 0 $X=16000 $Y=-2070
X1 1 2 3 subil_pngatebuff_ESD $T=0 2640 0 0 $X=16000 $Y=1330
.ENDS
***************************************
.SUBCKT ICV_3 1 2 3
** N=4 EP=3 IP=8 FDC=4
X0 1 2 3 subil_pngate2buff_ESD $T=0 -9440 0 0 $X=16000 $Y=-11510
X1 1 2 3 subil_pngate2buff_ESD $T=0 0 0 0 $X=16000 $Y=-2070
.ENDS
***************************************
.SUBCKT subil_pv0acon_ESD
** N=4 EP=0 IP=12 FDC=0
.ENDS
***************************************
.SUBCKT subil_ppgatebuffpower 2 3 4
** N=6 EP=3 IP=0 FDC=1
M0 2 3 4 2 PH L=4e-07 W=4e-05 $X=9010 $Y=4110 $D=28
.ENDS
***************************************
.SUBCKT subil_ppgate2buffpower 2 3 4
** N=6 EP=3 IP=12 FDC=2
X0 2 3 4 subil_ppgatebuffpower $T=0 3020 1 0 $X=-3870 $Y=-4910
X1 2 3 4 subil_ppgatebuffpower $T=0 -560 0 0 $X=-3870 $Y=-1870
.ENDS
***************************************
.SUBCKT subil_ppbuffpower 1 3 4
** N=6 EP=3 IP=36 FDC=12
X0 1 3 4 subil_ppgate2buffpower $T=0 1030 0 0 $X=-3870 $Y=-3880
X1 1 3 4 subil_ppgate2buffpower $T=0 8290 0 0 $X=-3870 $Y=3380
X2 1 3 4 subil_ppgate2buffpower $T=0 15550 0 0 $X=-3870 $Y=10640
X3 1 3 4 subil_ppgate2buffpower $T=0 22810 0 0 $X=-3870 $Y=17900
X4 1 3 4 subil_ppgate2buffpower $T=0 30070 0 0 $X=-3870 $Y=25160
X5 1 3 4 subil_ppgate2buffpower $T=0 37330 0 0 $X=-3870 $Y=32420
.ENDS
***************************************
.SUBCKT pv0a VSSO VSS VDDO
** N=8 EP=3 IP=59 FDC=47
*.CALIBRE ISOLATED NETS: VDD
X0 VDDO 5 subil_presistorpower $T=3010 196210 0 0 $X=2810 $Y=205700
X1 5 7 subil_presistorpower $T=3010 216270 0 0 $X=2810 $Y=225760
X2 6 8 subil_presistorpower $T=60150 196210 0 0 $X=59950 $Y=205700
X3 8 VSSO subil_presistorpower $T=60150 216270 0 0 $X=59950 $Y=225760
X6 VDDO 6 VSS VSSO subil_powerbase_1 $T=-8490 129540 0 0 $X=-325 $Y=129540
X9 VDDO VSSO 6 subil_pngate2buff_ESD $T=13340 151690 1 270 $X=2410 $Y=87580
X10 VDDO VSSO 6 subil_pngate2buff_ESD $T=60540 151690 1 270 $X=49610 $Y=87580
X11 VDDO VSSO 6 ICV_3 $T=22780 151690 1 270 $X=11850 $Y=87580
X12 VDDO VSSO 6 ICV_3 $T=41660 151690 1 270 $X=30730 $Y=87580
X14 VDDO 7 VSSO subil_ppbuffpower $T=3500 203800 0 0 $X=-370 $Y=196810
.ENDS
***************************************
.SUBCKT subil_pngatebuff_ESD1 1 2 3
** N=4 EP=3 IP=0 FDC=1
M0 2 3 1 2 NH L=4e-07 W=3e-05 $X=26020 $Y=5250 $D=9
.ENDS
***************************************
.SUBCKT subil_pngate2buff_ESD1 1 2 3
** N=4 EP=3 IP=8 FDC=2
X0 1 2 3 subil_pngatebuff_ESD1 $T=0 6220 1 0 $X=16000 $Y=-2070
X1 1 2 3 subil_pngatebuff_ESD1 $T=0 2640 0 0 $X=16000 $Y=1080
.ENDS
***************************************
.SUBCKT subil_pvdacon_ESD
** N=4 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT pvda VSSO VSS VDDO
** N=7 EP=3 IP=63 FDC=47
*.CALIBRE ISOLATED NETS: VDD
X2 VDDO 5 VSS VSSO subil_powerbase_1 $T=-8490 129540 0 0 $X=-325 $Y=129540
X3 5 6 VDDO VSSO subil_powerbasecon_ESD $T=3330 205880 0 0 $X=4240 $Y=126110
X6 VDDO 6 VSSO subil_ppbuffpower $T=3500 203800 0 0 $X=-370 $Y=196810
X7 VDDO VSSO 5 subil_pngate2buff_ESD1 $T=13340 151690 1 270 $X=2410 $Y=87580
X8 VDDO VSSO 5 subil_pngate2buff_ESD1 $T=22780 151690 1 270 $X=11850 $Y=87580
X9 VDDO VSSO 5 subil_pngate2buff_ESD1 $T=32220 151690 1 270 $X=21290 $Y=87580
X10 VDDO VSSO 5 subil_pngate2buff_ESD1 $T=41660 151690 1 270 $X=30730 $Y=87580
X11 VDDO VSSO 5 subil_pngate2buff_ESD1 $T=51100 151690 1 270 $X=40170 $Y=87580
X12 VDDO VSSO 5 subil_pngate2buff_ESD1 $T=60540 151690 1 270 $X=49610 $Y=87580
.ENDS
***************************************
.SUBCKT subil_preside
** N=4 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT M2_M1_CDNS_7589162611121
** N=1 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT M3_M2_CDNS_7589162611123
** N=1 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT M3_M2_CDNS_7589162611122
** N=1 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT rpmpoly2t$$44660780 1 2
** N=3 EP=2 IP=0 FDC=1
R0 1 2 1180.05 L=6.455e-06 W=2e-06 $[RD] $X=0 $Y=540 $D=52
.ENDS
***************************************
.SUBCKT subil_vddring
** N=2 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT subil_podrive05 1 2 4 6 7 8 9 10 11
** N=19 EP=9 IP=20 FDC=32
M0 10 6 8 2 NH L=3.6e-07 W=1.5e-05 $X=23800 $Y=3965 $D=9
M1 8 14 10 2 NH L=3.6e-07 W=1e-06 $X=25690 $Y=6645 $D=9
M2 10 4 14 2 NH L=3.6e-07 W=1e-05 $X=25800 $Y=9415 $D=9
M3 10 14 1 2 NH L=3.6e-07 W=1e-05 $X=27700 $Y=10110 $D=9
M4 4 13 10 2 NH L=3.6e-07 W=1.5e-05 $X=31270 $Y=4530 $D=9
M5 10 13 4 2 NH L=3.6e-07 W=1.5e-05 $X=32450 $Y=4530 $D=9
M6 4 15 7 2 NH L=3.6e-07 W=1e-05 $X=35820 $Y=9400 $D=9
M7 7 15 4 2 NH L=3.6e-07 W=1e-05 $X=37000 $Y=9400 $D=9
M8 4 15 7 2 NH L=3.6e-07 W=1e-05 $X=38180 $Y=9400 $D=9
M9 17 18 9 2 NH L=3.6e-07 W=5e-06 $X=46220 $Y=5700 $D=9
M10 10 6 17 2 NH L=3.6e-07 W=1e-05 $X=46270 $Y=9480 $D=9
M11 17 6 10 2 NH L=3.6e-07 W=1e-05 $X=47450 $Y=9480 $D=9
M12 10 18 13 2 NH L=3.6e-07 W=1e-05 $X=49970 $Y=9530 $D=9
M13 13 18 10 2 NH L=3.6e-07 W=1e-05 $X=51150 $Y=9530 $D=9
M14 2 6 18 2 N L=1.8e-07 W=5e-06 $X=59410 $Y=11640 $D=13
M15 19 6 9 9 PH L=3.6e-07 W=1.5e-05 $X=22940 $Y=42795 $D=28
M16 8 14 19 9 PH L=3.6e-07 W=1.5e-05 $X=23760 $Y=42795 $D=28
M17 9 4 14 9 PH L=3.6e-07 W=7e-06 $X=25820 $Y=51295 $D=28
M18 8 14 1 9 PH L=3.6e-07 W=5e-06 $X=27700 $Y=50070 $D=28
M19 7 13 9 9 PH L=3.6e-07 W=2e-05 $X=30430 $Y=38440 $D=28
M20 9 13 7 9 PH L=3.6e-07 W=2e-05 $X=31610 $Y=38440 $D=28
M21 7 13 9 9 PH L=3.6e-07 W=2e-05 $X=32790 $Y=38440 $D=28
M22 4 16 7 9 PH L=3.6e-07 W=1e-05 $X=35820 $Y=48370 $D=28
M23 7 16 4 9 PH L=3.6e-07 W=1e-05 $X=37000 $Y=48370 $D=28
M24 4 16 7 9 PH L=3.6e-07 W=1e-05 $X=38180 $Y=48370 $D=28
M25 9 13 17 9 PH L=3.6e-07 W=7.2e-06 $X=45390 $Y=37110 $D=28
M26 13 17 9 9 PH L=3.6e-07 W=7.2e-06 $X=46570 $Y=37110 $D=28
M27 18 6 11 11 P L=1.8e-07 W=5e-06 $X=72980 $Y=50100 $D=25
M28 11 6 18 11 P L=1.8e-07 W=5e-06 $X=73720 $Y=50100 $D=25
D29 2 6 DN AREA=2.5e-13 PJ=2e-06 $X=60885 $Y=10080 $D=79
X36 15 9 rpmpoly2t$$44660780 $T=35265 7260 0 270 $X=35085 $Y=5040
X37 16 10 rpmpoly2t$$44660780 $T=38180 46125 0 180 $X=35960 $Y=38410
.ENDS
***************************************
.SUBCKT subil_pngatebuff 2 3 4
** N=5 EP=3 IP=0 FDC=1
M0 2 3 4 2 NH L=5e-07 W=3e-05 $X=26020 $Y=5150 $D=9
.ENDS
***************************************
.SUBCKT subil_pngate2buff 2 3 4 5
** N=6 EP=4 IP=10 FDC=2
X0 2 3 4 subil_pngatebuff $T=0 6220 1 0 $X=16000 $Y=-2070
X1 2 5 4 subil_pngatebuff $T=0 2640 0 0 $X=16000 $Y=1080
.ENDS
***************************************
.SUBCKT M3_M2_CDNS_7589162611126
** N=2 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT subil_pnbuff 1 3 4 5 6 7
** N=8 EP=6 IP=52 FDC=12
X2 1 3 7 4 subil_pngate2buff $T=28580 125970 1 270 $X=17650 $Y=61860
X3 1 3 7 3 subil_pngate2buff $T=38020 125970 1 270 $X=27090 $Y=61860
X4 1 5 7 3 subil_pngate2buff $T=47460 125970 1 270 $X=36530 $Y=61860
X5 1 5 7 5 subil_pngate2buff $T=56900 125970 1 270 $X=45970 $Y=61860
X6 1 6 7 5 subil_pngate2buff $T=66340 125970 1 270 $X=55410 $Y=61860
X7 1 4 7 6 subil_pngate2buff $T=75780 125970 1 270 $X=64850 $Y=61860
.ENDS
***************************************
.SUBCKT subil_ppgatebuff 2 3 4
** N=4 EP=3 IP=0 FDC=1
M0 2 3 4 2 PH L=4e-07 W=5.2e-05 $X=10090 $Y=4110 $D=28
.ENDS
***************************************
.SUBCKT subil_ppgate2buff 2 3 4
** N=4 EP=3 IP=8 FDC=2
X0 2 3 4 subil_ppgatebuff $T=1480 3020 1 0 $X=4750 $Y=-4550
X1 2 3 4 subil_ppgatebuff $T=1480 -560 0 0 $X=4750 $Y=-1860
.ENDS
***************************************
.SUBCKT subil_ppbuff 1 2 3 4
** N=5 EP=4 IP=16 FDC=12
M0 4 1 3 3 PH L=4e-07 W=5.2e-05 $X=10500 $Y=-460 $D=28
M1 3 1 4 3 PH L=4e-07 W=5.2e-05 $X=10500 $Y=4580 $D=28
M2 4 2 3 3 PH L=4e-07 W=5.2e-05 $X=10500 $Y=35840 $D=28
M3 3 2 4 3 PH L=4e-07 W=5.2e-05 $X=10500 $Y=40880 $D=28
X4 3 2 4 subil_ppgate2buff $T=-1070 8290 0 0 $X=3680 $Y=3740
X5 3 2 4 subil_ppgate2buff $T=-1070 15550 0 0 $X=3680 $Y=11000
X6 3 2 4 subil_ppgate2buff $T=-1070 22810 0 0 $X=3680 $Y=18260
X7 3 2 4 subil_ppgate2buff $T=-1070 30070 0 0 $X=3680 $Y=25520
.ENDS
***************************************
.SUBCKT subil_iorule
** N=2 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT subil_ppolyres 1 2
** N=3 EP=2 IP=0 FDC=1
R0 2 1 302.279 L=2.5e-06 W=4e-06 $[RE] $X=140 $Y=5120 $D=57
.ENDS
***************************************
.SUBCKT subil_nwellres 1 2
** N=3 EP=2 IP=0 FDC=1
R0 1 2 4891.48 L=8.65e-06 W=2.1e-06 $[RW] $X=2060 $Y=720 $D=66
.ENDS
***************************************
.SUBCKT pc3o05 VSSO VSS VDD VDDO PAD I
** N=14 EP=6 IP=41 FDC=60
X1 12 VSS 13 I 9 14 VDDO VSSO VDD subil_podrive05 $T=-15430 134970 0 0 $X=-920 $Y=92510
X2 VSSO 13 11 14 12 PAD subil_pnbuff $T=-15240 25720 0 0 $X=-870 $Y=87580
X3 8 9 VDDO PAD subil_ppbuff $T=-4000 203800 0 0 $X=-350 $Y=196990
X5 10 7 subil_ppolyres $T=18050 135660 0 270 $X=21620 $Y=131300
X6 PAD 10 subil_ppolyres $T=34865 135670 0 270 $X=38435 $Y=131310
X7 VSSO 11 subil_nwellres $T=51175 154185 0 270 $X=51715 $Y=142555
X8 8 VDDO subil_nwellres $T=60035 154235 0 270 $X=60575 $Y=142605
.ENDS
***************************************
.SUBCKT M2_M1_S_CDNS_758916261111
** N=2 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT subil_midconer2
** N=5 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT pfrelr
** N=5 EP=0 IP=10 FDC=0
*.CALIBRE ISOLATED NETS: VDDO VDD VSSO VSS
.ENDS
***************************************
.SUBCKT ICV_4
** N=5 EP=0 IP=10 FDC=0
.ENDS
***************************************
.SUBCKT ML_M3_LD_CDNS_758916261115
** N=2 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT ML_M3_LD_CDNS_7589162611111
** N=2 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT M3_M2_LD_CDNS_7589162611110
** N=2 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT M2_M1_LD_CDNS_758916261119
** N=2 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT ICV_5
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_6
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ML_M3_LD_CDNS_758916261118
** N=2 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT M2_M1_LD_CDNS_7589162611112
** N=1 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT ICV_7
** N=5 EP=0 IP=25 FDC=0
.ENDS
***************************************
.SUBCKT M3_M2_LD_CDNS_7589162611115
** N=2 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT M2_M1_LD_CDNS_7589162611114
** N=2 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT ML_M3_LD_CDNS_7589162611116
** N=2 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT ICV_8
** N=2 EP=0 IP=6 FDC=0
.ENDS
***************************************
.SUBCKT feedth
** N=2 EP=0 IP=0 FDC=0
*.CALIBRE ISOLATED NETS: VSS VDD
.ENDS
***************************************
.SUBCKT ICV_9
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_10
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_11
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT M3_M2_S_CDNS_758916261112
** N=2 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT ICV_12
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_13
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT feedth3
** N=2 EP=0 IP=0 FDC=0
*.CALIBRE ISOLATED NETS: VSS VDD
.ENDS
***************************************
.SUBCKT buffd1 I VSS VDD Z
** N=5 EP=4 IP=0 FDC=4
M0 VSS I 5 VSS N L=1.8e-07 W=5.1e-07 $X=750 $Y=1450 $D=13
M1 Z 5 VSS VSS N L=1.86399e-07 W=1.13627e-06 $X=1410 $Y=1420 $D=13
M2 VDD I 5 VDD P L=1.8e-07 W=5.7e-07 $X=750 $Y=3040 $D=25
M3 Z 5 VDD VDD P L=1.84599e-07 W=1.48213e-06 $X=1420 $Y=3040 $D=25
.ENDS
***************************************
.SUBCKT ICV_14
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_15 1 2 3 4
** N=4 EP=4 IP=6 FDC=4
X1 3 1 2 4 buffd1 $T=1120 0 0 0 $X=830 $Y=-220
.ENDS
***************************************
.SUBCKT feedth9
** N=2 EP=0 IP=0 FDC=0
*.CALIBRE ISOLATED NETS: VSS VDD
.ENDS
***************************************
.SUBCKT ICV_16
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_17
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_18
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_19
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_20
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_21
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_22 1 2 3 4
** N=4 EP=4 IP=6 FDC=4
X0 1 2 3 4 buffd1 $T=0 0 0 0 $X=-290 $Y=-220
.ENDS
***************************************
.SUBCKT ICV_23
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_24
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_25
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_26
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_27
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_28
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_29
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_30
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_31
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_32
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_33
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_34
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_35
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_36
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_37
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_38
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_39
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_40
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_41
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_42
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_43
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ML_M3_LD_CDNS_758916261116
** N=2 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT ICV_44
** N=5 EP=0 IP=10 FDC=0
.ENDS
***************************************
.SUBCKT subil_pddrive01 1 2 4 5 6 7 8 9
** N=17 EP=8 IP=32 FDC=25
M0 6 13 6 1 NH L=3.6e-07 W=1.667e-05 $X=20320 $Y=3530 $D=9
M1 6 13 6 1 NH L=3.6e-07 W=1.667e-05 $X=21500 $Y=3530 $D=9
M2 6 13 6 1 NH L=3.6e-07 W=1.667e-05 $X=22680 $Y=3530 $D=9
M3 7 12 6 1 NH L=3.6e-07 W=1e-05 $X=24690 $Y=9600 $D=9
M4 8 16 5 1 NH L=3.6e-07 W=1e-05 $X=29880 $Y=9440 $D=9
M5 5 16 8 1 NH L=3.6e-07 W=1e-05 $X=31060 $Y=9440 $D=9
M6 2 5 8 1 NH L=3.6e-07 W=6e-06 $X=33180 $Y=12350 $D=9
M7 4 2 1 1 NH L=3.6e-07 W=6e-06 $X=35210 $Y=9420 $D=9
M8 6 11 6 7 PH L=3.6e-07 W=1.667e-05 $X=18780 $Y=42620 $D=28
M9 6 11 6 7 PH L=3.6e-07 W=1.667e-05 $X=19960 $Y=42620 $D=28
M10 6 11 6 7 PH L=3.6e-07 W=1.667e-05 $X=21140 $Y=42620 $D=28
M11 7 14 6 7 PH L=3.6e-07 W=2e-05 $X=23240 $Y=40340 $D=28
M12 7 15 5 7 PH L=3.6e-07 W=2e-05 $X=29970 $Y=39200 $D=28
M13 17 5 7 7 PH L=3.6e-07 W=2e-05 $X=32580 $Y=39250 $D=28
M14 2 5 17 7 PH L=3.6e-07 W=2e-05 $X=33340 $Y=39250 $D=28
M15 9 2 4 9 PH L=3.6e-07 W=8e-06 $X=65900 $Y=48020 $D=28
M16 4 2 9 9 PH L=3.6e-07 W=8e-06 $X=67080 $Y=48020 $D=28
M17 9 2 4 9 PH L=3.6e-07 W=8e-06 $X=68260 $Y=48020 $D=28
M18 4 2 9 9 PH L=3.6e-07 W=8e-06 $X=69440 $Y=48020 $D=28
X25 15 7 rpmpoly2t$$44660780 $T=27675 59970 0 180 $X=25455 $Y=52255
X26 8 11 rpmpoly2t$$44660780 $T=28390 50475 0 180 $X=26170 $Y=42760
X27 7 13 rpmpoly2t$$44660780 $T=35785 3175 0 90 $X=28070 $Y=2955
X28 7 12 rpmpoly2t$$44660780 $T=35785 5530 0 90 $X=28070 $Y=5310
X29 14 8 rpmpoly2t$$44660780 $T=28535 37840 0 270 $X=28355 $Y=35620
X30 8 16 rpmpoly2t$$44660780 $T=47880 3175 0 90 $X=40165 $Y=2955
.ENDS
***************************************
.SUBCKT pc3d01 VSSO VSS VDD VDDO CIN PAD
** N=11 EP=6 IP=38 FDC=52
X2 VSSO 11 11 11 11 PAD subil_pnbuff $T=-15240 25720 0 0 $X=-870 $Y=87580
X3 7 7 VDDO PAD subil_ppbuff $T=-4000 203800 0 0 $X=-350 $Y=196990
X5 PAD 8 subil_ppolyres $T=30480 136210 1 270 $X=21200 $Y=131850
X6 9 8 subil_ppolyres $T=35960 136210 0 270 $X=39530 $Y=131850
X7 VSSO 11 subil_nwellres $T=59660 149815 0 270 $X=60200 $Y=138185
X8 VSS 10 CIN 9 7 VDDO VSSO VDD subil_pddrive01 $T=-15430 134970 0 0 $X=-920 $Y=92510
.ENDS
***************************************
.SUBCKT ICV_45
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_46
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_47
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_48
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_49
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_50
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_51
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_52
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_53
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_54
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_55
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_56
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_57
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_58
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_59
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_60
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_61
** N=2 EP=0 IP=6 FDC=0
.ENDS
***************************************
.SUBCKT ICV_62
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_63
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_64
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_65
** N=2 EP=0 IP=6 FDC=0
.ENDS
***************************************
.SUBCKT ICV_66
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_67
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_68
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_69
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_70
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_71
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_72
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT M3_M2_LD_CDNS_758916261117
** N=2 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT ICV_73
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_74
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_75
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ad01d1 B CI A S VSS VDD CO
** N=19 EP=7 IP=0 FDC=28
M0 VSS A 9 VSS N L=1.8594e-07 W=1.30042e-06 $X=480 $Y=830 $D=13
M1 9 B VSS VSS N L=1.8e-07 W=1.23e-06 $X=1220 $Y=830 $D=13
M2 13 CI 9 VSS N L=1.86847e-07 W=1.19456e-06 $X=1780 $Y=830 $D=13
M3 14 A 13 VSS N L=1.8e-07 W=1.12e-06 $X=2650 $Y=830 $D=13
M4 VSS B 14 VSS N L=1.8e-07 W=1.12e-06 $X=3110 $Y=830 $D=13
M5 10 B VSS VSS N L=1.86847e-07 W=1.19456e-06 $X=3670 $Y=1510 $D=13
M6 VSS A 10 VSS N L=1.8e-07 W=1.12e-06 $X=4530 $Y=830 $D=13
M7 10 CI VSS VSS N L=1.87203e-07 W=1.1987e-06 $X=5090 $Y=1460 $D=13
M8 12 13 10 VSS N L=1.85718e-07 W=1.19213e-06 $X=5840 $Y=830 $D=13
M9 15 CI 12 VSS N L=1.8e-07 W=1.12e-06 $X=6590 $Y=830 $D=13
M10 16 A 15 VSS N L=1.8e-07 W=1.12e-06 $X=7140 $Y=830 $D=13
M11 VSS B 16 VSS N L=1.86847e-07 W=1.19456e-06 $X=7670 $Y=830 $D=13
M12 VSS 12 S VSS N L=1.8e-07 W=1.02e-06 $X=9120 $Y=1010 $D=13
M13 CO 13 VSS VSS N L=1.87473e-07 W=1.09456e-06 $X=9680 $Y=1590 $D=13
M14 VDD A 8 VDD P L=1.85807e-07 W=1.33042e-06 $X=460 $Y=4080 $D=25
M15 8 B VDD VDD P L=1.8e-07 W=1.26e-06 $X=1250 $Y=3290 $D=25
M16 13 CI 8 VDD P L=1.86222e-07 W=1.31456e-06 $X=1810 $Y=4110 $D=25
M17 17 A 13 VDD P L=1.8e-07 W=1.24e-06 $X=2640 $Y=3310 $D=25
M18 VDD B 17 VDD P L=1.8e-07 W=1.24e-06 $X=3110 $Y=3310 $D=25
M19 11 A VDD VDD P L=1.8e-07 W=1.37e-06 $X=3850 $Y=3310 $D=25
M20 VDD CI 11 VDD P L=1.91419e-07 W=1.83054e-06 $X=4410 $Y=4230 $D=25
M21 11 B VDD VDD P L=1.8e-07 W=1.14e-06 $X=5430 $Y=3040 $D=25
M22 12 13 11 VDD P L=1.88461e-07 W=1.23527e-06 $X=5990 $Y=3040 $D=25
M23 18 CI 12 VDD P L=1.8e-07 W=1.44e-06 $X=6870 $Y=3240 $D=25
M24 19 A 18 VDD P L=1.8e-07 W=1.44e-06 $X=7330 $Y=3240 $D=25
M25 VDD B 19 VDD P L=1.8e-07 W=1.44e-06 $X=7850 $Y=3240 $D=25
M26 VDD 12 S VDD P L=1.8e-07 W=1.55e-06 $X=9150 $Y=3240 $D=25
M27 CO 13 VDD VDD P L=1.85035e-07 W=1.62456e-06 $X=9710 $Y=3240 $D=25
.ENDS
***************************************
.SUBCKT ICV_76
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT dl01d1 I VDD VSS Z
** N=7 EP=4 IP=0 FDC=8
M0 VSS I 5 VSS N L=1.8e-07 W=4.2e-07 $X=630 $Y=1760 $D=13
M1 6 5 VSS VSS N L=4e-07 W=4.7e-07 $X=1290 $Y=1710 $D=13
M2 VSS 6 7 VSS N L=7e-07 W=4.5e-07 $X=2250 $Y=940 $D=13
M3 Z 7 VSS VSS N L=1.8e-07 W=4.6e-07 $X=3570 $Y=1430 $D=13
M4 VDD I 5 VDD P L=1.84827e-07 W=1.60042e-06 $X=460 $Y=3740 $D=25
M5 6 5 VDD VDD P L=3.8e-07 W=4.2e-07 $X=1310 $Y=3040 $D=25
M6 VDD 6 7 VDD P L=4e-07 W=4.2e-07 $X=2320 $Y=4130 $D=25
M7 Z 7 VDD VDD P L=1.8e-07 W=1.48e-06 $X=3410 $Y=3040 $D=25
.ENDS
***************************************
.SUBCKT dfcrq1 CP D CDN VDD VSS Q
** N=17 EP=6 IP=0 FDC=28
M0 VSS CP 12 VSS N L=1.8e-07 W=5.2e-07 $X=630 $Y=1420 $D=13
M1 7 12 VSS VSS N L=1.8e-07 W=5.2e-07 $X=1250 $Y=1420 $D=13
M2 8 D VSS VSS N L=1.8e-07 W=4.8e-07 $X=2690 $Y=1590 $D=13
M3 IPM 12 8 VSS N L=1.8e-07 W=4.8e-07 $X=3430 $Y=1590 $D=13
M4 9 7 IPM VSS N L=1.8e-07 W=4.8e-07 $X=4170 $Y=1590 $D=13
M5 16 CDN 9 VSS N L=1.8e-07 W=5.9e-07 $X=4910 $Y=1590 $D=13
M6 VSS 11 16 VSS N L=1.8e-07 W=5.9e-07 $X=5590 $Y=1590 $D=13
M7 11 IPM VSS VSS N L=1.8e-07 W=6e-07 $X=6370 $Y=1460 $D=13
M8 IPS 7 11 VSS N L=1.8e-07 W=6e-07 $X=7110 $Y=1460 $D=13
M9 13 12 IPS VSS N L=1.8e-07 W=5.9e-07 $X=7850 $Y=1590 $D=13
M10 VSS 15 13 VSS N L=1.8e-07 W=5.9e-07 $X=8590 $Y=1590 $D=13
M11 17 CDN VSS VSS N L=1.85081e-07 W=1.52042e-06 $X=9190 $Y=1160 $D=13
M12 15 IPS 17 VSS N L=1.85081e-07 W=1.52042e-06 $X=9650 $Y=1400 $D=13
M13 Q 15 VSS VSS N L=1.86834e-07 W=1.13042e-06 $X=10950 $Y=1110 $D=13
M14 VDD CP 12 VDD P L=1.8e-07 W=6.8e-07 $X=630 $Y=3040 $D=25
M15 7 12 VDD VDD P L=1.8e-07 W=6.8e-07 $X=1250 $Y=3040 $D=25
M16 8 D VDD VDD P L=1.8e-07 W=7.1e-07 $X=2890 $Y=3310 $D=25
M17 IPM 7 8 VDD P L=1.8e-07 W=7.1e-07 $X=3630 $Y=3310 $D=25
M18 9 12 IPM VDD P L=1.8e-07 W=7.1e-07 $X=4370 $Y=3310 $D=25
M19 VDD CDN 9 VDD P L=1.86021e-07 W=1.13213e-06 $X=4970 $Y=3900 $D=25
M20 9 11 VDD VDD P L=1.8e-07 W=1.07e-06 $X=5680 $Y=3310 $D=25
M21 11 IPM VDD VDD P L=1.87906e-07 W=1.03456e-06 $X=6780 $Y=3820 $D=25
M22 IPS 12 11 VDD P L=1.8e-07 W=8e-07 $X=7560 $Y=3320 $D=25
M23 13 7 IPS VDD P L=1.8e-07 W=6.3e-07 $X=8300 $Y=3490 $D=25
M24 VDD 15 13 VDD P L=1.8e-07 W=6.3e-07 $X=9040 $Y=3490 $D=25
M25 15 CDN VDD VDD P L=1.85908e-07 W=1.38456e-06 $X=9640 $Y=4100 $D=25
M26 VDD IPS 15 VDD P L=1.8e-07 W=1.31e-06 $X=10380 $Y=3490 $D=25
M27 Q 15 VDD VDD P L=1.84797e-07 W=1.61042e-06 $X=10950 $Y=3490 $D=25
.ENDS
***************************************
.SUBCKT ICV_77
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT dl02d1 I VDD VSS Z
** N=7 EP=4 IP=0 FDC=8
M0 VSS I 5 VSS N L=1.8e-07 W=4.2e-07 $X=630 $Y=1760 $D=13
M1 6 5 VSS VSS N L=1.1e-06 W=4.7e-07 $X=1290 $Y=1710 $D=13
M2 VSS 6 7 VSS N L=8.5e-07 W=4.5e-07 $X=2660 $Y=940 $D=13
M3 Z 7 VSS VSS N L=1.8e-07 W=4.6e-07 $X=4130 $Y=1430 $D=13
M4 VDD I 5 VDD P L=1.84827e-07 W=1.60042e-06 $X=460 $Y=3740 $D=25
M5 6 5 VDD VDD P L=8e-07 W=4.2e-07 $X=1310 $Y=3040 $D=25
M6 VDD 6 7 VDD P L=8.9e-07 W=4.2e-07 $X=2350 $Y=4130 $D=25
M7 Z 7 VDD VDD P L=1.8e-07 W=1.48e-06 $X=3970 $Y=3040 $D=25
.ENDS
***************************************
.SUBCKT ICV_78
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_79
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_80
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_81
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_82
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_83
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_84
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_85
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_86
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_87
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_88
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_89
** N=2 EP=0 IP=6 FDC=0
.ENDS
***************************************
.SUBCKT ICV_90
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_91
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_92
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_93
** N=2 EP=0 IP=6 FDC=0
.ENDS
***************************************
.SUBCKT ICV_94
** N=2 EP=0 IP=6 FDC=0
.ENDS
***************************************
.SUBCKT ICV_95
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ML_M3_LD_CDNS_7589162611113
** N=2 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT ICV_96
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_97
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT ICV_98
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT subil_clkpngatering
** N=2 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT subil_pnclkbasebuff
** N=2 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT ICV_99
** N=2 EP=0 IP=4 FDC=0
.ENDS
***************************************
.SUBCKT subil_clk1x 2 3 4 5
** N=5 EP=4 IP=0 FDC=6
M0 4 3 2 2 NH L=3.6e-07 W=1e-05 $X=7660 $Y=43980 $D=9
M1 2 3 4 2 NH L=3.6e-07 W=1e-05 $X=8840 $Y=43980 $D=9
M2 5 4 2 2 N L=1.8e-07 W=1.39e-05 $X=6520 $Y=430 $D=13
M3 2 4 5 2 N L=1.8e-07 W=1.39e-05 $X=7700 $Y=430 $D=13
M4 5 4 2 2 N L=1.8e-07 W=1.39e-05 $X=8880 $Y=430 $D=13
M5 2 4 5 2 N L=1.8e-07 W=1.39e-05 $X=10060 $Y=430 $D=13
.ENDS
***************************************
.SUBCKT subil_clkppbasebuff
** N=2 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT subil_ppclkbuff
** N=2 EP=0 IP=12 FDC=0
.ENDS
***************************************
.SUBCKT subil_pp18clkdrive
** N=4 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT ICV_100
** N=5 EP=0 IP=15 FDC=0
.ENDS
***************************************
.SUBCKT rca VSS_CORE VSSO_CORE VDD_CORE VDDO_CORE clk sum_temp[3] B[0] B[3] B[4] c_temp[2] c_temp[3] c_temp[4] B[5] c_temp[5] B[6] A[6] 17 18 c_temp[6] A[7]
+ B[7] 22 23 c_temp[7] rst FE_PHN0_rst Sum[7] sum_temp[2] Sum[6] c_temp[1] sum_temp[4] sum_temp[5] sum_temp[1] FE_PHN8_sum_temp_5 FE_PHN11_rst FE_PHN4_sum_temp_1 sum_temp[0] FE_PHN9_sum_temp_4 Sum[1] FE_PHN3_sum_temp_0
+ FE_PHN10_sum_temp_3 Sum[0] Cout Sum[3] Sum[4] FE_PHN5_sum_temp_2 c_temp[0] Sum[2] Cin A[2] Sum[5] FE_OFN6_Sum_1 FE_OFN5_Sum_2 FE_OFN3_Sum_4 FE_OFN2_Sum_5 FE_OFN8_Cout FE_OFN1_Sum_6 FE_OFN0_Sum_7 FE_OFN4_Sum_3 FE_OFN7_Sum_0
+ A[3] A[4] A[5] sum_temp[6] B[2] B[1] A[1] A[0] sum_temp[7] clk_int Cout_pad Sum_pad[0] Sum_pad[1] Sum_pad[2] Sum_pad[3] Sum_pad[4] Sum_pad[5] Sum_pad[6] Sum_pad[7] A_pad[3]
+ A_pad[4] A_pad[5] A_pad[6] A_pad[7] B_pad[0] B_pad[1] B_pad[2] B_pad[3] clk_pad B_pad[4] B_pad[5] B_pad[6] B_pad[7] rst_pad Cin_pad A_pad[0] A_pad[1] A_pad[2]
** N=113 EP=98 IP=2787 FDC=2893
M0 VSS_CORE sum_temp[5] 34 VSS_CORE N L=1.8e-07 W=1e-06 $X=1066550 $Y=770490 $D=13
M1 FE_PHN8_sum_temp_5 34 VSS_CORE VSS_CORE N L=1.85994e-07 W=1.36456e-06 $X=1068290 $Y=770580 $D=13
M2 VSS_CORE 34 FE_PHN8_sum_temp_5 VSS_CORE N L=1.8e-07 W=1.29e-06 $X=1069030 $Y=770580 $D=13
M3 82 clk_int VDD_CORE VDD_CORE PH L=3.6e-07 W=2.35e-05 $X=331730 $Y=171370 $D=28
M4 VDD_CORE clk_int 82 VDD_CORE PH L=3.6e-07 W=2.35e-05 $X=332910 $Y=171370 $D=28
M5 clk 82 VDD_CORE VDD_CORE P L=1.8e-07 W=3.234e-05 $X=330640 $Y=208380 $D=25
M6 VDD_CORE 82 clk VDD_CORE P L=1.8e-07 W=3.234e-05 $X=331820 $Y=208380 $D=25
M7 clk 82 VDD_CORE VDD_CORE P L=1.8e-07 W=3.234e-05 $X=333000 $Y=208380 $D=25
M8 VDD_CORE 82 clk VDD_CORE P L=1.8e-07 W=3.234e-05 $X=334180 $Y=208380 $D=25
M9 34 sum_temp[5] VDD_CORE VDD_CORE P L=1.86038e-07 W=1.35456e-06 $X=1066380 $Y=768850 $D=25
M10 VDD_CORE sum_temp[5] 34 VDD_CORE P L=1.8e-07 W=1.28e-06 $X=1067140 $Y=768160 $D=25
M11 FE_PHN8_sum_temp_5 34 VDD_CORE VDD_CORE P L=1.8434e-07 W=1.88456e-06 $X=1067700 $Y=768850 $D=25
M12 VDD_CORE 34 FE_PHN8_sum_temp_5 VDD_CORE P L=1.8e-07 W=1.81e-06 $X=1068440 $Y=767630 $D=25
M13 FE_PHN8_sum_temp_5 34 VDD_CORE VDD_CORE P L=1.8434e-07 W=1.88456e-06 $X=1069000 $Y=768920 $D=25
D14 VSS_CORE clk_int DN AREA=4.624e-13 PJ=2.72e-06 $X=313280 $Y=141570 $D=79
X15 VSSO_CORE VSS_CORE VDD_CORE pv0i $T=0 1400000 0 270 $X=0 $Y=1334130
X16 VSSO_CORE VSS_CORE VDD_CORE pv0i $T=645000 0 0 0 $X=644130 $Y=0
X17 VSSO_CORE VSS_CORE VDD_CORE pv0i $T=1300000 1939840 0 180 $X=1234130 $Y=1689780
X18 VSSO_CORE VSS_CORE VDD_CORE pv0i $T=1939840 1335000 0 90 $X=1689780 $Y=1334130
X19 VSSO_CORE VSS_CORE VDD_CORE pvdi $T=0 1285000 0 270 $X=0 $Y=1219130
X20 VSSO_CORE VSS_CORE VDD_CORE pvdi $T=530000 0 0 0 $X=529130 $Y=0
X21 VSSO_CORE VSS_CORE VDD_CORE pvdi $T=1150000 1939840 0 180 $X=1084130 $Y=1689780
X22 VSSO_CORE VSS_CORE VDD_CORE pvdi $T=1939840 1220000 0 90 $X=1689780 $Y=1219130
X89 VSSO_CORE VSS_CORE VDDO_CORE pv0a $T=0 1630000 0 270 $X=0 $Y=1564130
X90 VSSO_CORE VSS_CORE VDDO_CORE pv0a $T=875000 0 0 0 $X=874130 $Y=0
X91 VSSO_CORE VSS_CORE VDDO_CORE pv0a $T=1600000 1939840 0 180 $X=1534130 $Y=1689520
X92 VSSO_CORE VSS_CORE VDDO_CORE pv0a $T=1939840 1565000 0 90 $X=1689520 $Y=1564130
X93 VSSO_CORE VSS_CORE VDDO_CORE pvda $T=0 1515000 0 270 $X=0 $Y=1449130
X94 VSSO_CORE VSS_CORE VDDO_CORE pvda $T=760000 0 0 0 $X=759130 $Y=0
X95 VSSO_CORE VSS_CORE VDDO_CORE pvda $T=1450000 1939840 0 180 $X=1384130 $Y=1689520
X96 VSSO_CORE VSS_CORE VDDO_CORE pvda $T=1939840 1450000 0 90 $X=1689520 $Y=1449130
X97 VSSO_CORE VSS_CORE VDD_CORE VDDO_CORE Cout_pad FE_OFN8_Cout pc3o05 $T=1565000 0 0 0 $X=1564080 $Y=0
X98 VSSO_CORE VSS_CORE VDD_CORE VDDO_CORE Sum_pad[0] FE_OFN7_Sum_0 pc3o05 $T=1939840 300000 0 90 $X=1689520 $Y=299080
X99 VSSO_CORE VSS_CORE VDD_CORE VDDO_CORE Sum_pad[1] FE_OFN6_Sum_1 pc3o05 $T=1939840 415000 0 90 $X=1689520 $Y=414080
X100 VSSO_CORE VSS_CORE VDD_CORE VDDO_CORE Sum_pad[2] FE_OFN5_Sum_2 pc3o05 $T=1939840 530000 0 90 $X=1689520 $Y=529080
X101 VSSO_CORE VSS_CORE VDD_CORE VDDO_CORE Sum_pad[3] FE_OFN4_Sum_3 pc3o05 $T=1939840 645000 0 90 $X=1689520 $Y=644080
X102 VSSO_CORE VSS_CORE VDD_CORE VDDO_CORE Sum_pad[4] FE_OFN3_Sum_4 pc3o05 $T=1939840 760000 0 90 $X=1689520 $Y=759080
X103 VSSO_CORE VSS_CORE VDD_CORE VDDO_CORE Sum_pad[5] FE_OFN2_Sum_5 pc3o05 $T=1939840 875000 0 90 $X=1689520 $Y=874080
X104 VSSO_CORE VSS_CORE VDD_CORE VDDO_CORE Sum_pad[6] FE_OFN1_Sum_6 pc3o05 $T=1939840 990000 0 90 $X=1689520 $Y=989080
X105 VSSO_CORE VSS_CORE VDD_CORE VDDO_CORE Sum_pad[7] FE_OFN0_Sum_7 pc3o05 $T=1939840 1105000 0 90 $X=1689520 $Y=1104080
X761 Cout VSS_CORE VDD_CORE FE_OFN8_Cout buffd1 $T=1554240 380480 1 0 $X=1553950 $Y=374590
X762 Sum[3] VSS_CORE VDD_CORE FE_OFN4_Sum_3 buffd1 $T=1560960 671680 1 0 $X=1560670 $Y=665790
X767 VSS_CORE VDD_CORE sum_temp[4] FE_PHN9_sum_temp_4 ICV_15 $T=1072080 761280 0 0 $X=1071790 $Y=761060
X768 VSS_CORE VDD_CORE sum_temp[3] FE_PHN10_sum_temp_3 ICV_15 $T=1078800 671680 1 0 $X=1078510 $Y=665790
X769 VSS_CORE VDD_CORE Sum[2] FE_OFN5_Sum_2 ICV_15 $T=1553120 559680 1 0 $X=1552830 $Y=553790
X770 VSS_CORE VDD_CORE Sum[0] FE_OFN7_Sum_0 ICV_15 $T=1559840 380480 1 0 $X=1559550 $Y=374590
X811 Sum[1] VSS_CORE VDD_CORE FE_OFN6_Sum_1 ICV_22 $T=1554240 447680 1 0 $X=1553950 $Y=441790
X812 Sum[4] VSS_CORE VDD_CORE FE_OFN3_Sum_4 ICV_22 $T=1554240 783680 0 0 $X=1553950 $Y=783460
X813 Sum[5] VSS_CORE VDD_CORE FE_OFN2_Sum_5 ICV_22 $T=1554240 906880 1 0 $X=1553950 $Y=900990
X814 Sum[6] VSS_CORE VDD_CORE FE_OFN1_Sum_6 ICV_22 $T=1554240 996480 0 0 $X=1553950 $Y=996260
X815 Sum[7] VSS_CORE VDD_CORE FE_OFN0_Sum_7 ICV_22 $T=1554240 1130880 1 0 $X=1553950 $Y=1124990
X953 VSSO_CORE VSS_CORE VDD_CORE VDDO_CORE A[3] A_pad[3] pc3d01 $T=0 365000 0 270 $X=0 $Y=299080
X954 VSSO_CORE VSS_CORE VDD_CORE VDDO_CORE A[4] A_pad[4] pc3d01 $T=0 480000 0 270 $X=0 $Y=414080
X955 VSSO_CORE VSS_CORE VDD_CORE VDDO_CORE A[5] A_pad[5] pc3d01 $T=0 595000 0 270 $X=0 $Y=529080
X956 VSSO_CORE VSS_CORE VDD_CORE VDDO_CORE A[6] A_pad[6] pc3d01 $T=0 710000 0 270 $X=0 $Y=644080
X957 VSSO_CORE VSS_CORE VDD_CORE VDDO_CORE A[7] A_pad[7] pc3d01 $T=0 825000 0 270 $X=0 $Y=759080
X958 VSSO_CORE VSS_CORE VDD_CORE VDDO_CORE B[0] B_pad[0] pc3d01 $T=0 940000 0 270 $X=0 $Y=874080
X959 VSSO_CORE VSS_CORE VDD_CORE VDDO_CORE B[1] B_pad[1] pc3d01 $T=0 1055000 0 270 $X=0 $Y=989080
X960 VSSO_CORE VSS_CORE VDD_CORE VDDO_CORE B[2] B_pad[2] pc3d01 $T=0 1170000 0 270 $X=0 $Y=1104080
X961 VSSO_CORE VSS_CORE VDD_CORE VDDO_CORE B[3] B_pad[3] pc3d01 $T=400000 1939840 0 180 $X=334080 $Y=1689520
X962 VSSO_CORE VSS_CORE VDD_CORE VDDO_CORE clk_int clk_pad pc3d01 $T=415000 0 0 0 $X=414080 $Y=0
X963 VSSO_CORE VSS_CORE VDD_CORE VDDO_CORE B[4] B_pad[4] pc3d01 $T=550000 1939840 0 180 $X=484080 $Y=1689520
X964 VSSO_CORE VSS_CORE VDD_CORE VDDO_CORE B[5] B_pad[5] pc3d01 $T=700000 1939840 0 180 $X=634080 $Y=1689520
X965 VSSO_CORE VSS_CORE VDD_CORE VDDO_CORE B[6] B_pad[6] pc3d01 $T=850000 1939840 0 180 $X=784080 $Y=1689520
X966 VSSO_CORE VSS_CORE VDD_CORE VDDO_CORE B[7] B_pad[7] pc3d01 $T=1000000 1939840 0 180 $X=934080 $Y=1689520
X967 VSSO_CORE VSS_CORE VDD_CORE VDDO_CORE rst rst_pad pc3d01 $T=990000 0 0 0 $X=989080 $Y=0
X968 VSSO_CORE VSS_CORE VDD_CORE VDDO_CORE Cin Cin_pad pc3d01 $T=1105000 0 0 0 $X=1104080 $Y=0
X969 VSSO_CORE VSS_CORE VDD_CORE VDDO_CORE A[0] A_pad[0] pc3d01 $T=1220000 0 0 0 $X=1219080 $Y=0
X970 VSSO_CORE VSS_CORE VDD_CORE VDDO_CORE A[1] A_pad[1] pc3d01 $T=1335000 0 0 0 $X=1334080 $Y=0
X971 VSSO_CORE VSS_CORE VDD_CORE VDDO_CORE A[2] A_pad[2] pc3d01 $T=1450000 0 0 0 $X=1449080 $Y=0
X1044 B[3] c_temp[2] A[3] sum_temp[3] VSS_CORE VDD_CORE c_temp[3] ad01d1 $T=587680 660480 0 0 $X=587390 $Y=660260
X1045 B[4] c_temp[3] A[4] sum_temp[4] VSS_CORE VDD_CORE c_temp[4] ad01d1 $T=587680 761280 0 0 $X=587390 $Y=761060
X1046 B[5] c_temp[4] A[5] sum_temp[5] VSS_CORE VDD_CORE c_temp[5] ad01d1 $T=664960 772480 0 0 $X=664670 $Y=772260
X1047 18 c_temp[5] 17 sum_temp[6] VSS_CORE VDD_CORE c_temp[6] ad01d1 $T=814480 783680 1 0 $X=814190 $Y=777790
X1048 23 c_temp[6] 22 sum_temp[7] VSS_CORE VDD_CORE c_temp[7] ad01d1 $T=966240 794880 1 0 $X=965950 $Y=788990
X1049 B[2] c_temp[1] A[2] sum_temp[2] VSS_CORE VDD_CORE c_temp[2] ad01d1 $T=1070400 548480 0 180 $X=1059470 $Y=542590
X1050 B[1] c_temp[0] A[1] sum_temp[1] VSS_CORE VDD_CORE c_temp[1] ad01d1 $T=1111840 447680 1 180 $X=1100910 $Y=447460
X1051 B[0] Cin A[0] sum_temp[0] VSS_CORE VDD_CORE c_temp[0] ad01d1 $T=1114640 380480 0 180 $X=1103710 $Y=374590
X1056 A[6] VDD_CORE VSS_CORE 17 dl01d1 $T=817280 772480 0 0 $X=816990 $Y=772260
X1057 B[6] VDD_CORE VSS_CORE 18 dl01d1 $T=817840 783680 0 0 $X=817550 $Y=783460
X1058 A[7] VDD_CORE VSS_CORE 22 dl01d1 $T=969040 783680 0 0 $X=968750 $Y=783460
X1059 B[7] VDD_CORE VSS_CORE 23 dl01d1 $T=969600 794880 0 0 $X=969310 $Y=794660
X1060 sum_temp[1] VDD_CORE VSS_CORE FE_PHN4_sum_temp_1 dl01d1 $T=1067040 425280 0 0 $X=1066750 $Y=425060
X1061 sum_temp[0] VDD_CORE VSS_CORE FE_PHN3_sum_temp_0 dl01d1 $T=1074880 380480 0 0 $X=1074590 $Y=380260
X1062 sum_temp[2] VDD_CORE VSS_CORE FE_PHN5_sum_temp_2 dl01d1 $T=1098400 559680 1 0 $X=1098110 $Y=553790
X1063 clk sum_temp[7] FE_PHN0_rst VDD_CORE VSS_CORE Sum[7] dfcrq1 $T=1032320 794880 1 0 $X=1032030 $Y=788990
X1064 clk sum_temp[6] FE_PHN0_rst VDD_CORE VSS_CORE Sum[6] dfcrq1 $T=1053040 794880 1 0 $X=1052750 $Y=788990
X1065 clk FE_PHN8_sum_temp_5 FE_PHN0_rst VDD_CORE VSS_CORE Sum[5] dfcrq1 $T=1063680 772480 0 0 $X=1063390 $Y=772260
X1066 clk FE_PHN4_sum_temp_1 FE_PHN11_rst VDD_CORE VSS_CORE Sum[1] dfcrq1 $T=1064800 436480 1 0 $X=1064510 $Y=430590
X1067 clk FE_PHN3_sum_temp_0 FE_PHN11_rst VDD_CORE VSS_CORE Sum[0] dfcrq1 $T=1072640 380480 1 0 $X=1072350 $Y=374590
X1068 clk FE_PHN9_sum_temp_4 FE_PHN0_rst VDD_CORE VSS_CORE Sum[4] dfcrq1 $T=1075440 761280 0 0 $X=1075150 $Y=761060
X1069 clk c_temp[7] FE_PHN0_rst VDD_CORE VSS_CORE Cout dfcrq1 $T=1076560 626880 0 0 $X=1076270 $Y=626660
X1070 clk FE_PHN10_sum_temp_3 FE_PHN0_rst VDD_CORE VSS_CORE Sum[3] dfcrq1 $T=1082160 671680 1 0 $X=1081870 $Y=665790
X1071 clk FE_PHN5_sum_temp_2 FE_PHN0_rst VDD_CORE VSS_CORE Sum[2] dfcrq1 $T=1096160 559680 0 0 $X=1095870 $Y=559460
X1079 rst VDD_CORE VSS_CORE FE_PHN0_rst dl02d1 $T=1037360 470080 1 0 $X=1037070 $Y=464190
X1080 rst VDD_CORE VSS_CORE FE_PHN11_rst dl02d1 $T=1067600 380480 1 0 $X=1067310 $Y=374590
X1124 VSS_CORE clk_int 82 clk subil_clk1x $T=324120 101400 0 0 $X=309890 $Y=95250
.ENDS
***************************************
