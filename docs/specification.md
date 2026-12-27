# Design specification and targets

Status: pre-design targets, not measured or simulated results.

## Topology
Two-stage Miller-compensated CMOS OTA: M1/M2 NMOS differential pair; M3/M4 PMOS current-mirror active load; M5 NMOS tail source; M6 NMOS common-source second stage; M7 PMOS current-source load. RZ in series with CC connects first-stage output N1ST to VOUT. VBN and VBP are external bias pins initially.

| Parameter | Initial target | Conditions |
|---|---:|---|
| Process | IHP SG13G2 130 nm | Pin exact PDK commit |
| VDD | 1.20 V | Only after device voltage-limit check |
| VSS | 0 V | Ground |
| Load | 2 pF | External testbench capacitor |
| CC | 1 pF starting value | Sweep and optimise |
| RZ | Start near 1/gm6 | Sweep around extracted gm6 |
| DC gain | >=50 dB | Typical, 27 C |
| GBW | >=5 MHz | CL=2 pF |
| Phase margin | >=55 degrees | Proper loop-gain measurement |
| CMRR | >=55 dB | 1 kHz, same bias point |
| PSRR+/- | >=45 dB | 1 kHz, report rails separately |
| Slew rate | >=2 V/us | State input step and load |
| Settling | <=2 us to 1% | State closed-loop gain and step |
| Quiescent power | <=100 uW | Exclude external load power |
| Temperature | -40 C to +125 C | Only supported model range |
| Core area | <=0.03 mm2 | Initial goal, not a guarantee |

At non-nominal corners, initial goals are gain >=45 dB, GBW >=3 MHz, PM >=45 degrees and power <=100 uW. Confirm legal supply and temperature limits in the PDK.

Do not claim rail-to-rail operation. Measure input common-mode range and output swing after DC convergence. Every result must identify project commit, PDK commit, model section, temperature, supply, load, simulator version and testbench.
