# First-pass hand calculations

These are estimates to seed PDK sweeps, not final device sizes.

## First-stage transconductance
For a conventional Miller-compensated two-stage OTA, use GBW ~= gm1/(2*pi*CC). With GBW=5 MHz and CC=1 pF:
gm1 = 2*pi*5e6*1e-12 = 31.4 uS.
At a trial gm/ID=15 V^-1, each input device current is about 2.09 uA; tail current is about 4.18 uA at zero differential input.

## Second stage
Try gm6 around 140 uS. At gm/ID=10 V^-1, ID6 is about 14 uA. The rough output-pole estimate gm6/(2*pi*CL) is 11.1 MHz for CL=2 pF. This estimate does not replace loop-gain simulation.

## Compensation and power
A common first estimate is RZ near 1/gm6: 7.14 kohm for gm6=140 uS. Sweep RZ and CC. With 4.2 uA tail current and roughly 14 uA second-stage current, expect about 22-26 uW at 1.2 V before extra bias overhead. Verify supply current from OP.

## Device sizing method
Do not calculate final W from generic mobility or threshold assumptions. Inspect the installed PDK; run ID-VGS sweeps at intended VDS/VSB; extract gm/ID, ID/W and gds/ID; choose geometry from the actual curves; verify saturation margin in the full OTA and across corners.

## Candidate geometry sweep (not final)
| Group | L candidates | W candidates |
|---|---|---|
| M1/M2 | 0.26, 0.39, 0.52 um | 2, 4, 6, 8 um |
| M3/M4 | 0.26, 0.39, 0.52 um | 4, 8, 12, 16 um |
| M5 | 0.39, 0.52, 0.78 um | 2, 3, 4, 6 um |
| M6 | 0.26, 0.39, 0.52 um | 4, 8, 12, 16 um |
| M7 | 0.26, 0.39, 0.52 um | 8, 12, 16, 24 um |

Candidate sweep points only. Confirm legal geometry, finger and voltage-class rules in the pinned PDK.
