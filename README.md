<p align="center">
  <img src="assets/orion-banner.png" alt="ORION — Antenna Design and RF Engineering" width="100%">
</p>

# ORION — Antenna Design & RF Engineering

<p align="center">
  <strong>Electromagnetic design, RF simulation, measurement, and biomedical applications</strong><br>
  MATLAB · Ansys HFSS · RF instrumentation · Antenna prototyping
</p>

ORION is a portfolio of antenna and radio-frequency engineering work developed through biomedical and electrical engineering projects. It documents the path from analytical design and numerical modeling to electromagnetic simulation, physical prototyping, and laboratory measurement.

The work is organized around three technical themes: **microstrip antenna design**, **antenna arrays**, and **RF interaction with biological tissue**. The wearable wireless-biometric system is now documented separately in [HERMES](https://github.com/StarlightStitcher/HERMES-Wireless-Biometric-Transmission).

![Conceptual 2 × 2 probe-fed patch array](assets/orion-array-concept.svg)

<sub>Conceptual illustration of the documented 5.8 GHz array geometry; not a screenshot or field result from Ansys HFSS.</sub>

## Project highlights

### 01 · 2.4 GHz dipole and simplified pregnancy phantom

**RF exposure modeling · tissue layers · SAR visualization**

A 2.4 GHz dipole antenna was modeled in Ansys HFSS alongside a simplified pregnancy phantom composed of skin and muscle structures. The report describes imported wet-skin and muscle dielectric properties, an S11 response, far-field gain, electric- and magnetic-field visualizations, and average SAR distribution. These are simulation outputs from a simplified geometry, not a clinical exposure assessment or safety determination.

**Tools:** Ansys HFSS, MATLAB

### 02 · 2.4 GHz microstrip patch antenna

**Design → simulation → fabrication → measurement**

A rectangular microstrip patch antenna was designed around a 1.5 mm FR4 substrate. MATLAB calculations were used to estimate patch geometry and feed location; the design was modeled in Ansys HFSS, fabricated using copper tape and FR4, and characterized with a Keysight FieldFox.

The course report records a simulated S11 minimum of approximately −17 dB near 2.40 GHz and a measured resonance near 2.408 GHz with measured S11 of −12.81 dB. These values are kept distinct as simulation and physical measurement.

**Tools:** MATLAB, Ansys HFSS, Keysight FieldFox

### 03 · 5.8 GHz probe-fed patch antenna array

**A 2 × 2 array with individually evaluated element response**

A four-element rectangular patch array was designed for 5.8 GHz on a 1.5 mm FR4 substrate (relative permittivity 4.4). MATLAB calculations informed the patch dimensions and coaxial probe-feed locations. The array was modeled in Ansys HFSS and evaluated using S-parameter results.

The simulated array showed resonant behavior near the target band, with all four element responses meeting the project's −10 dB return-loss criterion at or near 5.8 GHz. The two pairs of S11 curves differed, providing an opportunity to examine the influence of element position and mutual coupling.

**Tools:** MATLAB, Ansys HFSS

### 04 · RF hyperthermia and biological-tissue modeling

**Biomedical electromagnetics · tissue loading · SAR**

A 2 × 2 patch-array design was investigated for an RF hyperthermia application. A simplified layered head model represented skin, cortical bone, and brain tissue using dielectric properties from a published tissue-property reference. HFSS simulations examined antenna matching in the presence of the tissue model and visualized specific absorption rate (SAR). The supplied SAR visualization reports a plotted maximum of approximately 24.5 W/kg; this is a model output, not a clinical exposure or safety conclusion.

A separate laboratory experiment used skin-mimicking gel, fiber-optic temperature probes, an RF chamber, and a 2.35 GHz antenna setup. The measured temperature traces did not show a temperature rise under the reported low-gain conditions. This is documented as an experimental limitation, not as successful heating validation of the 5.8 GHz simulation.

**Tools:** Ansys HFSS, MATLAB, RF chamber, fiber-optic temperature sensors, Keysight FieldFox

### Related project · HERMES wearable biometric system

The wearable sensing and RF-transmission project has its own repository: [HERMES — Wearable Biometric Data Transmission System](https://github.com/StarlightStitcher/HERMES-Wireless-Biometric-Transmission). It documents the Arduino Leonardo, MAX30102, DHT22, nRF24L01+ radio, and custom 2.4 GHz patch antenna, while preserving the source report's validation boundary around receiver-side wireless testing.

## Technical capabilities demonstrated

| Area | Work represented |
|---|---|
| Antenna design | Rectangular microstrip patches, probe-fed elements, 2 × 2 arrays |
| RF simulation | HFSS geometry, frequency sweeps, field visualization, tissue loading |
| RF characterization | S11 / return loss, resonant frequency, impedance matching |
| Biomedical electromagnetics | Layered tissue model, SAR distribution, RF hyperthermia investigation |
| Prototyping | Antenna fabrication and RF measurement |
| Computation | MATLAB design calculations, data processing, and visualization |



## Repository contents

- `README.md` — portfolio overview and project summaries
- `docs/` — detailed technical notes, methods, results, and limitations
- `assets/` — project banner and a clearly labeled conceptual array illustration

## Technical documentation

- [Detailed technical notes](docs/technical-notes.md) — design basis, simulation approach, and interpretation.
- [Results and limitations](docs/results-and-limitations.md) — separates analytical, simulated, and measured evidence.
- [MATLAB scripts](scripts/README.md) — selected calculation and post-processing utilities.

## Scope and interpretation

ORION includes coursework-based designs, simulations, prototypes, and laboratory investigations. Simulation results are identified as simulation results; physical measurements are described separately. The hyperthermia study is an engineering investigation and is **not** evidence of a clinically validated treatment system or a demonstrated therapeutic heating outcome.

## Archive status

The ORION portfolio documentation is complete for the source materials currently available. The repository includes the project summaries, technical notes, evidence/limitations summary, MATLAB utility scripts, existing banner, and conceptual array illustration. Original HFSS project files and raw measurement exports were not part of the supplied archive and have not been reconstructed.

## About

ORION reflects an interest in the intersection of RF engineering and biomedical technology—particularly antennas, sensors, wireless instrumentation, and electromagnetic interaction with biological tissue.
