# Mandatory PDK validation before simulation or layout

This project intentionally does not hard-code unverified IHP model identifiers, include paths, corner names, Magic technology names, Netgen setup names or DRC runset names.

## Pin the PDK
```bash
git -C "$PDK_ROOT" rev-parse HEAD
git -C "$PDK_ROOT" status --short
```
Record the commit and working-tree state in docs/tool_versions.txt.

## Find actual models
```bash
find "$PDK_ROOT" -type f \( -iname '*.lib' -o -iname '*.spice' -o -iname '*.spi' -o -iname '*.corner' \) | sort
```
Inspect PDK documentation and model files to determine exact LV NMOS/PMOS model names, include files, simulator options, corner sections, temperature range and legal supply. Check whether ngspice needs OSDI/Verilog-A support. Never copy identifiers from another PDK revision.

## Find symbols and physical setup
```bash
find "$PDK_ROOT" -type f \( -iname '*.sym' -o -iname '*.sch' -o -iname '*.tcl' \) | grep -Ei 'sg13|xschem|magic' | head -300
find "$PDK_ROOT" -type f | grep -Ei 'drc|lvs|netgen|magic|klayout|pex|extract' | sort
```
Inspect official MOS symbol parameter conventions for width, length, fingers and multiplier.

## Local configuration
Create an untracked sim/pdk_config.local with the verified model include path, exact NMOS/PMOS model identifiers, exact corner section names, required simulator options, legal voltage range and temperature range. Do not commit proprietary or generated model files.

## Validation sequence
1. Run an official IHP MOSFET example unchanged.
2. Confirm model loading and operating point.
3. Run an official inverter or common-source example.
4. Confirm polarity and current conventions.
5. Only then adapt this project's decks.
6. Validate Magic, KLayout, Netgen and extraction commands against an official reference design before using them here.
