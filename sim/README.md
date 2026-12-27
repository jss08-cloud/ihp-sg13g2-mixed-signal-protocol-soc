# Simulation directory

Complete docs/pdk_validation.md before running any transistor-level deck. Use exact model includes and model identifiers from the pinned IHP PDK; this repository does not guess them.

Recommended order: device characterisation; DC operating point; differential AC and loop-gain; common-mode gain; PSRR; unity-feedback transient/slew; legal PVT matrix; post-layout extracted simulation. Every result must record testbench, conditions, tool version and PDK commit.
