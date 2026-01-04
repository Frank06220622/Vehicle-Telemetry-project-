# Vehicle Telemetry and Physical Modeling Projects

## Overview
This repository contains two MATLAB projects related to vehicle telemetry analysis and physical modeling. 
Both projects are designed for educational and demonstration purposes within a Motorsport Engineering learning path. 
The analyses focus on vehicle speed, acceleration, and comparison with simple physics-based models including drag.

## Projects

### 1. Telemetry Analysis: Speed & Acceleration
**Location:** `telemetry_analysis/`

**Description:**
- Analyzes vehicle telemetry using a simple mathematical model.
- Computes vehicle speed and longitudinal acceleration.
- Applies low-pass filtering to the acceleration signal.
- Generates plots to visualize speed, acceleration, and filtered acceleration.

**Scripts:**
- `telemetry_speed_acceleration.m`

**Usage:**
```matlab
addpath('telemetry_analysis/src');
telemetry_speed_acceleration;