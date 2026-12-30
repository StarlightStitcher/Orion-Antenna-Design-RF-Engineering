# Results, validation, and limitations

## Evidence categories

ORION contains several kinds of engineering evidence. They should remain distinct in project descriptions and technical discussions.

| Evidence type | Examples in ORION | What it supports |
|---|---|---|
| Analytical calculation | MATLAB patch sizing and probe-feed calculations | Initial geometry and design estimates |
| Electromagnetic simulation | HFSS S11, field, gain, and SAR plots | Predicted behavior under modeled conditions |
| Physical prototype | Fabricated 2.4 GHz patch antenna | Antenna fabrication experience |
| Laboratory measurement | FieldFox characterization and gel temperature traces | Observed behavior in the stated test setup |
| Post-processing | MATLAB plots of CSV and AEDTPLT exports | Interpretation and communication of data |

## 2.4 GHz patch antenna

The HW 3 report records a simulated S11 minimum of approximately −17 dB near 2.40 GHz and a measured resonance near 2.408 GHz with measured S11 of −12.81 dB using a Keysight FieldFox. The simulation and measurement are distinct evidence types.

## 5.8 GHz array

The course report describes four simulated S11 responses with resonant behavior near 5.8 GHz and return loss below −10 dB at or near the target frequency. The two response pairs are discussed in relation to array geometry and mutual coupling.

## 2.4 GHz dipole and simplified pregnancy phantom

The HW 2 HFSS report documents S11, far-field gain, electric- and magnetic-field, magnetic-flux-density, and average-SAR visualizations for a 2.4 GHz dipole near a simplified skin-and-muscle phantom. These are simulation outputs, not measurements on a person or clinical safety findings.

## Hyperthermia investigation

The HFSS tissue-model work produced field and SAR visualizations. The supplied SAR plot reports a maximum of approximately 24.5 W/kg. This is a simulation-specific plotted value, not a clinical exposure assessment.

The separate physical experiment used a 2.35 GHz antenna setup and skin-mimicking gel. The two temperature channels showed slight downward drift rather than a measurable increase during the reported low-gain test. The experimental result should be presented honestly as a non-heating outcome under those conditions.

## Claims intentionally not made

This portfolio does not claim:
- clinical validation or therapeutic efficacy;
- that the 2.35 GHz experiment validates the 5.8 GHz HFSS model;
- that simulated SAR values establish safe or unsafe human exposure;
- that simulated antenna performance is equivalent to measured performance.


## 2.4 GHz dipole and pregnancy-phantom simulation

The supplied HFSS report documents a 2.4 GHz dipole model near a simplified skin-and-muscle pregnancy phantom, with S11, gain, magnetic-field, electric-field, magnetic-flux-density, and average-SAR plots. These are simulated results from a simplified model. They do not establish measured exposure in a person, clinical safety, or biological outcomes.

