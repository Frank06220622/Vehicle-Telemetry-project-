# Physical Model vs Measured Data

## Overview
This project compares vehicle telemetry data with a simple physics-based model that includes drag effects. 
**Note:** The measurement data used here is entirely **synthetic and hypothetical**, created to demonstrate modeling and analysis techniques.  
The aim is to evaluate how accurately the physical model predicts vehicle speed in a controlled scenario.

## Scripts
- `physical_model_vs_data.m`: Loads synthetic data, computes acceleration, simulates velocity with engine force and drag, and compares results with plots.

## Data
- `data.csv`: Synthetic vehicle data (time [s], speed [m/s])  
  **Important:** This data is **not from a real vehicle**; it is generated for educational and demonstration purposes.

## Usage
1. Open MATLAB and set Current Folder to the project root.
2. Run:
```matlab
addpath('src');
physical_model_vs_data;