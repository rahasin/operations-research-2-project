# Mathematical Modeling

This directory contains the mathematical formulations developed for the two optimization problems addressed in the Operations Research II project.

The modeling work was conducted collaboratively by the project team.

## 1. Facility Layout Optimization

The facility layout problem aims to determine the optimal positions and orientations of five workstations within an 80 × 80 meter production hall.

The mathematical formulation considers:

- Workstation location and orientation decisions
- Rectilinear distances between workstation pairs
- Material flow between workstations
- Non-overlapping constraints
- Production hall boundaries
- The restricted central aisle

The objective is to minimize the total material handling cost while satisfying the spatial and operational constraints.

The model also supports sensitivity analysis involving workstation dimensions and material flow parameters.

## 2. Flow Free Puzzle

The Flow Free problem is formulated as a network-based optimization model.

The formulation uses a grid representation to model connections between pairs of same-colored points while satisfying the puzzle's path requirements.

The main modeling considerations include:

- Binary connection and path-selection variables
- Connectivity requirements for matching colored points
- Horizontal and vertical movement restrictions
- Constraints preventing paths from crossing or sharing prohibited connections

The mathematical formulation was developed as part of the project's additional optimization task.

## Model Documentation

The detailed mathematical formulations are organized into separate directories:

- `facility-layout/` – Mathematical formulation of the facility layout optimization problem.
- `flow-free/` – Mathematical formulation of the Flow Free puzzle.

