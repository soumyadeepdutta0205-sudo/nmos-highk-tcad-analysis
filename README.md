# Comparative TCAD Analysis of Planar and Gate-All-Around NMOS Transistors Using High-K Dielectrics

![Technology](https://img.shields.io/badge/Technology-TCAD-blue)
![Device](https://img.shields.io/badge/Device-NMOS-orange)
![Simulation](https://img.shields.io/badge/Simulation-Synopsys%20Sentaurus-green)
![Focus](https://img.shields.io/badge/Focus-Device%20Characterization-purple)

## Overview

This project presents a comparative Technology Computer-Aided Design (TCAD) study of planar and Gate-All-Around (GAA) NMOS transistor architectures, focusing on the influence of gate dielectric material and device scaling on electrical characteristics.

Using **Synopsys Sentaurus TCAD**, multiple NMOS device structures were modelled and simulated to investigate the effects of conventional silicon dioxide (SiO₂) and high-k hafnium dioxide (HfO₂) gate dielectrics.

The study covers three planar transistor gate lengths and four GAA dielectric configurations. Electrical characteristics are extracted and compared to understand the relationship between device architecture, dielectric engineering, and transistor performance.

The project also includes hybrid gate dielectric configurations in the GAA structure, allowing investigation of asymmetric dielectric arrangements.

## Project Objectives

The primary objectives are:

- Design and simulate planar NMOS structures at different gate lengths.
- Investigate the impact of replacing SiO₂ with HfO₂ as the gate dielectric.
- Develop and characterize a 15 nm Gate-All-Around NMOS structure.
- Compare uniform and hybrid dielectric configurations in GAA devices.
- Extract and analyse electrical characteristics from TCAD simulation results.
- Evaluate the influence of gate dielectric engineering on drain current, transconductance, subthreshold behaviour, and gate capacitance.
- Compare device performance across different architectures and material configurations.

## Device Configurations

A total of **10 device configurations** are considered.

### 1. Planar NMOS Transistors

Three gate lengths are investigated, each with two gate dielectric materials.

| Device | Gate Length | Gate Dielectric |
|---|---:|---|
| Planar NMOS 1 | 15 nm | SiO₂ |
| Planar NMOS 2 | 15 nm | HfO₂ |
| Planar NMOS 3 | 25 nm | SiO₂ |
| Planar NMOS 4 | 25 nm | HfO₂ |
| Planar NMOS 5 | 45 nm | SiO₂ |
| Planar NMOS 6 | 45 nm | HfO₂ |

### 2. Gate-All-Around NMOS Transistors

A 15 nm GAA architecture is investigated using four dielectric configurations.

| Device | Left-Side Dielectric | Right-Side Dielectric | Configuration |
|---|---|---|---|
| GAA NMOS 1 | SiO₂ | SiO₂ | Uniform SiO₂ |
| GAA NMOS 2 | HfO₂ | HfO₂ | Uniform HfO₂ |
| GAA NMOS 3 | SiO₂ | HfO₂ | Hybrid SiO₂/HfO₂ |
| GAA NMOS 4 | HfO₂ | SiO₂ | Hybrid HfO₂/SiO₂ |

The hybrid configurations are included to examine the effect of asymmetric dielectric placement on device characteristics.

## Simulation Methodology

The project follows a TCAD-based device simulation workflow.

1. **Device Structure Definition:** Define the transistor geometry, semiconductor regions, gate stack, source, drain, and body regions.
2. **Material Assignment:** Assign semiconductor and dielectric material properties for each configuration.
3. **Mesh Generation:** Generate the computational mesh to resolve device geometry and important electrical regions.
4. **Physical Model Configuration:** Configure the semiconductor transport and physical models used in the device simulations.
5. **Device Simulation:** Execute the simulations using Sentaurus Device.
6. **Electrical Characterization:** Extract terminal voltages, currents, charges, and relevant electrical parameters.
7. **Comparative Analysis:** Process the extracted data and compare the electrical behaviour of the different device configurations.

## Electrical Parameters and Analysis

The following electrical characteristics are extracted or estimated from the available simulation data.

### 1. Drain Current Characteristics (I<sub>D</sub>–V<sub>G</sub>)

The transfer characteristic describes the variation of drain current with gate voltage.

\[
I_D=f(V_G)\quad \text{at fixed }V_D
\]

This characteristic is used to examine transistor switching behaviour, gate control, and the influence of dielectric material.

### 2. ON-State Current (I<sub>ON</sub>)

The ON-state current represents the drain current under the selected ON-state gate bias.

\[
I_{ON}=I_D\big|_{V_G=V_{ON}}
\]

For this study, the maximum sampled drain current in the available gate-voltage sweep is also used as a comparative indicator. It should not automatically be interpreted as a standardized ION value unless the corresponding bias conditions are specified.

### 3. OFF-State Current (I<sub>OFF</sub>)

The OFF-state current represents the leakage current under the selected OFF-state bias.

\[
I_{OFF}=I_D\big|_{V_G=V_{OFF}}
\]

The minimum sampled current is retained as a data-derived estimate where a standardized OFF-state bias is not available.

### 4. ON/OFF Current Ratio

The ON/OFF current ratio provides an indication of the separation between the ON and OFF states.

\[
\frac{I_{ON}}{I_{OFF}}
\]

A higher ratio generally indicates better switching-current contrast.

### 5. Transconductance (g<sub>m</sub>)

Transconductance measures the sensitivity of drain current to changes in gate voltage.

\[
g_m=\frac{\partial I_D}{\partial V_G}
\]

It is estimated numerically from the transfer characteristics:

\[
g_m\approx
\frac{I_D(V_{G,i+1})-I_D(V_{G,i})}
{V_{G,i+1}-V_{G,i}}
\]

The maximum extracted transconductance is used for comparative analysis.

### 6. Subthreshold Swing (SS)

Subthreshold swing describes the gate-voltage change required to increase drain current by one decade in the subthreshold region.

\[
SS=\frac{dV_G}{d(\log_{10}I_D)}
\]

For discrete simulation data:

\[
SS\approx
\frac{V_{G,2}-V_{G,1}}
{\log_{10}(I_{D,2})-\log_{10}(I_{D,1})}
\]

It is commonly expressed in mV/decade.

A lower SS indicates sharper switching behaviour.

### 7. Threshold Voltage (V<sub>TH</sub>)

Threshold voltage represents the gate voltage at which the device begins to conduct significantly under a specified extraction criterion.

A constant-current extraction method can be expressed as:

\[
I_D(V_{TH})=I_{D,\mathrm{ref}}
\]

The reference current must be defined consistently when comparing devices. Estimates based on the first sampled crossing should be treated cautiously, particularly when the current is already above the criterion at the start of the sweep.

### 8. Gate Capacitance (C<sub>GG</sub>)

Gate capacitance describes the relationship between gate charge and gate voltage.

\[
C_{GG}=\frac{dQ_G}{dV_G}
\]

It can be estimated numerically using:

\[
C_{GG}\approx
\frac{Q_G(V_{G,i+1})-Q_G(V_{G,i})}
{V_{G,i+1}-V_{G,i}}
\]

The extracted gate charge and gate-voltage data are used for this estimation.

### 9. Electrode-Level Analysis

Terminal data are retained for the source, gate, drain, and body electrodes in planar devices, and source, gate, and drain electrodes in GAA devices.

The extracted quantities include:

- Outer and inner electrode voltages
- Quasi-Fermi potentials
- Electron current
- Hole current
- Total current
- Displacement current
- Electrode charge

This data provides a more detailed view of terminal behaviour beyond the conventional transfer characteristics.

## Theoretical Background

### High-K Gate Dielectrics

As transistor dimensions decrease, conventional SiO₂ gate dielectrics face increasing leakage concerns due to reduced physical thickness.

The gate capacitance per unit area of a dielectric layer is approximately:

\[
C_{ox}=\frac{\varepsilon_0\varepsilon_r}{t_{ox}}
\]

where:

- \(\varepsilon_0\) is the permittivity of free space.
- \(\varepsilon_r\) is the relative dielectric constant.
- \(t_{ox}\) is the physical dielectric thickness.

High-k materials provide higher permittivity than SiO₂. This allows a physically thicker dielectric to achieve a comparable oxide capacitance, potentially reducing direct tunnelling leakage.

HfO₂ is investigated as a high-k alternative to conventional SiO₂ in this project.

### Planar MOSFET Architecture

In a conventional planar MOSFET, the gate controls the channel primarily from the top surface.

As gate length decreases, short-channel effects become increasingly important. These can include:

- Drain-induced barrier lowering (DIBL)
- Threshold-voltage roll-off
- Increased leakage current
- Reduced electrostatic control

The planar devices in this project provide a basis for examining gate-length scaling and dielectric-material effects.

### Gate-All-Around Architecture

A Gate-All-Around transistor surrounds the channel with the gate electrode, providing stronger electrostatic control than a conventional planar gate.

The improved gate-channel coupling can help suppress short-channel effects and improve switching behaviour at scaled dimensions.

The GAA structure in this study is used to investigate uniform and hybrid gate dielectric configurations.

### Hybrid Dielectric Engineering

The hybrid GAA structures use different dielectric materials on opposite sides of the channel.

The two arrangements investigated are:

- SiO₂ on the left and HfO₂ on the right.
- HfO₂ on the left and SiO₂ on the right.

Comparing these structures with uniform dielectric configurations helps investigate whether dielectric placement influences the resulting electrical characteristics.

## Repository Structure

The repository is organized into three main directories.

```text
TCAD-NMOS-HighK-Analysis/
│
├── documents/
│   └── Research paper and project documentation
│
├── results/
│   ├── Planar NMOS simulation outputs
│   ├── GAA NMOS simulation outputs
│   ├── Comparison plots
│   └── Extracted electrical characteristics
│
├── scripts/
│   ├── TCAD structure and simulation command files
│   ├── Data extraction scripts
│   ├── Data processing scripts
│   └── Plotting scripts
│
└── README.md
```

The directories contain the corresponding project files, simulation outputs, processed datasets, and supporting scripts.

## Tools and Technologies

| Tool / Technology | Purpose |
|---|---|
| Synopsys Sentaurus Structure Editor (SDE) | Device structure definition |
| Synopsys Sentaurus Mesh | Mesh generation |
| Synopsys Sentaurus Device | Electrical device simulation |
| Sentaurus Visual (SVisual) | Simulation data visualization |
| AWK | Numerical data extraction and processing |
| Python / Matplotlib | Data analysis and plotting, where applicable |
| CSV | Storage of extracted electrical characteristics |

**Note:** Synopsys Sentaurus is proprietary software. Running the original simulation workflows requires an appropriately licensed installation and compatible project configuration.

## Results and Data

The repository contains simulation outputs and extracted datasets for the investigated device configurations.

The available data includes:

- Transfer characteristics (I<sub>D</sub>–V<sub>G</sub>)
- ON-state and OFF-state current estimates
- ON/OFF current ratios
- Transconductance estimates
- Subthreshold swing estimates
- Threshold-voltage estimates
- Gate-capacitance estimates
- Source, gate, drain, and body electrode data
- Common-bias device comparisons
- Gate dielectric material comparisons
- Planar and GAA device comparisons

The CSV files preserve the numerical data used for comparative analysis. Simulation output files are retained to support further examination and visualization.

All extracted values should be interpreted in the context of their simulation bias conditions and extraction methods. Numerical estimates are not substitutes for standardized characterization unless the required extraction conditions are satisfied.

## Reproducing the Simulations

To reproduce the work:

1. Clone or download this repository.
2. Open the project files in a compatible Synopsys Sentaurus environment.
3. Inspect the structure-definition and mesh command files.
4. Generate the device meshes.
5. Execute the corresponding Sentaurus Device simulations.
6. Open the resulting data files in Sentaurus Visual.
7. Use the included scripts to extract and process the electrical characteristics.
8. Compare the resulting datasets across the ten device configurations.

The repository also contains processed results, so analysis of the available datasets does not require rerunning every simulation.

## Scope and Limitations

- The study is based on numerical TCAD simulations rather than fabricated semiconductor devices.
- Results depend on the selected geometry, material parameters, mesh, physical models, and boundary conditions.
- Comparisons are meaningful only when the relevant bias conditions and extraction methods are consistent.
- Extracted threshold voltage, subthreshold swing, and capacitance values are estimates where the available data does not support a fully standardized extraction procedure.
- The project focuses on electrical device characterization and dielectric engineering; it does not claim a complete fabrication process or silicon measurement validation.

## Future Work

Potential extensions include:

- Detailed DIBL extraction using multiple drain-bias simulations.
- More rigorous threshold-voltage extraction.
- Gate leakage and dielectric tunnelling analysis.
- Temperature-dependent device characterization.
- Further investigation of hybrid dielectric arrangements.
- Additional GAA geometries and channel dimensions.
- Quantitative comparison of electrostatic integrity across architectures.
- Power and switching-delay analysis using consistent operating conditions.

## References

1. S. M. Sze and K. K. Ng, *Physics of Semiconductor Devices*, 3rd ed., Wiley, 2006.
2. Y. Taur and T. H. Ning, *Fundamentals of Modern VLSI Devices*, 2nd ed., Cambridge University Press, 2009.
3. G. D. Wilk, R. M. Wallace, and J. M. Anthony, “High-κ gate dielectrics: Current status and materials properties considerations,” *Journal of Applied Physics*, vol. 89, pp. 5243–5275, 2001.
4. Synopsys, *Sentaurus Device User Guide*, Synopsys TCAD Documentation.
5. Synopsys, *Sentaurus Structure Editor User Guide*, Synopsys TCAD Documentation.

## Author

**Soumyadeep Dutta**  
Electronics Engineering – VLSI Design and Technology

Vellore Institute of Technology, Chennai

---

*This repository documents a TCAD-based investigation of dielectric engineering and transistor architecture, comparing planar and Gate-All-Around NMOS devices across multiple gate lengths and gate dielectric configurations.*
