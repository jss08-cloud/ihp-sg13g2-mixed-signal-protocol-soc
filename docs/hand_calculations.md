# First-pass hand calculations and device table

These are estimates to seed PDK sweeps, not final device sizes or verified results.

## First-stage transconductance
For a conventional Miller-compensated two-stage OTA, use GBW ~= gm1/(2*pi*CC). With GBW=5 MHz and CC=1 pF:
gm1 = 2*pi*5e6*1e-12 = 31.4 uS.
At a trial gm/ID=15 V^-1, each input device current is about 2.09 uA; tail current is about 4.18 uA at zero differential input.

## Second stage
Try gm6 around 140 uS. At gm/ID=10 V^-1, ID6 is about 14 uA. The rough output-pole estimate gm6/(2*pi*CL) is 11.1 MHz for CL=2 pF. This estimate does not replace loop-gain simulation.

## Compensation and power
A common first estimate is RZ near 1/gm6: 7.14 kohm for gm6=140 uS. Sweep RZ and CC. With 4.2 uA tail current and roughly 14 uA second-stage current, expect about 22-26 uW at 1.2 V before extra bias overhead. Verify supply current from OP.

## Candidate starting device table (NOT PDK-optimised)
All dimensions are total W, not per-finger W. IHP SG13G2 symbols document w, l, ng (gate/finger count), m (multiplicity); confirm actual geometry after netlisting/layout.

| Device | Type | W total | L | ng | m | Intended region |
|---|---|---:|---:|---:|---:|---|
| M1 | LV NMOS | 4 um | 0.26 um | 4 | 1 | Saturation |
| M2 | LV NMOS | 4 um | 0.26 um | 4 | 1 | Saturation |
| M3 | LV PMOS | 8 um | 0.26 um | 4 | 1 | Saturation |
| M4 | LV PMOS | 8 um | 0.26 um | 4 | 1 | Saturation |
| M5 | LV NMOS | 3 um | 0.52 um | 3 | 1 | Saturation |
| M6 | LV NMOS | 8 um | 0.26 um | 4 | 1 | Saturation |
| M7 | LV PMOS | 16 um | 0.26 um | 4 | 1 | Saturation |

These are trial geometries only. The official LV MOS model documents a minimum channel length of 0.13 um and model maximum VDS of 1.5 V; verify exact geometry and voltage limits in your installed PDK. These trial sizes must be tuned from actual gm/ID and DC operating-point results.

## Device sizing method
1. Run ID-VGS sweeps at intended VDS and VSB.
2. Extract gm/ID, ID/W and gds/ID.
3. Select widths and lengths from PDK data, not generic mobility assumptions.
4. Verify all seven devices' operating regions and saturation margin in the complete OTA.
5. Repeat at process and temperature corners.
