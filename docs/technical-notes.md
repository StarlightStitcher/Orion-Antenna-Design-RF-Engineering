# ORION technical portfolio notes

This document expands on the engineering methods and reasoning behind the projects summarized in the repository README.

## 1. 5.8 GHz probe-fed patch antenna array

### Design basis

The array was developed as four rectangular probe-fed patch elements on a 1.5 mm FR4 epoxy substrate with relative permittivity \(\varepsilon_r = 4.4\). MATLAB calculations were used to estimate the patch width, effective dielectric constant, effective length, and coaxial probe-feed position before building the HFSS model.

The reported single-element design values were approximately:

| Parameter | Calculated value |
|---|---:|
| Substrate relative permittivity | 4.4 |
| Effective relative permittivity | 3.860893 |
| Effective patch length | 11.793817 mm |
| Patch width | 15.728265 mm |
| Substrate thickness | 1.5 mm |
| Probe-feed x position | 4.973753 mm |
| Probe-feed y position | 7.864133 mm |
| Target feed impedance | 50 Ω |

### HFSS model and evaluation

The single-element geometry was replicated into a 2 × 2 array. The modeled structure included the ground plane, FR4 substrate, copper patches, and coaxial probe feeds. A frequency sweep was used to inspect the four element S11 responses.

The reported results showed resonant minima near 5.8 GHz and return loss below −10 dB at or near the target frequency for all four elements. Two similar response pairs appeared. The project discussion attributes the difference between the pairs to the elements' different electromagnetic environments within the finite array, including edge effects and mutual coupling.

These results are simulation outcomes; they should not be described as measured array performance unless corresponding physical measurements are separately documented.

## 2. RF hyperthermia and tissue-model investigation

### Electromagnetic model

A 2 × 2 patch-array model was investigated at 5.8 GHz. A simplified head phantom was represented using concentric spherical tissue regions for skin, cortical bone, and brain grey matter. Dielectric properties were imported from a tissue-property data source and used in the HFSS model.

The simulation work examined:
- S11 response before and after introducing the tissue phantom;
- changes in resonant behavior associated with dielectric loading;
- electric- and magnetic-field distributions;
- SAR distribution within the modeled tissue volume.

The tissue-loaded model showed a shift in the S11 response relative to the isolated array. The SAR visualization showed a nonuniform, spatially concentrated distribution. The plotted maximum in the supplied SAR view is approximately 24.5 W/kg; this is a model output and must be interpreted with its simulation setup, averaging definition, material assumptions, and exposure conditions.

### Separate laboratory measurement

The accompanying experiment used skin-mimicking gel and a 2.35 GHz antenna setup in an RF chamber. Two fiber-optic temperature sensors were placed at different depths in the gel. Under the low-gain conditions described in the report, the temperature traces did not show an increase.

The 2.35 GHz laboratory setup and the 5.8 GHz HFSS tissue-model study are distinct parts of the investigation. The temperature experiment therefore does not validate heating predicted by the 5.8 GHz simulation. The negative temperature result is retained because it is an important part of the experimental record.

## 3. MATLAB computation and visualization

MATLAB supported antenna calculations and the visualization of exported Ansys field data. The supplied plotting utilities include routines for:
- 2D line plots, including S11 data;
- 3D scatter visualization of far-field or gain data;
- plotting Ansys `.aedtplt` field exports;
- dense volumetric point-cloud views;
- mesh and slice visualizations.

The visualization scripts are post-processing tools. They do not replace the underlying HFSS model or independently establish the physical accuracy of the simulation.

## 4. Related imaging and signal-processing coursework

The Fourier-transform assignment explores 2D FFTs, k-space, phase-component swapping, and low-pass / high-pass filtering in MATLAB. It demonstrates computational signal and image-processing skills, but it is a separate exercise from the antenna and RF projects. It is therefore treated as supporting coursework rather than as an antenna-design result.

## 5. Engineering interpretation and limitations

- HFSS plots are numerical simulation results, not direct measurements.
- The simplified spherical tissue phantom does not reproduce the full anatomical complexity or variability of a human head.
- SAR depends on the model geometry, material properties, excitation, boundary conditions, and averaging method. A plotted maximum alone is not a safety or clinical conclusion.
- The laboratory temperature traces did not demonstrate heating under the reported test conditions.
- The RF hyperthermia work is an academic engineering investigation, not a clinically validated treatment device.

## Source material

The project documentation is based on the supplied course reports and working files:
- *HW 5: 5.8 GHz Probe Fed Patch Antenna Array*;
- *HW 6: Hyperthermia Measurements*;
- *HW 7: Fourier Transform*;
- MATLAB antenna-calculation and Ansys field-plotting scripts;
- exported HFSS field plots and model visualizations.
