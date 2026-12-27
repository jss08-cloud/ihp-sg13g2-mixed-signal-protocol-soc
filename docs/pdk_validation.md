# PDK validation before simulation or layout

This project uses the IHP SG13G2 low-voltage MOS primitives. The official IHP documentation identifies the Xschem symbols and ngspice model mapping. Still, pin the exact local PDK commit and validate the installed files before claiming a run.

## Verified SG13G2 identifiers

From the IHP OpenPDK documentation:
- Xschem symbols: `sg13_lv_nmos` and `sg13_lv_pmos`.
- These symbols netlist as subcircuit instances (SPICE prefix X), not primitive MOS M-instances.
- The model subcircuits use the same identifiers `sg13_lv_nmos` and `sg13_lv_pmos`.
- User parameters include `w` (total width), `l` (channel length), `ng` (gate/finger count), and `m` (multiplicity).
- The documented nominal LV corner selector is `cornerMOSlv.lib`, section `mos_tt`.
- The family model file is `sg13g2_moslv_mod.lib`, included by the corner selector.

Expected installed locations in the official repository layout:
`$PDK_ROOT/ihp-sg13g2/libs.tech/ngspice/models/cornerMOSlv.lib`
and
`$PDK_ROOT/ihp-sg13g2/libs.tech/xschem/sg13g2_pr/`.

These names are documented upstream; confirm the exact files exist in your pinned checkout. Source: https://ihp-open-pdk-docs.readthedocs.io/en/latest/contents/device_libraries/mosfets.html

## Pin the PDK

```bash
git -C "$PDK_ROOT" rev-parse HEAD
git -C "$PDK_ROOT" status --short
```

Record commit and working-tree state in docs/tool_versions.txt.

## Confirm model and symbol files

```bash
test -f "$PDK_ROOT/ihp-sg13g2/libs.tech/ngspice/models/cornerMOSlv.lib"
test -f "$PDK_ROOT/ihp-sg13g2/libs.tech/xschem/sg13g2_pr/sg13_lv_nmos.sym"
test -f "$PDK_ROOT/ihp-sg13g2/libs.tech/xschem/sg13g2_pr/sg13_lv_pmos.sym"
```

Inspect model files to confirm allowed process sections, temperature range, legal device voltages and any simulator options. The LV MOS model file documents a maximum drain-source voltage of 1.5 V and a model geometry range; verify these values against your exact pinned PDK revision and design rules. Do not exceed device limits.

## Xschem setup

The IHP documentation instructs users to run the PDK Xschem setup installer from:
`$PDK_ROOT/ihp-sg13g2/libs.tech/xschem/`
using `python3 install.py`. This builds/installs the PSP103 NQS OSDI model and sets up ngspice configuration. Check the installer output and confirm the OSDI binary exists before simulating.

## Model corners

The documented corner selector includes sections such as `mos_tt`, `mos_ss`, and `mos_ff`, with mixed corners also present. Inspect the local file before scripting PVT; do not assume every corner section is available in every revision.

## Device sizing and symbol parameters

The documented Xschem MOS parameters are w, l, ng, m, and model. The parameter `w` is total device width; `ng` is number of gate fingers; `m` is multiplicity. Inspect the exact symbol template and extracted netlist before using finger or multiplier conventions in layout.

## Physical-verification setup

```bash
find "$PDK_ROOT" -type f | grep -Ei 'drc|lvs|netgen|magic|klayout|pex|extract' | sort
```

Use only the setup files/runsets in the pinned PDK. Validate commands against an official reference design. Do not invent a Magic technology name, Netgen setup path, KLayout runset, or extraction command.
