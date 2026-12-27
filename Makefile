SHELL := /bin/bash
.DEFAULT_GOAL := help
PDK_ROOT ?= $(HOME)/eda/IHP-Open-PDK
PDK ?= ihp-sg13g2
PYTHON ?= python3
NGSPICE ?= ngspice
.PHONY: help check-env pdk-audit characterize sim-op sim-ac sim-tran sim-all drc lvs pex gds clean
help:
	@echo "Targets: check-env pdk-audit characterize sim-op sim-ac sim-tran drc lvs pex gds clean"
check-env:
	@command -v $(PYTHON) >/dev/null || (echo "Missing Python"; exit 1)
	@command -v $(NGSPICE) >/dev/null || echo "WARN: ngspice not found"
	@command -v xschem >/dev/null || echo "WARN: xschem not found"
	@command -v magic >/dev/null || echo "WARN: Magic not found"
	@command -v klayout >/dev/null || echo "WARN: KLayout not found"
	@command -v netgen >/dev/null || echo "WARN: Netgen not found"
	@test -d "$(PDK_ROOT)" || (echo "PDK_ROOT not found: $(PDK_ROOT)"; exit 1)
	@echo "PDK_ROOT=$(PDK_ROOT) PDK=$(PDK)"
	@git -C "$(PDK_ROOT)" rev-parse HEAD 2>/dev/null || true
pdk-audit: check-env
	$(PYTHON) scripts/pdk_audit.py --pdk-root "$(PDK_ROOT)" --variant "$(PDK)"
characterize:
	@echo "Read docs/pdk_validation.md; identify actual models before using the template."
sim-op sim-ac sim-tran sim-all:
	@test -f sim/pdk_config.local || (echo "Create sim/pdk_config.local after PDK audit"; exit 2)
	@echo "Simulation decks require PDK-specific model configuration; see docs/pdk_validation.md."
drc lvs pex gds:
	@echo "Gated: configure exact IHP runsets and verify on official example first."
	@exit 2
clean:
	rm -rf sim/results/* layout/generated/* layout/extracted/*
