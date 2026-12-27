# IHP SG13G2 Miller OTA — SMACD 2027

A compact two-stage Miller-compensated OTA project targeting the IHP SG13G2 130 nm open PDK.

> **Status: design scaffold with an initial transistor-level Xschem core and ngspice templates. Not yet simulated or physically verified.** The numerical specifications and geometries are starting targets, not results. No DRC, LVS, PEX, GDS or silicon result is claimed.

## Architecture

- M1/M2: SG13G2 low-voltage NMOS differential pair.
- M3/M4: SG13G2 low-voltage PMOS current-mirror load.
- M5: NMOS tail-current source.
- M6/M7: second common-source gain stage and PMOS current-source load.
- RZ-CC: series Miller compensation.
- VBN/VBP: external bias pins for initial core characterisation.

The first version intentionally exposes bias pins rather than adding a bias generator. This reduces scope and makes the core easier to characterise.

## Targets (not measured results)

| Parameter | Target |
|---|---:|
| Nominal supply | 1.20 V, subject to device-terminal limit checks |
| Load | 2 pF |
| Initial CC | 1 pF, to be swept |
| DC gain | >=50 dB |
| GBW | >=5 MHz |
| Phase margin | >=55 degrees |
| CMRR | >=55 dB at 1 kHz |
| PSRR+/- | >=45 dB at 1 kHz |
| Slew rate | >=2 V/us |
| Quiescent power | <=100 uW |
| Temperature target | -40 C to +125 C, subject to model validity |

See docs/specification.md and docs/hand_calculations.md.

## PDK and model identifiers

The project targets `ihp-sg13g2`. The official IHP documentation identifies the Xschem symbols/model subcircuits `sg13_lv_nmos` and `sg13_lv_pmos`, with `w`, `l`, `ng` and `m` parameters. The documented ngspice corner selector is `cornerMOSlv.lib`, typical section `mos_tt`. Verify these files in the exact local PDK commit before running.

The PDK Xschem setup requires the IHP installer in `$PDK_ROOT/ihp-sg13g2/libs.tech/xschem/`; it installs the PSP103 NQS OSDI model needed by the MOS devices. Follow docs/pdk_validation.md.

## Quick start

```bash
git clone https://github.com/jss08-cloud/ihp-sg13g2-mixed-signal-protocol-soc.git
cd ihp-sg13g2-mixed-signal-protocol-soc

# Set PDK_ROOT to the directory containing ihp-sg13g2/
export PDK_ROOT="$HOME/eda/IHP-Open-PDK"

make check-env
make pdk-audit
make bias-sweep
```

Inspect `sim/results/bias_sweep.dat` and choose a convergent VBN/VBP operating point. Then run:

```bash
make sim-op VBN=<chosen-volts> VBP=<chosen-volts>
make sim-ac VBN=<chosen-volts> VBP=<chosen-volts>
make sim-tran VBN=<chosen-volts> VBP=<chosen-volts>
```

These templates are starting points. Check convergence, operating regions and measurement methodology; do not report target values as achieved results.

## Repository map

- `schematic/ota_core.sch`: initial Xschem transistor-level core.
- `sim/`: ngspice bias, DC, AC and transient templates.
- `scripts/`: PDK audit and deck rendering.
- `layout/`: physical-design source placeholder; no layout/GDS yet.
- `docs/`: architecture, sizing, PDK validation, physical flow and results ledger.
- `paper/`: four-page paper outline.

## Physical verification status

Magic/KLayout DRC, Netgen LVS, PEX and GDS export are not yet configured. The correct technology files and runsets must be selected from the pinned PDK revision and validated against an official IHP example before implementing those targets. See docs/physical_flow.md.

## Reproducibility

Record the PDK commit and tool versions in docs/tool_versions.txt. Do not commit PDK model files. Commit generated reports and final GDS only after they are actually produced and checked.

## AI-use disclosure

See docs/ai_usage.md. Edit it to reflect the actual human/AI work performed. The design owner must understand, reproduce and defend every result.

## License

Design source and scripts: Apache-2.0. Documentation: CC-BY-4.0. See LICENSE and LICENSE-DOCS.
