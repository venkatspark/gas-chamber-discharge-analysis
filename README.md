# Gas Chamber Discharge Analysis

A MATLAB numerical simulation modeling the transient pressure and temperature drop of a high-pressure Nitrogen ($N_2$) tank discharging to the atmosphere through an orifice.

## Overview
This project models the adiabatic, compressible blowdown of a $100\text{ L}$ ($0.1\text{ m}^3$) vessel initially pressurized to $300\text{ bar}$ and $300\text{ K}$ venting through a $9\text{ mm}$ orifice ($C_d = 0.95$). The simulation couples conservation of mass and energy with ideal gas relations and solves the resulting ODE system using MATLAB's `ode45` solver.

## Key Features & Results
* **Choked-to-Unchoked Flow Transition:** Automatically detects when internal tank pressure drops below the critical pressure ratio ($P_{crit}$) and switches from sonic ($Ma = 1$) to subsonic ($Ma < 1$) mass flow calculations.
* **Event-Driven Solver:** Uses a custom `odeset` event trigger to stop integration precisely when tank pressure reaches atmospheric equilibrium ($1\text{ bar}$).
* **Simulation Outcome:** Complete depressurization from $300\text{ bar}$ to $1\text{ bar}$ occurs in **~55 seconds**, with tank gas temperature dropping isentropically from $300\text{ K}$ to **~60 K**.

## Repository Contents
* `*.m` — MATLAB simulation and plotting script.
* `*.pdf` / `*.docx` — Complete analytical derivation and project report.

## How to Run
1. Open the `.m` script in MATLAB.
2. Run the file directly (no external toolboxes required) to generate the dual-axis Pressure and Temperature vs. Time plot.