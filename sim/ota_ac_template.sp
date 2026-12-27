* SG13G2 differential open-loop AC template.
* Configure VBN/VBP from bias_sweep_template.sp before using.
.lib @PDK_ROOT@/ihp-sg13g2/libs.tech/ngspice/models/cornerMOSlv.lib mos_tt
.param VDDVAL=1.2
.param VCM=0.6
.param CL=2p
.param CC=1p
.param RZ=7.1k
VDD vdd 0 {VDDVAL}
VBN vbn 0 @VBN_VALUE@
VBP vbp 0 @VBP_VALUE@
VINP vinp 0 DC {VCM} AC 0.5
VINN vinn 0 DC {VCM} AC -0.5
CLOAD vout 0 {CL}
X_M1 n1st vinp ntail 0 sg13_lv_nmos w=4u l=0.26u ng=4 m=1
X_M2 n2 vinn ntail 0 sg13_lv_nmos w=4u l=0.26u ng=4 m=1
X_M3 n2 n2 vdd vdd sg13_lv_pmos w=8u l=0.26u ng=4 m=1
X_M4 n1st n2 vdd vdd sg13_lv_pmos w=8u l=0.26u ng=4 m=1
X_M5 ntail vbn 0 0 sg13_lv_nmos w=3u l=0.52u ng=3 m=1
X_M6 vout n1st 0 0 sg13_lv_nmos w=8u l=0.26u ng=4 m=1
X_M7 vout vbp vdd vdd sg13_lv_pmos w=16u l=0.26u ng=4 m=1
RZCOMP n1st ncomp {RZ}
CCOMP ncomp vout {CC}
.control
op
ac dec 100 1 1G
let gain_db = 20*log10(mag(v(vout)))
let phase_deg = 180/PI*cph(v(vout))
wrdata ac_diff.dat vdb(v(vout)) vp(v(vout))
.endc
.end
