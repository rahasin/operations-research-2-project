# Operations Research II: Mathematical Modeling and Optimization

A group project completed as part of the **Operations Research II** course at **Sharif University of Technology** (Fall 2024), focusing on mathematical modeling and computational optimization using GAMS and Python.

The project addresses two optimization problems: **Facility Layout Optimization** and **Flow Free Puzzle Modeling**.

## Project Overview

### 1. Facility Layout Optimization

The problem concerns the optimal arrangement of five workstations within an 80 × 80 meter production hall.

The objective is to minimize material handling costs based on the flow of materials between workstations and their rectilinear distances, subject to facility dimensions, non-overlapping requirements, and a restricted central aisle.

The project includes:

- Mathematical formulation of the facility layout problem.
- Implementation and solution using GAMS.
- Computational implementation using Python and Pyomo.
- Sensitivity analysis of workstation dimensions and inter-workstation flows.

### 2. Flow Free Puzzle Modeling

The project also considers a mathematical optimization formulation of the Flow Free puzzle.

The problem involves a grid-based network in which pairs of same-colored points are intended to be connected through horizontal and vertical paths, without intersections.

The puzzle was formulated and implemented using GAMS as an additional optimization task. The formulation uses cell-color assignment variables and degree-based constraints to represent the path structure. However, the current formulation does not explicitly guarantee global connectivity between each pair of endpoints.

## Computational Tools

| Tool | Application |
|---|---|
| GAMS | Mathematical optimization and model implementation |
| Python | Computational implementation |
| Pyomo | Algebraic modeling of optimization problems |

## Repository Structure

```text
operations-research-2-project/
│
├── README.md
│
├── problem-description/
│
├── mathematical-model/
│
├── implementation/
│   ├── GAMS/
│   │   ├── facility-layout/
│   │   └── flow free/
│   │
│   └── python/
│       ├── facility-layout/
│       └── flow free/
│
└── reports/
```

## Team Contributions

This was a collaborative academic project.

My main contributions included:

- Collaborative development of the mathematical formulation for the facility layout problem.
- Implementation and solution of the facility layout optimization model using GAMS.
- Development and implementation of the GAMS-based Flow Free puzzle model.

The Python/Pyomo implementations of both the facility layout problem and the Flow Free puzzle were developed by other team members.
