# Mathematical Modeling

This directory contains the mathematical formulations developed for the two optimization problems addressed in the Operations Research II project.

The mathematical modeling work was conducted collaboratively by the project team.

## 1. Facility Layout Optimization

The facility layout problem aims to determine the optimal positions and orientations of five workstations within an 80 × 80 meter production hall.

The mathematical formulation considers:

- Workstation location and orientation decision variables.
- Rectilinear distances between workstation pairs.
- Material flow between workstations.
- Non-overlapping constraints.
- Production hall boundaries.
- The restricted central aisle.

The objective is to minimize the total material handling cost while satisfying the spatial and operational constraints.

The model also supports sensitivity analysis involving workstation dimensions and material flow parameters.

## 2. Flow Free Puzzle

The Flow Free problem is formulated as a grid-based optimization model.

The formulation represents a 7 × 7 grid containing six pairs of same-colored endpoints. The final model uses binary cell-color assignment variables to determine which cells are assigned to each color.

The main modeling considerations include:

- Binary cell-color assignment variables.
- Fixed starting and ending points for each color.
- Single-color assignment constraints.
- Horizontal and vertical neighborhood restrictions.
- Degree-based constraints for endpoint and non-endpoint cells.
- Big-M constraints for activating the path conditions.

The endpoint cells are required to have exactly one same-color neighbor, while other selected cells must have exactly two same-color neighbors.

**Modeling limitation:** The degree-based constraints control the local path structure but do not explicitly guarantee global connectivity between each pair of endpoints. Therefore, the formulation does not rule out disconnected cycles.

The Flow Free problem was developed as an additional optimization task within the project.

## Model Documentation

The detailed mathematical formulations are organized into separate directories:

- `facility-layout/` – Mathematical formulation of the facility layout optimization problem.
- `flow-free/` – Mathematical formulation of the Flow Free puzzle.
