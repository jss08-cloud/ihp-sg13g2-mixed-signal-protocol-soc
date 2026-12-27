# IHP SG13G2 Miller OTA — SMACD 2027

A reproducible open-source analog design project targeting the IHP SG13G2 130 nm CMOS PDK.

> **Status: scaffold / not yet simulated or physically verified.** This repository intentionally contains no fabricated performance claims. PDK model names, model sections, device parameters, DRC/LVS runsets, and extraction commands must be taken from the exact installed PDK revision and recorded in `docs/pdk_validation.md`.

## Design objective

Build a compact two-stage Miller-compensated CMOS OTA and verify it through:

1. PDK device characterisation and hand sizing.
2. Xschem schematic capture and ngspice DC/AC/transient/PVT simulation.
3. Magic/KLayout physical layout.
4. DRC, Netgen LVS, parasitic extraction and post-layout simulation.
5. Reproduction from a clean clone using Make targets.

The initial architecture uses an NMOS differential pair, PMOS active load, NMOS tail source, and a second common-source gain stage with PMOS current-source load. Biases are initially external so that the core can be characterised independently.

## Important design status

- Process target: IHP SG13G2 130 nm.
- Nominal supply target: 1.2 V, subject to selected-device voltage limits.
- Initial load target: 2 pF.
- Initial compensation target: 1 pF, to be swept.
- Performance numbers in `docs/specification.md` are **targets only**.
- No DRC, LVS, PEX, GDS, or PVT result is claimed until generated and checked with the actual PDK.

## Repository map

- `schematic/`: Xschem design and testbench schematics.
- `sim/`: ngspice testbenches and model configuration template.
- `layout/`: Magic/KLayout layout sources and generated outputs.
- `scripts/`: validation, simulation, and report helpers.
- `docs/`: architecture, sizing, PDK validation, results, and AI disclosure.
- `paper/`: four-page challenge report source and figures.

## Getting started

1. Install the official IHP Open PDK and the open-source tools.
2. Record the exact PDK commit and tool versions in `docs/tool_versions.txt`.
3. Read `docs/pdk_validation.md` before editing model includes or device names.
4. Run:

```bash
make help
make check-env
make pdk-audit
```

Simulation targets are deliberately gated until the local PDK model configuration is complete. This avoids silently using an incorrect model or inventing PDK-specific identifiers.

## License

Design source and scripts: Apache-2.0 (see `LICENSE`). Documentation: CC-BY-4.0 unless a file states otherwise.
