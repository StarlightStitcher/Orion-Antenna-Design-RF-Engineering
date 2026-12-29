# MATLAB scripts

This directory contains selected MATLAB utilities used in the ORION antenna and RF coursework.

| File | Purpose |
|---|---|
| `patch_calculations.m` | Calculates first-pass 5.8 GHz rectangular patch dimensions and an estimated 50 Ω probe-feed location. |
| `plot_s11.m` | Plots S11 data exported from Ansys as a CSV file. |
| `plot_aedtplt.m` | Parses common Ansys AEDTPLT node/element field exports and displays a 3D magnitude scatter plot. |
| `plot_temperature_traces.m` | Plots the two fiber-optic temperature channels from the RF chamber experiment. |

## Requirements

- MATLAB
- Symbolic Math Toolbox for `patch_calculations.m`
- Antenna Toolbox for `physconst('LightSpeed')` in `patch_calculations.m` (or replace it with the speed of light constant if that toolbox is unavailable)

## Running

Run the script or function from a MATLAB working directory containing its input data. For example:

```matlab
plot_s11("S11_Plot.csv");
plot_aedtplt("Average_SAR_Plot.aedtplt");
```

The temperature plotting script expects `Temp_V_Time_1.csv` and `Temp_V_Time_2.csv` in the current working directory.

These are post-processing and first-pass calculation utilities. They do not replace HFSS simulation setup or independent experimental validation.
