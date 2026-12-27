# Circuit architecture

## Signal path
The first stage is an NMOS differential pair with PMOS mirror load. Its single-ended output N1ST drives the gate of the second NMOS common-source stage. A PMOS current source loads the second stage. A series RZ-CC branch connects N1ST to VOUT.

## Node naming and connectivity
- VINP/VINN: differential inputs.
- NTAIL: common source of M1/M2 and drain of M5.
- N2: drain of M2 and diode-connected M3 node.
- N1ST: drain of M1 and M4; first-stage output and M6 gate.
- VOUT: M6/M7 drain node.
- VBN/VBP: external NMOS/PMOS bias.
- VDD/VSS: supplies.

M1: drain N1ST, gate VINP, source NTAIL, bulk VSS.
M2: drain N2, gate VINN, source NTAIL, bulk VSS.
M3: drain/gate N2, source/bulk VDD.
M4: drain N1ST, gate N2, source/bulk VDD.
M5: drain NTAIL, gate VBN, source/bulk VSS.
M6: drain VOUT, gate N1ST, source/bulk VSS.
M7: drain VOUT, gate VBP, source/bulk VDD.
RZ and CC are in series between N1ST and VOUT.

Check mirror polarity and current steering in the first DC run. Keep connectivity identical across schematic, netlist and layout.

## Bias and stability
Use external ideal VBN/VBP sources for initial core characterisation. Add an on-chip bias generator only after the OTA core is stable and layout-verified. Measure phase margin with a loop-gain testbench; closed-loop step response is a cross-check, not a substitute. Sweep RZ and CC using the actual PDK models and extracted parasitics.
