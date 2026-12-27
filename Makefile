SHELL := /bin/bash
.DEFAULT_GOAL := help

PDK_ROOT ?= $(HOME)/eda/IHP-Open-PDK
PDK ?= ihp-sg13g2
PYTHON ?= python3
NGSPICE ?= ngspice
VBN ?=
VBP ?=

.PHONY: help check-env pdk-audit xschem-netlist bias-sweep sim-op sim-ac sim-cm sim-psrr sim-tran sim-all drc lvs pex gds clean

help:
	@echo "Targets:"
	@echo "  check-env   Check PDK and tool availability"
	@echo "  pdk-audit   Inventory actual PDK model and technology files"
	@echo "  xschem-netlist Netlist the OTA core with official SG13G2 symbols"
	@echo "  bias-sweep  Sweep external VBN/VBP to find a usable operating point"
	@echo "  sim-op      Run DC operating point; supply VBN=... VBP=..."
	@echo "  sim-ac      Run differential AC; supply VBN=... VBP=..."
	@echo "  sim-cm      Run common-mode gain; supply VBN=... VBP=..."
	@echo "  sim-psrr    Run positive/negative supply rejection; supply VBN=... VBP=..."
	@echo "  sim-tran    Run unity-follower transient; supply VBN=... VBP=..."
	@echo "  drc/lvs/pex/gds remain gated until the local official runsets are configured"

check-env:
	@command -v $(PYTHON) >/dev/null || (echo "Missing Python"; exit 1)
	@command -v $(NGSPICE) >/dev/null || (echo "Missing ngspice"; exit 1)
	@test -d "$(PDK_ROOT)/$(PDK)" || (echo "PDK variant not found: $(PDK_ROOT)/$(PDK)"; exit 1)
	@test -f "$(PDK_ROOT)/$(PDK)/libs.tech/ngspice/models/cornerMOSlv.lib" || (echo "Missing SG13G2 LV corner model file"; exit 1)
	@echo "PDK_ROOT=$(PDK_ROOT) PDK=$(PDK)"
	@git -C "$(PDK_ROOT)" rev-parse HEAD

pdk-audit: check-env
	$(PYTHON) scripts/pdk_audit.py --pdk-root "$(PDK_ROOT)" --variant "$(PDK)"

xschem-netlist: check-env
	@command -v xschem >/dev/null || (echo "Missing xschem"; exit 1)
	mkdir -p sim/generated
	XSCHEM_LIBRARY_PATH="$(PDK_ROOT)/$(PDK)/libs.tech/xschem" xschem -n -q -x -o sim/generated schematic/ota_core.sch

bias-sweep: check-env
	mkdir -p sim/generated sim/results
	$(PYTHON) scripts/render_deck.py sim/bias_sweep_template.sp sim/generated/bias_sweep.sp --pdk-root "$(PDK_ROOT)"
	cd sim/results && $(NGSPICE) -b ../generated/bias_sweep.sp

sim-op: check-env
	@test -n "$(VBN)" -a -n "$(VBP)" || (echo "Usage: make sim-op VBN=<volts> VBP=<volts>"; exit 2)
	mkdir -p sim/generated sim/results
	$(PYTHON) scripts/render_deck.py sim/ota_dc_template.sp sim/generated/ota_dc.sp --pdk-root "$(PDK_ROOT)" --vbn "$(VBN)" --vbp "$(VBP)"
	cd sim/results && $(NGSPICE) -b ../generated/ota_dc.sp

sim-ac: check-env
	@test -n "$(VBN)" -a -n "$(VBP)" || (echo "Usage: make sim-ac VBN=<volts> VBP=<volts>"; exit 2)
	mkdir -p sim/generated sim/results
	$(PYTHON) scripts/render_deck.py sim/ota_ac_template.sp sim/generated/ota_ac.sp --pdk-root "$(PDK_ROOT)" --vbn "$(VBN)" --vbp "$(VBP)"
	cd sim/results && $(NGSPICE) -b ../generated/ota_ac.sp

sim-tran: check-env
	@test -n "$(VBN)" -a -n "$(VBP)" || (echo "Usage: make sim-tran VBN=<volts> VBP=<volts>"; exit 2)
	mkdir -p sim/generated sim/results
	$(PYTHON) scripts/render_deck.py sim/ota_transient_template.sp sim/generated/ota_transient.sp --pdk-root "$(PDK_ROOT)" --vbn "$(VBN)" --vbp "$(VBP)"
	cd sim/results && $(NGSPICE) -b ../generated/ota_transient.sp

sim-cm: check-env
	@test -n "$(VBN)" -a -n "$(VBP)" || (echo "Usage: make sim-cm VBN=<volts> VBP=<volts>"; exit 2)
	mkdir -p sim/generated sim/results
	$(PYTHON) scripts/render_deck.py sim/ota_cm_template.sp sim/generated/ota_cm.sp --pdk-root "$(PDK_ROOT)" --vbn "$(VBN)" --vbp "$(VBP)"
	cd sim/results && $(NGSPICE) -b ../generated/ota_cm.sp

sim-psrr: check-env
	@test -n "$(VBN)" -a -n "$(VBP)" || (echo "Usage: make sim-psrr VBN=<volts> VBP=<volts>"; exit 2)
	mkdir -p sim/generated sim/results
	$(PYTHON) scripts/render_deck.py sim/ota_psrrp_template.sp sim/generated/ota_psrrp.sp --pdk-root "$(PDK_ROOT)" --vbn "$(VBN)" --vbp "$(VBP)"
	cd sim/results && $(NGSPICE) -b ../generated/ota_psrrp.sp
	$(PYTHON) scripts/render_deck.py sim/ota_psrrn_template.sp sim/generated/ota_psrrn.sp --pdk-root "$(PDK_ROOT)" --vbn "$(VBN)" --vbp "$(VBP)"
	cd sim/results && $(NGSPICE) -b ../generated/ota_psrrn.sp

sim-all: sim-op sim-ac sim-cm sim-psrr sim-tran

drc lvs pex gds:
	@echo "Not yet configured: use the exact technology/runset files from your pinned IHP PDK."
	@echo "See docs/physical_flow.md. No DRC/LVS/PEX/GDS success is claimed."
	@exit 2

clean:
	rm -rf sim/generated/* sim/results/* layout/generated/* layout/extracted/*
