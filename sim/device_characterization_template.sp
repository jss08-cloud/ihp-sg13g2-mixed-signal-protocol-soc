* Generic MOS characterization template.
* Replace @...@ tokens only after inspecting the pinned IHP PDK.
* Not directly runnable until configured.
.include @MODEL_INCLUDE_FILE@
.param WDEV=4u
.param LDEV=0.26u
VDS d 0 0.6
VGS g 0 0
VBS b 0 0
MTEST d g 0 b @NMOS_MODEL_NAME@ W={WDEV} L={LDEV}
.control
dc VGS 0 1.2 0.005
let id_abs = abs(i(VDS))
plot id_abs
.endc
.end
