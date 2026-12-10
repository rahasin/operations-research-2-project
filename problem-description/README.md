# Problem Description

This directory documents the two optimization problems addressed in the Operations Research II project: Facility Layout Optimization and Flow Free Puzzle Modeling.

## 1. Facility Layout Optimization

### Problem Statement

A production hall with dimensions of 80 × 80 meters contains five workstations. The dimensions of each workstation and the material flow between workstation pairs are specified in the project data.

The objective is to determine the optimal locations and orientations of the workstations in order to minimize the total material handling cost.

### Main Assumptions and Requirements

- The production hall has fixed dimensions of 80 × 80 meters.
- A central aisle is located in the middle of the hall, and workstations cannot be placed within the aisle.
- Material transportation is performed using hand carts or forklifts.
- Transportation follows rectilinear paths, so the distance between workstations is measured using horizontal and vertical movements.
- Workstations may be placed adjacent to one another without requiring a clearance distance.
- Each workstation can be rotated by 90 degrees.
- Workstations must remain within the production hall and must not overlap.

### Sensitivity Analysis

Two additional analyses are specified in the project:

1. Increasing the length and width of Workstation 4 by 5 meters at each iteration until the layout becomes infeasible.
2. Increasing the material flow between Workstations 1 and 5 in increments of 5 units, up to 20 units.

## 2. Flow Free Puzzle Modeling

### Problem Statement

Flow Free is a grid-based puzzle consisting of pairs of colored points. The objective is to connect each pair of points with the same color using continuous paths.

The mathematical model represents the puzzle as a network and determines the connections required to link matching colored points.

### Main Rules

- Each pair of points with the same color must be connected.
- Paths must consist only of horizontal and vertical connections.
- Diagonal connections are not allowed.
- Paths connecting different color pairs must not cross one another.

The project develops a mathematical optimization formulation for these connectivity requirements and implements the model using GAMS.

## Project Scope

The facility layout problem is the main optimization problem of the project. The Flow Free formulation is included as an additional modeling and implementation task.

