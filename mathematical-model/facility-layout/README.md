# Facility Layout Optimization – Mathematical Formulation

## 1. Problem Description

The objective of this problem is to determine the optimal locations and orientations of five workstations within an 80 × 80 m production hall while minimizing material handling costs.

The layout must satisfy the following requirements:

- All workstations must remain within the production hall.
- A central aisle, spanning the vertical interval from $Y=35$ to $Y=45$, must remain unobstructed.
- Workstations must not overlap.
- Each workstation can be placed in either its normal or rotated (90°) orientation.
- Material handling distances are measured using rectilinear (Manhattan) distance.

## 2. Input Parameters

### Workstation Dimensions

Each workstation has two possible orientations:

| Workstation | Normal (Width × Height) | Rotated (Width × Height) |
|---|---:|---:|
| 1 | 20 × 25 | 25 × 20 |
| 2 | 20 × 25 | 25 × 20 |
| 3 | 30 × 35 | 35 × 30 |
| 4 | 20 × 30 | 30 × 20 |
| 5 | 20 × 35 | 35 × 20 |

### Material Flow Matrix

The transportation cost coefficients between workstation pairs are defined by the following matrix:

| From / To | 1 | 2 | 3 | 4 | 5 |
|---|---:|---:|---:|---:|---:|
| 1 | 0 | 10 | 15 | 20 | 0 |
| 2 | 10 | 0 | 30 | 35 | 10 |
| 3 | 15 | 30 | 0 | 10 | 20 |
| 4 | 20 | 35 | 10 | 0 | 15 |
| 5 | 0 | 10 | 20 | 15 | 0 |

## 3. Decision Variables

The GAMS model uses the following decision variables:

- $X_i, Y_i$: X- and Y-coordinates of the center of workstation $i$.
- $N_i^{normal}$: Binary variable equal to 1 if workstation $i$ is placed in its normal orientation.
- $N_i^{abnormal}$: Binary variable equal to 1 if workstation $i$ is rotated by 90°.
- $width_i, height_i$: Selected width and height of workstation $i$.
- $Xdiff_{ij}, Ydiff_{ij}$: Absolute differences between the X- and Y-coordinates of workstations $i$ and $j$.
- $a_{ij}, b_{ij}$: Binary variables used in the non-overlapping constraints to relax separation requirements along the X- and Y-axes, respectively.
- $c_{ij}, d_{ij}$: Binary variables used to determine the ordering of workstation coordinates and linearize absolute coordinate differences.
- $z_i$: Binary variable used to determine whether workstation $i$ is placed below or above the central aisle.

## 4. Mathematical Formulation

### 4.1 Objective Function

The objective is to minimize the total material handling cost, calculated as the weighted sum of rectilinear distances between workstation centers:

$$
\begin{aligned}
\min Z ={}&
f_{12}(Xdiff_{12}+Ydiff_{12})\\
&+f_{13}(Xdiff_{13}+Ydiff_{13})\\
&+f_{14}(Xdiff_{14}+Ydiff_{14})\\
&+f_{15}(Xdiff_{15}+Ydiff_{15})\\
&+f_{23}(Xdiff_{23}+Ydiff_{23})\\
&+f_{24}(Xdiff_{24}+Ydiff_{24})\\
&+f_{25}(Xdiff_{25}+Ydiff_{25})\\
&+f_{34}(Xdiff_{34}+Ydiff_{34})\\
&+f_{35}(Xdiff_{35}+Ydiff_{35})\\
&+f_{45}(Xdiff_{45}+Ydiff_{45})
\end{aligned}
$$

where $f_{ij}$ represents the transportation cost coefficient between workstations $i$ and $j$.

### 4.2 Orientation Selection

Each workstation must have exactly one orientation:

$$
N_i^{normal}+N_i^{abnormal}=1
$$

The selected dimensions are determined by the orientation variables:

$$
width_i =
N_i^{normal}W_i^{normal}
+
N_i^{abnormal}W_i^{abnormal}
$$

$$
height_i =
N_i^{normal}H_i^{normal}
+
N_i^{abnormal}H_i^{abnormal}
$$

### 4.3 Production Hall Boundaries

All workstations must be completely contained within the 80 × 80 m hall:

$$
X_i-\frac{width_i}{2}\geq 0
$$

$$
X_i+\frac{width_i}{2}\leq 80
$$

$$
Y_i-\frac{height_i}{2}\geq 0
$$

$$
Y_i+\frac{height_i}{2}\leq 80
$$

### 4.4 Central Aisle Constraints

The central aisle occupies the region between $Y=35$ and $Y=45$. Each workstation must be located either below or above this aisle.

The binary variable $z_i$ determines the selected side:

$$
Y_i+\frac{height_i}{2}\leq 35+Mz_i
$$

$$
Y_i-\frac{height_i}{2}\geq 45-M(1-z_i)
$$

where $M$ is a sufficiently large constant.

### 4.5 Absolute Distance Linearization

The Manhattan distance requires the absolute differences between workstation coordinates:

$$
Xdiff_{ij}=|X_i-X_j|
$$

$$
Ydiff_{ij}=|Y_i-Y_j|
$$

These absolute values are linearized using the binary variables $c_{ij}$ and $d_{ij}$, respectively, together with Big-M constraints.

### 4.6 Non-Overlapping Constraints

To prevent workstations from overlapping, each pair must be separated along at least one coordinate axis.

The binary variables $a_{ij}$ and $b_{ij}$ control the relaxation of the X- and Y-separation requirements:

$$
a_{ij}+b_{ij}\leq 1
$$

$$
Xdiff_{ij}\geq
\frac{width_i+width_j}{2}-Ma_{ij}
$$

$$
Ydiff_{ij}\geq
\frac{height_i+height_j}{2}-Mb_{ij}
$$

The formulation uses a small positive parameter $\epsilon$ and Big-M constraints to link the binary variables to the coordinate differences.

## 5. Model Implementation

The mathematical model is implemented in GAMS as a Mixed-Integer Programming (MIP) model.

The implementation includes:

- Binary orientation selection for each workstation.
- Continuous coordinate and dimension variables.
- Big-M linearization for absolute coordinate differences.
- Binary disjunctive constraints for workstation non-overlap.
- Constraints for hall boundaries and central aisle clearance.

The model is solved using GAMS with a MIP solver, minimizing the total material handling cost.

## 6. Sensitivity Analysis

Two sensitivity experiments are considered in the project:

1. **Workstation 4 Dimensions:** Increasing the dimensions of workstation 4 by 5 units at each iteration to investigate the effect on layout feasibility.
2. **Material Flow Between Workstations 1 and 5:** Increasing the flow between workstations 1 and 5 in increments of 5, up to 20, and examining the resulting layout and objective value.

## 7. Individual Contribution

The mathematical formulation was developed collaboratively as part of the group project. My primary responsibility was the GAMS implementation of the facility layout optimization model, including its decision variables, objective function, and spatial constraints.
