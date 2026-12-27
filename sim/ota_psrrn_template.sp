* SG13G2 negative-supply rejection test. NMOS source/bulk returns use VSS node.
.lib @PDK_ROOT@/ihp-sg13g2/libs.tech/ngspice/models/cornerMOSlv.lib mos_tt
.param VDDVAL=1.2
VDD vdd 0 DC {VDDVAL} AC 0
VSS vss 0 DC 0 AC 1
VBN vbn vss @VBN_VALUE@
VBP vbp vss @VBP_VALUE@
VINP vinp vss DC 0.6 AC 0
VINN vinn vss DC 0.6 AC 0
CLOAD vout vss 2p
X_M1 n1st vinp ntail vss sg13_lv_nmos w=4u l=0.26u ng=4 m=1
X_M2 n2 vinn ntail vss sg13_lv_nmos w=4u l=0.26u ng=4 m=1
X_M3 n2 n2 vdd vdd sg13_lv_pmos w=8u l=0.26u ng=4 m=1
X_M4 n1st n2 vdd vdd sg13_lv_pmos w=8u l=0.26u ng=4 m=1
X_M5 ntail vbn vss vss sg13_lv_nmos w=3u l=0.52u ng=3 m=1
X_M6 vout n1st vss vss sg13_lv_nmos w=8u l=0.26u ng=4 m=1
X_M7 vout vbp vdd vdd sg13_lv_pmos w=16u l=0.26u ng=4 m=1
RZCOMP n1st ncomp 7.1k
CCOMP ncomp vout 1p
.control
op
ac dec 100 1 1G
wrdata psrr_negative.dat vdb(v(vout))
.endc
.end
