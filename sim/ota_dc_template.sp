* DC operating-point template. Configure model include and model names first.
.include @MODEL_INCLUDE_FILE@
.param VDDVAL=1.2
.param CL=2p
.param CC=1p
.param RZ=7.1k
VDD vdd 0 {VDDVAL}
VBN vbn 0 @VBN_VALUE@
VBP vbp 0 @VBP_VALUE@
VINP vinp 0 0.6
VINN vinn 0 0.6
CLOAD vout 0 {CL}
* MOS pin order: drain gate source bulk. Verify PDK model syntax.
M1 n1st vinp ntail 0 @NMOS_MODEL_NAME@ W=4u L=0.26u
M2 n2 vinn ntail 0 @NMOS_MODEL_NAME@ W=4u L=0.26u
M3 n2 n2 vdd vdd @PMOS_MODEL_NAME@ W=8u L=0.26u
M4 n1st n2 vdd vdd @PMOS_MODEL_NAME@ W=8u L=0.26u
M5 ntail vbn 0 0 @NMOS_MODEL_NAME@ W=3u L=0.52u
M6 vout n1st 0 0 @NMOS_MODEL_NAME@ W=8u L=0.26u
M7 vout vbp vdd vdd @PMOS_MODEL_NAME@ W=16u L=0.26u
RZCOMP n1st ncomp {RZ}
CCOMP ncomp vout {CC}
.control
op
print v(vout) v(ntail) v(n1st)
.endc
.end
