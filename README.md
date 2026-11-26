# Functional Safety and Fault-Tolerant Software for Steer-by-Wire

This project contains a MATLAB/Simulink model of safety software for a
Steer-by-Wire (SbW) system. SbW replaces the mechanical connection between
the steering wheel and the road wheels with electronic sensing and actuation,
so the model focuses on detecting and managing faults to support safe
operation.

## Project overview

The main model separates steering control from safety monitoring. The safety
software checks the control commands and system inputs before commands are
allowed to reach the steering actuators. The architecture includes redundant
sensors and actuators and is designed around the functional-safety goals and
ISO 26262 considerations described in the project documentation.

The safety logic follows four high-level steps:

1. **Sanity checking** validates signal ranges, consistency, and health.
2. **Decision mechanisms** assess redundant sensor signals and isolate faulty
   inputs.
3. **Behavior checking** compares control commands with sensor data to detect
   unexpected system behavior.
4. **Recovery mechanisms** respond to detected faults and select an
   appropriate operating mode.

The thesis documentation describes simulation-based validation using
representative fault scenarios. The model is a research implementation and
does not, by itself, constitute a safety certification.

## Requirements

- MATLAB
- Simulink

## Start the simulation

Run the calibration script **before** opening or simulating the main model.
It initializes the steering-ratio lookup table and thresholds used by the
sanity-checking, decision, behavior-checking, and recovery logic. Run both
files from the project directory and in the same MATLAB session:

```matlab
run('ParametersCalibration.m')
open_system('SBW_FaultTolerantSoftware.slx')
sim('SBW_FaultTolerantSoftware')
```

Alternatively, after running `ParametersCalibration.m`, open
`SBW_FaultTolerantSoftware.slx` in Simulink and start the simulation from the
model interface. Run the calibration script again in a new MATLAB session
before simulating the model.

## Project files

- `ParametersCalibration.m` — initializes lookup-table values and model
  thresholds.
- `SBW_FaultTolerantSoftware.slx` — main fault-tolerant software model.
- `Documentation_Cristea_Valentin.pdf` — thesis documentation describing the
  safety concept, architecture, implementation, and simulation results.
