# caldera

Subchannel thermal-hydraulics analysis code for PWR fuel assemblies.
Steady-state and transient single-/two-phase flow with point-kinetics
neutronic feedback, fuel-pin conduction, and CHF margin reporting.

## Scope

`caldera` is a closed-channel (no cross-flow lateral momentum, transverse
mixing only) subchannel solver in the spirit of COBRA-IIIC / VIPRE-01.
It is intended for scoping calculations, regulatory pre-submittal margin
checks, and as a reference oracle for ML-based surrogate training.

* 17x17 PWR fuel assembly geometry (configurable lattice)
* Axially-zoned power shape, user-supplied or Bessel/cosine
* IAPWS-IF97 region 1/2/4 properties (subset; see `properties/`)
* Dittus-Boelter, Jens-Lottes, Thom, Chen split-flow boiling
* W-3 critical heat flux correlation w/ Tong F-factor
* Crank-Nicolson radial fuel conduction (UO2 / He gap / Zr-4 clad)
* Point-kinetics with 6 delayed-neutron groups (default: U-235)
* OpenMP parallelism over channels; MPI hooks (stubbed)

## Build

```
cd src && make FC=gfortran OPT="-O2 -fopenmp"
```

Tested on gfortran 12.x and Intel ifx 2024.0. Strict IEEE not required;
the solver tolerates -ffast-math but it is not recommended for licensing
calculations.

## Quick start

```
./bin/caldera examples/sample17x17.inp
```

Produces a tabular axial T_clad, x_e, and DNBR report.

## Status

Production. In daily use at two utilities for cycle reload margin checks.
Validated against NUPEC PSBT round-robin (Phase I exercises 1-4, RMS
within 4% of measured void).

## License

Proprietary. Internal distribution.
