* SG13G2 bias exploration template.
* Replace @PDK_ROOT@ with the absolute PDK root before running.
.lib @PDK_ROOT@/ihp-sg13g2/libs.tech/ngspice/models/cornerMOSlv.lib mos_tt
.param VDDVAL=1.2
VDD vdd 0 {VDDVAL}
VBN vbn 0 0
VBP vbp 0 0
VINP vinp 0 0.6
VINN vinn 0 0.6
CLOAD vout 0 2p
X_M1 n1st vinp ntail 0 sg13_lv_nmos w=4u l=0.26u ng=4 m=1
X_M2 n2 vinn ntail 0 sg13_lv_nmos w=4u l=0.26u ng=4 m=1
X_M3 n2 n2 vdd vdd sg13_lv_pmos w=8u l=0.26u ng=4 m=1
X_M4 n1st n2 vdd vdd sg13_lv_pmos w=8u l=0.26u ng=4 m=1
X_M5 ntail vbn 0 0 sg13_lv_nmos w=3u l=0.52u ng=3 m=1
X_M6 vout n1st 0 0 sg13_lv_nmos w=8u l=0.26u ng=4 m=1
X_M7 vout vbp vdd vdd sg13_lv_pmos w=16u l=0.26u ng=4 m=1
RZCOMP n1st ncomp 7.1k
CCOMP ncomp vout 1p
.control
* Nested DC sweep: VBN is the inner sweep, VBP the outer sweep.
dc VBN 0.15 1.10 0.01 VBP 0.15 1.10 0.01
* Export sweep data and inspect VOUT plus branch currents.
wrdata bias_sweep.dat v(vout) v(ntail) v(n1st) i(VDD)
.endc
.end
