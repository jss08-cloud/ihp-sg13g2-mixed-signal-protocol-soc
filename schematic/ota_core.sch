v {xschem version=3.4.8 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {Two-stage Miller OTA — SG13G2 LV devices} -80 -330 0 0 0.5 0.5 {}
T {M1/M2 differential pair; M3/M4 PMOS mirror; M5 tail; M6/M7 second stage} -80 -300 0 0 0.28 0.28 {}
C {devices/code_shown.sym} -420 -470 0 0 {name=MODEL only_toplevel=true
value=".lib cornerMOSlv.lib mos_tt
"}
C {devices/code_shown.sym} -420 -370 0 0 {name=COMPENSATION only_toplevel=true
value="* Series Miller compensation branch
RZCOMP N1ST NCOMP 7.1k
CCOMP NCOMP VOUT 1p
"}
C {sg13g2_pr/sg13_lv_nmos.sym} 0 0 0 0 {name=M1
l=0.26u
w=4u
ng=4
m=1
model=sg13_lv_nmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_nmos.sym} 200 0 0 0 {name=M2
l=0.26u
w=4u
ng=4
m=1
model=sg13_lv_nmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_pmos.sym} 200 -200 0 0 {name=M3
l=0.26u
w=8u
ng=4
m=1
model=sg13_lv_pmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_pmos.sym} 0 -200 0 0 {name=M4
l=0.26u
w=8u
ng=4
m=1
model=sg13_lv_pmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_nmos.sym} 100 200 0 0 {name=M5
l=0.52u
w=3u
ng=3
m=1
model=sg13_lv_nmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_nmos.sym} 400 0 0 0 {name=M6
l=0.26u
w=8u
ng=4
m=1
model=sg13_lv_nmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_pmos.sym} 400 -200 0 0 {name=M7
l=0.26u
w=16u
ng=4
m=1
model=sg13_lv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} -20 0 0 0 {name=p1 lab=VINP}
C {devices/lab_pin.sym} 180 0 0 0 {name=p2 lab=VINN}
C {devices/lab_pin.sym} 80 200 0 0 {name=p3 lab=VBN}
C {devices/lab_pin.sym} 380 -200 0 0 {name=p4 lab=VBP}
C {devices/lab_pin.sym} 420 -30 0 0 {name=p5 lab=VOUT}
C {devices/lab_pin.sym} 220 -230 0 0 {name=p6 lab=VDD}
C {devices/lab_pin.sym} 20 -230 0 0 {name=p7 lab=VDD}
C {devices/lab_pin.sym} 420 -230 0 0 {name=p8 lab=VDD}
C {devices/lab_pin.sym} 20 0 0 0 {name=p9 lab=VSS}
C {devices/lab_pin.sym} 220 0 0 0 {name=p10 lab=VSS}
C {devices/lab_pin.sym} 120 200 0 0 {name=p11 lab=VSS}
C {devices/lab_pin.sym} 420 0 0 0 {name=p12 lab=VSS}
C {devices/lab_pin.sym} 20 -170 0 0 {name=p13 lab=N1ST}
C {devices/lab_pin.sym} 220 -170 0 0 {name=p14 lab=N2}
C {devices/lab_pin.sym} 120 170 0 0 {name=p15 lab=NTAIL}
C {devices/lab_pin.sym} 220 -200 0 0 {name=p16 lab=VDD}
C {devices/lab_pin.sym} 20 -200 0 0 {name=p17 lab=VDD}
C {devices/lab_pin.sym} 420 -200 0 0 {name=p18 lab=VDD}
C {devices/lab_pin.sym} 420 -170 0 0 {name=p19 lab=VOUT}
C {devices/gnd.sym} 520 120 0 0 {name=l1 lab=VSS}
C {devices/lab_pin.sym} 20 -30 0 0 {name=p20 lab=N1ST}
C {devices/lab_pin.sym} 20 30 0 0 {name=p21 lab=NTAIL}
C {devices/lab_pin.sym} 220 -30 0 0 {name=p22 lab=N2}
C {devices/lab_pin.sym} 220 30 0 0 {name=p23 lab=NTAIL}
C {devices/lab_pin.sym} 180 -200 0 0 {name=p24 lab=N2}
C {devices/lab_pin.sym} -20 -200 0 0 {name=p25 lab=N2}
C {devices/lab_pin.sym} 380 0 0 0 {name=p26 lab=N1ST}
C {devices/lab_pin.sym} 420 30 0 0 {name=p27 lab=VSS}
C {devices/lab_pin.sym} 120 230 0 0 {name=p28 lab=VSS}
