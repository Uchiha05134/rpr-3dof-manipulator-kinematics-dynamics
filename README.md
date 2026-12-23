# RPR 3-DOF Robotic Manipulator — Kinematics, Dynamics & Trajectory Planning

**[Interactive simulation](https://uchiha05134.github.io/Uchiha05134/projects/rpr.html)**

Robotics coursework project (Robotics CEP), GIK Institute of Engineering Sciences & Technology.
Team: Muhammad Ahmed Shakeel, Hashim Shabbir, Hazim Azhar, Sheikh Abdul Basit.

## What this project is

A full kinematic and dynamic analysis of a 3-DOF **Revolute-Prismatic-Revolute (RPR)** spatial
manipulator designed for pick-and-place assembly-line tasks — covering the complete pipeline
from joint-space modelling to a simulated pick-and-place trajectory:

1. **Forward kinematics** — derive the Denavit–Hartenberg (DH) table for the RPR chain and the
   homogeneous transformation matrices, giving end-effector position as a function of the two
   revolute joint angles (θ₁, θ₃) and the prismatic joint extension (d₂).
2. **Inverse kinematics** — invert those equations analytically to recover (θ₁, d₂, θ₃) from a
   desired end-effector (x, y, z) position.
3. **Dynamic modelling** — full Lagrangian derivation (kinetic/potential energy per link, mass
   matrix M(θ), Coriolis/centrifugal vector V(θ,θ̇), gravity vector G(θ)) to get the joint torques
   required for a given motion, with link inertias taken from the SolidWorks CAD model.
4. **Joint-space trajectory planning** — cubic polynomial trajectories through 4 waypoints
   (initial → pick → intermediate → release) for a simulated pick-and-place cycle, with the
   resulting torque profiles plotted.

Full derivations, DH table, and all result figures (workspace plots, torque graphs, trajectory
animations) are in [`docs/RPR_Manipulator_Report.pdf`](docs/RPR_Manipulator_Report.pdf).

## Repository contents

```
docs/     Full project report (derivations, DH table, results, discussion)
matlab/   The three MATLAB scripts from the report's code appendix
cad/      SolidWorks part/assembly files for the manipulator (used to extract link inertias)
```

### MATLAB (`matlab/`)

- **`forward_kinematics.m`** — builds the DH-based transformation matrices for all 4 links and
  animates the arm sweeping through θ₁ = θ₃ = d₂ = (π/3)·t for t ∈ [0, 1], visualizing the arm
  moving from its initial to final configuration.
- **`inverse_kinematics.m`** — given a target (x, y, z), analytically solves for (θ₁, d₂, θ₃), then
  animates the end-effector tracing a 3D Lissajous-like path (driven by a parametric x(t), y(t),
  z(t)) while continuously re-solving the inverse kinematics and re-plotting the arm pose.
- **`trajectory_and_dynamics.m`** — the full pipeline: computes inverse kinematics for 4
  waypoints (start / pick / intermediate / release), fits cubic joint-space trajectories between
  each pair of waypoints (matching position and zero velocity at each waypoint), then simulates
  the resulting motion and computes the joint torques at every time step using the Lagrangian
  dynamic model (mass matrix, Coriolis/centrifugal, and gravity terms), plotting the torque
  history for all 3 joints alongside the animated pick-and-place motion.

### CAD (`cad/`)

SolidWorks assembly (`Assem1.SLDASM`) and part files for the 3 links, used to compute the mass
and moment-of-inertia values (Ixx, Iyy, Izz) that feed directly into the dynamic model's mass
matrix.

## Key results

- Verified forward/inverse kinematics consistency: feeding the inverse-kinematics solution for a
  target pose back through forward kinematics reproduces the original target position.
- Derived closed-form torque equations (τ₁, τ₂, τ₃) for all 3 joints via the Lagrangian method,
  accounting for inertial, Coriolis/centrifugal, and gravitational contributions.
- Simulated a complete 4-waypoint pick-and-place cycle with smooth (zero-velocity-at-waypoint)
  cubic joint trajectories and the corresponding torque demand at each joint over the cycle.
