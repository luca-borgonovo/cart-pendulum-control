# Cart-Pendulum Control

Modelling, analysis and control of an inverted pendulum on a cart, from classical feedback to state-space design
with actuator dynamics.

*Team project (4 students), BSc Aerospace Engineering, Politecnico di Milano – A.Y. 2025/2026.*
**My contributions:** pole-placement design with state observer, and the extension to electric-motor dynamics
(sections 6 and 7).

## Overview

1. **Modelling and simulation** – nonlinear model, comparison of ODE solvers and tolerances, MATLAB vs Simulink
   implementation and execution times.
2. **Linear analysis** – linearisation about the upright equilibrium, transfer functions, pole-zero analysis.
3. **Classical control** – PD and PID synthesis with stability conditions, numerical tuning and robust-stability
   analysis.
4. **State-space control** – pole placement, state observer, dynamic compensator, robust stability.
5. **Actuator dynamics** – electric-motor model added to the plant, controllability analysis and compensator
   redesign.

## Design requirements

- Stabilisation of the unstable upright equilibrium
- Settling time T_s ≤ 1 s
- Control current around 1 A, keeping a margin from saturation
- Small peak angular deviation, so that the small-angle assumption holds
- Robustness to parameter uncertainty

## State-space design (my part)

- Closed-loop poles chosen to meet settling-time and current requirements; time-domain simulations and
  robust-stability check.
- Full-state observer combined with the state feedback into a dynamic compensator, simulated in closed loop on
  the nonlinear model; MATLAB and Simulink results cross-checked.
- Electric-motor dynamics added to the plant: controllability verified again and the dynamic compensator
  redesigned and validated on the extended model.

## Files

- `report/` – full report (Italian), with derivations and all figures
- `src/` – MATLAB scripts and Simulink models

## Tools

MATLAB, Simulink
