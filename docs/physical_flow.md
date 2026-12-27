# Physical-design flow configuration

Exact Magic/KLayout technology setup, Netgen setup, DRC deck, extraction options and CLI depend on the pinned IHP PDK revision. They are intentionally not guessed here.

## Layout checklist
- Symmetric M1/M2 placement and routing.
- Matched orientation and surroundings.
- Common-centroid/interdigitated arrangement where justified by device geometry.
- Dummy fingers where required.
- Adjacent M3/M4 mirror pair with symmetric gate routing.
- Short RZ-CC connection between N1ST and VOUT.
- Keep input routes away from VOUT.
- Guard rings where supported and permitted.
- Substrate/well taps at PDK-required density.
- Wide VDD/VSS rails and via arrays.
- Bias routing away from sensitive inputs.
- Pin names and order identical to schematic.

## Verification
DRC: use IHP-provided technology/rules; pass means zero unwaived violations.
LVS: use IHP Netgen setup; pass means devices, nets and pins match with no unexplained mismatch.
PEX: use supported extraction deck; re-run OP, AC, transient and PVT on extracted netlist.
GDS: export only after DRC/LVS pass; preserve editable layout source and exact export command.
Save complete logs, tool versions, PDK commit and command lines.
